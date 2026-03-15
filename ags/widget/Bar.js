function MyButton() {
    return (

                <button onClicked={(self) => console.log(self ,"button clicked")}>
                    <label label="Click me!" />
                </button>
    )
}

export default function Bar(monitor = 0) {
	return (
		<window visible class="Bar" monitor={monitor}>
		    <box>
                <MyButton />
		    </box>
		</window>
	)
}
