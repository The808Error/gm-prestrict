# gm-prestrict
A simple restriction addon for GMod

NOTE: The actual restriction stuff is done. The menu is not, so it isnt loaded for now.

Currently, you must create a file at `data/prestrict_config.json` following the format below:
```json
{
	"Limits": {
		"user": {
			"props": 100,
			"sents": 10,
			"effects": 10,
			"vehicles": 5,
			"ragdolls": 1,
			"npcs": 0
		}
	},
	"Restrictions": {
		"user": {
			"sents": {},
			"sweps": {},
			"npcs": {},
			"tools": {
				"weld": true,
				"rope": true
			}
		}
	}
}
```

This config limits anyone with the `user` usergroup to only be allowed to spawn `100` props, `10` sents, `10` effects, `5` vehicles, `1` ragdoll, and `0` npcs. The `Restrictions` table blocks anyone with the `user` usergroup from using the `weld` and `rope` tool. If you want to apply limits/restrictions to more usergroups, then create another table in either `Limits` or `Restrictions` with the name of the usergroup. `user`/`admim`/`superadmin`, etc.
