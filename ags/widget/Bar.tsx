// @ts-nocheck


function MyButton() {
	return (
		<button onClicked={(self) => console.log(self, "clicked")}>
			<label label="Click me!" />
		</button>
	)
}
export default function Bar(monitor = 0) {
	  const labels = ["label1", "label2", "label3"]
	return (
		<window visible class="Bar" monitor={monitor}>
			<box>
				
			      {labels.map((label) => (
        <label label={label} />
      ))}	
			</box>
		</window>
	)
}


