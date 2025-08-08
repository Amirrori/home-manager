// @ts-nocheck

// imports
import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk} from "ags/gtk4"
import { createPoll } from "ags/time"
import Battery from "gi://AstalBattery"
import { createState, createBinding } from "ags"

export default function Bar(gdkmonitor: Gdk.Monitor) {
  // Time and date logic
  const date = createPoll("", 60000, "date '+%d-%m-%Y'")
  const time = createPoll("", 1000, "date '+%H:%M:%S'") 
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
  // Battery percentage logic
  const battery = Battery.get_default()
  let batteryPercentage = battery.percentage * 100
  const [value, setValue] = createState(batteryPercentage.toFixed(2))
  battery.connect("notify::percentage", () => {
      let batteryPercentage = battery.percentage * 100
      setValue(batteryPercentage.toFixed(2))
      print("battery percentage: ", value)
    })
    const label = value((num) => num.toString() + "%")
  return (
    // TODO: try to limit this to a single monitor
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
        {/* time and date */}
        <menubutton>
          <label label={time} />
        </menubutton>
        <menubutton>
          <label label={date} />
          <popover>
            <Gtk.Calendar />
          </popover>
        </menubutton>
        {/* battery */}
        <menubutton>
          <label label={label} />
        </menubutton>
        {/* TODO: add a popmenu to be able to manage power profiles(power saving, performance, etc)*/}
        </box>
      </centerbox>
    </window>
  )
}