import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.mobile.dev"
            resValue(type = "string", name = "app_name", value = "[DEV] StarterKit")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.mobile.staging"
            resValue(type = "string", name = "app_name", value = "[STAGING] StarterKit")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.starterkit.mobile"
            resValue(type = "string", name = "app_name", value = "StarterKit")
        }
    }
}
