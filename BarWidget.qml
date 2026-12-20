import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// cc.weather — same detail popup as omarchy.weather, with one deliberate
// difference: the bar pill is always present. It shows the current
// temperature; if the location cannot be resolved or the network is down it
// turns the urgent colour (and shows a tooltip) instead of disappearing.
BarWidget {
  id: root
  moduleName: "cc.weather"

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  readonly property var panel: panelLoader.item
  readonly property bool hasWeather: panel !== null && panel.label !== ""
  readonly property bool unavailable: panel !== null && panel.fetchFailed === true
  // Same Nerd Font weather glyphs as omarchy.weather, used only as the
  // placeholder before the first reading arrives.
  readonly property string barIcon: hasWeather
    ? panel.label
    : (unavailable ? "\uf071" : "")

  // The temperature shown on the bar pill: current degrees plus the unit
  // (e.g. "21°C"). Until a reading exists it falls back to the weather glyph
  // so the slot is never empty.
  readonly property string tempText: hasWeather && panel.reportTempNum !== ""
    ? panel.reportTempNum + panel.tempUnit
    : barIcon

  // What the bar pill shows: the simple condition glyph (☼/☁/☂) directly
  // beside the temperature, e.g. "☼21°C". Before a reading exists it falls
  // back to the weather glyph so the slot is never empty.
  readonly property string pillText: hasWeather && panel.reportTempNum !== ""
    ? panel.reportSimpleIcon + panel.reportTempNum + panel.tempUnit
    : tempText

  function injectPanel() {
    var target = panelLoader.item
    if (!target) return
    if ("bar" in target) target.bar = root.bar
    if ("settings" in target) target.settings = root.settings
    if ("anchorItem" in target) target.anchorItem = button
    if ("hostWidget" in target) target.hostWidget = root
  }

  function refresh() {
    if (panelLoader.item && panelLoader.item.refresh) panelLoader.item.refresh()
  }

  function togglePanel() {
    if (panelLoader.item && panelLoader.item.toggle) panelLoader.item.toggle()
  }

  // Shape contract for shell.summon/hide/toggle routing (Bar.findPanelWidget
  // requires open/close/opened on the bar-widget root). Open maps to the
  // panel's hotkey path so summoning suppresses the center hover reveal,
  // matching what the old per-plugin IpcHandler did.
  readonly property bool opened: panelLoader.item ? panelLoader.item.opened === true : false

  function open() {
    if (panelLoader.item && panelLoader.item.openFromHotkey) panelLoader.item.openFromHotkey()
  }

  function close() {
    if (panelLoader.item && panelLoader.item.close) panelLoader.item.close()
  }

  // Forwarded so this widget can stand in for the panel as the bar's popout
  // identity: Bar.requestPopout prefers closeForPopoutSwitch over close, and
  // KeyboardPanel reads popoutSwitchClosing back off its owner.
  readonly property bool popoutSwitchClosing: panelLoader.item ? panelLoader.item.popoutSwitchClosing === true : false

  function closeForPopoutSwitch() {
    if (panelLoader.item) panelLoader.item.closeForPopoutSwitch()
  }

  // Never hide: an unresolved location or a dropped connection is shown as a
  // warning glyph rather than an empty slot.
  visible: true
  // Sizing follows the WidgetButton, which fills the bar slot and centers the
  // text optically, so height, font and vertical alignment all match the clock.
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  onBarChanged: injectPanel()
  onSettingsChanged: injectPanel()

  Loader {
    id: panelLoader
    active: true
    source: Qt.resolvedUrl("Panel.qml")
    visible: false
    onLoaded: {
      root.injectPanel()
      Qt.callLater(root.injectPanel)
    }
  }

  // Pill: the current temperature (e.g. "21°C") in the same widget the date/time
  // clock uses, so height, font and vertical centering all match it exactly.
  // The bar fills the slot; WidgetButton centers the text optically inside it.
  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.pillText
    // Default fontSize is Style.font.body — the clock's size.
    // Show the reading in the bar's urgent colour when a cycle failed.
    active: root.unavailable
    tooltipText: root.hasWeather
      ? ""
      : (root.unavailable
        ? strings.t("weather.unavailable", "Weather unavailable")
        : strings.t("weather.fetching", "Fetching forecast…"))

    onPressed: function(b) {
      if (b === Qt.RightButton) { if (root.bar) root.bar.run("omarchy-notification-send \"$(omarchy-weather-status)\"") }
      else if (b === Qt.MiddleButton) root.refresh()
      else root.togglePanel()
    }
  }
}
