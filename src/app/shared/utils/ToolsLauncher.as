package app.shared.utils
{
	import flash.display.LoaderInfo;
	import flash.events.Event;

	/**
	 * Features provided by the tools launcher (A801ToolsLauncher) when it loads this swf, read from the loader context
	 * parameters it passes in. When run on its own (ex: in a browser) none of them are available.
	 * Replaces the deprecated `ext.ParentApp`.
	 */
	public class ToolsLauncher
	{
		// Storage
		private static var _loaderInfo : LoaderInfo;
		private static var _reopenSelectionLauncherEventName : String;
		private static var _sessionId : String;

		// Properties
		public static function get canReopenSelectionLauncher() : Boolean { return !!_reopenSelectionLauncherEventName; }
		/** Unique per launcher session; null if not loaded by the launcher. Lets data saved to the global shared object only last for the current session */
		public static function get sessionId() : String { return _sessionId; }

		/////////////////////////////
		// Public
		/////////////////////////////
		public static function init(pLoaderInfo:LoaderInfo) : void {
			_loaderInfo = pLoaderInfo;
			_reopenSelectionLauncherEventName = pLoaderInfo.parameters.reopenSelectionLauncherSharedEventName || null;
			_sessionId = pLoaderInfo.parameters.launcherSessionId || null;
		}

		/** Closes this tool and goes back to the launcher's tool selection screen; does nothing if `canReopenSelectionLauncher` is false */
		public static function reopenSelectionLauncher() : void {
			if(!canReopenSelectionLauncher) return;
			_loaderInfo.sharedEvents.dispatchEvent(new Event(_reopenSelectionLauncherEventName));
		}
	}
}
