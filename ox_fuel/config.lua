-- Changed by BestRP, last on 2026-12-24; GPL-3.0, like the original. Original: https://github.com/overextended/ox_fuel/tree/v1.5.4 - what was changed: README.md of this folder.
-- BestRP override of overextended/ox_fuel@v1.5.4 config.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream (docs/p1/v090-fuel.md); everything else verbatim:
--   ox_target = true: the pump is used with the eye, like everything else of its kind.
--   refillValue 0.50 -> 1.0, refillTick 250 -> 200: a full tank takes 20 seconds, not 50, and one step is one percent.
--   priceTick 5 -> 2: $2 a percent, $200 a full tank; at $1,000 an hour at the wheel took more than half of an hour's pay.
--   durabilityTick 1.3 -> 2.0: a full can still gives about half a tank and not three quarters.
--   petrolCan price 1000 -> 150, refillPrice 800 -> 100: the can costs a little more than the same fuel at the pump.
if not lib.checkDependency('ox_lib', '3.22.0', true) then return end
if not lib.checkDependency('ox_inventory', '2.30.0', true) then return end

return {
	-- Get notified when a new version releases
	versionCheck = true,

	-- Enable support for ox_target
	ox_target = true,

	/*
	* Show or hide gas stations blips
	* 0 - Hide all
	* 1 - Show nearest (5000ms interval check)
	* 2 - Show all
	*/
	showBlips = 2,

	-- Total duration (ex. 10% missing fuel): 10 / 1.0 * 200 = 2 seconds

	-- Fuel refill value (every 200msec add 1%)
	refillValue = 1.0,

	-- Fuel tick time (every 200 msec)
	refillTick = 200,

	-- Fuel cost (Added once every tick)
	priceTick = 2,

	-- Can durability loss per refillTick
	durabilityTick = 2.0,

	-- Enables fuel can
	petrolCan = {
		enabled = true,
		duration = 5000,
		price = 150,
		refillPrice = 100,
	},

	---Modifies the fuel consumption rate of all vehicles - see [`SET_FUEL_CONSUMPTION_RATE_MULTIPLIER`](https://docs.fivem.net/natives/?_0x845F3E5C).
	globalFuelConsumptionRate = 10.0,

	-- Gas pump models
	pumpModels = {
		`prop_gas_pump_old2`,
		`prop_gas_pump_1a`,
		`prop_vintage_pump`,
		`prop_gas_pump_old3`,
		`prop_gas_pump_1c`,
		`prop_gas_pump_1b`,
		`prop_gas_pump_1d`,
	}
}
