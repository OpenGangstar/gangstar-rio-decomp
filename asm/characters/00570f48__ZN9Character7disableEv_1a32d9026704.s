/* _ZN9Character7disableEv
 * Character::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2108
 * Address: 0x00570f48  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2108
 * Status: analysis listing
 */

00570f48 <_ZN9Character7disableEv>:
  570f48:	e92d4010 	push	{r4, lr}
  570f4c:	e1a04000 	mov	r4, r0
  570f50:	ebf96ca7 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  570f54:	e3500000 	cmp	r0, #0	; 0x0
  570f58:	08bd8010 	popeq	{r4, pc}
  570f5c:	e3a01000 	mov	r1, #0	; 0x0
  570f60:	e1a00004 	mov	r0, r4
  570f64:	eb000a31 	bl	573830 <_ZN9Character15reparentToWorldEb>
  570f68:	e1a00004 	mov	r0, r4
  570f6c:	ebf96c6c 	bl	3cc124 <_ZN11LevelObject7disableEv>
  570f70:	e1a00004 	mov	r0, r4
  570f74:	e5943000 	ldr	r3, [r4]
  570f78:	e1a0e00f 	mov	lr, pc
  570f7c:	e593f0cc 	ldr	pc, [r3, #204]
  570f80:	e1a00004 	mov	r0, r4
  570f84:	e8bd4010 	pop	{r4, lr}
  570f88:	eaf97671 	b	3ce954 <_ZN11LevelObject15updateParticlesEv>
