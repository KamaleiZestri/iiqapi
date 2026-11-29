# IIQ API

A library to access [Incident IQ]() data.

Install with `haxelib git iiqapi https://github.com/KamaleiZestri/iiqapi`


## Dependencies: 
Defined in `justfile` under `haxeDeps`:

haxelib install json2object

haxelib git http https://github.com/KamaleiZestri/unpromised-http 

haxelib git cookiegrabber https://github.com/KamaleiZestri/cookiegrabber



<!--TODO explain the command structure here -->
<!-- `iiq [IIQOBJECT] [IIQCOMMAND] --options`

- IIQ tier options
	- `config`: sets config file loc. otherwise system default
	- `token`
	- `site`
	- `set-token`: sets value in "config" file.
	- `set-site`

 
- IIQOBJECT (team, ticket, asset, etc) tier options
	`json`: forces command output to json instead of normal
  - `uid`: force command output to just be uid of object. allows for piping. 

- each object gets its own unique set of IIQCOMMANDs and options. -->