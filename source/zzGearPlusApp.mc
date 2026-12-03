using Toybox.Application;
using Toybox.WatchUi;

class zzGearPlusApp extends Application.AppBase {

    hidden var mView = null;

    function initialize() {
        AppBase.initialize();
    }

    // 업데이트한 기기의 설정 화면에도 새 버전이 보이게 덮어쓴다
    const APP_VERSION = "1.0.3";

    function getInitialView() {
        if (Application.Properties.getValue("appVersion") != APP_VERSION) {
            Application.Properties.setValue("appVersion", APP_VERSION);
        }
        mView = new zzGearPlusView();
        return [ mView ];
    }

    // 기기가 주간 <-> 야간으로 바뀔 때 (API 4.1.2 이상)
    function onNightModeChanged() {
        if (mView != null) { mView.readNightMode(); }
        WatchUi.requestUpdate();
    }

    function onSettingsChanged() {
        Config.invalidate();
        if (mView != null) {
            mView.onSettingsChanged();
        }
        WatchUi.requestUpdate();
    }

    function onStop(state) {
        if (mView != null) {
            mView.persist();
        }
    }
}
