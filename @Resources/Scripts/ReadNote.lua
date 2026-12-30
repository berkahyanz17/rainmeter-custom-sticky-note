function Initialize()
end

function Update()
    local path = SKIN:GetVariable('NoteFile')
    local file = io.open(path, "r")
    local content = "Double-click to write your note..."

    if file then
        local text = file:read("*a")
        file:close()
        if text ~= nil and text ~= "" then
            content = text
        end
    end

    return content
end
