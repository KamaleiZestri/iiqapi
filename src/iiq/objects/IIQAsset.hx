package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import json2object.JsonParser;
import json2object.JsonWriter;


class IIQAsset extends IIQObject
{
    /**UID value**/
    @:alias("AssetId") public var assetId:String;
    @:alias("AssetTag") public var assetTag:String;
    @:alias("SerialNumber") public var serialNumber:String;
    @:alias("Name") public var name:String;
    @:alias("StatusTypeId") public var statusTypeId:String;
    @:alias("Status") @:optional public var status:IIQStatus;
    @:alias("ModelId") public var modelId:String;
    @:alias("Model") @:optional public var model:IIQModel; 
    @:alias("OwnerId") public var ownerId:String;
    @:alias("Owner") @:optional public var owner:IIQUser;
    @:alias("LocationId") public var locationId:String;
    @:alias("Location") @:optional public var location:IIQLocation;
    @:alias("LocationRoomId") @:optional public var locationRoomId:String;
    @:alias("LocationRoom") @:optional public var locationRoom:IIQLocationRoom;
    @:alias("LocationDetails") public var locationDetails:String;
    @:alias("OpenTickets") public var openTickets:Int;
    @:alias("PurchasePoNumber") public var purchasePoNumber:String;

    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ModifiedDate") public var modifiedDate:String;
    @:alias("AssetTypeId") public var assetTypeId:String;
    @:alias("AssetTypeName") public var assetTypeName:String;
    @:alias("AssetInventoryTypeName") public var assetInventoryTypeName:String;
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("CustomFieldValues") public var customFieldValues:Array<IIQCustomField>;
    @:alias("PurchasedDate") public var purchasedDate:String;
    @:alias("DeployedDate") public var deployedDate:String;
    @:alias("PurchasePrice") public var purchasePrice:Float;
    @:alias("LastInventoryDate") public var lastInventoryDate:String;

    @:alias("AssetAuditPolicyStatusTypeId") public var assetAuditPolicyStatusTypeId:String;
    @:alias("AssetAuditPolicyStatusName") public var assetAuditPolicyStatusName:String;
    @:alias("AssetAuditPolicyScheduleId") public var assetAuditPolicyScheduleId:String;
    @:alias("AssetAuditPolicyId") public var assetAuditPolicyId:String;
    @:alias("AssetAuditPolicyStatusSortOrder") public var assetAuditPolicyStatusSortOrder:Int;
    @:alias("LastVerificationDateTime") public var lastVerificationDateTime:String;
    @:alias("LastVerificationUserId") public var lastVerificationUserId:String;
    @:alias("LastVerificationTypeId") public var lastVerificationTypeId:String;
    @:alias("LastVerificationTypeName") public var lastVerificationTypeName:String;
    @:alias("LastVerificationSuccessful") public var lastVerificationSuccessful:Bool = true;
    @:alias("LastVerificationComments") public var lastVerificationComments:String;
    @:alias("LastVerificationLocationId") public var lastVerificationLocationId:String;
    @:alias("LastVerificationLocationName") public var lastVerificationLocationName:String;

    /** 

        //TODO extra fields?
        DataMappings???????

        TotalCost?????
    **/


    /**
        Use IIQ's /search/ endpoint to find a given asset by `tag`
    **/
    static public function search(config:Config, tag:String):Array<IIQAsset>
    {
        var url = 'https://${config.instance}/api/v1.0/search/';
        var postData = '{"Query": "$tag"}';
        var assets = new Array<IIQAsset>();

        switch(IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var resJson:Dynamic = res.bodyAsJson;
                var assetsJson:Dynamic = resJson.Item.Assets; 

                var parser = new JsonParser<Array<IIQAsset>>();
                assets = parser.fromJson(Json.stringify(assetsJson));
                for (asset in assets)
                    asset.injectConfig(config);
            case Fail(error): //do nothing ~
        }
        return assets;
    }

    /**
        Get an IIQ Asset directly by its `uid`
    **/
    static public function lookup(config:Config, uid:String):Option<IIQAsset>
    {
        var url = 'https://${config.instance}/api/v1.0/assets/$uid';

        switch(IIQObject.netGet(config, url))
        {
            case Success(res):
                var assetJson:Dynamic = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQAsset>();
                var asset = parser.fromJson(Json.stringify(assetJson));
                asset.injectConfig(config);
                return Some(asset);
            case Fail(error):
                // trace('Could not find asset "$uid"');
                return None;
        }
    }

    /**
        Provides an array (can be empty) of assets filtered by URL query `query` and JSON body `bodyJson`
    **/
    static public function filter(config:Config, query:Map<String,String>, bodyJson:String):Array<IIQAsset>
    {
        var assets:Array<IIQAsset> = [];

        var url = 'https://${config.instance}/api/v1.0/assets/';
        var postData = bodyJson;

        switch (IIQObject.netPost(config, url, postData, query))
        {
            case Success(res):
                var resJson = res.bodyAsJson;
                var assetsJson = resJson.Items;
                var count = resJson.ItemCount;

                var i = 0;
                while (i < count)
                {
                    var itemJson = assetsJson[i];
                    var parser = new JsonParser<IIQAsset>();
                    var asset = parser.fromJson(Json.stringify(itemJson));
                    asset.injectConfig(config);

                    assets.push(asset);
                    i++;
                }
            case Fail(error): trace(error.message); //do nothing ~
        }

        return assets;
    }

