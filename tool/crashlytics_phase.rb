require 'xcodeproj'

# Uploads Runner's dSYM to Crashlytics after each build that makes one.
#
# Firebase reaches this app through Swift Package Manager, not CocoaPods: the
# plugins moved there in 0292074 and Podfile.lock carries only Flutter. So the
# uploader is the `run` script inside the firebase-ios-sdk checkout, and there
# is no ${PODS_ROOT}/FirebaseCrashlytics to call. Where that checkout lives
# depends on who builds:
#
#   flutter build ios / ipa   packages/app/build/ios/SourcePackages, because
#                             Flutter passes -clonedSourcePackagesDirPath
#   Xcode                     DerivedData/<project>/SourcePackages, which is
#                             ${BUILD_DIR%/Build/*}/SourcePackages
#
# The phase tries both and warns, rather than failing the build, if neither is
# there. Debug builds make no dSYM, so they skip the upload.
#
# The inputs are the ones Firebase documents, and the stamp output is what
# lets Xcode skip the phase when none of them changed, instead of running it
# on every build.
#
#   ruby tool/crashlytics_phase.rb
PROJ = File.expand_path('../packages/app/ios/Runner.xcodeproj', __dir__)
PHASE = 'Upload Crashlytics dSYM'
RUN = 'SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/run'

SCRIPT = <<~SH.freeze
  touch "${SCRIPT_OUTPUT_FILE_0}"
  if [ "${DEBUG_INFORMATION_FORMAT}" != "dwarf-with-dsym" ]; then
    exit 0
  fi
  for run in \\
    "${PROJECT_DIR}/../build/ios/#{RUN}" \\
    "${BUILD_DIR%/Build/*}/#{RUN}"; do
    if [ -x "$run" ]; then
      exec "$run"
    fi
  done
  echo "warning: Crashlytics run script not found, so this build's dSYM was not uploaded"
SH

project = Xcodeproj::Project.open(PROJ)
runner = project.targets.find { |t| t.name == 'Runner' }

runner.shell_script_build_phases.select { |phase| phase.name == PHASE }.each do |phase|
  runner.build_phases.delete(phase)
  phase.remove_from_project
end

# Last, which is where Firebase asks for it: the dSYM and the bundle are both
# complete by then.
phase = runner.new_shell_script_build_phase(PHASE)
phase.shell_path = '/bin/sh'
phase.shell_script = SCRIPT
phase.input_paths = [
  '${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}',
  '${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}/Contents/Resources/DWARF/${PRODUCT_NAME}',
  '${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}/Contents/Info.plist',
  '$(TARGET_BUILD_DIR)/$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/GoogleService-Info.plist',
  '$(TARGET_BUILD_DIR)/$(EXECUTABLE_PATH)',
]
phase.output_paths = ['$(DERIVED_FILE_DIR)/crashlytics-dsym-upload.stamp']

# Said outright rather than inherited from the project, so a later change to
# the project defaults cannot quietly stop release builds producing a dSYM.
runner.build_configurations.each do |config|
  next if config.name.start_with?('Debug')

  config.build_settings['DEBUG_INFORMATION_FORMAT'] = 'dwarf-with-dsym'
end

project.save
puts "Runner phases: #{runner.build_phases.map(&:display_name).inspect}"
