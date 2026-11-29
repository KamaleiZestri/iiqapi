package iiq;

import CookieJar;
import sys.io.File;

using iiq.Utils;

class Config
{
    /** The IIQ JWT **/
    public var key:String;
    /** The IIQ instance, such as "test.incidentiq.com" **/
    public var instance:String;
    /** Required to search for IIQFees **/
    public var productId:String;
    /** A specific concat of environment cookies used to update IIQFees **/
    public var feetoken:String;

    public function new(instance:String, key:String = "", productId = "", feetoken = "")
    {
        this.key = key;
        this.productId = productId;
        this.instance = instance;
        this.feetoken = feetoken;
    }

    /** 
        Import `Config` from cookies of the  browser `name`. 
        @param instance domain of IIQ instance cookies
    **/
    public static function fromBrowser(name:String, instance:String):Config
    {
        var jar = CookieGrabber.grabCookies(Browsers.getBrowserName(name));
        return fromJar(jar, instance);
    }

    /**
        Import `Config` from cookies in a Netscape formatted file at `fileLoc`
        @param instance domain of IIQ instance cookies
    **/
    public static function fromFile(fileLoc:String, instance:String):Config
    {
        var jar = CookieJar.parseNetScapeString(File.getContent(fileLoc));
        return fromJar(jar, instance);
    }

    public static function fromJar(jar:CookieJar, instance:String):Config
    {
        var key = "";
        var productId = "";
        var feeToken = "";

        switch(jar.getCookie("incidentiq.jwt", ".incidentiq.com"))
        {
            case Some(cookie): key = cookie.value;
            case None:
        }
        switch(jar.getCookie("spark.productid", instance))
        {
            case Some(cookie): productId = cookie.value;
            case None:
        }
        try
        {
            var ai_user = jar.getCookie("ai_user", instance).extract(Some(v) => v).value;
            var ga = jar.getCookie("_ga", ".incidentiq.com" ).extract(Some(v) => v).value;
            var sparksiteid = jar.getCookie("spark.siteid", instance).extract(Some(v) => v).value;
            var sparkauthenticatedby = jar.getCookie("spark.authenticatedby", instance).extract(Some(v) => v).value;
            var sparkhelpauth = jar.getCookie("spark.helpauth", ".incidentiq.com").extract(Some(v) => v).value;
            var incidentiquserid = jar.getCookie("incidentiq.userid", ".incidentiq.com").extract(Some(v) => v).value;
            var sparkclient = jar.getCookie("spark.client", instance).extract(Some(v) => v).value;
            var sparkportal = jar.getCookie("spark.portal", instance).extract(Some(v) => v).value;
            var intercomdevice = jar.getCookie("intercom-device-id-wgu0e1xc", ".incidentiq.com").extract(Some(v) => v).value;
            var gid = jar.getCookie("_gid", ".incidentiq.com" ).extract(Some(v) => v).value;
            var aptsid = jar.getCookie("apt.sid", ".incidentiq.com").extract(Some(v) => v).value;
            var sparkuserid = jar.getCookie("spark.userid", instance).extract(Some(v) => v).value;
            var sparktoken = jar.getCookie("spark.token", instance).extract(Some(v) => v).value;
            var xsrftoken = jar.getCookie("XSRF-TOKEN", instance).extract(Some(v) => v).value;
            var aptuid = jar.getCookie("apt.uid", ".incidentiq.com").extract(Some(v) => v).value;
            var intercomsession = jar.getCookie("intercom-session-wgu0e1xc", ".incidentiq.com").extract(Some(v) => v).value;
            var ai_session = jar.getCookie("ai_session", instance).extract(Some(v) => v).value;

            feeToken = 'ai_user=$ai_user; _ga=$ga; spark.siteid=$sparksiteid; ' + 
                'spark.authenticatedby=$sparkauthenticatedby; spark.helpauth=$sparkhelpauth; ' + 
                'incidentiq.userid=$incidentiquserid; spark.productid=$productId; ' + 
                'spark.client=$sparkclient; spark.portal=$sparkportal; ' +
                'intercom-device-id-wgu0e1xc=$intercomdevice; _gid=$gid; apt.sid=$aptsid; ' + 
                'spark.userid=$sparkuserid; spark.token=$sparktoken; XSRF-TOKEN=$xsrftoken; ' + 
                'incidentiq.jwt=$key; apt.uid=$aptuid; ' + 
                'intercom-session-wgu0e1xc=$intercomsession; ai_session=$ai_session';
        }
        catch (e) {}

        return new Config(instance, key, productId, feeToken);
    }
}
