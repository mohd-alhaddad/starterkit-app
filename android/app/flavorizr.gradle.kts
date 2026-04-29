import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.app.dev"
            resValue(type = "string", name = "app_name", value = "[DEV] Starterkit")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.app.staging"
            resValue(type = "string", name = "app_name", value = "[STAGING] Starterkit")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.app"
            resValue(type = "string", name = "app_name", value = "Starterkit")
        }
    }
}