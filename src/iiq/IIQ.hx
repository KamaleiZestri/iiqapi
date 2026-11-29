package iiq;

import haxe.Exception;
import haxe.ds.Option;
import iiq.objects.IIQAsset;
import iiq.objects.IIQFee;
import iiq.objects.IIQFeeLineItemType;
import iiq.objects.IIQLocation;
import iiq.objects.IIQTeam;
import iiq.objects.IIQTicket;
import iiq.objects.IIQUser;
import iiq.structs.FilterParams;
import iiq.structs.NewTicketParams;

class IIQ
{
    private var config:Config;
   

    public function new(config:Config)
    {
        this.config = config;
    }

    /**
        Safely wrapped version IIQUser.search()
    **/
    public function getUser(id:String):Option<IIQUser>
    {
        var user:IIQUser;
        try
        {
            user =  IIQUser.search(config, id)[0];
            if (user == null)
                throw new Exception('No valid users found for tag "$id".');
        } catch (e)
        {
            trace(e);
            return None;
        }
        return Some(user);
    }

    public function getSelf()
    {
        return IIQUser.getSelf(config);
    }

    /**
        Use IIQ's /search/ endpoint to find a given asset by `tag`
    **/
    public function getAsset(tag:String):Option<IIQAsset>
    {
        var asset:IIQAsset;
        try
        {
            asset = IIQAsset.search(config, tag)[0];
            if (asset == null)
                throw new Exception('No valid assets found for tag "$tag".');
        }
        catch (e)
        {
            trace(e);
            return None;
        }
        return Some(asset);
    }

    public function getAssetByUID(uid:String)
    {
        return IIQAsset.lookup(config, uid);
    }

    public function getAssetsByRoom(locationRoomUid:String)
    {
        return IIQAsset.getByRoom(config,locationRoomUid);
    }

    /**
        Safely wrapped version IIQTicket.search()
    **/
    public function getTicket(number:String):Option<IIQTicket>
    {
        var ticket:IIQTicket;
        try 
        {
            ticket = IIQTicket.search(config, number)[0];
            if (ticket == null)
                throw new Exception('No valid tickets found for "$number".');
        }
        catch (e)
        {
            trace(e);
            return None;
        }
        return Some(ticket);
    }

    /**
        Safely wrapped version IIQTeam.search()
    **/
    public function getTeam(name:String):Option<IIQTeam>
    {
        var team:IIQTeam;
        try 
        {
            team = IIQTeam.search(config, name)[0];
            if (team == null)
                throw new Exception('No valid teams found for name "$name".');
        }
        catch (e)
        {
            trace(e);
            return None;
        }
        return Some(team);
    }

    /**
        Safely wrapped version IIQLocation.search()
    **/
    public function getLocation(name:String):Option<IIQLocation>
    {
        var location:IIQLocation;
        try 
        {
            location = IIQLocation.search(config, name)[0];
            if (location == null)
                throw new Exception('No valid location found for name "$name".');
        }
        catch (e)
        {
            trace(e);
            return None;
        }
        return Some(location);
    }

    public function getLocationByUID(uid:String)
    {
        return IIQLocation.lookup(config, uid);
    }

    /**
        Provides an new ticket based on provided `ticketData`
    **/
    public function generateNewTicket(ticketData:IIQTicket, extraTicketData:NewTicketParams):Option<IIQTicket>
    {
        return IIQTicket.newTicket(config, ticketData, extraTicketData);
    }

    public function userFilter(filter:FilterParams):Array<IIQUser>
    {
        return IIQUser.filter(config,filter.toQueryString(),filter.toJson());
    }

    public function assetFilter(filter:FilterParams):Array<IIQAsset>
    {
        return IIQAsset.filter(config,filter.toQueryString(),filter.toJson());
    }

    public function ticketFilter(filter:FilterParams):Array<IIQTicket>
    {
        return IIQTicket.filter(config,filter.toQueryString(),filter.toJson());
    }
    /**
        Get fee based on it's UID.
    **/
    public function getFee(uid:String):Option<IIQFee>
    {
        var fee:IIQFee;
        try
        {
            fee = IIQFee.search(config, [uid])[0];
            if (fee == null)
                throw new Exception('No valid assets found for tag "$uid".');
        }
        catch (e)
        {
            trace(e);
            return None;
        }
        return Some(fee);
    }

    public function getFees(ids:Array<String>, userIds:Array<String>, assetIds:Array<String>)
    {
        return IIQFee.search(config, ids, userIds, assetIds);
    }

    public function getFeeTypes():Array<IIQFeeLineItemType>
    {
        return IIQFeeLineItemType.search(config);
    }
}
