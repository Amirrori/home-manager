import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk } from "ags/gtk4"
import { execAsync } from "ags/process"
import { createPoll } from "ags/time"
import Bluetooth from "gi://AstalBluetooth"

export default function Bar(gdkmonitor: Gdk.Monitor) {
  const time = createPoll("", 1000, "date")
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
  const bluetooth = Bluetooth.get_default()
  const bluetoothStatus = bluetooth.get_is_powered()
  var bluetoothText
  if (bluetoothStatus) {
    let bluetoothText = "on"
  }
  else {
    let bluetoothText = "off"
  }
  return (
    <window
      visible
      name="bar"
      class="Bar"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={TOP | LEFT | RIGHT}
      application={app}
    >
      <centerbox cssName="centerbox">
        <box $type="center" />
        <menubutton $type="center" hexpand halign={Gtk.Align.CENTER}>
          <label label={time} />
          <popover>
            <Gtk.Calendar />
          </popover>
        </menubutton>
        <menubutton $type="end" hexpand halign={Gtk.Align.CENTER}>
          <label label={bluetoothText}></label>
        </menubutton>
      </centerbox>
    </window>
  )
}