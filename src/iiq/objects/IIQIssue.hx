package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQIssue extends IIQObject
{
    /**UID value**/
    @:alias("IssueId") public var issueId:String; 
    @:alias("IssueTpyeId") public var issueTypeId:String;
    @:alias("Name") public var name:String;
    @:alias("SortOrder") public var sortOrder:Int;
    @:alias("IssueCategoryId") public var issueCategoryId:String;
    @:alias("IssueCategoryName") public var issueCategoryName:String;
    @:alias("IssueCategoryIcon") public var issueCategoryIcon:String;
    @:alias("IssueCategorySortOrder") public var issueCategorySortOrder:Int;
    @:alias("IssueCategoryScope") public var issueCategoryScope:String;
    @:alias("ModelCategoryId") public var modelCategoryId:String;
    @:alias("ModelCategoryName") public var modelCategoryName:String;
    @:alias("EnabledByDefault") public var enabledByDefault:Bool = true;


    static public function lookup(config:Config, uid:String):Option<IIQIssue>
    {
        var url = 'https://${config.instance}/api/v1.0/issues/$uid';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var issueJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQIssue>();
                var issue = parser.fromJson(Json.stringify(issueJson));
                issue.injectConfig(config);
                return Some(issue);
            case Fail(error):
                // trace('Could not find issue with ID: "$uid"');
                return None;
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQIssue>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Issue/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(issueId), issueId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueTypeId), issueTypeId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(sortOrder), sortOrder, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueCategoryId), issueCategoryId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueCategoryName), issueCategoryName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueCategoryIcon), issueCategoryIcon, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueCategorySortOrder), issueCategorySortOrder, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueCategoryScope), issueCategoryScope, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modelCategoryId), modelCategoryId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modelCategoryName), modelCategoryName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(enabledByDefault), enabledByDefault, padMax));

        return buff.toString();
    }
}