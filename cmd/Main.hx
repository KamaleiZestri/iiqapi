package;

import commands.AssetCommand;
import commands.Command;
import commands.TicketCommand;
import commands.UserCommand;

class Main
{
    static function main()
    {
        var command:Command = null;
        var identifier:String = null;
        var save:Bool = false;
        var help:Bool = false;
        
        var defaultArgHandler = hxargs.Args.generate(
        [
            @doc("Works with specificed userIdentifier in IIQ")
            ["user"] => function(lookupVal:String)
            {
                command = new UserCommand();
                identifier = lookupVal;
            },

            @doc("Works with specificed assetIdentifier in IIQ")
            ["asset"] => function(lookupVal:String)
            {
                command = new AssetCommand();
                identifier = lookupVal;
            },

            @doc("Works with specificed ticketIdentifier in IIQ")
            ["ticket"] => function(lookupVal:String)
            {
                command = new TicketCommand();
                identifier = lookupVal;
            },

            //TODO all other mains here

            @doc("Saves config")
            ["save"] => function()
            {
                command = new Settings();
                identifier = "";
                save = true;
            },

            @doc("Prints help.")
            ["--help", "-h"] => function()
            {
                help = true;
            },

            _ => function(arg:String) {}
        ]);

        var args = Sys.args();
        var settings = new Settings();

        defaultArgHandler.parse(args);

        //if help action and command, try to find proper command help to do.
        if (help && command != null)
        {
            command.execute(null, identifier, null);
            return;
        }

        if (args.length == 0 || command == null || identifier == null)
        {
            Sys.println(defaultArgHandler.getDoc());
            settings.loadSettings(null);
            return;
        }

        if (save)
            args.push("--save-config");

        var config = settings.loadSettings(args);
        command.execute(config, identifier, args);
    }   
}
