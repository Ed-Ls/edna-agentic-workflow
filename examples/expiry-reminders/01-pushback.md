# Pushback: expiry notifications

*Mode: explore. Eight questions, condensed here to the ones that mattered.*

---

**Edna**: So the idea is: notify people when an item they track is about to expire, so they eat it instead of throwing it away. Right?

**Dev**: Yes.

**Edna**: How many items have an expiry date today?

**Dev**: ...Let me check. 31% of items. The field is optional.

**Edna**: So for two thirds of the shelf, there's nothing to notify about. What happens if we do nothing about that?

**Dev**: The feature looks broken for most people. OK, the date entry needs to get easier too. A quick "in 3 days / 1 week / 1 month" picker maybe.

**Edna**: Who asked for notifications, specifically?

**Dev**: Nobody, really. Support gets "I forgot about my yogurt" complaints, around a dozen a month.

**Edna**: Does it need to be push? That's a permission prompt, a service worker, and a platform per OS.

**Dev**: Honestly, a "use soon" list on the home screen plus one weekly email would cover it.

**Edna**: What does "about to expire" mean for a jar of honey vs fresh fish?

**Dev**: Hm. Fixed 3 days is fine for v1. Per-category rules later.

---

## Pushback recap: expiry notifications

**Held**: the problem is real (support volume, food waste is the app's whole pitch).
**Broke**: push notifications. No one asked, high cost. Replaced by a "use soon" list + a weekly email.
**Open**: date entry friction (31% coverage). Time zones for "in 3 days". Email opt-in rules.
**Next**: ready for `prd`, with the quick date picker in scope.
