local HttpService = game:GetService("HttpService")
local ServerStorage = game:GetService("ServerStorage")

local FOLDER_NAME = "export"
local MAX_CHUNK_SIZE = 120000

local function split(str)
	local t = {}
	for i = 1, #str, MAX_CHUNK_SIZE do
		t[#t+1] = str:sub(i, i + MAX_CHUNK_SIZE - 1)
	end
	return t
end

local function export()
	task.wait(3)

	local data = { bricks = {} }

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			data.bricks[#data.bricks+1] = {
				pos = {obj.Position.X, obj.Position.Y, obj.Position.Z},
				size = {obj.Size.X, obj.Size.Y, obj.Size.Z},
				color = {obj.Color.R, obj.Color.G, obj.Color.B},
				anchored = obj.Anchored
			}
		end
	end

	local json = HttpService:JSONEncode(data)

	local old = ServerStorage:FindFirstChild(FOLDER_NAME)
	if old then old:Destroy() end

	local folder = Instance.new("Folder")
	folder.Name = FOLDER_NAME
	folder.Parent = ServerStorage

	local chunks = split(json)

	for i, chunk in ipairs(chunks) do
		local v = Instance.new("StringValue")
		v.Name = tostring(i)
		v.Value = chunk
		v.Parent = folder
	end

end

export()
