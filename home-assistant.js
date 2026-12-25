// Key each Home Assistant state by its entity ID, and keep the history list if there is one.
function run(input) {
  const responses = Object.values(input);
  return {
    states: Object.fromEntries(responses.filter((r) => r?.entity_id).map((r) => [r.entity_id, r])),
    history: responses.find((r) => Array.isArray(r?.data))?.data ?? [],
  };
}
