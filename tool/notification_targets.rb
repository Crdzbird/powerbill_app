require 'json'
require 'xcodeproj'

# The native half of the price alerts, in the Xcode project.
#
# Three things, each safe to run again:
#
#   1. OneSignal's notification service extension is taken out, with its
#      Swift package, its folder reference and everything that pointed at it.
#   2. PowerbillNotificationService is (re)created and embedded in Runner. It
#      reads the quiet hours from the App Group and delivers an alert silently
#      inside them.
#   3. Runner compiles Alerts/AlertCategories.swift and carries the
#      Localizable.strings table that titles the alerts' `show` action.
#
#   ruby tool/notification_targets.rb
ROOT = File.expand_path('..', __dir__)
IOS = File.join(ROOT, 'packages/app/ios')
PROJ = File.join(IOS, 'Runner.xcodeproj')
APP_ID = 'ni.devotion.powerbill'
NAME = 'PowerbillNotificationService'
TEAM = 'SJ4Z8QFZ44'
DEPLOYMENT = '16.0'
ONESIGNAL = 'OneSignalNotificationServiceExtension'
LANGUAGES = %w[ar ca de en es eu fr gl it nl pl pt ro ru sv uk zh-Hans].freeze

Obj = Xcodeproj::Project::Object

project = Xcodeproj::Project.open(PROJ)
runner = project.targets.find { |t| t.name == 'Runner' }

# Same cascade as tool/watch_targets.rb: removing a target leaves what hangs
# off it in the file, and a dangling dependency breaks the next run.
def drop(project, name)
  target = project.targets.find { |t| t.name == name }
  return unless target

  project.targets.each do |other|
    other.dependencies.select { |d| d.target == target }.each do |dependency|
      dependency.target_proxy&.remove_from_project
      dependency.remove_from_project
    end
    other.build_phases.grep(Obj::PBXCopyFilesBuildPhase).each do |phase|
      phase.files.select { |f| f.file_ref == target.product_reference }.each(&:remove_from_project)
    end
  end
  project.root_object.attributes.fetch('TargetAttributes', {}).delete(target.uuid)
  target.package_product_dependencies.to_a.each(&:remove_from_project)
  target.file_system_synchronized_groups.to_a.each do |group|
    group.exceptions.to_a.each(&:remove_from_project)
    group.remove_from_project
  end
  target.build_configuration_list&.build_configurations&.to_a&.each(&:remove_from_project)
  target.build_configuration_list&.remove_from_project
  target.build_phases.to_a.each do |phase|
    phase.files.to_a.each(&:remove_from_project)
    phase.remove_from_project
  end
  target.product_reference&.remove_from_project
  target.remove_from_project
end

def sweep_orphans(project)
  referenced = project.objects.grep(Obj::XCConfigurationList)
                      .flat_map { |list| list.build_configurations.map(&:uuid) }
  project.objects.grep(Obj::XCBuildConfiguration)
         .reject { |config| referenced.include?(config.uuid) }
         .each(&:remove_from_project)
end

def find_group(parent, name)
  parent.children.find { |c| c.is_a?(Obj::PBXGroup) && (c.name || c.path) == name }
end

# 1. OneSignal.
drop(project, ONESIGNAL)
project.root_object.package_references.to_a
       .select { |ref| ref.respond_to?(:repositoryURL) && ref.repositoryURL.to_s.include?('OneSignal') }
       .each(&:remove_from_project)
project.main_group.children.to_a
       .select { |c| c.respond_to?(:path) && c.path == ONESIGNAL }
       .each(&:remove_from_project)

Dir[File.join(IOS, '**/swiftpm/Package.resolved')].each do |path|
  resolved = JSON.parse(File.read(path))
  pins = resolved['pins'].reject { |pin| pin['identity'] == 'onesignal-xcframework' }
  next if pins.size == resolved['pins'].size

  resolved['pins'] = pins
  File.write(path, "#{JSON.pretty_generate(resolved, space_before: ' ')}\n")
end

# 2. The extension, from a clean slate so a half-made target is not compounded.
drop(project, NAME)
find_group(project.main_group, NAME)&.remove_from_project
sweep_orphans(project)

