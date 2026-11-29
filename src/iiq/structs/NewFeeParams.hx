package iiq.structs;

import json2object.JsonWriter;

class NewFeeParams
{
    @:alias("UpdatedDate") @:optional public var updatedDate:String;
    @:alias("LineTypeId") public var lineTypeId:Int;
    @:alias("UserId") @:optional public var userId:String;
    @:alias("AssetId") @:optional public var assetId:String;
    @:alias("TransactionNumber") @:optional public var transactionNumber:String;
    @:alias("SchoolId") @:optional public var schoolId:String;
    @:alias("Title") @:optional public var title:String;
    @:alias("LineItemTypeId") @:optional public var lineItemTypeId:String;
    @:alias("LineItemCategoryId") @:optional public var lineItemCategoryId:String;
    @:alias("LocationId") @:optional public var locationId:String;
    @:alias("Description") @:optional public var description:String;
    @:alias("InternalNotes") @:optional public var internalNotes:String;
    @:alias("FileIds") @:optional public var fileIds:Array<String>;
    @:alias("DueDate") @:optional public var dueDate:String;
    @:alias("CreatedDate") @:optional public var createdDate:String;
    @:alias("ServiceFeeAmount") public var serviceFeeAmount:Float;
    @:alias("Amount") public var amount:Float;
    @:alias("AmountDue") public var amountDue:Float;
    @:alias("AmountAppliedInternal") public var amountAppliedInternal:Float;
    @:alias("CalculatedAmountApplied") public var calculatedAmountApplied:Float;
    @:alias("ModifiedById") @:optional public var modifiedById:String;
    @:alias("CreatedById") @:optional public var createdById:String;
    @:alias("IsLocked") public var isLocked:Bool = false;
    @:alias("ApplyToLineItems") @:optional public var applyToLineItems:Array<String>;
    @:alias("IsCharge") public var isCharge:Bool = true;
    @:alias("FeeChargeType") public var feeChargeType:Int;

    public function new() {}

    /**
        Convert this object into ready-to-send JSON format.
    **/
    public function toJson():String
    {
        var jsonString =  new JsonWriter<NewFeeParams>(true).write(this);
        return '{"Item":$jsonString}';
    }
}