sub main()
    ' 1. Set the HTML engine to use the modern Chromium widget
    registryHtml = CreateObject("roRegistrySection", "html")
    registryHtml.Write("widget_type", "chromium110")
    
    ' 2. Force 1:1 Pixel Mapping (Fixes Font Size/Spacing)
    registryHtml.Write("force-device-scale-factor", "1")
    registryHtml.Write("use-device-scale-factor", "1")
    
    ' 3. Ensure Graphics Memory is set to Large for Canvas performance
    registryVdo = CreateObject("roRegistrySection", "video")
    registryVdo.Write("gfxmemlarge", "1")
    
    ' 4. Save changes and Reboot to apply
    registryHtml.Flush()
    registryVdo.Flush()
    
    print "Registry Optimized for Konva.js. Rebooting..."
    RebootSystem()
end sub