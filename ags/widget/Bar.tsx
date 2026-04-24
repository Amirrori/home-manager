// imports
import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk} from "ags/gtk4"
import Time from "./time.tsx"




// TODO perhaps put each function and clean tem up a bit DONE


// function Time() {
//     // create our external function calls, one every 60000ms
//     // and one every 1000ms
//       const date = createPoll("", 60000, "date '+%d-%m-%Y'")
//       const time = createPoll("", 1000, "date '+%H:%M:%S'")
//       return (
//         // box object
//         <box halign={Gtk.Align.Center} $type="center">
//         <menubutton>
//           <label label={time} />
//         </menubutton>
//         <menubutton>
//           <label label={date} />
//           <popover>
//             <Gtk.Calendar />
//           </popover>
//         </menubutton>
//         </box>
//       )
// }
//
// function HyprWorkspaces() {
// // add an event listener to check if a monitor is added or not
// // add function to the buttons created, maybe change them into actual buttons instead of menubuttons idk
//     const hyprland = Hyprland.get_default()
//     
//     // const monitorsList = [];
//     // const monitors = app.get_monitors(); 
//     // console.log(monitors); 
//     //
//     // const monitor = hyprland.get_monitor(0)
//     // print(monitor.get_id())
//     
//     const workspaces = hyprland.get_workspaces();
//     const workspacesIDs = []
//     workspaces.forEach((workspace) => {
//         workspacesIDs.push(String(workspace.name));
//         
//     });
//
//
//     const sorted = Array.from(workspaces).sort((a, b) => a.id - b.id);
//     //workspacesIDs.sort((a, b) => a - b);
//     // print("sorted workspaces", workspaces)
//     // WHAT
//     // TODO FIGURE OUT HOW THIS IS SORTED
//         return (
//         <box halign={Gtk.Align.Start} $type="start">
//             {sorted.map((ws) => {
//
//                 // checks active status of focused button, perhaps change colour?
//                 // const isActive = ws.id === hyprland.focused_workspace?.id;
//                 const focused = createBinding(hyprland, "focused-workspace");
//                 
//                 return (
//                     <button onClicked={() => ws.focus()} class={focused.as(active => ws.id === active.id ? "active" : "")}>
//                         <label label={String(ws.id)} />
//                     </button>
//                 );
//         })}
//         </box>
//         )
// }
//
//
//
// // TODO: attempt adding an on hover functionality for time to empty and time to full depending on the state
// // UPDATE: instead of hover I'll just make a box and put information in it(inspired by kde)
// function BatteryFetch() {
//     const battery = Battery.get_default()
//     const [status, percentage, timeToEmpty, timeToFull] = [createBinding(battery, "state"),createBinding(battery, "percentage"), createBinding(battery, "time_to_empty"), createBinding(battery, "time_to_full")];
//     const icons = ["?", "⚡", "🔋", "❌","✅", "🪫🔌" ]
//     const [perc, icon, tte] = [createComputed(() => `${Math.round(percentage() * 100)}%`), createComputed(() => `${icons[status()]}`), createComputed(() => `Time to empty:${(timeToEmpty() / 60) / 60} hours`)];
//     const BATlabel = createComputed(() => icon() + perc());
//
//     return (
//
//         <box halign={Gtk.Align.End} $type="end">
//         <button label={BATlabel}/>
//         </box>
//     );
// }



export default function Bar(gdkmonitor: Gdk.Monitor) {
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor
  return (
    <window
      visible
      name="bar"
      class="Bar"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={TOP | LEFT | RIGHT}
      application={app}>
      <centerbox cssName="centerbox">
        <Time/>
        <HyprWorkspaces />
        <BatteryFetch />
      </centerbox>
    </window>
  )
}
