require 'xcodeproj'

PROJ = 'packages/app/ios/Runner.xcodeproj'
APP_ID = 'ni.devotion.powerbill'
WATCH_ID = "#{APP_ID}.watchkitapp"
COMPLICATION_ID = "#{WATCH_ID}.complication"
TEAM = 'SJ4Z8QFZ44'
DEPLOYMENT = '10.0'

project = Xcodeproj::Project.open(PROJ)
runner = project.targets.find { |t| t.name == 'Runner' }
config_names = project.build_configurations.map(&:name)

def drop(project, name)
  target = project.targets.find { |t| t.name == name }
  return unless target

  # Anything pointing at it has to go first. A dependency left behind resolves
  # to nil on the next run and `add_dependency` walks straight into it, which
  # is how the second run of this script died.
  project.targets.each do |other|
    other.dependencies.select { |d| d.target == target }.each(&:remove_from_project)
    other.build_phases.grep(Xcodeproj::Project::Object::PBXCopyFilesBuildPhase).each do |phase|
      phase.files.select { |f| f.file_ref == target.product_reference }.each(&:remove_from_project)
    end
  end
  target.remove_from_project
end

def drop_phase(project, target_name, phase_name)
  target = project.targets.find { |t| t.name == target_name }
  target&.build_phases&.select { |ph| ph.respond_to?(:name) && ph.name == phase_name }
        &.each(&:remove_from_project)
end

# Rerunnable: start from a clean slate so a half-made target is not compounded.
drop(project, 'PowerbillWatch')
drop(project, 'PowerbillComplication')
drop_phase(project, 'Runner', 'Embed Watch Content')
group = project.main_group.children.find { |c| c.respond_to?(:name) && c.name == 'PowerbillWatch' }
group&.remove_from_project

# Every configuration the app has, so a flavoured Runner build can find one.
def align_configs(target, names)
  base = target.build_configurations.first
  names.each do |name|
    next if target.build_configurations.any? { |c| c.name == name }
    made = target.project.new(Xcodeproj::Project::Object::XCBuildConfiguration)
    made.name = name
    made.build_settings = base.build_settings.dup
    target.build_configuration_list.build_configurations << made
  end
  target.build_configurations.reject! { |c| !names.include?(c.name) }
end

def settings(target, extra)
  target.build_configurations.each do |config|
    config.build_settings.merge!(extra)
    config.build_settings['SWIFT_ACTIVE_COMPILATION_CONDITIONS'] =
      config.name.start_with?('Debug') ? 'DEBUG' : ''
  end
end

watch = project.new_target(:application, 'PowerbillWatch', :watchos, DEPLOYMENT)
align_configs(watch, config_names)
settings(watch, {
  'PRODUCT_BUNDLE_IDENTIFIER' => WATCH_ID,
  'PRODUCT_NAME' => 'PowerBill',
  'WATCHOS_DEPLOYMENT_TARGET' => DEPLOYMENT,
  'SDKROOT' => 'watchos',
  'TARGETED_DEVICE_FAMILY' => '4',
  'SUPPORTED_PLATFORMS' => 'watchos watchsimulator',
  'GENERATE_INFOPLIST_FILE' => 'YES',
  'INFOPLIST_KEY_WKApplication' => 'YES',
  'INFOPLIST_KEY_WKCompanionAppBundleIdentifier' => APP_ID,
  'INFOPLIST_KEY_CFBundleDisplayName' => 'PowerBill',
  'CURRENT_PROJECT_VERSION' => '1',
  'MARKETING_VERSION' => '1.0',
  'SWIFT_VERSION' => '5.0',
  'CODE_SIGN_STYLE' => 'Automatic',
  'DEVELOPMENT_TEAM' => TEAM,
  'SKIP_INSTALL' => 'YES',
  'ENABLE_PREVIEWS' => 'YES',
})

