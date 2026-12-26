// Key each Home Assistant state by its entity ID, and keep the history list if there is one.
function run(input) {
  const responses = Object.values(input);
  const failed = responses.find((r) => r?.error === true);
  // Fail only when every state did, such as on a rejected token.
  if (failed && !responses.some((r) => r?.entity_id)) throw new Error(failed.message);
  return {
    states: Object.fromEntries(responses.filter((r) => r?.entity_id).map((r) => [r.entity_id, r])),
    history: responses.find((r) => Array.isArray(r?.data))?.data ?? [],
  };
}
