package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQLocationRoom extends IIQObject
{
    /**UID value**/
    @:alias("LocationRoomId") public var locationRoomId:String;
    @:alias("Name") public var name:String; 
    @:alias("Description") public var description:String; 

    /**Only returned on direct lookup**/

    @:alias("NameFormatted") public var nameFormatted:String; 
    @:alias("Icon") public var icon:String; 
    @:alias("Number") public var number:String; 
    @:alias("LocationId") public var locationId:String; 
    @:alias("LocationName") public var locationName:String; 
    @:alias("LocationAbbreviation") public var locationAbbreviation:String; 
    @:alias("LocationRoomTypeId") public var locationRoomTypeId:String; 
    @:alias("LocationRoomTypeName") public var locationRoomTypeName:String; 
    @:alias("LocationRoomStatusTypeId") public var locationRoomStatusTypeId:String; 
    @:alias("InternalNotes") public var internalNotes:String; 
    @:alias("IsAvailable") public var isAvailable:Bool = false; 
    @:alias("IsExternallyAvailable") public var isExternallyAvailable:Bool = false; 
    @:alias("NameSort") public var nameSort:String; 
    @:alias("IsDeleted") public var isDeleted:Bool = false; 
    @:alias("CreatedDate") public var createdDate:String; 
    @:alias("ModifiedDate") public var modifiedDate:String; 
    @:alias("LeadTimeThresholdUnit") public var leadTimeThresholdUnit:String; 


    public static function lookup(config:Config, uid:String):Option<IIQLocationRoom>
    {
        var url = 'https://${config.instance}/api/v2.0/locations/rooms/$uid';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var roomJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQLocationRoom>();
                var room = parser.fromJson(Json.stringify(roomJson));
                room.injectConfig(config);
                return Some(room);
            case Fail(error): 
                // trace('Could not find room with ID: "$uid"');
                return None;
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQLocationRoom>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "LocationRoom/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoomId), locationRoomId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(description), description, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(nameFormatted), nameFormatted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(icon), icon, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(number), number, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationId), locationId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationName), locationName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationAbbreviation), locationAbbreviation, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoomTypeId), locationRoomTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoomTypeName), locationRoomTypeName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoomStatusTypeId), locationRoomStatusTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(internalNotes), internalNotes, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isAvailable), isAvailable, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isExternallyAvailable), isExternallyAvailable, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(nameSort), nameSort, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(leadTimeThresholdUnit), leadTimeThresholdUnit, padMax));

        return buff.toString();
    }
}
