package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQLocation extends IIQObject
{
    /**UID value**/
    @:alias("LocationId") public var locationId:String; 
    @:alias("Name") public var name:String = "";
    @:alias("SiteId") public var siteId:String;
    @:alias("AddressId") public var addressId:String;
    /**Value only gained on direct search/lookup**/
    @:alias("Address") public var address:IIQAddress;
    @:alias("LocationTypeId") public var locationTypeId:String;
    @:alias("LocationType") public var locationType:IIQLocationType;
    @:alias("LocationStatusTypeId") public var locationStatusTypeId:String;
    @:alias("IsReservable") public var isReservable:Bool = false;
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ModifiedDate") public var modifiedDate:String;

    /**
        Search for IIQ Locations that contain `name` in their Name.
        Can throw Exceptions.
    **/
    static public function search(config:Config, name:String):Array<IIQLocation>
    {
        var locations = new Array<IIQLocation>();
        var url = 'https://${config.instance}/api/v2.0/locations/all';
        var query = new Map<String, String>();
        query["$s"] = "10";
        query["$filter"] = "(Name contains '" + name + "')";

        switch (IIQObject.netPost(config, url, "", query))
        {
            case Success(res):
                var locationsJson = res.bodyAsJson.Items;
                var parser = new JsonParser<Array<IIQLocation>>();
                locations = parser.fromJson(Json.stringify(locationsJson));

                for (location in locations)
                    location.injectConfig(config);
            case Fail(error): //do nothing~
        }

        return locations;
    }

    static public function lookup(config:Config, uid:String):Option<IIQLocation>
    {
        var url = 'https://${config.instance}/api/v2.0/locations/$uid';

        switch (IIQObject.netGet(config,url))
        {
            case Success(res):
                var locationJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQLocation>();
                var location = parser.fromJson(Json.stringify(locationJson));
                if (location == null)
                    return None;
                location.injectConfig(config);
                return Some(location);
            case Fail(error):
                // trace('Could not find location with ID: "$uid"');
                return None;
        }
    }

    static public function getAll(config:Config, limit:Int = 1000):Array<IIQLocation>
    {
        var locations = new Array<IIQLocation>();
        var url = 'https://${config.instance}/api/v2.0/locations/all';
        var query = new Map<String, String>();
        query["$s"] = Std.string(limit);

        switch (IIQObject.netPost(config, url, "", query))
        {
            case Success(res):
                var locationsJson = res.bodyAsJson.Items;
                var parser = new JsonParser<Array<IIQLocation>>();
                locations = parser.fromJson(Json.stringify(locationsJson));

                for (location in locations)
                    location.injectConfig(config);
            case Fail(error): //do nothing~
        }

        return locations;

    }

    /**
        Fill out IIQAddress of this location if `AddressId` is available 
        and `Address` does not exist.
    **/
    public function getAddress()
    {
        if (address != null)
            return;

        switch (IIQLocation.lookup(config, locationId))
        {
            case Some(newLoc):
                address = newLoc.address;
            case None: //nothing ~ 
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQLocation>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Location/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationId), locationId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(siteId), siteId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(addressId), addressId, padMax));

        if (address != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(address), address.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationTypeId), locationTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationType), locationType.toPrettyString(pres, true), padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationStatusTypeId), locationStatusTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isReservable), isReservable, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));

        return buff.toString();
    }
}
