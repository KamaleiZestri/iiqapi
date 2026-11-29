package iiq;

import haxe.macro.Context;
import haxe.macro.Expr;

using StringTools;
using haxe.macro.Tools;


class Utils
{
    /**
        Convert a `camelCase` string into `PascalCase`
    **/
    public static function camelToPascal(camel:String):String
    {
        var firstLetter = camel.charAt(0);
        return firstLetter.toUpperCase() + camel.substr(1, camel.length);
    }

    public static function linePrint(alias:String, x:Dynamic, padTo:Int = 1):String
    {
        if (x == null)
            return "";
        var buff = new StringBuf();

        buff.add("\n");
        buff.add(alias.rpad(" ", padTo));
        buff.add(" : ");
        buff.add(x);
        
        return buff.toString();
    }

    public static macro function extract(value:ExprOf<EnumValue>, pattern:Expr):Expr 
    {
        switch (pattern) 
        {
        case macro $a => $b:
            return macro switch ($value) 
            {
                case $a: $b;
                default: throw "no match";
            }
        default:
            throw new Error("Invalid enum value extraction pattern", pattern.pos);
        }
    }

    public static macro function getAlias(variable:Expr):Expr
    {
        var type = Context.getLocalType();
        var fields = [];

        switch (type)
        {
            case TInst(cl, _):
                var fields = cl.get().fields.get();
                var selfield;
                for (field in fields)
                {
                    if (field.name == variable.toString())
                        selfield = field;
                }

                var metavars = selfield.meta.extract(":alias");

                switch (metavars[0].params[0].expr)
                {
                    case EConst(CString(s)): return macro $v{s};
                    default: //do nothing~
                }
            case _:
        }
        return macro $v{variable};
    }
}
