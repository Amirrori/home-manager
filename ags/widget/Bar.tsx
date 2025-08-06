// @ts-nocheck
import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk } from "ags/gtk4"
import { createPoll } from "ags/time"

export default function Bar(gdkmonitor: Gdk.Monitor) {
  const date = createPoll("", 60000, "date '+%d-%m-%Y'")
  const time = createPoll("", 1000, "date '+%H:%M:%S'") 
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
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
        <box halign={Gtk.Align.END} $type="end">
        <menubutton>
          <label label={time} />
        </menubutton>
        <menubutton>
          <label label={date} />
          <popover>
            <Gtk.Calendar />
          </popover>
        </menubutton>
        </box>
      </centerbox>
    </window>
  )
}