    static public function getByRoom(config:Config, locationRoomId:String):Array<IIQAsset>
    {
        var assets:Array<IIQAsset> = [];

        var url = 'https://${config.instance}/api/v1.0/assets/rooms/$locationRoomId';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var resJson = res.bodyAsJson;
                var assetsJson = resJson.Items;
                var count = resJson.ItemCount;

                var i = 0;
                while (i < count)
                {
                    var itemJson = assetsJson[i];
                    var parser = new JsonParser<IIQAsset>();
                    var asset = parser.fromJson(Json.stringify(itemJson));
                    asset.injectConfig(config);

                    assets.push(asset);
                    i++;
                }
            case Fail(error): trace(error.message); //do nothing ~
        }

        return assets;
    }

    /**
        Verifies the provided `assets`
    **/
    static public function verifyAssets(config:Config, assets:Array<IIQAsset>, verifier:IIQUser, success:Bool = true, comment:String = ""):String
    {
        var url = 'https://${config.instance}/api/v1.0/assets/bulk/verify';

        var assetIds = new Array<String>();
        for (asset in assets)
            assetIds.push(asset.assetId);

        var postData = '
        {
            "AssetIds": ${Json.stringify(assetIds)},

            "Request": 
            {
                "VerifiedByUserId": "${verifier.userId}",
                "IsSuccessful": "${Std.string(success)}",
                "Comments": "$comment"
            }
        }';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(response):
                return response.bodyAsString;
            case Fail(error):
                return error.message;
        }
    }

    /**
        Verifies this asset.
    **/
    public function verify(verifier:IIQUser, success:Bool = true, comment:String = ""):String
    {
        return IIQAsset.verifyAssets(config, [this], verifier, success, comment);
    }

    /**
        Changes the current owner of this device to the given IIQUser.
    **/
    public function changeOwner(user:IIQUser):String
    {
        var url = 'https://${config.instance}/api/v1.0/assets/$assetId/owner';
        var postData = '{"OwnerId": "${user.userId}"}';
        
        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                return res.bodyAsJson.Message;
            case Fail(error):
                return('Unable to change owner. HTTP Error: ${error.message}');
        }
    }

    /**
        Unassign the device from its' current owner. 
    **/
    public function unassign():String
    {
        var emptyUser = new IIQUser(config);
        emptyUser.userId = "";
        return changeOwner(emptyUser);
    }

    /**
        Deletes this asset from IIQ.
    **/
    public function delete():String
    {
        var url = 'https://${config.instance}/api/v1.0/assets/$assetId';

        switch (IIQObject.netDelete(config, url))
        {
            case Success(res): return res.bodyAsJson.Message;
            case Fail(error): return('Unable to delete asset. HTTP Error: ${error.message}');
        }
    }

    override function injectConfig(config:Config) 
    {
        if (status != null) 
            status.injectConfig(config);
        if (model != null) 
            model.injectConfig(config);
        if (owner != null) 
            owner.injectConfig(config);
        if (location != null) 
            location.injectConfig(config);
        if (locationRoom != null) 
            locationRoom.injectConfig(config);
        super.injectConfig(config);
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQAsset>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Asset/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(assetId), assetId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetTag), assetTag, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(serialNumber), serialNumber, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(statusTypeId), statusTypeId, padMax));
        if (status != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(status), status.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(modelId), modelId, padMax));
        if (model != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(model), model.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(ownerId), ownerId, padMax));
        if (owner != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(owner), owner.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationId), locationId, padMax));
        if (location != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(location), location.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoomId), locationRoomId, padMax));
        if (locationRoom != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoom), locationRoom.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationDetails), locationDetails, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(openTickets), openTickets, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(purchasePoNumber), purchasePoNumber, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetTypeId), assetTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetTypeName), assetTypeName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetInventoryTypeName), assetInventoryTypeName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(purchasedDate), purchasedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(deployedDate), deployedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(purchasePrice), purchasePrice, padMax));

        if (customFieldValues != null)
        {
            for (val in customFieldValues)
                buff.add(Utils.linePrint(pres + Utils.getAlias(customFieldValues), val.toPrettyString(pres + "CustomFieldValues/", true), padMax));
        }

        buff.add(Utils.linePrint(pres + Utils.getAlias(assetAuditPolicyStatusTypeId), assetAuditPolicyStatusTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetAuditPolicyStatusName), assetAuditPolicyStatusName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetAuditPolicyScheduleId), assetAuditPolicyScheduleId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetAuditPolicyId), assetAuditPolicyId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(assetAuditPolicyStatusSortOrder), assetAuditPolicyStatusSortOrder, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastInventoryDate), lastInventoryDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationDateTime), lastVerificationDateTime, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationUserId), lastVerificationUserId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationTypeId), lastVerificationTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationTypeName), lastVerificationTypeName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationSuccessful), lastVerificationSuccessful, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationComments), lastVerificationComments, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationLocationId), lastVerificationLocationId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastVerificationLocationName), lastVerificationLocationName, padMax));

        return buff.toString();
    }
}
