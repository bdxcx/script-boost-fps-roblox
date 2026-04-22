-- EXTREME FPS BOOST (ลบแทบทุกอย่าง)
-- สำหรับเครื่องกาก / เน้นไม่แลคสุด

local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

-- แสงต่ำสุด
pcall(function()
    Lighting.Technology = Enum.Technology.Compatibility
end)

Lighting.GlobalShadows = false
Lighting.Brightness = 0
Lighting.FogEnd = 999999999
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0
Lighting.OutdoorAmbient = Color3.new(0,0,0)

-- น้ำหาย
if Terrain then
    Terrain.WaterWaveSize = 0
    Terrain.WaterWaveSpeed = 0
    Terrain.WaterReflectance = 0
    Terrain.WaterTransparency = 1
end

-- ลบทุกอย่างที่กินเครื่อง
for _,v in pairs(game:GetDescendants()) do
    
    if v:IsA("Texture") or v:IsA("Decal") then
        v:Destroy()
    end
    
    if v:IsA("ParticleEmitter")
    or v:IsA("Trail")
    or v:IsA("Smoke")
    or v:IsA("Fire")
    or v:IsA("Sparkles")
    or v:IsA("Explosion")
    or v:IsA("Beam") then
        v:Destroy()
    end
    
    if v:IsA("MeshPart") then
        v.Material = Enum.Material.SmoothPlastic
        v.TextureID = ""
    end
    
    if v:IsA("SpecialMesh") then
        v.TextureId = ""
    end
    
    if v:IsA("BasePart") then
        v.Material = Enum.Material.Plastic
        v.Reflectance = 0
        v.CastShadow = false
    end
    
    if v:IsA("PointLight")
    or v:IsA("SpotLight")
    or v:IsA("SurfaceLight") then
        v.Enabled = false
    end
    
    if v:IsA("BlurEffect")
    or v:IsA("SunRaysEffect")
    or v:IsA("ColorCorrectionEffect")
    or v:IsA("BloomEffect")
    or v:IsA("DepthOfFieldEffect") then
        v.Enabled = false
    end
end

-- กราฟิกต่ำสุด
pcall(function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)

print("ULTRA FPS MODE ON")
