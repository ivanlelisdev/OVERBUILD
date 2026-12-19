-- Solo Studio Server after 022. Leave the lower bay without structural posts.
local template = game.ReplicatedStorage.FloorPreview
for _, face in {template.Front, template.Rear} do
    for _, side in {"West", "East"} do
        face.SteelBay[side].Archivable = false
    end
end
