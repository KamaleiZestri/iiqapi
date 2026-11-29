package iiq.structs;

import json2object.JsonWriter;


class FacetParams
{
    @:alias("Facet") public var facet:String;
    @:alias("FacetName") @:optional public var facetName:String;
    @:alias("Name") @:optional public var name:String;
    @:alias("Value") @:optional public var value:String;
    @:alias("Id") @:optional public var id:String;
    @:alias("GroupByName") @:optional public var groupByName:String;
    @:alias("Selected") public var selected:Bool = true;
    @:alias("Neagtive") public var negative:Bool = false;
    @:alias("SortOrder") @:optional public var sortOrder:String;
    @:alias("IsAggregateFilter") public var isAggregateFilter:Bool = false;
    @:alias("IsUnassigned") public var isUnassigned:Bool = false;
    @:alias("GroupIndex") public var groupIndex:Int;

    public function new () {}

    public function toJson():String
    {
        return new JsonWriter<FacetParams>(true).write(this);
    }
}
