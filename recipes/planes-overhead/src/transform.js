// The planes in the air, nearest first; the closest three get a route by callsign (adsbdb, keyless).
async function run(input) {
  const [lat, lon] = input.trmnl.plugin_settings.custom_fields_values.location
    .split(",")
    .map(Number);
  const km = (y, x) => Math.hypot(y - lat, (x - lon) * Math.cos((lat * Math.PI) / 180)) * 111.2;
  if (!input.time) return { planes: null };
  const planes = (input.states || [])
    .filter((s) => !s[8] && s[5] != null && s[6] != null)
    .map((s) => ({
      call: (s[1]?.trim() || s[0]).toUpperCase(),
      km: Math.round(km(s[6], s[5]) * 10) / 10,
      feet: s[7] == null ? null : Math.round(s[7] * 0.3281) * 10,
    }))
    .sort((a, b) => a.km - b.km);
  // The sandbox runs fetches one at a time (~1 s each) within a 5 s limit.
  for (const plane of planes.slice(0, 3)) {
    try {
      const res = await fetch(
        "https://api.adsbdb.com/v0/callsign/" + encodeURIComponent(plane.call),
      );
      const route = (await res.json())?.response?.flightroute;
      if (!route?.origin || !route?.destination) continue;
      const away = [route.origin, route.destination].map((a) => km(a.latitude, a.longitude));
      // Name the end of the trip that is further from here.
      const from = away[0] > away[1];
      const airport = from ? route.origin : route.destination;
      Object.assign(plane, {
        way: from ? "From" : "To",
        city: airport.municipality,
        code: airport.iata_code,
        airline: route.airline?.name,
      });
    } catch (e) {
      /* unknown callsign: show the flight without a route */
    }
  }
  return { planes };
}
