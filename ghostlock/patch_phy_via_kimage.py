import re, sys
p = "/home/builder/ksunext/kernel/hook/arm64/patch_memory.c"
s = open(p).read()
if "KSU_PHY_VIA_KIMAGE" in s:
    print("already"); sys.exit(0)

old = """    pm_probe("P62 nosync enter", p, len, flags);
    phy = phys_from_virt(p, &phy_err);
    pm_probe("P63 after phys", phy, (unsigned long)phy_err, 0);
    if (phy_err) {
        ret = phy_err;
        goto err;
    }
"""
new = """    pm_probe("P62 nosync enter", p, len, flags);
    /* KSU_PHY_VIA_KIMAGE: init_mm 页表 walk 在本机崩，改用 kimage_voffset 直算 */
    {
        extern u64 kimage_voffset;
        phy = p - (unsigned long)kimage_voffset;
        phy_err = 0;
        pm_probe("P63a kimage_voffset", (unsigned long)kimage_voffset, p, phy);
    }
    pm_probe("P63 after phys", phy, (unsigned long)phy_err, 0);
    if (phy_err) {
        ret = phy_err;
        goto err;
    }
"""
if old not in s:
    print("OLD NOT FOUND"); sys.exit(1)
s = s.replace(old, new, 1)
open(p, "w").write(s)
print("patched KSU_PHY_VIA_KIMAGE ok")
