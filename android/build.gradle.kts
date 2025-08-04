allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    afterEvaluate {
        if (project.plugins.hasPlugin("com.android.library")) {
            project.extensions.configure<com.android.build.gradle.LibraryExtension>("android") {
                if (namespace == null) {
                    namespace = "auto.generated.${project.name.replace("-", "_")}"
                }
            }
        }

        if (project.plugins.hasPlugin("dev.isar.isar_flutter_libs")) {
            project.extensions.configure<com.android.build.gradle.LibraryExtension>("android") {
                if (namespace == null) {
                    namespace = "auto.generated.${project.name.replace("-", "_")}"
                }
            }
        }

//        sed -i '' 's/package="dev.isar.isar_flutter_libs"//' ~/.pub-cache/hosted/pub.dev/isar_flutter_libs-3.1.0+1/android/src/main/AndroidManifest.xml


        if (project.name.contains("blue_thermal_printer")) {
            project.tasks.matching { it.name.contains("process") && it.name.contains("Manifest") }.configureEach {
                doFirst {
                    val manifestFile = file("src/main/AndroidManifest.xml")
                    if (manifestFile.exists()) {
                        val content = manifestFile.readText()
                        val cleaned = content.replace(Regex("""package\s*=\s*['"].*?['"]"""), "")
                        manifestFile.writeText(cleaned)
                        println("✅ Cleaned invalid package attribute from ${manifestFile.path}")
                    }
                }
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

