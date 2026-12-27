/* _ZN22RandomEncounterManager4StopEb
 * RandomEncounterManager::Stop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33373
 * Address: 0x00482874  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 33373
 * Status: analysis listing
 */

00482874 <_ZN22RandomEncounterManager4StopEb>:
  482874:	e3510000 	cmp	r1, #0	; 0x0
  482878:	e92d4010 	push	{r4, lr}
  48287c:	e1a04000 	mov	r4, r0
  482880:	0a000000 	beq	482888 <_ZN22RandomEncounterManager4StopEb+0x14>
  482884:	ebfffed8 	bl	4823ec <_ZN22RandomEncounterManager16despawnEncounterEv>
  482888:	eb00f80a 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  48288c:	e3a01000 	mov	r1, #0	; 0x0
  482890:	e1a03001 	mov	r3, r1
  482894:	e1a02001 	mov	r2, r1
  482898:	eb00efb1 	bl	4be764 <_ZN8SpawnMgr7ReserveEiii>
  48289c:	e3a03001 	mov	r3, #1	; 0x1
  4828a0:	e5c43010 	strb	r3, [r4, #16]
  4828a4:	e8bd8010 	pop	{r4, pc}
