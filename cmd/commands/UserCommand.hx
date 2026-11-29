package commands;

import haxe.ds.Option;
import iiq.Config;
import iiq.IIQ;
import iiq.objects.IIQUser;
import iiq.structs.FilterParams;
import json2object.JsonWriter;

class UserCommand extends Command
{
    var identifierIsUid = false;
    var identifierIsFilter = false;
    var sort = "FullName ASC";
    var amount = 20;
    var json = false;

    public function new(){}

    public function execute(config:Config, identifier:String, args:Array<String>)
    {
        var userArgsHandler = hxargs.Args.generate([
            @doc("Interprets input as a specific UID instead of search value.")
            ["--uid"] => function(arg:String) 
            {
                identifierIsUid = true;
            },
            
            @doc("Interprets input as a JSON string to filter users by.")
            ["--filter"] => function() 
            {
                identifierIsFilter = true;
            },

            @doc("For filter. Defines max amount of items to return")
            ["--amount"] => function(max:Int) 
            {
                amount = max;
            },
            
            @doc("For filter. Defines how to sort items returned")
            ["--sort"] => function(style:String) 
            {
                sort = style;
            },

            // @doc("Many commands")
            // ["-many", "--m"] => function(arg1:String, arg2:String)
            // {
            //     Sys.println('Argument 1: $arg1');
            //     Sys.println('Argument 2: $arg2');
            // },

            @doc("Prints in JSON format.")
            ["--json"] => function()
            {
                json = true;
            },

            _ => function(arg:String) {}
        ]); 
        
        if(args == null)
        {
            Sys.println(userArgsHandler.getDoc());
            return;
        }
        
        userArgsHandler.parse(args);

        var lib = new IIQ(config);

        if(identifierIsFilter)
        {
            var users = getUsersByFilter(identifier, lib);
            var printable = true;

            for (user in users)
            {
                var res = processUser(user, config);
                if (res)
                    printable = false;
            }

            if (printable)
            {
                if (json)
                    Sys.println(new JsonWriter<Array<IIQUser>>(true).write(users))
                else
                {
                    for(item in users)
                        Sys.println(item.toPrettyString());
                }
            }
            return;
        }

        var userOpt:Option<IIQUser> = (identifierIsUid) ? 
            IIQUser.lookup(config, identifier) : lib.getUser(identifier);

        if (userOpt.getName() == "None")
            Sys.println('Unable to find user "$identifier"');

        var user:IIQUser = userOpt.getParameters()[0];
        
        var res = processUser(user, config);

        if (!res)
        {
            if (json)
                Sys.println(user.toJson());
            else
                Sys.println(user.toPrettyString());
        }
    }

    /**
        Query IIQ users with `filterJson`.
    **/
    function getUsersByFilter(filterJson:String, lib:IIQ):Array<IIQUser>
    {
        var filter = FilterParams.fromJson(filterJson);
        filter.sort = sort;
        filter.amount = amount;
        try
        {
            var res = lib.userFilter(filter);
            return res;
        }
        catch(e) 
        {
            Sys.println(e);
            return [];
        }
    }

    //TODO fucn process user. returns true ANY command is ran
    function processUser(user:IIQUser, config:Config):Bool
    {
        //TODO check all switches for what to do.
        return false;
    }
}
