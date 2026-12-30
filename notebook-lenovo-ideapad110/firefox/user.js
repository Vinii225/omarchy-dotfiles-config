// Low-RAM tuning (3.7 GB laptop). Delete this file and reset the prefs in about:config to undo.
user_pref("dom.ipc.processPrelaunch.enabled", false);      // no spare idle processes
user_pref("dom.ipc.processCount", 2);                      // fewer shared content processes
user_pref("browser.tabs.unloadOnLowMemory", true);         // unload idle tabs when RAM is short
user_pref("browser.sessionhistory.max_total_viewers", 2);  // fewer pages kept for "back"
user_pref("browser.cache.memory.capacity", 65536);         // 64 MB memory cache
user_pref("browser.sessionstore.interval", 60000);         // write the session less often
user_pref("browser.sessionstore.restore_on_demand", true); // load restored tabs only when opened
user_pref("browser.ml.enable", false);                     // no local AI models
