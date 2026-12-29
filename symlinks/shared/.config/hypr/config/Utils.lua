local function get_hostname()
	local f = io.open("/etc/hostname", "r")
	io.input(f)
	local hostname = io.read()
	io.close(f)
	return hostname
end

local function get_user()
	local handle = io.popen("whoami")
	local output = handle:read("*a")
	handle:close()
	return output:gsub("[\n\r]", "")
end

return {
	get_hostname = get_hostname,
	get_user = get_user
}
