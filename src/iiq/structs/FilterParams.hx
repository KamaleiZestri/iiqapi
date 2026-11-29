package iiq.structs;

import haxe.Json;
import json2object.JsonParser;
import json2object.JsonWriter;

class FilterParams
{
    @:jignored public var amount:Int = 20;
    /**DO NOT URL ENCODE THIS**/
    @:jignored public var sort:String;
    @:alias("OnlyShowDeleted") public var onlyShowDeleted:Bool = false;
    @:alias("Filters") public var facets:Array<FacetParams>;
    @:alias("FieldsToReturn") @:optional public var fieldsToReturn:Array<String>;
    @:alias("FilterByViewPermission") public var filterByViewPermission:Bool = true;
    @:alias("FilterBySite") public var filterBySite:Bool = true;
    @:alias("FilterByProduct") public var filterByProduct:Bool = true;
    @:alias("ClearObjectProperties") public var clearObjectProperties:Bool = false;

    public function new() 
    {
        amount = 20;
        // sort = "AssetTag ASC";
        sort = "";
    }

    /**
        Outputs `amount` and `sort` into  a map.
    **/
    public function toQueryString():Map<String,String>
    {
        return ["$s" => Std.string(amount), "$o" => sort];
    }

    /**
        Throws on invalid `jsonString`
    **/
    static public function fromJson(jsonString:String):FilterParams
    {
        var parser = new JsonParser<FilterParams>();
        return parser.fromJson(jsonString);
    }

    public function toJson():String
    {
        //https://github.com/elnabo/json2object/issues/94
        return new JsonWriter<FilterParams>(true).write(this);
    }
}
