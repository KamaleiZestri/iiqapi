package iiq.objects;

import json2object.JsonWriter;

class IIQManufacturer extends IIQObject
{
    /**UID value**/
    @:alias("ManufacturerId") public var manufacturerId:String;
    @:alias("Name") public var name:String;
    @:alias("Scope") public var scope:String;

    public function toJson():String 
    {
        return new JsonWriter<IIQManufacturer>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Manufacturer/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(manufacturerId), manufacturerId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(scope), scope, padMax));

        return buff.toString();
    }
}
