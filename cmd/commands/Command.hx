package commands;

import iiq.Config;

abstract class Command 
{
    abstract public function execute(config:Config, identifier:String, args:Array<String>):Void;
}