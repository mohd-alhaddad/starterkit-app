import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.app.dev"
            resValue(type = "string", name = "app_name", value = "[DEV] Olfa")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.app.staging"
            resValue(type = "string", name = "app_name", value = "[STAGING] Olfa")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.app"
            resValue(type = "string", name = "app_name", value = "Olfa")
        }
    }
}