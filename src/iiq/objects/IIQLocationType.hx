package iiq.objects;

import json2object.JsonWriter;

class IIQLocationType
{
    /**UID value**/
    @:alias("LocationTypeId") public var locationTypeId:String; 
    @:alias("Name") public var name:String;
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ModifiedDate") public var modifiedDate:String;

    public function toJson():String
    {
        return new JsonWriter<IIQLocationType>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "LocationType/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationTypeId), locationTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));

        return buff.toString();
    }
}