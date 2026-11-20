Add-Type -AssemblyName System.Drawing

function Resize-Image($srcPath, $dstPath, $width, $height, [bool]$noAlpha = $false) {
    $src = [System.Drawing.Image]::FromFile($srcPath)
    
    if ($noAlpha) {
        $dst = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
    } else {
        $dst = New-Object System.Drawing.Bitmap($width, $height)
    }

    $g = [System.Drawing.Graphics]::FromImage($dst)
    $g.Clear([System.Drawing.Color]::White)
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality

    $g.DrawImage($src, 0, 0, $width, $height)
    
    # Ensure directory exists
    $dir = [System.IO.Path]::GetDirectoryName($dstPath)
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }

    $dst.Save($dstPath, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose()
    $dst.Dispose()
    $src.Dispose()
    Write-Host "Generated: $dstPath ($width x $height, noAlpha=$noAlpha)"
}

$src = (Resolve-Path "assets/images/panda_logo.png").Path

# Android App Icons (with solid clean white background)
Resize-Image $src "android/app/src/main/res/mipmap-mdpi/ic_launcher.png" 48 48 $false
Resize-Image $src "android/app/src/main/res/mipmap-hdpi/ic_launcher.png" 72 72 $false
Resize-Image $src "android/app/src/main/res/mipmap-xhdpi/ic_launcher.png" 96 96 $false
Resize-Image $src "android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png" 144 144 $false
Resize-Image $src "android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" 192 192 $false

# iOS App Icons (strictly Format24bppRgb, NO ALPHA channel for App Store compliance)
$iosDir = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
Resize-Image $src "$iosDir/Icon-App-20x20@1x.png" 20 20 $true
Resize-Image $src "$iosDir/Icon-App-20x20@2x.png" 40 40 $true
Resize-Image $src "$iosDir/Icon-App-20x20@3x.png" 60 60 $true
Resize-Image $src "$iosDir/Icon-App-29x29@1x.png" 29 29 $true
Resize-Image $src "$iosDir/Icon-App-29x29@2x.png" 58 58 $true
Resize-Image $src "$iosDir/Icon-App-29x29@3x.png" 87 87 $true
Resize-Image $src "$iosDir/Icon-App-40x40@1x.png" 40 40 $true
Resize-Image $src "$iosDir/Icon-App-40x40@2x.png" 80 80 $true
Resize-Image $src "$iosDir/Icon-App-40x40@3x.png" 120 120 $true
Resize-Image $src "$iosDir/Icon-App-60x60@2x.png" 120 120 $true
Resize-Image $src "$iosDir/Icon-App-60x60@3x.png" 180 180 $true
Resize-Image $src "$iosDir/Icon-App-76x76@1x.png" 76 76 $true
Resize-Image $src "$iosDir/Icon-App-76x76@2x.png" 152 152 $true
Resize-Image $src "$iosDir/Icon-App-83.5x83.5@2x.png" 167 167 $true
Resize-Image $src "$iosDir/Icon-App-1024x1024@1x.png" 1024 1024 $true

Write-Host "All icons generated with Apple App Store compliance (NO alpha channel)!"
