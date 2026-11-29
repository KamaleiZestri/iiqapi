package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQTeam extends IIQObject
{
    /**UID value**/
    @:alias("TeamId") public var teamId:String;
    @:alias("TeamName") public var teamName:String;
    @:alias("MembersCount") public var membersCount:Int;
    @:alias("MemberIds") public var memberIds:Array<String>;
    @:alias("AppId") public var appId:String;
    @:alias("CreatedById") public var createdById:String;
    @:alias("CreatedByName") public var createdByName:String;
    @:alias("CreatedDate") public var createdDate:String;
	@:alias("Description") public var description:String;
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("IsAssignable") public var isAssignable:Bool = true;

    /**
        Search for IIQ Teams that contain `name` in their TeamName.
        Can throw Exceptions.
    **/
    static public function search(config:Config, name:String):Array<IIQTeam>
    {
        var teams = new Array<IIQTeam>();
        var url = 'https://${config.instance}/api/v1.0/teams';
        url += "?$s=10&$filter=" + StringTools.urlEncode("(TeamName contains '" + name + "')");

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var teamsJson = res.bodyAsJson.Items;
                var parser = new JsonParser<Array<IIQTeam>>();
                teams = parser.fromJson(Json.stringify(teamsJson));
                for (team in teams)
                    team.injectConfig(config);
            case Fail(error): //do nothing~
        }
        return teams;
    }

    /**
        Get an IIQ Team directly by its `uid`
        Can throw Exceptions.
    **/
    static public function lookup(config:Config, uid:String):Option<IIQTeam>
    {
        var url = 'https://${config.instance}/api/v1.0/teams/$uid';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var teamJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQTeam>();
                var team = parser.fromJson(Json.stringify(teamJson));
                team.injectConfig(config);
                return Some(team);
            case Fail(error):
                // throw new Exception('Could not find team "$uid"');
                return None;
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQTeam>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Team/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(teamId), teamId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(teamName), teamName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(membersCount), membersCount, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(memberIds), memberIds, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(appId), appId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdById), createdById, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdByName), createdByName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(description), description, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isAssignable), isAssignable, padMax));

        return buff.toString();
    }
}
