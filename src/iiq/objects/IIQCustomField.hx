package iiq.objects;

import json2object.JsonWriter;

/**
    This class has no UID value
**/
class IIQCustomField extends IIQObject
{
    @:alias("CustomFieldTypeId") public var customFieldTypeId:String;
    @:alias("Value") public var value:String;
    @:alias("EditorTypeId") public var editorTypeId:Int;
    @:alias("IsHidden") public var isHidden:Bool = false;

    public function toJson():String 
    {
        return new JsonWriter<IIQCustomField>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "CustomField/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(customFieldTypeId), customFieldTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(value), value, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(editorTypeId), editorTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isHidden), isHidden, padMax));

        return buff.toString();
    }
}
