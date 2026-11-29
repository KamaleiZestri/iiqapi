package commands;

import haxe.ds.Option;
import iiq.Config;
import iiq.IIQ;
import iiq.objects.IIQAsset;
import iiq.structs.FilterParams;
import json2object.JsonWriter;

class AssetCommand extends Command
{
    public function new(){}

    public function execute(config:Config, identifier:String, args:Array<String>)
    {
        //TODO update to match user command
        var identifierIsUid = false;
        var identifierIsFilter = false;
        var sort = "TicketPriority DESC";
        var amount = 20;
        var json = false;

        var assetArgsHandler = hxargs.Args.generate([
            @doc("Interprets input as a specific UID instead of search value.")
            ["--uid"] => function(arg:String) 
            {
                identifierIsUid = true;
            },
            
            @doc("Interprets input as a JSON string to filter tickets by.")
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
            Sys.println(assetArgsHandler.getDoc());
            return;
        }
        
        assetArgsHandler.parse(args);

        var lib = new IIQ(config);

        if(identifierIsFilter)
        {
            printManyByFilter(lib, identifier, sort, amount, json);
            return;
        }

        //Single user
        var assetOpt:Option<IIQAsset>;
        if (identifierIsUid)
            assetOpt = IIQAsset.lookup(config, identifier)
        else 
            assetOpt = lib.getAsset(identifier);

        if (assetOpt.getName() == "None")
        {
            Sys.println('Unable to find asset "$identifier"');
            return;
        }

        var asset:IIQAsset = assetOpt.getParameters()[0];

        
        
        //TODO check all switches for what to do.
        //if none, just print

        if (json)
            Sys.println(asset.toJson());
        else
            Sys.println(asset.toPrettyString());
    }

    /**
        Query IIQ assets with `filterJson`.
    **/
    function printManyByFilter(lib:IIQ, filterJson:String, sort:String, amount:Int, json:Bool)
    {
        try
        {
            var filter = FilterParams.fromJson(filterJson);
            filter.sort = sort;
            filter.amount = amount;
            var res = lib.assetFilter(filter);
            
            if (json)
                Sys.println(new JsonWriter<Array<IIQAsset>>(true).write(res))
            else
            {
                for(item in res)
                    Sys.println(item.toPrettyString());
            }
        }
        catch(e) {Sys.println(e);}
    }
}
