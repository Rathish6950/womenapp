allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val relocatedBuildDirectory = rootProject.layout.buildDirectory
    .dir("../../build")
    .get()
rootProject.layout.buildDirectory.value(relocatedBuildDirectory)

subprojects {
    val subprojectBuildDirectory = relocatedBuildDirectory.dir(name)
    layout.buildDirectory.value(subprojectBuildDirectory)
}

subprojects {
    evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
