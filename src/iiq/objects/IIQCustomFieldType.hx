package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQCustomFieldType extends IIQObject
{
    /**UID value**/
    @:alias("CustomFieldTypeId") public var customFieldTypeId:String; 
    @:alias("Scope") public var scope:String;
    @:alias("Name") public var name:String;
    @:alias("Description") public var description:String;
    @:alias("OwnerAppId") public var ownerAppId:String;
    @:alias("EditorType") public var editorType:Int;
    @:alias("Options") public var options:String;
    @:alias("HasSensitiveInformation") @:optional public var hasSensitiveInformation:Bool = false;
    @:alias("Configuration") public var configuration:String;
    @:alias("IsRequired") @:optional public var isRequired:Bool = false;
    @:alias("IsPublic") @:optional public var isPublic:Bool = true;
    @:alias("IsHidden") @:optional public var isHidden:Bool = false;
    @:alias("IsSystemField") @:optional public var isSystemField:Bool = false;
    @:alias("HideNameFromDisplay") @:optional public var hideNameFromDisplay:Bool = false;
    @:alias("MaxNumberOfInstances") public var maxNumberOfInstances:Int;
    @:alias("EnabledByDefault") @:optional public var enabledByDefault:Bool = false;
    @:alias("DisplayOrder") public var displayOrder:Int;
    @:alias("ComplexEditorNamespace") public var complexEditorNamespace:String;

    /**
        Get a `IIQCustomFieldType` from a valid CustomFieldTypeId as `uid`.
    **/
    static public function lookup(config:Config, uid:String):Option<IIQCustomFieldType>
    {
        var url = 'https://${config.instance}/api/v1.0/custom-fields/types/${uid}';
       
        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var typeJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQCustomFieldType>();
                var custfieldtype = parser.fromJson(Json.stringify(typeJson));
                custfieldtype.injectConfig(config);
                return Some(custfieldtype);
            case Fail(error):
                // throw new Exception('Could not find custom field type: "$uid"');
                return None;
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQCustomFieldType>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "CustomFieldType/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(customFieldTypeId), customFieldTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(scope), scope, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(description), description, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(ownerAppId), ownerAppId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(editorType), editorType, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(options), options, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(hasSensitiveInformation), hasSensitiveInformation, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(configuration), configuration, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isRequired), isRequired, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isPublic), isPublic, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isHidden), isHidden, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isSystemField), isSystemField, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(hideNameFromDisplay), hideNameFromDisplay, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(maxNumberOfInstances), maxNumberOfInstances, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(enabledByDefault), enabledByDefault, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(displayOrder), displayOrder, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(complexEditorNamespace), complexEditorNamespace, padMax));

        return buff.toString();
    }
}
