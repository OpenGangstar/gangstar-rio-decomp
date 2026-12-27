/* _ZN3NPC9OnDespawnEv
 * NPC::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23268
 * Address: 0x004a9228  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23268
 * Status: analysis listing
 */

004a9228 <_ZN3NPC9OnDespawnEv>:
  4a9228:	e92d4010 	push	{r4, lr}
  4a922c:	e5903000 	ldr	r3, [r0]
  4a9230:	e1a04000 	mov	r4, r0
  4a9234:	e1a0e00f 	mov	lr, pc
  4a9238:	e593f140 	ldr	pc, [r3, #320]
  4a923c:	e3500000 	cmp	r0, #0	; 0x0
  4a9240:	0a000005 	beq	4a925c <_ZN3NPC9OnDespawnEv+0x34>
  4a9244:	e5943000 	ldr	r3, [r4]
  4a9248:	e1a00004 	mov	r0, r4
  4a924c:	e1a0e00f 	mov	lr, pc
  4a9250:	e593f140 	ldr	pc, [r3, #320]
  4a9254:	e1a01004 	mov	r1, r4
  4a9258:	eb05db1c 	bl	61fed0 <_ZN7Vehicle14removeOccupantEP9Character>
  4a925c:	e1a00004 	mov	r0, r4
  4a9260:	eb032a77 	bl	573c44 <_ZN9Character9OnDespawnEv>
  4a9264:	e5943b18 	ldr	r3, [r4, #2840]
  4a9268:	e3530000 	cmp	r3, #0	; 0x0
  4a926c:	ba000005 	blt	4a9288 <_ZN3NPC9OnDespawnEv+0x60>
  4a9270:	ebfb9eae 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4a9274:	e2841eb2 	add	r1, r4, #2848	; 0xb20
  4a9278:	e3a02101 	mov	r2, #1073741824	; 0x40000000
  4a927c:	eb026090 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4a9280:	e3e03000 	mvn	r3, #0	; 0x0
  4a9284:	e5843b18 	str	r3, [r4, #2840]
  4a9288:	e1a00004 	mov	r0, r4
  4a928c:	e3a01000 	mov	r1, #0	; 0x0
  4a9290:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4a9294:	e8bd4010 	pop	{r4, lr}
  4a9298:	eafffd14 	b	4a86f0 <_ZN3NPC14setTransparentEbf>
