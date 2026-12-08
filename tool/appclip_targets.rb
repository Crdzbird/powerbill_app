require 'xcodeproj'

# The App Clip, in the Xcode project. Safe to run again.
#
# A native SwiftUI target rather than Flutter: an App Clip has a size limit,
# and the Flutter engine alone would take most of it. The clip shows today's
# price with tax, its band, the cheapest hour still to come and the rest of
# the day, from the same public GET the widget uses, and offers the full app.
#
#   ruby tool/appclip_targets.rb
ROOT = File.expand_path('..', __dir__)
PROJ = File.join(ROOT, 'packages/app/ios/Runner.xcodeproj')
APP_ID = 'ni.devotion.powerbill'
CLIP_ID = "#{APP_ID}.Clip"
NAME = 'PowerbillClip'
TEAM = 'SJ4Z8QFZ44'
DEPLOYMENT = '16.0'
EMBED = 'Embed App Clips'

Obj = Xcodeproj::Project::Object

project = Xcodeproj::Project.open(PROJ)
runner = project.targets.find { |t| t.name == 'Runner' }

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

drop(project, NAME)
find_group(project.main_group, NAME)&.remove_from_project
sweep_orphans(project)
runner.build_phases.grep(Obj::PBXCopyFilesBuildPhase).select { |ph| ph.name == EMBED }
      .each(&:remove_from_project)

clip = project.new_target(:application, NAME, :ios, DEPLOYMENT)
clip.product_type = 'com.apple.product-type.application.on-demand-install-capable'
templates = clip.build_configurations.to_h { |c| [c.name, c.build_settings.dup] }
clip.build_configurations.to_a.each(&:remove_from_project)
group = project.main_group.new_group(NAME, NAME)

# The clip's version is the app's, read from what Flutter writes for every
# build, as the watch app and the notification extension do. App Store
# validation refuses a clip whose version or build differs from its host.
version = group.new_reference('Version.xcconfig')

project.build_configurations.map(&:name).each do |name|
  debug = name.start_with?('Debug')
  settings = templates.fetch(debug ? 'Debug' : 'Release').reject do |key, _|
    %w[MARKETING_VERSION CURRENT_PROJECT_VERSION].include?(key)
  end
  config = project.new(Obj::XCBuildConfiguration)
  config.name = name
  config.base_configuration_reference = version
  config.build_settings = settings.merge(
    'PRODUCT_BUNDLE_IDENTIFIER' => CLIP_ID,
    'PRODUCT_NAME' => NAME,
    'GENERATE_INFOPLIST_FILE' => 'YES',
    'INFOPLIST_FILE' => "#{NAME}/Clip-Info.plist",
    'INFOPLIST_KEY_CFBundleDisplayName' => 'PowerBill',
    'INFOPLIST_KEY_UILaunchScreen_Generation' => 'YES',
    'INFOPLIST_KEY_UIApplicationSceneManifest_Generation' => 'YES',
    'INFOPLIST_KEY_UISupportedInterfaceOrientations' => 'UIInterfaceOrientationPortrait',
    'ASSETCATALOG_COMPILER_APPICON_NAME' => 'AppIcon',
    'CODE_SIGN_ENTITLEMENTS' => "#{NAME}/#{NAME}.entitlements",
    'CODE_SIGN_STYLE' => 'Automatic',
    'DEVELOPMENT_TEAM' => TEAM,
    'IPHONEOS_DEPLOYMENT_TARGET' => DEPLOYMENT,
    'TARGETED_DEVICE_FAMILY' => '1,2',
    'SWIFT_VERSION' => '5.0',
    'SWIFT_EMIT_LOC_STRINGS' => 'YES',
    'LOCALIZATION_PREFERS_STRING_CATALOGS' => 'YES',
    'ENABLE_USER_SCRIPT_SANDBOXING' => 'NO',
    'LD_RUNPATH_SEARCH_PATHS' => ['$(inherited)', '@executable_path/Frameworks'],
    'SWIFT_ACTIVE_COMPILATION_CONDITIONS' => debug ? 'DEBUG $(inherited)' : '$(inherited)'
  )
  clip.build_configuration_list.build_configurations << config
end
clip.build_configuration_list.default_configuration_name = 'Release-production'

sources = %w[
  PowerbillClipApp.swift ClipView.swift ClipDayList.swift ClipPriceCard.swift
  ClipHourRow.swift ClipBands.swift ClipModel.swift ClipHour.swift ClipFetcher.swift
].map { |file| group.new_reference(file) }
clip.add_file_references(sources)

# The banding rules are the widget's file, compiled here too, so the clip
# cannot band a price differently from the widget and the app.
banding = project.files.find { |f| f.real_path.to_s.end_with?('PowerbillWidget/DayBanding.swift') }
raise 'PowerbillWidget/DayBanding.swift is not in the project' unless banding
clip.add_file_references([banding])

strings = group.new_reference('Localizable.xcstrings')
strings.last_known_file_type = 'text.json.xcstrings'
clip.add_resources([group.new_reference('Assets.xcassets'), strings])
group.new_reference('Clip-Info.plist')
group.new_reference("#{NAME}.entitlements")

# The service host is not in source: the app takes it from a --dart-define,
# which Flutter writes into Generated.xcconfig as DART_DEFINES, base64 per
# item. This reads it back and writes it into the clip's built Info.plist, so
# the clip and the app always talk to the same host. A release build without
# it fails rather than shipping a clip that can only show an error.
host = clip.new_shell_script_build_phase('Write service host')
host.input_paths = ['$(TARGET_BUILD_DIR)/$(INFOPLIST_PATH)']
host.output_paths = ['$(DERIVED_FILE_DIR)/powerbill-clip-host.stamp']
host.shell_script = <<~'SH'
  set -e
  url=""
  IFS=',' read -ra items <<< "${DART_DEFINES:-}"
  for item in "${items[@]}"; do
    decoded=$(printf '%s' "$item" | base64 --decode 2>/dev/null || true)
    case "$decoded" in
      POWERBILL_PRODUCTION_URL=*) url="${decoded#POWERBILL_PRODUCTION_URL=}" ;;
    esac
  done
  if [ -z "$url" ]; then
    case "$CONFIGURATION" in
      Release*) echo "error: POWERBILL_PRODUCTION_URL is not in DART_DEFINES; build through flutter with tool/defines.sh"; exit 1 ;;
    esac
    echo "warning: POWERBILL_PRODUCTION_URL is not in DART_DEFINES, so the App Clip has no service host"
    exit 0
  fi
  /usr/libexec/PlistBuddy -c "Set :PowerbillApiBaseUrl $url" "${TARGET_BUILD_DIR}/${INFOPLIST_PATH}"
  touch "${DERIVED_FILE_DIR}/powerbill-clip-host.stamp"
SH

embed = runner.new_copy_files_build_phase(EMBED)
embed.dst_subfolder_spec = '16'
embed.dst_path = '$(CONTENTS_FOLDER_PATH)/AppClips'
embed.add_file_reference(clip.product_reference, true)
     .settings = { 'ATTRIBUTES' => ['RemoveHeadersOnCopy'] }
runner.add_dependency(clip)

# Straight after Resources, as for the watch app: appended at the end it runs
# after the script phases that read the built bundle, which is a cycle.
runner.build_phases.delete(embed)
resources = runner.build_phases.index { |ph| ph.is_a?(Obj::PBXResourcesBuildPhase) }
runner.build_phases.insert(resources + 1, embed)

project.save
puts "targets now: #{project.targets.map(&:name).inspect}"
