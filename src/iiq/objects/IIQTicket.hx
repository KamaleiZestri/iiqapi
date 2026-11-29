package iiq.objects;

import haxe.Json;
import haxe.ds.Option;
import iiq.codes.CloseReasonTypeId;
import iiq.objects.IIQTeam;
import iiq.structs.NewTicketParams;
import json2object.JsonParser;
import json2object.JsonWriter;

class IIQTicket extends IIQObject
{
    /**UID value**/
    @:alias("TicketId") public var ticketId:String;
    @:alias("TicketNumber") public var ticketNumber:String;
    @:alias("Subject") public var subject:String;
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ModifiedDate") public var modifiedDate:String;
    @:alias("ClosedDate") public var closedDate:String;
    @:alias("DueDate") public var dueDate:String;
    @:alias("LastModifiedByUserDate") public var lastModifiedByUserDate:String;
    @:alias("IsPastDue") public var isPastDue:Bool = false;
    @:alias("OwnerId") public var ownerId:String;
    @:alias("Owner") @:optional public var owner:IIQUser;
    @:alias("ForId") public var forId:String;
    /**Is just "For" in JSON**/
    @:alias("For") public var forUser:IIQUser;
    @:alias("LocationId") public var locationId:String;
    @:alias("Location") public var location:IIQLocation;
    @:alias("LocationDetails") public var locationDetails:String;
    @:alias("LocationRoomId") public var locationRoomId:String;
    @:alias("LocationRoom") public var locationRoom:IIQLocationRoom;
    @:alias("IssueId") public var issueId:String;
    //TODO maybe make the "unupdateable" fields be get only? no set?
    @:alias("Issue") public var issue:IIQIssue;
    @:alias("IsIssueConfirmed") public var isIssueConfirmed:Bool = false;
    @:alias("AssignedToTeamId") public var assignedToTeamId:String;
    @:alias("AssignedToTeam") public var assignedToTeam:IIQTeam;
    @:alias("AssignedToUserId") public var assignedToUserId:String;
    @:alias("AssignedToUser") public var assignedToUser:IIQUser;
    @:alias("IsClosed") public var isClosed:Bool = true;
    @:alias("WorkflowStepId") public var workflowStepId:String;
    //TODO public var workflowStep:IIQWorkflowStep;
    @:alias("Priority") public var priority:Int;
    //TODO
    // @:alias("PriorityLevel") public var priorityLevel:IIQPriorityLevel;
    @:alias("IssueDescription") public var issueDescription:String;
    @:alias("Assets") public var assets:Array<IIQAsset>;
    //TODO
    // @:alias("Tags") public var tags:Array<IIQTag>;
    @:alias("SourceId") public var sourceId:Int;
    //TODO how to get enum to this value...
    // @:alias("CloseReasonTypeId") public var type:Close
    // @:alias("CloseReason")

    //TODO
    // @:alias("Attachments") public var attachments:Array<IIQAttachment>; 
    @:alias("CustomFieldValues") public var customFieldValues:Array<IIQCustomField>;
    @:alias("HasSensitiveInformation") public var hasSensitiveInformation:Bool = false;
    @:alias("IsUrgent") public var isUrgent:Bool = false;
    // additionalDetails
    @:alias("TicketFollowerUserIds") public var ticketFollowerUserIds:Array<String>;
    @:alias("TicketFollowerTeamIds") public var ticketFollowerTeamIds:Array<String>;
    // activities

    //TODO
    // public var userPermissions:IIQPermissions
    @:alias("SlaId") public var slaId:String;
    // public var sla:IIQSla;
    @:alias("HasAdminSla") public var hasAdminSla:Bool = false;
    @:alias("Users") public var users:Array<IIQUser>;
    @:alias("Roles") public var roles:Array<IIQRole>;
    @:alias("Locations") public var locations:Array<IIQLocation>;
    @:alias("LocationTypes") public var locationTypes:Array<IIQLocationType>;
    // @:alias("AssetGroups") public var assetGroups:String = "";
    @:alias("SurveryId") public var surveyId:String;
    @:alias("SurveyResponseId") public var surveyResponseId:String;
    @:alias("SurveyUserId") public var surveyUserId:String;
    @:alias("OverallSurveyRating") public var overallSurveyRating:Int;

    //TODO these real? 
    @:alias("ParentTicketNumber") public var parentTicketNumber:String = "";
    @:alias("SubtaskCount") public var subtaskCount = 0;
    @:alias("SubticketCount") public var subticketCount = 0;
    @:alias("SubtasksClosed") public var subtasksClosed = 0;
    @:alias("SubticketsClosed") public var subticketsClosed = 0;
    @:alias("HasSubticketsOpen") public var hasSubticketsOpen = false;
    @:alias("HasSubticketsClosed") public var hasSubticketsClosed = false;
    @:alias("IsSupportTicket") public var isSupportTicket = false;


