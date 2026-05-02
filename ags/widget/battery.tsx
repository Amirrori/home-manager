import { createState, createBinding, createComputed } from "ags"
import Battery from "gi://AstalBattery"
import { Astal, Gtk, Gdk} from "ags/gtk4"



// TODO: attempt adding an on hover functionality for time to empty and time to full depending on the state
// UPDATE: instead of hover I'll just make a box and put information in it(inspired by kde)
export default function BatteryFetch() {
    const battery = Battery.get_default()
    const [status, percentage, timeToEmpty, timeToFull] = [createBinding(battery, "state"),createBinding(battery, "percentage"), createBinding(battery, "time_to_empty"), 
    createBinding(battery, "time_to_full")];
    // TODO check battery percentage and adjust the charge level based on that 
    const icons = ["?", "", "", "FUCK", "Full" , " "]
    const [perc, icon, tte] = [createComputed(() => `${Math.round(percentage() * 100)}%`), createComputed(() => `${icons[status()]}`), createComputed(() => `Time to empty:${(timeToEmpty() / 60) / 60} hours`)];
    const BATlabel = createComputed(() => icon() + "   " + perc());

    return (

        <box halign={Gtk.Align.End} $type="end">
        <button label={BATlabel}/>
        </box>
    );
}


