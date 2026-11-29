package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import iiq.objects.IIQCustomField;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQUser extends IIQObject
{ 
    /**UID value**/
    @:alias("UserId") public var userId:String = "";
    @:alias("SchoolIdNumber") public var schoolIdNumber:String = "";
    @:alias("Name") public var name:String = "";
    @:alias("FullName") public var fullName:String = "";
    @:alias("Initials") public var initials:String = "";
    @:alias("FirstName") public var firstName:String = "";
    @:alias("LastName") public var lastName:String = "";
    @:alias("LocationId") public var locationId:String;
    @:alias("LocationName") public var locationName:String = "";
    @:alias("Location") public var location:IIQLocation;
    @:alias("PhotoId") public var photoId:String = "";
    @:alias("RoleId") public var roleId:String;
    @:alias("RoleName") public var roleName:String = "";
    /** Only returned on lookup **/
    @:alias("Role") public var role:IIQRole;
    @:alias("UserName") public var userName:String = "";
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ModifiedDate") public var modifiedDate:String;
    @:alias("IsActive") public var isActive:Bool = true;
    @:alias("IsOnline") public var isOnline:Bool = false;
    @:alias("IsOnlineLastUpdated") public var isOnlineLastUpdated:String;
    @:alias("Email") public var email:String;
    @:alias("Password") public var password:String;
    @:alias("Phone") public var phone:String;
    @:alias("Grade") public var grade:String;
    @:alias("Homeroom") public var homeroom:String;
    @:alias("ExternalId") public var externalId:String;
    @:alias("InternalComments") public var internalComments:String;
    @:alias("AuthenticatedBy") public var authenticatedBy:String;
    @:alias("CustomFieldValues") public var customFieldValues:Array<IIQCustomField>;


    /**
        Use IIQ's /search/ endpoint to find a given user by `id`
    **/
    static public function search(config:Config, id:String):Array<IIQUser>
    {
        var url = 'https://${config.instance}/api/v1.0/search/';
        var postData = '{"Query": "$id"}';
        var users = new Array<IIQUser>();
       
        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var usersJson = res.bodyAsJson.Item.Users; 
                var parser = new JsonParser<Array<IIQUser>>();
                users = parser.fromJson(Json.stringify(usersJson));
                for (user in users)
                    user.injectConfig(config);
            case Fail(error): //do nothing~
        }
        
        return users;
    }

    /**
        Get an IIQ User directly by its `uid`
    **/
    static public function lookup(config:Config, uid:String):Option<IIQUser>
    {
        var url = 'https://${config.instance}/api/v1.0/users/$uid';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var userJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQUser>();
                var user = parser.fromJson(Json.stringify(userJson));
                user.injectConfig(config);
                return Some(user);
            case Fail(error):
                // trace('Could not find user "$uid"');
                return None;
        }
    }

    /**
        Provides an array (can be empty) of users filtered by URL query `query` and JSON body `bodyJson`
    **/
    static public function filter(config:Config, query:Map<String,String>, bodyJson:String):Array<IIQUser>
    {
        var users:Array<IIQUser> = [];

        var url = 'https://${config.instance}/api/v1.0/users/';
        var postData = bodyJson;

        switch (IIQObject.netPost(config, url, postData, query))
        {
            case Success(res):
                var resJson = res.bodyAsJson; 
                var usersJson = resJson.Items;
                var count = resJson.ItemCount;

                var i = 0;
                while (i < count)
                {
                    var itemJson = usersJson[i];
                    var parser = new JsonParser<IIQUser>();
                    var user = parser.fromJson(Json.stringify(itemJson));
                    user.injectConfig(config);

                    users.push(user);
                    i++;
                }
            case Fail(error): //do nothing~
        }

        return users;
    }

    /**
        Returns the user assosciated with the provided IIQ token in `config`
    **/
    static public function getSelf(config:Config):Option<IIQUser>
    {
        var url = 'https://${config.instance}/api/v1.0/profiles/my';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var userJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQUser>();
                var self = parser.fromJson(Json.stringify(userJson));
                self.injectConfig(config);
                return Some(self);
            case Fail(errror):
                // trace('Could not find IIQ token user in IIQ.');
                return None;
        }
    }

    /**
        Returns this user's Assigned Rooms.
    **/
    public function getRooms():Array<IIQLocationRoom>
    {
        var rooms = new Array<IIQLocationRoom>();
        var url = 'https://${config.instance}/api/v1.0/users/$userId/rooms';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var resJson = res.bodyAsJson;
                var roomsJson = resJson.Items;
                var count = resJson.ItemCount;

                var i = 0;
                while (i < count)
                {
                    var itemJson = roomsJson[i];
                    var parser = new JsonParser<IIQLocationRoom>();
                    var room = parser.fromJson(Json.stringify(itemJson));
                    room.injectConfig(config);

                    rooms.push(room);
                    i++;
                }
            case Fail(error): // do nothing~
        }

        return rooms;
    }

    /**
        Assign given `rooms` to user's list of Assigned Rooms.
        Note: This DOEST NOT append to currently Assigned Rooms, it REPLACES them.
    **/
    public function assignRooms(roomList:Array<IIQLocationRoom>):String
    {
        var url = 'https://${config.instance}/api/v1.0/users/$userId/rooms';

        var postData = "[";
        for (room in roomList)
        {
            postData += '"${room.locationRoomId}",\n';
        }
        postData += ']';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                return res.bodyAsJson.Message;
            case Fail(error):
                return error.message;
        }
    }

    override public function injectConfig(config:Config)
    {
        //TODO there is a clever macro to automate this at comptime...
        this.config = config;

        if (location != null)
            location.injectConfig(config);
        if (customFieldValues != null)
        {
            for (value in customFieldValues)
                value.injectConfig(config);
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQUser>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "User/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();
        
        buff.add(Utils.linePrint(pres + Utils.getAlias(userId), userId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(name), name, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(schoolIdNumber), schoolIdNumber, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(fullName), fullName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(firstName), firstName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(initials), initials, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastName), lastName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(userName), userName, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(email), email, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(password), password, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(phone), phone, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(grade), grade, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(homeroom), homeroom, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(externalId), externalId, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationId), locationId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationName), locationName, padMax));
        if (location != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(location), location.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(photoId), photoId, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(roleId), roleId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(roleName), roleName, padMax));
        if (role != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(role), role.toPrettyString(pres, true), padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isActive), isActive, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isOnline), isOnline, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isOnlineLastUpdated), isOnlineLastUpdated, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(internalComments), internalComments, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(authenticatedBy), authenticatedBy, padMax));

        if (customFieldValues != null)
        {
            for (val in customFieldValues)
                buff.add(Utils.linePrint(pres + Utils.getAlias(customFieldValues), val.toPrettyString(pres + "CustomFieldValues/", true), padMax));
        }

        return buff.toString();
    }
}
