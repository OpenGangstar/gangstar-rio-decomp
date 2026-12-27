/* _ZN12PhysicTweaksD0Ev
 * PhysicTweaks::~PhysicTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10983
 * Address: 0x00413978  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10983
 * Status: analysis listing
 */

00413978 <_ZN12PhysicTweaksD0Ev>:
  413978:	e59f302c 	ldr	r3, [pc, #44]	; 4139ac <_ZN12PhysicTweaksD0Ev+0x34>
  41397c:	e59f202c 	ldr	r2, [pc, #44]	; 4139b0 <_ZN12PhysicTweaksD0Ev+0x38>
  413980:	e08f3003 	add	r3, pc, r3
  413984:	e92d4010 	push	{r4, lr}
  413988:	e7932002 	ldr	r2, [r3, r2]
  41398c:	e1a04000 	mov	r4, r0
  413990:	e2822008 	add	r2, r2, #8	; 0x8
  413994:	e5802000 	str	r2, [r0]
  413998:	eb13ec4d 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  41399c:	e1a00004 	mov	r0, r4
  4139a0:	ebfde32f 	bl	38c664 <_ZdlPv>
  4139a4:	e1a00004 	mov	r0, r4
  4139a8:	e8bd8010 	pop	{r4, pc}
  4139ac:	00a71b24 	.word	0x00a71b24
  4139b0:	00003e54 	.word	0x00003e54
