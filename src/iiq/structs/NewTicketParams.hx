package iiq.structs;

import haxe.Json;
import iiq.objects.IIQTicket;
import json2object.JsonWriter;


class NewTicketParams 
{
    @:alias("UpdateAssets") public var updateAssets:Bool = false;
    @:alias("UpdateTags") public var updateTags:Bool = false;
    @:alias("UpdateTicketFollowers") public var updateTicketFollowers:Bool = false;
    @:alias("UpdateCustomFields") public var updateCustomFields:Bool = false;
    @:alias("UpdateAttachments") public var updateAttachments:Bool = false;
    @:alias("SendNotifications") public var sendNotifications:Bool = false;
    @:alias("RunRules") public var runRules:Bool = false;
    // @:alias("Registration") public var registration:

    public function new() {}

    public function toJson(ticket:IIQTicket):String
    {
        if (ticket == null)
            return new JsonWriter<NewTicketParams>(true).write(this);
        else
        {
            var tickJson = new JsonWriter<IIQTicket>(true).write(ticket);
            var newParams = Json.parse(tickJson);

            newParams.UpdateAssets = updateAssets;
            newParams.UpdateTags = updateTags;
            newParams.UpdateTicketFollowers= updateTicketFollowers;
            newParams.UpdateCustomFields = updateCustomFields;
            newParams.UpdateAttachments= updateAttachments;
            newParams.SendNotifications= sendNotifications;
            newParams.RunRules = runRules;
            // newParams.registration = registration;
            
            return Json.stringify(newParams);
        }
    }
}
