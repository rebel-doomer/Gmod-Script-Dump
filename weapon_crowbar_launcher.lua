-- ==========================================
-- 1. BASIC WEAPON INFO (Shared by Server & Client)
-- ==========================================
SWEP.PrintName = "Prop Launcher"          -- Name shown in the Q-menu
SWEP.Author = "YourName"
SWEP.Instructions = "Left click to shoot a crowbar. Right click to play a sound."
SWEP.Category = "My Custom Weapons"       -- Sub-category in the Q-menu

SWEP.Spawnable = true                     -- Allows players to spawn it from the Q-menu
SWEP.AdminOnly = false                    -- Set to true if only admins should spawn it

-- Models (first-person hands view & third-person world view)
SWEP.ViewModel = "models/weapons/c_pistol.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.UseHands = true                      -- Uses your player model's hands on the viewmodel

-- ==========================================
-- 2. AMMO & FIRING SETTINGS
-- ==========================================
SWEP.Primary.ClipSize = -1                -- -1 means infinite clip (no reloading)
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = false            -- false = semi-auto (click per shot), true = hold to fire
SWEP.Primary.Ammo = "none"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

-- ==========================================
-- 3. INITIALIZATION (Runs once when equipped)
-- ==========================================
function SWEP:Initialize()
    -- Sets how your character holds the gun in third-person ("pistol", "ar2", "shotgun", "melee")
    self:SetHoldType("pistol")
end

-- ==========================================
-- 4. LEFT CLICK ACTION (PrimaryAttack)
-- ==========================================
function SWEP:PrimaryAttack()
    -- Wait 0.5 seconds before allowing the next shot
    self:SetNextPrimaryFire(CurTime() + 0.5)

    -- Play a sound and the gun's firing animation
    self:EmitSound("Weapon_Pistol.Single")
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)

    -- Everything below spawns physical objects, so it MUST only run on the Server
    if CLIENT then return end

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    -- Create a physical prop in the world
    local prop = ents.Create("prop_physics")
    if not IsValid(prop) then return end

    prop:SetModel("models/weapons/w_crowbar.mdl")
    -- Spawn it slightly in front of the player's eyes so it doesn't hit them
    prop:SetPos(owner:EyePos() + (owner:GetAimVector() * 40))
    prop:SetAngles(owner:EyeAngles())
    prop:Spawn()

    -- Grab the prop's physics object and launch it forward
    local phys = prop:GetPhysicsObject()
    if IsValid(phys) then
        phys:ApplyForceCenter(owner:GetAimVector() * 15000)
    end
end

-- ==========================================
-- 5. RIGHT CLICK ACTION (SecondaryAttack)
-- ==========================================
function SWEP:SecondaryAttack()
    self:SetNextSecondaryFire(CurTime() + 1.0)
    self:EmitSound("vo/npc/male01/hi01.wav")
end
