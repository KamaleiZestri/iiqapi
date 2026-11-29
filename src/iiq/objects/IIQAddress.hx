package iiq.objects;


class IIQAddress
{
    /**UID Value**/
    @:alias("AddressId") public var addressId:String; 
    @:alias("SiteId") public var siteId:String; 
    @:alias("Street1") public var street1:String; 
    @:alias("Street2") public var street2:String; 
    @:alias("City") public var city:String; 
    @:alias("State") public var state:String; 
    @:alias("Zip") public var zip:String; 
    @:alias("Country") public var country:String; 
    @:alias("Latitude") public var latitude:Float;
    @:alias("Longitude") public var longitude:Float;
    @:alias("IsDeleted") public var isDeleted:Bool = false;
    @:alias("CreatedDate") public var createdDate:String;
    @:alias("ModifiedDate") public var modifiedDate:String;

    public function toPrettyString(?header:String = "", ?pre:Bool = false):String
    {
        var pres = (pre) ? header + "Address/" : header + "";
        var padMax = 25;
        var buff = new StringBuf();

        buff.add(Utils.linePrint(pres + Utils.getAlias(addressId), addressId, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(street1), street1, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(street2), street2, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(city), city, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(state), state, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(zip), zip, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(country), country, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(latitude), latitude, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(longitude), longitude, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(isDeleted), isDeleted, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(createdDate), createdDate, padMax));
        buff.add(Utils.linePrint(pres + Utils.getAlias(modifiedDate), modifiedDate, padMax));

        return buff.toString();
    }
}
