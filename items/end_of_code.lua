---This file exists solely to be loaded after all other code in my mod has run.



---This makes the auto register functional with Gold Fusions and Legendary Fusions.

auto_register(TsunamiAutoRegister)


---This registers every card that can fuse with Splash to a table.
Tsunami.splash_materials = {}
G.E_MANAGER:add_event(Event({
	blockable = true,
	blocking = false,
	func = function()
		Tsunami.collect_materials("j_splash", Tsunami.splash_materials)
		return true
	end
}))

---This registers every card that can fuse with Splash to a table, but respects the Exclusionlist table.
Tsunami.register_splash_fusions()


---This has to be here for the gradient color to work. Don't ask me why. I have no idea.
SMODS.Rarity {
	key = "tsun_gold_legendary",
	default_weight = 0,
	badge_colour = SMODS.Gradients.tsun_gradient_gold,
	pools = { ["Joker"] = false },
	get_weight = function(self, weight, object_type)
		return weight
	end,
}
