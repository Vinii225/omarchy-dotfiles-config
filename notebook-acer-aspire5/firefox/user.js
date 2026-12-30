// Delete this file and reset the prefs in about:config to undo.
user_pref("browser.tabs.unloadOnLowMemory", true);         // unload idle tabs when RAM is short
user_pref("browser.sessionstore.interval", 60000);         // write the session less often
user_pref("browser.sessionstore.restore_on_demand", true); // load restored tabs only when opened
user_pref("browser.ml.enable", false);                     // no local AI models
