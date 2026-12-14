if SERVER then
    AddCSLuaFile()
end

SWEP.Base = "weapon_base"

SWEP.PrintName = "Editable Pistol"
SWEP.Author = "You"
SWEP.Instructions = "Primary fire to shoot; reload to refill."
SWEP.Category = "My Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.ViewModel = "models/weapons/c_pistol.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"
SWEP.UseHands = true
SWEP.HoldType = "pistol"

SWEP.Primary.ClipSize = 12
SWEP.Primary.DefaultClip = 36
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "Pistol"
SWEP.Primary.Delay = 0.25

-- Easy-to-edit gameplay settings
SWEP.Damage = 10
SWEP.BulletCount = 1
SWEP.Spread = 0.02

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
end

function SWEP:PrimaryAttack()
    if not self:CanPrimaryAttack() then return end

    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    self:EmitSound("Weapon_Pistol.Single")
    self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)

    local owner = self:GetOwner()
    if not IsValid(owner) then return end

    owner:SetAnimation(PLAYER_ATTACK1)

    owner:FireBullets({
        Num = self.BulletCount,
        Src = owner:GetShootPos(),
        Dir = owner:GetAimVector(),
        Spread = Vector(self.Spread, self.Spread, 0),
        Tracer = 1,
        Force = 1,
        Damage = self.Damage,
        Attacker = owner
    })

    self:TakePrimaryAmmo(1)
end

function SWEP:Reload()
    self:DefaultReload(ACT_VM_RELOAD)
end
