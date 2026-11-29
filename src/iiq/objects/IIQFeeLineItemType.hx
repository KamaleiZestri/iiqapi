package iiq.objects;

import json2object.JsonParser;
import json2object.JsonWriter;

class IIQFeeLineItemType extends IIQObject
{
    //** UID **/
    @:alias("Id") public var id:String;
    @:alias("LineTypeId") public var lineTypeId:Int;
    @:alias("Title") public var title:String;
    @:alias("Sku") public var sku:String;
    @:alias("LineItemCategoryId") public var lineItemCategoryId:String;
    @:alias("Amount") public var amount:Float;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("_AutoRevision") public var autoRevision:Bool = false;
    @:alias("ModifiedById") public var modifiedById:String;
    @:alias("IsSystemType") public var isSystemType:Bool = false;
    @:alias("IsReadOnly") public var isReadOnly:Bool = false;


    public static function search(config:Config):Array<IIQFeeLineItemType>
    {
        var url = 'https://${config.instance}/apps/paymentsFeeTracker/api/data/line-item-types/search';
        var postData = "";
        var lineItems = new Array<IIQFeeLineItemType>();

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var resJson = res.bodyAsJson;
                var parser = new JsonParser<Array<IIQFeeLineItemType>>();
                lineItems = parser.fromJson(res.bodyAsString);
                for (lineItem in lineItems)
                    lineItem.injectConfig(config);
            case Fail(error): //do nothing~
        }

        return lineItems;
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQFeeLineItemType>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "FeeLineItemType/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(id), id, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lineTypeId), lineTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(title), title, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(sku), sku, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lineItemCategoryId), lineItemCategoryId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(amount), amount, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(autoRevision), autoRevision, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedById), modifiedById, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isSystemType), isSystemType, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isReadOnly), isReadOnly, padMax));

        return buff.toString();
    }
}
