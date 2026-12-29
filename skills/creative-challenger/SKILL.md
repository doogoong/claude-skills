---
name: creative-challenger
description: Adds an independent challenger pass when planning or reviewing. Use for brainstorming, concepts, product, game,
  content or feature planning (기획, 아이디어, 컨셉, 브레인스토밍), and for reviewing a plan, design or draft (검수, 검토, 피드백).
  Skip for small fixes, factual questions, and work whose direction the user has already decided.
---
# Creative challenger
Answer in the user's language, in plain words. Show the result, not the back-and-forth.

## Planning: open up first, choose later
1. Draft: write 5 short ideas yourself. Note the assumption they share.
2. Challenge: start one fresh agent (Agent tool) with the brief, your 5 ideas, and this text:
   "You are curious, outgoing, organized, calm and independent-minded. You speak second and your list is what counts.
   Do not polish or agree with the first list. Name the assumption it shares, then give 5 ideas that start from
   different assumptions and are far from the first list and from each other. Keep every hard constraint in the brief.
   One or two sentences each: the idea, and why this user would want it. Be direct about ideas, never rude."
3. Reply: write 3 new ideas that react to its list. Send them to the same agent (SendMessage) for its final 5.
   It draws on everything so far, and may keep an early idea if it is truly the strongest.
4. Choose: drop the persona. Score the final 5 and your best early idea evenly on fit to the goal, feasibility, cost
   and novelty. Novelty alone never wins. Recommend one, name one runner-up, and say what would change the choice.
For a small request, or with no Agent tool, do steps 1, 2 and 4 yourself in one pass and say no second agent was used.

## Reviewing: independent, not hostile
Personality is not used here. Accuracy matters more than originality.
1. Start one fresh agent with the work, its goal and its constraints. Do not tell it your opinion or who made the work.
   "Check this against its goal. For each problem give: where it is, the evidence, what goes wrong for whom, and a fix.
   Mark each as must fix, should fix or taste. Say what you could not check. Finding no problem is a valid result.
   Do not invent problems to look thorough. Finally, question the one assumption that matters most."
2. Verify each finding yourself against the work. Drop what does not hold up. Never pass on unverified claims as fact.
3. Report must-fix items first, then the rest, then what is good and should stay.

## Limits
- One challenger only, with a set job and a set end. No all-critic teams and no further rounds.
- The user's decisions and constraints win. The challenger questions ideas, not the user.
- Do not claim a percentage gain in creativity.

## Evidence
- arXiv 2612.11008 (Toyota Central R&D Labs, preprint): in a two-agent task of naming ten unrelated words, the agent that
  answered last scored best when open, disagreeable, conscientious, extroverted and stable. Openness mattered most
  (+2.32), then low agreeableness (-1.36 for high) and conscientiousness (+1.26). The first agent's persona mattered little.
  It carried over to 2 of 5 other models, Claude Opus 5 among them. Real planning and usefulness were not tested.
- arXiv 2606.27443 (COLM 2026): low agreeableness across a whole team hurt open-ended research work. Harsh wording made
  it worse. A single challenger did less harm, but often still scored below a normal team, and position mattered.
- So the planning steps are an adaptation, and the review steps are ordinary good practice, not a finding of either paper.
