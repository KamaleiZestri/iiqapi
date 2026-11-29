package iiq.objects;

import json2object.JsonWriter;

class IIQModel extends IIQObject
{
    /**UID value**/
    @:alias("ModelId") public var modelId:String;
    @:alias("Scope") public var scope:String;
    @:alias("Name") public var name:String;
    @:alias("IsRetired") public var isRetired:String;
    @:alias("ModelName") public var modelName:String;
    @:alias("ManufacturerId") public var manufacturerId:String;
    @:alias("Manufacturer") public var manufacturer:IIQManufacturer;
    @:alias("CategoryId") public var categoryId:String;
    @:alias("Category") public var category:IIQCategory;

    public function toJson():String 
    {
        return new JsonWriter<IIQModel>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Model/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(modelId), modelId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(scope), scope, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isRetired), isRetired, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modelName), modelName, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(manufacturerId), manufacturerId, padMax));
        if (manufacturer != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(manufacturer), manufacturer.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(categoryId), categoryId, padMax));
        if (category != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(category), category.toPrettyString(pres, true), padMax));

        return buff.toString();
    }
}
