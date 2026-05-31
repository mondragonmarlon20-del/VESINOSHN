allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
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
        val androidExtension = extensions.findByName("android") ?: return@withId
        val getCompileSdk = androidExtension.javaClass.methods.firstOrNull {
            it.name == "getCompileSdk" && it.parameterCount == 0
        }
        val setCompileSdk = androidExtension.javaClass.methods.firstOrNull {
            it.name == "setCompileSdk" && it.parameterCount == 1
        }
        val getCompileSdkVersion = androidExtension.javaClass.methods.firstOrNull {
            it.name == "getCompileSdkVersion" && it.parameterCount == 0
        }
        val setCompileSdkVersion = androidExtension.javaClass.methods.firstOrNull {
            it.name == "setCompileSdkVersion" && it.parameterCount == 1
        }
        val getNamespace = androidExtension.javaClass.methods.firstOrNull {
            it.name == "getNamespace" && it.parameterCount == 0
        }
        val setNamespace = androidExtension.javaClass.methods.firstOrNull {
            it.name == "setNamespace" && it.parameterCount == 1
        }

        val compileSdk = when (val rawValue = getCompileSdk?.invoke(androidExtension)) {
            is Int -> rawValue
            is String -> rawValue.substringAfter("android-").toIntOrNull() ?: 0
            else -> {
                val versionRaw = getCompileSdkVersion?.invoke(androidExtension)
                when (versionRaw) {
                    is Int -> versionRaw
                    is String -> versionRaw.substringAfter("android-").toIntOrNull() ?: 0
                    else -> 0
                }
            }
        }
        if (compileSdk < 34) {
            when {
                setCompileSdk != null -> setCompileSdk.invoke(androidExtension, 34)
                setCompileSdkVersion != null -> setCompileSdkVersion.invoke(androidExtension, 34)
            }
        }

        val currentNamespace = getNamespace?.invoke(androidExtension) as? String
        if (!currentNamespace.isNullOrBlank()) {
            return@withId
        }

        val fallbackNamespace = when (project.name) {
            "isar_flutter_libs" -> "dev.isar.isar_flutter_libs"
            else -> project.group.toString()
                .takeIf { it.isNotBlank() && it != "unspecified" }
                ?: "local.${project.name.replace('-', '_')}"
        }
        setNamespace?.invoke(androidExtension, fallbackNamespace)
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
