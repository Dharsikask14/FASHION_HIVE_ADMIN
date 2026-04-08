# Flutter specific rules
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep the application class
-keep class com.fashionhive.admin.** { *; }

# Google Fonts
-keep class com.google.android.gms.** { *; }

# Kotlin
-keep class kotlin.** { *; }
-keep class kotlinx.** { *; }

# General Android
-dontwarn android.**
-dontwarn com.google.**