extension = project.new_target(:app_extension, NAME, :ios, DEPLOYMENT)
templates = extension.build_configurations.to_h { |c| [c.name, c.build_settings.dup] }
extension.build_configurations.to_a.each(&:remove_from_project)
group = project.main_group.new_group(NAME, NAME)
# The extension's version is the app's version. App Store validation wants an
# embedded extension to carry the same version and build as the app around
# it, and Flutter writes both into Generated.xcconfig from pubspec.yaml on
# every build, so Version.xcconfig includes that file and reads them from it.
# Nobody has to remember to bump a second place.
version = group.new_reference('Version.xcconfig')

project.build_configurations.map(&:name).each do |name|
  debug = name.start_with?('Debug')
  config = project.new(Obj::XCBuildConfiguration)
  config.name = name
  config.base_configuration_reference = version
  config.build_settings = templates.fetch(debug ? 'Debug' : 'Release').merge(
    'PRODUCT_BUNDLE_IDENTIFIER' => "#{APP_ID}.#{NAME}",
    'PRODUCT_NAME' => '$(TARGET_NAME)',
    'INFOPLIST_FILE' => "#{NAME}/Info.plist",
    'GENERATE_INFOPLIST_FILE' => 'NO',
    'CODE_SIGN_ENTITLEMENTS' => "#{NAME}/#{NAME}.entitlements",
    'CODE_SIGN_STYLE' => 'Automatic',
    'DEVELOPMENT_TEAM' => TEAM,
    'IPHONEOS_DEPLOYMENT_TARGET' => DEPLOYMENT,
    'TARGETED_DEVICE_FAMILY' => '1,2',
    'SWIFT_VERSION' => '5.0',
    'SKIP_INSTALL' => 'YES',
    'APPLICATION_EXTENSION_API_ONLY' => 'YES',
    'LD_RUNPATH_SEARCH_PATHS' => [
      '$(inherited)', '@executable_path/Frameworks', '@executable_path/../../Frameworks'
    ],
    'SWIFT_ACTIVE_COMPILATION_CONDITIONS' => debug ? 'DEBUG $(inherited)' : '$(inherited)'
  )
  extension.build_configuration_list.build_configurations << config
end
extension.build_configuration_list.default_configuration_name = 'Release-production'

sources = %w[NotificationService.swift QuietHours.swift].map { |file| group.new_reference(file) }
extension.add_file_references(sources)
group.new_reference('Info.plist')
group.new_reference("#{NAME}.entitlements")

embed = runner.build_phases.grep(Obj::PBXCopyFilesBuildPhase)
              .find { |phase| phase.name == 'Embed Foundation Extensions' }
unless embed
  embed = runner.new_copy_files_build_phase('Embed Foundation Extensions')
  embed.symbol_dst_subfolder_spec = :plug_ins
end
embed.add_file_reference(extension.product_reference, true)
  .settings = { 'ATTRIBUTES' => ['RemoveHeadersOnCopy'] }
runner.add_dependency(extension)

# 3. Runner's half: the categories and the strings that title their action.
runner_group = find_group(project.main_group, 'Runner')
alerts = find_group(runner_group, 'Alerts') || runner_group.new_group('Alerts', 'Alerts')
categories = alerts.files.find { |f| f.path == 'AlertCategories.swift' } ||
             alerts.new_reference('AlertCategories.swift')
unless runner.source_build_phase.files_references.include?(categories)
  runner.add_file_references([categories])
end

runner_group.children.grep(Obj::PBXVariantGroup).select { |g| g.name == 'Localizable.strings' }.each do |old|
  runner.resources_build_phase.files.select { |f| f.file_ref == old }.each(&:remove_from_project)
  old.children.to_a.each(&:remove_from_project)
  old.remove_from_project
end
strings = runner_group.new_variant_group('Localizable.strings')
LANGUAGES.each do |language|
  ref = strings.new_reference("#{language}.lproj/Localizable.strings")
  ref.name = language
  ref.last_known_file_type = 'text.plist.strings'
end
runner.resources_build_phase.add_file_reference(strings, true)

regions = project.root_object.known_regions
LANGUAGES.each { |language| regions << language unless regions.include?(language) }

project.save
puts "targets now: #{project.targets.map(&:name).inspect}"