complication = project.new_target(:app_extension, 'PowerbillComplication', :watchos, DEPLOYMENT)
align_configs(complication, config_names)
settings(complication, {
  'PRODUCT_BUNDLE_IDENTIFIER' => COMPLICATION_ID,
  'PRODUCT_NAME' => 'PowerbillComplication',
  'WATCHOS_DEPLOYMENT_TARGET' => DEPLOYMENT,
  'SDKROOT' => 'watchos',
  'TARGETED_DEVICE_FAMILY' => '4',
  'SUPPORTED_PLATFORMS' => 'watchos watchsimulator',
  'GENERATE_INFOPLIST_FILE' => 'YES',
  'INFOPLIST_KEY_CFBundleDisplayName' => 'PowerBill',
  'INFOPLIST_KEY_NSExtensionPointIdentifier' => 'com.apple.widgetkit-extension',
  'CURRENT_PROJECT_VERSION' => '1',
  'MARKETING_VERSION' => '1.0',
  'SWIFT_VERSION' => '5.0',
  'CODE_SIGN_STYLE' => 'Automatic',
  'DEVELOPMENT_TEAM' => TEAM,
  'SKIP_INSTALL' => 'YES',
})

group = project.main_group.new_group('PowerbillWatch', 'PowerbillWatch')

# Nested paths get a nested group, so the project navigator shows the layers
# rather than one flat list of every file in the target.
def add(project, group, target, names)
  names.map do |name|
    parts = name.split('/')
    holder = parts[0..-2].reduce(group) do |parent, folder|
      parent.children.find { |c| c.respond_to?(:name) && c.name == folder && c.is_a?(Xcodeproj::Project::Object::PBXGroup) } ||
        parent.new_group(folder, folder)
    end
    leaf = parts.last
    ref = holder.files.find { |f| f.path == leaf } || holder.new_reference(leaf)
    target.add_file_references([ref])
    ref
  end
end

add(project, group, watch, %w[
  PowerbillWatchApp.swift WatchPriceView.swift WatchLink.swift WatchDay.swift
  WatchBands.swift
  Domain/PriceBand.swift
  Domain/PriceInterval.swift
  Domain/PowerbillRepository.swift
  Data/Local/WatchDatabase.swift
  Data/Local/WatchSchema.swift
  Data/Local/PowerbillStore.swift
  Data/Local/PowerbillStore+Rows.swift
  Data/Sync/SyncEnvelope.swift
  Data/Sync/PhoneSync.swift
])
# WatchDay is compiled into both, the way CheapestWindowAttributes is shared
# between the phone app and its widget extension.
add(project, group, complication, %w[
  PowerbillComplication.swift ComplicationView.swift WatchDay.swift
  WatchBands.swift
])

# The complication rides inside the watch app.
embed_ext = watch.new_copy_files_build_phase('Embed Foundation Extensions')
embed_ext.symbol_dst_subfolder_spec = :plug_ins
embed_ext.add_file_reference(complication.product_reference)
watch.add_dependency(complication)

# The watch app rides inside the phone app, under Watch/.
embed_watch = runner.new_copy_files_build_phase('Embed Watch Content')
embed_watch.dst_subfolder_spec = '16'
embed_watch.dst_path = '$(CONTENTS_FOLDER_PATH)/Watch'
embed_watch.add_file_reference(watch.product_reference)
runner.add_dependency(watch)

# Straight after Resources, which is where Xcode's own template puts it, and
# not at the end where `new_copy_files_build_phase` appends. Appended, it runs
# after the script phases that read the built bundle, and writing the watch app
# into a bundle those phases have already claimed as an input is a dependency
# cycle: the build fails with "CYCLE POINT" rather than with anything that
# names the real problem.
runner.build_phases.delete(embed_watch)
resources = runner.build_phases.index do |ph|
  ph.is_a?(Xcodeproj::Project::Object::PBXResourcesBuildPhase)
end
runner.build_phases.insert(resources + 1, embed_watch)

project.save
puts "targets now: #{project.targets.map(&:name).inspect}"
