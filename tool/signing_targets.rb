require 'xcodeproj'

# Request signing for the Swift targets that call the API, in the Xcode
# project. Safe to run again.
#
# The home screen widget and the App Clip fetch prices themselves, so they
# sign those requests the way the Dart client does (PowerbillShared/
# RequestSigner.swift). This adds that file to both, a phase that writes the
# build's signing key into each Info.plist (tool/xcode/write_signing_key.sh),
# and to the clip, which is a separate app, a phase that embeds its own copy
# of the CipherBird engine (tool/xcode/embed_cipherbird.sh). The widget runs
# inside the app and uses the engine the app already embeds.
#
# Both targets run their scripts unsandboxed, because the key phase edits the
# built Info.plist in place, which a sandboxed script cannot do without
# declaring the file as both its input and its output.
#
#   ruby tool/signing_targets.rb
ROOT = File.expand_path('..', __dir__)
PROJ = File.join(ROOT, 'packages/app/ios/Runner.xcodeproj')
SHARED = 'PowerbillShared'
SIGNER = 'RequestSigner.swift'
KEY_PHASE = 'Write signing key'
ENGINE_PHASE = 'Embed CipherBird'

project = Xcodeproj::Project.open(PROJ)
widget = project.targets.find { |t| t.name == 'PowerbillWidget' }
clip = project.targets.find { |t| t.name == 'PowerbillClip' }
abort 'PowerbillWidget or PowerbillClip is missing' unless widget && clip

group = project.main_group.children.find { |g| g.display_name == SHARED } ||
        project.main_group.new_group(SHARED, SHARED)
file = group.files.find { |f| f.path == SIGNER } || group.new_reference(SIGNER)

def script_phase(target, name, script)
  target.shell_script_build_phases.select { |p| p.name == name }.each do |old|
    target.build_phases.delete(old)
    old.remove_from_project
  end
  phase = target.new_shell_script_build_phase(name)
  phase.shell_script = "\"${SRCROOT}/../../../#{script}\"\n"
  phase.always_out_of_date = '1'
  phase
end

[widget, clip].each do |target|
  target.source_build_phase.add_file_reference(file, true)
  target.build_configurations.each do |config|
    config.build_settings['ENABLE_USER_SCRIPT_SANDBOXING'] = 'NO'
  end
end

script_phase(clip, ENGINE_PHASE, 'tool/xcode/embed_cipherbird.sh')
[widget, clip].each { |target| script_phase(target, KEY_PHASE, 'tool/xcode/write_signing_key.sh') }

project.save
puts "signing wired into #{widget.name} and #{clip.name}"
