/* _ZNK18WantedLevelManager10isAffectedERK11LevelObject
 * WantedLevelManager::isAffected(LevelObject const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1031
 * Address: 0x00451bdc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 1031
 * Status: analysis listing
 */

00451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>:
  451bdc:	e92d4010 	push	{r4, lr}
  451be0:	e5d0306c 	ldrb	r3, [r0, #108]
  451be4:	e3530000 	cmp	r3, #0	; 0x0
  451be8:	13a00001 	movne	r0, #1	; 0x1
  451bec:	18bd8010 	popne	{r4, pc}
  451bf0:	e1a00001 	mov	r0, r1
  451bf4:	ebfde788 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  451bf8:	e2200001 	eor	r0, r0, #1	; 0x1
  451bfc:	e6ef0070 	uxtb	r0, r0
  451c00:	e8bd8010 	pop	{r4, pc}
