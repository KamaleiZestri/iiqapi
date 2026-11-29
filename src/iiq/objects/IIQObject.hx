package iiq.objects;

import Type;
import http.ContentTypes;
import http.HttpClient;
import http.HttpOption;
import http.StandardHeaders;

using StringTools;
using iiq.Utils;

abstract class IIQObject
{
    @:jignored private var config:Config;
  
    public function new(config:Config = null)
    {
        injectConfig(config);
    }

    /**
        Injects `IIQObject`'s config into any of it's sub `IIQObject`s
    **/
    public function injectConfig(config:Config):Void
    {
        this.config = config;
    }

    private static function defaultClient(config:Config):HttpClient
    {
        var client = new HttpClient();
        var defHeaders = new Map<String,String>();
        defHeaders[StandardHeaders.Authorization] = 'Bearer ${config.key}';
        defHeaders[StandardHeaders.ContentType] = ContentTypes.ApplicationJson;
        if (config.productId != "")
            defHeaders["Productid"] = config.productId;
        client.defaultRequestHeaders = defHeaders;
        
        return client;
    }

    /**
        Make a post request with body "postData" to URL "url". Returns the response.
    **/
    public static function netPost(config:Config, url:String, postData:String, ?queryParams:Map<String, String> = null):HttpOption
    {
        return defaultClient(config).post(url, postData, queryParams ,null);
    }

    /**
        Make a GET request with to URL "url". Returns the json response.
    **/
    public static function netGet(config:Config, url:String):HttpOption
    {
        return defaultClient(config).get(url,null,null);
    }
    
    /**
        Make a DELETE request with to URL "url". Returns the json response.
    **/
    public static function netDelete(config:Config, url:String):HttpOption
    {
        return defaultClient(config).delete(url,null,null);
    }

    /**
        Make a PUT request with to URL "url". Returns the json response.
    **/
    public static function netPut(config:Config, url:String):HttpOption
    {
        return defaultClient(config).put(url,null,null);
    }

    /**
        Prints all variables (except those in `exclude`) in current object to JSON format.
        Appends any text in `include` as if each item is a line of JSON.
    **/
    abstract public function toJson():String;
    //https://github.com/elnabo/json2object/issues/94

    /**
        `header` to add infront of alias. Cascades from caller.
        `pre` decides to add called object's header after this one.
    **/
    abstract public function toPrettyString(?header:String="", ?pre:Bool = false):String;

    public function toString():String
    {
        var classType = Type.getClass(this);
        var buff = new StringBuf();

        for (variableName in Type.getInstanceFields(classType))
        {
            var variable = Type.typeof(Reflect.field(this, variableName));

            switch (variable)
            {
                case TClass(String): buff.add('${variableName.camelToPascal()}: ${Reflect.field(this, variableName)}\n');
                case TInt: buff.add('${variableName.camelToPascal()}:  ${Reflect.field(this, variableName)}\n');
                case TBool: buff.add('${variableName.camelToPascal()}: ${Reflect.field(this, variableName)}\n');
                case TObject: buff.add('${variableName.camelToPascal()}: ${Reflect.field(this, variableName)}\n');
                case TClass(c): buff.add('${variableName.camelToPascal()}: ${Reflect.field(this, variableName).toString()}\n');
                case _: 
            }
        }

        return buff.toString();
    }
}
