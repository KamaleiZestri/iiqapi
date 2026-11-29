package iiq.structs;

import iiq.objects.IIQAsset;
import iiq.objects.IIQLocation;
import iiq.objects.IIQRole;
import iiq.objects.IIQUser;

class ExampleFacets
{
    private static final NULLUID = "00000000-0000-0000-0000-000000000000"; 

    //TODO does this work just for assets? what about user and tickets?
    static public function filterUser(user:IIQUser):FacetParams
    {
        var facet = new FacetParams();
        facet.facet = "user";
        facet.id = user.userId;
        return facet;
    }

    /**
        Works on Assets.
        Does not work on Users.
    **/
    static public function filterSchoolIdNumber(schoolid:String):FacetParams
    {
        var facet = new FacetParams();

        facet.facet = "schoolidnumber";
        facet.id = NULLUID;
        facet.value = schoolid;

        return facet;
    }

    static public function filterAsset(asset:IIQAsset):FacetParams
    {
        var facet = new FacetParams();

        facet.facet = "AssetTag";
        facet.id = asset.assetId;
        facet.name = asset.assetTag;

        return facet;
    }

    static public function filterLocation(loc:IIQLocation):FacetParams
    {
        var facet = new FacetParams();

        facet.facet = "location";
        facet.name = loc.name;
        facet.id = loc.locationId;

        return facet;
    }

    /** 
        Filters by user grade level 
    **/
    static public function filterGrade(grade:String)
    {
        var facet = new FacetParams();
        facet.facet = "grade";
        facet.name = grade;
        facet.id = NULLUID;
        return facet;
    }

    static public function filterRole(role:IIQRole)
    {
        var facet = new FacetParams();
        facet.facet = "role";
        facet.facetName = "Role";
        facet.name = role.name;
        facet.id = role.roleId;
        facet.groupByName = "Role";
        return facet;
    }

    static public function assetOwnerLocationMismatch()
    {
        var facet = new FacetParams();
        facet.facet = "ownerlocationmismatch";
        facet.id = NULLUID;
        facet.value = "no";
        return facet;
    }

    /**
        Filters assets to have a last verification within the date range.
    **/
    static public function filterByVerificationDate(startDate:Date, endDate:Date)
    {
        var startDate = DateTools.format(startDate, "%m/%d/%Y");
        var endDate = DateTools.format(endDate, "%m/%d/%Y");

        var facet = new FacetParams();
        facet.facet = "assetlastverificationdatetime";
        facet.name = 'dateRange:$startDate-$endDate';
        facet.value = facet.name;
        return facet;
    }

    
    //TODO add more examples ... 
}
