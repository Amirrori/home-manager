let
  colors = import ../theme;
in
"
window {
  background: #${colors.mantle};
	border-radius: 10px;
	border-style: none;
	border-width: 5px;
	border-color: #${colors.primary};
}

#box {
  /* Define attributes of the box surrounding icons here */
  padding: 10px
}

#active {
	/* This is to underline the button representing the currently active window */
	border-bottom: solid 4px;
	border-color: #${colors.primary};
}

button, image {
	background: none;
	border-style: none;
	box-shadow: none;
	color: #${colors.primary};
}

button {
	padding: 4px;
	margin-left: 4px;
	margin-right: 4px;
	color: #${colors.primary};
  font-size: 12px
}

button:hover {
	background-color: #${colors.grey};
	border-radius: 10px;
}

button:focus {
	box-shadow: none
}
"
