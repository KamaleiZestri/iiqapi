package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import http.HttpOption;
import iiq.structs.NewFeeParams;
import json2object.JsonParser;
import json2object.JsonWriter;

/**Fees requires a `Productid` in `Config` to  perform requests **/
class IIQFee extends IIQObject
{
    /**UID value**/
    @:alias("Id") public var id:String;
    @:alias("UpdatedDate") public var updatedDate:String;
    @:alias("LineTypeId") public var lineTypeId:Int;
    @:alias("UserId") public var userId:String;
    @:alias("AssetId") public var assetId:String;
    @:alias("TransactionNumber") public var transactionNumber:String;
    @:alias("SchoolId") public var schoolId:String;
    @:alias("Title") public var title:String;
    @:alias("LineItemTypeId") public var lineItemTypeId:String;
    @:alias("LineItemCategoryId") public var lineItemCategoryId:String;
    @:alias("LocationId") public var locationId:String;
    @:alias("Description") public var description:String;
    @:alias("InternalNotes") public var internalNotes:String;
    @:alias("FileIds") public var fileIds:Array<String>;
    @:alias("DueDate") public var dueDate:String;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ServiceFeeAmount") public var serviceFeeAmount:Float;
    @:alias("Amount") public var amount:Float;
    @:alias("AmountDue") public var amountDue:Float;
    @:alias("AmountAppliedInternal") public var amountAppliedInternal:Float;
    @:alias("CalculatedAmountApplied") public var calculatedAmountApplied:Float;
    @:alias("ModifiedById") public var modifiedById:String;
    @:alias("CreatedById") public var createdById:String;
    @:alias("IsLocked") public var isLocked:Bool = false;
    @:alias("ApplyToLineItems") public var applyToLineItems:Array<String>;
    @:alias("IsCharge") public var isCharge:Bool = true;
    @:alias("FeeChargeType") public var feeChargeType:Int;

    static public function search(config:Config, ?uids:Array<String>, ?userIds:Array<String>, ?assetIds:Array<String>):Array<IIQFee>
    {
        var url = 'https://${config.instance}/apps/paymentsFeeTracker/api/data/line-items/search';
        var fees = new Array<IIQFee>();

        if (uids == null)
            uids = new Array<String>();
        if (userIds == null)
            userIds = new Array<String>();
        if (assetIds != null)
            assetIds = new Array<String>();

        var uidsJson = Json.stringify(uids);
        var userIdsJson = Json.stringify(userIds);
        var assetIdsJson = Json.stringify(assetIds);

        var postData = '{"Ids": ${uidsJson}, "UserIds": ${userIdsJson}, "AssetIds": ${assetIdsJson}}';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var resText = res.bodyAsString;
                var parser = new JsonParser<Array<IIQFee>>();
                fees = parser.fromJson(resText);
                for (fee in fees)
                    fee.injectConfig(config);
            case Fail(error): //do nothing~
        }

        return fees;
    }

    /**
        From given `feeData`, returns a newly made IIQFee. 
    **/
    static public function newFee(config:Config, feeData:NewFeeParams):Option<IIQFee>
    {
        var newFee = new IIQFee(config);

        return newFee.update(feeData.toJson());
    }

    /**
        Update this fee. Requires a valid "feetoken" in this fee's `config`.
        If `postData` is null, update with this fee's own data.
    **/
    public function update(?postData:String):Option<IIQFee>
    {
        var url = 'https://${config.instance}/apps/paymentsFeeTracker/api/data/line-items/upsert';

        if (postData == null)
            postData = '{"Item": ${this.toJson()}}';


        switch (IIQFee.netPost(config, url, postData))
        {
            case Success(res):
                var parser = new JsonParser<IIQFee>();
                var newFee = parser.fromJson(res.bodyAsString);
                newFee.injectConfig(config);
                return Some(newFee);
            case Fail(error):
                // trace(error.message);
                return None;
        }
    }

    /**
        OVERRIDE: Includes feetoken in requests which is needed for upserts.
    **/
    public static function netPost(config:Config, url:String, postData:String):HttpOption
    {
        var client = IIQObject.defaultClient(config);
        client.defaultRequestHeaders["Cookie"] = config.feetoken;

        return client.post(url, postData, null, null);
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQFee>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Fee/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(updatedDate), updatedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(userId), userId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetId), assetId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationId), locationId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(transactionNumber), transactionNumber, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(schoolId), schoolId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(title), title, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lineTypeId), lineTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lineItemTypeId), lineItemTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lineItemCategoryId), lineItemCategoryId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(description), description, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(internalNotes), internalNotes, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(serviceFeeAmount), serviceFeeAmount, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(amount), amount, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(amountDue), amountDue, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(description), description, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(amountAppliedInternal), amountAppliedInternal, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(calculatedAmountApplied), calculatedAmountApplied, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(fileIds), fileIds, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(dueDate), dueDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedById), modifiedById, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdById), createdById, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isLocked), isLocked, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(applyToLineItems), applyToLineItems, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isCharge), isCharge, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(feeChargeType), feeChargeType, padMax));

        return buff.toString();
    }
}
