local function get_hostname()
	f = io.open("/etc/hostname", "r")
	io.input(f)
	hostname = io.read()
	io.close(f)
	return hostname
end

return {
	get_hostname = get_hostname
}
