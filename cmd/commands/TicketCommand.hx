package commands;

import haxe.ds.Option;
import iiq.Config;
import iiq.IIQ;
import iiq.objects.IIQTicket;
import iiq.structs.FilterParams;
import json2object.JsonWriter;

class TicketCommand extends Command
{
    var identifierIsUid = false;
    var identifierIsFilter = false;
    var sort = "TicketPriority DESC";
    var amount = 20;
    var json = false;

    public function new(){}

    public function execute(config:Config, identifier:String, args:Array<String>)
    {
        //TODO update to match user command
        var identifierIsUid = false;
        var identifierIsFilter = false;
        var json = false;

        var deleteTicket = false;
        var unDeleteTicket = false;

        var ticketArgsHandler = hxargs.Args.generate([
            @doc("Interprets input as a specific UID instead of search value.")
            ["--uid"] => function() 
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

            @doc("Deletes selected ticket.")
            ["--delete"] => function() 
            {
                deleteTicket = true;
            },

            @doc("Undeletes selected ticket.")
            ["--undelete"] => function() 
            {
                unDeleteTicket = true;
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
            Sys.println(ticketArgsHandler.getDoc());
            return;
        }
        
        ticketArgsHandler.parse(args);

        var lib = new IIQ(config);

        //Multi user
        if(identifierIsFilter)
        {
            try
            {
                //TODO have query params as a command. 2 comms
                var filter = FilterParams.fromJson(identifier);
                filter.sort = "TicketPriority DESC";
                filter.amount = 20;
                var res = lib.ticketFilter(filter);
                
                if (json)
                    Sys.println(new JsonWriter<Array<IIQTicket>>(true).write(res))
                else
                {
                    for(item in res)
                        Sys.println(item.toPrettyString());
                }
            }
            catch(e) {Sys.println(e);}
            return;
        }

        //Single user
        var ticketOpt:Option<IIQTicket>;
        if (identifierIsUid)
            ticketOpt = IIQTicket.lookup(config, identifier)
        else 
            ticketOpt = lib.getTicket(identifier);

        if (ticketOpt.getName() == "None")
        {
            Sys.println('Unable to find ticket "$identifier"');
            return;
        }

        var ticket:IIQTicket = ticketOpt.getParameters()[0];
        
        //TODO check all switches for what to do.

        if (deleteTicket)
        {
            Sys.println(ticket.delete());
            return;
        }
        
        if (unDeleteTicket)
        {
            Sys.println(ticket.undelete());
            return;
        }

        //if none, just print

        if (json)
            Sys.println(ticket.toJson());
        else
            Sys.println(ticket.toPrettyString());
    }
}
