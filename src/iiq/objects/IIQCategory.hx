package iiq.objects;

import json2object.JsonWriter;

class IIQCategory extends IIQObject
{
    /**UID value**/
    @:alias("CategoryId") public var categoryId:String;
    @:alias("Scope") public var scope:String;
    @:alias("Name") public var name:String;
    @:alias("Level") public var level:Int;
    @:alias("Icon") public var icon:String;

    public function toJson():String 
    {
        return new JsonWriter<IIQCategory>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Category/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(categoryId), categoryId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(scope), scope, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(level), level, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(icon), icon, padMax));

        return buff.toString();
    }
}