    /**
        Use IIQ's /search/ endpoint to find a given ticket by `id`
    **/
    static public function search(config:Config, id:String):Array<IIQTicket>
    {
        var url = 'https://${config.instance}/api/v1.0/search/';
        var postData = '{"Query": "$id"}';
        var tickets = new Array<IIQTicket>();

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var ticketsJson:Dynamic = res.bodyAsJson.Item.Tickets;

                var parser = new JsonParser<Array<IIQTicket>>();
                tickets = parser.fromJson(Json.stringify(ticketsJson));
                for (ticket in tickets)
                    ticket.injectConfig(config);
            case Fail(error): //do nothing~
        }
        return tickets;
    }

    /**
        Get an IIQ Ticket directly by its `uid`
    **/
    static public function lookup(config:Config, uid:String):Option<IIQTicket>
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$uid';

        switch (IIQObject.netGet(config, url))
        {
            case Success(res):
                var ticketJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQTicket>();
                var ticket = parser.fromJson(Json.stringify(ticketJson));
                ticket.injectConfig(config);
                return Some(ticket);
            case Fail(error):
                // trace(Exception('Could not find ticket "$uid"'));
                return None;
        }
    }

    /**
        Provides an array (can be empty) of tickkets filtered by URL query `query` and JSON body `bodyJson`
    **/
    static public function filter(config:Config, query:Map<String,String>, bodyJson:String):Array<IIQTicket>
    {
        var tickets:Array<IIQTicket> = [];

        var url = 'https://${config.instance}/api/v1.0/tickets/';
        var postData = bodyJson;

        switch (IIQObject.netPost(config, url, postData, query))
        {
            case Success(res):
                var resJson = res.bodyAsJson;
                var ticketsJson = resJson.Items;
                var count = resJson.ItemCount;

                var i = 0;
                while (i < count)
                {
                    var itemJson = ticketsJson[i];
                    var parser = new JsonParser<IIQTicket>();
                    var ticket = parser.fromJson(Json.stringify(itemJson));
                    ticket.injectConfig(config);

                    tickets.push(ticket);
                    i++;
                }
            case Fail(error): //do nothing~
        }
        return tickets;
    }

    /**
        Creates a new ticket with provided `ticket` data and `extraTicketData`
    **/
    static public function newTicket(config:Config, ticket:IIQTicket, extraTicketData:NewTicketParams):Option<IIQTicket>
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/new';
        ticket.ticketId = "";
        var postData = extraTicketData.toJson(ticket);

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var ticketJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQTicket>();
                var ticket = parser.fromJson(Json.stringify(ticketJson));
                ticket.injectConfig(config);
                return Some(ticket);
            case Fail(error):
                // throw new Exception("Unable to read created ticket.");
                return None;
        }
    }

   /** General update of IIQTicket with new values.
        Does not update the following:
        `assets`
        `issueDescription`
        ``
        //TODO NEXT  add all of them as exceptions and special updates...
        @return None on failure to update
    **/
    public function update():Option<IIQTicket>
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId';
        var postData = toJson();

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                var ticketJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQTicket>();
                var ticket = parser.fromJson(Json.stringify(ticketJson));
                ticket.injectConfig(config);
                return Some(ticket);
            case Fail(error):
                return None;
        }
    }

    /**
        Change ticket priority level.
        1 <= LOW <= 50 
        51 <= MEDIUM <= 100
        101 <= HIGH <= 200
        CRITICAL >= 201
    **/
    public function changePriority(newPriority:Int):String
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId/priority';

        var postData = '{"Priority": $newPriority}';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                return res.bodyAsJson.Message;
            case Fail(error):
                return error.message;
        }
    }

    /**
        Assign ticket to a specified user,`newUser` and team,`newTeam`
    **/
    public function assign(?newUser:IIQUser, ?newTeam:IIQTeam):String
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId/assign';
        var postData =  '{"TicketId":"$ticketId"';

        if (newUser != null)
            postData += ', "AssignToUserId":"${newUser.userId}"';

        if (newTeam != null)
            postData += ', "AssignToTeamId":"${newTeam.teamId}"';

        postData += '}';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                return res.bodyAsJson.Message;
            case Fail(error):
                return error.message;
        }
    }

    /**
        Change Issue for this ticket.
        API reference: https://incidentiq.stoplight.io/docs/v1/904a69b59e585-change-issue
    **/
    public function changeIssue(newIssue:IIQIssue):String
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId/issue';

        var postData =  '{"TicketId":"$ticketId","IssueId":"${newIssue.issueId}"}';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                issue = newIssue;
                return res.bodyAsJson.Message;
            case Fail(error):
                return error.message;
        }
    }

    /**
        Close current ticket with a given reason by `closeId`.
        API reference: https://incidentiq.stoplight.io/docs/v1/04f7e456ded43-close-a-ticket
    **/
    public function close(closeId:CloseReasonTypeId):String
    {
        //TODO should probably explain that nothing changed...
        if(isClosed)
            return "Already closed";            

        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId/close';
        var postData =  '{"CloseReasonTypeId":"$closeId"}';

        switch (IIQObject.netPost(config, url, postData))
        {
            case Success(res):
                isClosed = true;
                return res.bodyAsJson.Message;
            case Fail(error):
                return error.message;
        }
    }

    /**
        Deletes this ticket from IIQ.
    **/
    public function delete():String
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId';

        switch (IIQObject.netDelete(config, url))
        {
            case Success(res):
                return res.bodyAsJson.Message;
            case Fail(error):
                return error.message;
        }
    }

    /**
        Undeletes this ticket from IIQ.
    **/
    public function undelete():Option<IIQTicket>
    {
        var url = 'https://${config.instance}/api/v1.0/tickets/$ticketId/undelete';

        switch (IIQObject.netPut(config, url))
        {
            case Success(res):
                var ticketJson = res.bodyAsJson.Item;
                var parser = new JsonParser<IIQTicket>();
                var ticket = parser.fromJson(Json.stringify(ticketJson));
                ticket.injectConfig(config);
                return Some(ticket);
            case Fail(error):
                return None;
        }
    }

    public function toJson():String 
    {
        return new JsonWriter<IIQTicket>(true).write(this);
    }

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Ticket/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(ticketId), ticketId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(ticketNumber), ticketNumber, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(subject), subject, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(issueDescription), issueDescription, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isClosed), isClosed, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(closedDate), closedDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(dueDate), dueDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(lastModifiedByUserDate), lastModifiedByUserDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isPastDue), isPastDue, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(ownerId), ownerId, padMax));
        if (owner != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(owner), owner.toPrettyString("Owner/", true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(forId), forId, padMax));
        if (forUser != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(forUser), forUser.toPrettyString("For/", true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationId), locationId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationDetails), locationDetails, padMax));
        if (location != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(location), location.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoomId), locationRoomId, padMax));
        if (locationRoom != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(locationRoom), locationRoom.toPrettyString(pres, true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(issueId), issueId, padMax));
        if (issue != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(issue), issue.toPrettyString(pres, true), padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isIssueConfirmed), isIssueConfirmed, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(assignedToTeamId), assignedToTeamId, padMax));
        if (assignedToTeam != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(assignedToTeam), assignedToTeam.toPrettyString(Utils.getAlias(assignedToTeam), true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(assignedToUserId), assignedToUserId, padMax));
        if (assignedToUser != null)
            buff.add(Utils.linePrint(pres + Utils.getAlias(assignedToUser), assignedToUser.toPrettyString(Utils.getAlias(assignedToUser), true), padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(workflowStepId), workflowStepId, padMax));
        // buff.add(Utils.linePrint(pres + Utils.getAlias(workflowStep), workflowStep, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(priority), priority, padMax));
        // buff.add(Utils.linePrint(pres + Utils.getAlias(priorityLevel), priorityLevel, padMax));


        //TODO loop print this?
        buff.add(Utils.linePrint(pres + Utils.getAlias(assets), assets, padMax));

        // buff.add(Utils.linePrint(pres + Utils.getAlias(tags), tags, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(sourceId), sourceId, padMax));
        // buff.add(Utils.linePrint(Utils.getAlias(closeReasonTypeId), closeReasonTypeId, padMax));
        // buff.add(Utils.linePrint(Utils.getAlias(closeReason), closeReason, padMax));

        // buff.add(Utils.linePrint(Utils.getAlias(attachments), attachments, padMax));
        if (customFieldValues != null)
        {
            for (val in customFieldValues)
                buff.add(Utils.linePrint(pres + Utils.getAlias(customFieldValues), val.toPrettyString(pres + "CustomFieldValues/", true), padMax));
        }

        buff.add(Utils.linePrint(pres + Utils.getAlias(hasSensitiveInformation), hasSensitiveInformation, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isUrgent), isUrgent, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(ticketFollowerUserIds), ticketFollowerUserIds, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(ticketFollowerTeamIds), ticketFollowerTeamIds, padMax));

        // buff.add(Utils.linePrint(pres + Utils.getAlias(userPermissions), userPermissions, padMax));
        buff.add(Utils.linePrint(pres + pres + Utils.getAlias(slaId), slaId, padMax));
        // buff.add(Utils.linePrint(pres + pres + Utils.getAlias(sla), sla, padMax));
        buff.add(Utils.linePrint(pres + pres + Utils.getAlias(hasAdminSla), hasAdminSla, padMax));
        //TODO pretty string these?
        buff.add(Utils.linePrint(pres + pres + Utils.getAlias(users), users, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(roles), roles, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locations), locations, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(locationTypes), locationTypes, padMax));
        // buff.add(Utils.linePrint(pres + Utils.getAlias(assetGroups), assetGroups, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(surveyId), surveyId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(surveyResponseId), surveyResponseId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(surveyUserId), surveyUserId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(overallSurveyRating), overallSurveyRating, padMax));

        buff.add(Utils.linePrint(pres + Utils.getAlias(parentTicketNumber), parentTicketNumber, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(subtaskCount), subtaskCount, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(subticketCount), subticketCount, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(subtasksClosed), subtasksClosed, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(hasSubticketsOpen), hasSubticketsOpen, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(hasSubticketsClosed), hasSubticketsClosed, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isSupportTicket), isSupportTicket, padMax));

        return buff.toString();
    }
}
