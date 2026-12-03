# R8 rules for the watch app's release build.
#
# Compose, Wear, Play services and coroutines ship their own consumer rules;
# these only harden the result. See app/proguard-rules.pro for the reasoning.

# Every renamed class goes into one unnamed package, so the dex reveals
# nothing of the original package structure.
-repackageclasses ''
-allowaccessmodification

# Readable crash stack traces once the mapping file restores the names.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
