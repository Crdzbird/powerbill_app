allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Gradle 9 removed the mutable `buildDir` property; `layout.buildDirectory`
// is the replacement.
rootProject.layout.buildDirectory.set(file("../build"))
subprojects {
    project.layout.buildDirectory.set(
        rootProject.layout.buildDirectory.dir(project.name)
    )
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
