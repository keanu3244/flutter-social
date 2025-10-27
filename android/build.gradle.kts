import com.android.build.gradle.LibraryExtension
import java.util.regex.Pattern
import kotlin.text.Charsets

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
    project.evaluationDependsOn(":app")
}

subprojects {
    plugins.withId("com.android.library") {
        extensions.configure<LibraryExtension>("android") {
            if (namespace.isNullOrBlank()) {
                val currentProject = this@subprojects
                val manifestFile = currentProject.file("src/main/AndroidManifest.xml")
                val manifestPackage = if (manifestFile.exists()) {
                    val matcher = Pattern.compile("package=\"([^\"]+)\"").matcher(manifestFile.readText(Charsets.UTF_8))
                    if (matcher.find()) matcher.group(1) else null
                } else {
                    null
                }
                val fallback = manifestPackage?.takeIf { it.isNotBlank() }
                    ?: "com.generated.${
                        currentProject.name
                            .replace("[^A-Za-z0-9_]".toRegex(), "_")
                            .lowercase()
                    }"
                namespace = fallback
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
