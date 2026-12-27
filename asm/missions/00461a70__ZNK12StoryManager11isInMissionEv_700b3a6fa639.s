/* _ZNK12StoryManager11isInMissionEv
 * StoryManager::isInMission() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29505
 * Address: 0x00461a70  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 29505
 * Status: analysis listing
 */

00461a70 <_ZNK12StoryManager11isInMissionEv>:
  461a70:	e92d4010 	push	{r4, lr}
  461a74:	e5900004 	ldr	r0, [r0, #4]
  461a78:	e3500000 	cmp	r0, #0	; 0x0
  461a7c:	08bd8010 	popeq	{r4, pc}
  461a80:	eb05ad04 	bl	5cce98 <_ZNK7Mission8getStateEv>
  461a84:	e2500000 	subs	r0, r0, #0	; 0x0
  461a88:	13a00001 	movne	r0, #1	; 0x1
  461a8c:	e8bd8010 	pop	{r4, pc}
