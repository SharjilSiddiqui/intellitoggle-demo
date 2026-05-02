Future<void> main(List<String> args) async {
  const flagKey = "newdashboard";

  bool isNewFeatureEnabled = getFeatureFlag(flagKey, args);

  print("🚀 IntelliToggle Demo");
  print("Checking flag: $flagKey");
  print("Flag value: $isNewFeatureEnabled");

  if (isNewFeatureEnabled) {
    showNewDashboard();
  } else {
    showOldDashboard();
  }
}

// Simulated remote flag
bool getFeatureFlag(String key, List<String> args) {
  print("🌐 Fetching feature flag from IntelliToggle...");


  if (args.isEmpty) {
  print("ℹ️ Tip: run with --enable or --disable");
}
  // Simulate CLI toggle
  if (args.contains("--enable")) {
  print("🔁 Simulating: ENABLED via CLI");
  return true;
}
if (args.contains("--disable")) {
  print("🔁 Simulating: DISABLED via CLI");
  return false;
}

  return false; // default
}

void showNewDashboard() {
  print("🆕 Showing NEW dashboard UI");
}

void showOldDashboard() {
  print("📊 Showing OLD dashboard UI");
}