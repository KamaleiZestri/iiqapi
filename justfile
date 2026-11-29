[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]
APPDATA := env("LocalAppData") 

[private]
default:
  @just --list

# Install haxelib dependencies
haxeDeps:
    haxelib install json2object
    haxelib git http https://github.com/KamaleiZestri/unpromised-http 
    # TODO need cookiegrabber dependencies...
    haxelib git cookiegrabber https://github.com/KamaleiZestri/cookiegrabber


build:
    haxe releasecmd.hxml

# Install CMD version on Windows
install:
    cp "build\\cmd\\iiqapi.exe" {{APPDATA}}"\\IIQ\\iiqapi.exe"
