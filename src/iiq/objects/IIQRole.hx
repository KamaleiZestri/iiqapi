package iiq.objects;

import json2object.JsonWriter;

class IIQRole extends IIQObject
{
    /**UID value**/
    @:alias("RoleId") public var roleId:String;
    @:alias("Name") public var name:String;
    @:alias("Portal") public var portal:Int;
    @:alias("Visibility") public var visibility:Int;
    @:alias("CategoryId") public var categoryId:String;
    @:alias("Users") public var users:Int;
    @:alias("Scope") public var scope:String;

    public function toJson():String 
    {
        return new JsonWriter<IIQRole>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Role/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(roleId), roleId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(portal), portal, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(visibility), visibility, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(categoryId), categoryId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(users), users, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(scope), scope, padMax));

        return buff.toString();
    }
}
