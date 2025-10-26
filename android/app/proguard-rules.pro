# Flutter Secure Storage
-keep class com.it_nomads.fluttersecurestorage.** { *; }
-keep class com.google.crypto.tink.** { *; }
-dontwarn com.google.crypto.tink.**

# Keep encryption classes
-keepclassmembers class * extends com.google.crypto.tink.shaded.protobuf.GeneratedMessageLite {
  <fields>;
}

# SQLite
-keep class net.sqlcipher.** { *; }
-keep class net.sqlcipher.database.** { *; }

# Sqflite
-keep class com.tekartik.sqflite.** { *; }

# Local Auth
-keep class io.flutter.plugins.** { *; }

# --- RULES TO FIX ClassNotFoundException ---
# Keep Flutter's core embedding classes
-keep class io.flutter.embedding.android.** { *; }

# Keep your app's main package and MainActivity
# This line directly fixes the "com.shriyakjain.debtledger.MainActivity" crash
-keep class com.shriyakjain.debtledger.** { *; }
# --- END RULES ---

# --- NEW RULE TO FIX R8 "Missing classes" ERROR ---
# Tells R8 to ignore warnings about missing Google Play Core classes
-dontwarn com.google.android.play.core.**
# --- END NEW RULE ---