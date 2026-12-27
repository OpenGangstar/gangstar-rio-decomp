/* _ZN9Character12stopShootingEv
 * Character::stopShooting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12249
 * Address: 0x00579748  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12249
 * Status: analysis listing
 */

00579748 <_ZN9Character12stopShootingEv>:
  579748:	e92d4070 	push	{r4, r5, r6, lr}
  57974c:	e24dd010 	sub	sp, sp, #16	; 0x10
  579750:	e5903000 	ldr	r3, [r0]
  579754:	e1a04000 	mov	r4, r0
  579758:	e1a0e00f 	mov	lr, pc
  57975c:	e593f164 	ldr	pc, [r3, #356]
  579760:	e3500000 	cmp	r0, #0	; 0x0
  579764:	0a000011 	beq	5797b0 <_ZN9Character12stopShootingEv+0x68>
  579768:	e5d43a07 	ldrb	r3, [r4, #2567]
  57976c:	e3530000 	cmp	r3, #0	; 0x0
  579770:	1a00000e 	bne	5797b0 <_ZN9Character12stopShootingEv+0x68>
  579774:	e5943000 	ldr	r3, [r4]
  579778:	e1a00004 	mov	r0, r4
  57977c:	e1a0e00f 	mov	lr, pc
  579780:	e593f164 	ldr	pc, [r3, #356]
  579784:	e28d5004 	add	r5, sp, #4	; 0x4
  579788:	e1a01004 	mov	r1, r4
  57978c:	e5943000 	ldr	r3, [r4]
  579790:	e1a06000 	mov	r6, r0
  579794:	e1a00005 	mov	r0, r5
  579798:	e1a0e00f 	mov	lr, pc
  57979c:	e593f06c 	ldr	pc, [r3, #108]
  5797a0:	e1a00006 	mov	r0, r6
  5797a4:	e1a01005 	mov	r1, r5
  5797a8:	e1a02004 	mov	r2, r4
  5797ac:	ebfb3558 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  5797b0:	e5d43554 	ldrb	r3, [r4, #1364]
  5797b4:	e3530000 	cmp	r3, #0	; 0x0
  5797b8:	15943a20 	ldrne	r3, [r4, #2592]
  5797bc:	12433001 	subne	r3, r3, #1	; 0x1
  5797c0:	15843a20 	strne	r3, [r4, #2592]
  5797c4:	e28dd010 	add	sp, sp, #16	; 0x10
  5797c8:	e8bd8070 	pop	{r4, r5, r6, pc}
