// Look up each nearby flight's route by callsign (adsbdb, keyless); the screen shows origin → destination.
async function run(input) {
  const home = input.trmnl.plugin_settings.custom_fields_values.location.split(",").map(Number);
  const km = (s) =>
    Math.hypot(
      (s[6] - home[0]) * 111,
      (s[5] - home[1]) * 111 * Math.cos((home[0] * Math.PI) / 180),
    );
  const near = (input.states || [])
    .filter((s) => !s[8] && s[1] && s[1].trim() && s[5] != null && s[6] != null)
    .map((s) => ({ call: s[1].trim().toUpperCase(), d: km(s) }))
    .sort((a, b) => a.d - b.d)
    .slice(0, 3); // the sandbox runs fetches one at a time (~1 s each) within a 5 s limit
  const routes = {};
  await Promise.all(
    near.map(async ({ call }) => {
      try {
        const res = await fetch("https://api.adsbdb.com/v0/callsign/" + encodeURIComponent(call));
        if (!res.ok) return;
        const route = (await res.json())?.response?.flightroute;
        if (route?.origin && route?.destination) {
          routes[call] = {
            from: route.origin.iata_code,
            from_city: route.origin.municipality,
            to: route.destination.iata_code,
            to_city: route.destination.municipality,
          };
        }
      } catch (e) {
        /* unknown callsign: show the flight without a route */
      }
    }),
  );
  input.routes = routes;
  input.lon_km = 111.2 * Math.cos((home[0] * Math.PI) / 180);
  return input;
}
