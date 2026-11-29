package ;

import commands.Command;
import haxe.io.Path;
import iiq.Config;
import paopao.toml.Toml;
import sys.FileSystem;
import sys.io.File;

using iiq.Utils;

class Settings extends Command
{
    var configLoc:String;
    var iiqInstance:String;
    var iiqKey:String;
    var iiqProductId:String;
    var iiqFeeToken:String;
    var readCookiesFromBrowser:String;
    var readCookiesFromFile:String;
    var saveConfig:Bool;

    public function new()
    {
        var homeDir = Sys.getEnv("HOME");
        var configDir = (Sys.getEnv("XDG_CONFIG_HOME") != null) ? Sys.getEnv("XDG_CONFIG_HOME") : Path.join([homeDir, "/.config"]);

        configLoc = Path.join([configDir, "iiqapi", "config.toml"]);
    }

    public function execute(config:Config, identifier:String, args:Array<String>)
    {
        //just placeholder so help isnt printed~
    }

    public function loadSettings(args:Array<String>):Config
    {
        var config:Config = new Config("", "", "", "");

        var settingsArgsHandler = hxargs.Args.generate(
        [
            @doc("Sets config file location. Default in ~/.config/iiqapi/config.toml")
            ["--config", "-c"] => function(loc:String) 
            {
                configLoc = loc;
            },

            @doc("Sets IIQ key to use. If not set, uses key defined in config")
            ["--key", "-k"] => function(key:String)
            {
                iiqKey = key;
            },

            @doc("Sets IIQ instance to use. If not set, uses instance defined in config")
            ["--instance", "-i"] => function(instance:String)
            {
                iiqInstance = instance;
            },
            @doc("Sets IIQ fee token to use. If not set, uses fee token defined in config")
            ["--token", "-t"] => function(token:String)
            {
                iiqFeeToken = token;
            },

            @doc("Sets IIQ product id to use. If not set, uses product id defined in config")
            ["--productid", "-p"] => function(productId:String)
            {
                iiqProductId = productId;
            },
            
            @doc("Sets IIQ Config based on cookies in browser browserName. Mutually exclusive with --read-cookies-from-file")
            ["--read-cookies-from-browser"] => function(browserName:String)
            {
                readCookiesFromBrowser = browserName;
            },
            @doc("Sets IIQ Config based on cookies in Netscape formatted file. Mutually exclusive with --read-cookies-from-browser")
            ["--read-cookies-from-file"] => function(fileLoc:String)
            {
                readCookiesFromFile = fileLoc;
            },

            @doc("Save this IIQ config to configLoc")
            ["--save-config", "-s"] => function()
            {
                saveConfig = true;
            },

            _ => function(arg:String) {}
        ]);

        if(args == null)
        {
            Sys.println(settingsArgsHandler.getDoc());
            return null;
        }

        var instance = "";
        var key = "";
        var feeToken = "";
        var productId = "";

        settingsArgsHandler.parse(args);

        if(FileSystem.exists(configLoc))
        {
            try
            {
                var loaded = Toml.parseFile(configLoc);
                instance = (loaded.instance != null) ? loaded.instance.toString() : instance;
                key = (loaded.key != null) ? loaded.key.toString() : key;
                productId = (loaded.productid != null) ? loaded.productid.toString() : productId;
                feeToken = (loaded.feetoken != null) ? loaded.feetoken.toString() : feeToken;
            } catch(e){Sys.println('Failed to read $configLoc');}
        }
        
        if (readCookiesFromBrowser != null)
            config = Config.fromBrowser(readCookiesFromBrowser, iiqInstance);
        if (readCookiesFromFile != null)
            config = Config.fromFile(readCookiesFromFile, iiqInstance);

        //Apply manually input values last to override all
        instance = (iiqInstance != null) ? iiqInstance : instance;
        key = (iiqKey != null) ? iiqKey : key;
        productId = (iiqProductId != null) ? iiqProductId : productId;
        feeToken = (iiqFeeToken != null) ? iiqFeeToken : feeToken;

        //Create final config
        config.instance = (instance != "")? instance : config.instance;
        config.key = (key != "")? key : config.key;
        config.productId = (productId != "")? productId : config.productId;
        config.feetoken = (feeToken != "")? feeToken : config.feetoken;

        if (saveConfig)
        {
            var configDir = Path.directory(configLoc);
            if (!FileSystem.exists(configDir))
                FileSystem.createDirectory(configDir);

            //doesnt work on cpp target for some reason.
            // Toml.save(configLoc, config);
            File.saveContent(configLoc, tomlifyConfig(config));
            Sys.println('Saved config at "$configLoc"');
        }

        return config;
    }

    function tomlifyConfig(config:Config):String
    {
        return 'instance = "${config.instance}"\nkey = "${config.key}"\n' + 
            'productid = "${config.productId}"\nfeetoken = "${config.feetoken}"';
    }
}
