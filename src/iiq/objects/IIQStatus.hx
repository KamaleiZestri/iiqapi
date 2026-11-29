package iiq.objects;

import json2object.JsonWriter;

class IIQStatus extends IIQObject
{
    /**UID value**/
    @:alias("AssetStatusTypeId") public var assetStatusTypeId:String;
    @:alias("Scope") public var scope:String = "";
    @:alias("Name") public var name:String = "";
    @:alias("IsRetired") public var isRetired:Bool = false;

    public function toJson():String 
    {
        return new JsonWriter<IIQStatus>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Status/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(assetStatusTypeId), assetStatusTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(scope), scope, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isRetired), isRetired, padMax));

        return buff.toString();
    }

}
