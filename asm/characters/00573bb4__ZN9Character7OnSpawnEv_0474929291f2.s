/* _ZN9Character7OnSpawnEv
 * Character::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20549
 * Address: 0x00573bb4  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20549
 * Status: analysis listing
 */

00573bb4 <_ZN9Character7OnSpawnEv>:
  573bb4:	e92d4070 	push	{r4, r5, r6, lr}
  573bb8:	e1a04000 	mov	r4, r0
  573bbc:	e24dd008 	sub	sp, sp, #8	; 0x8
  573bc0:	e3a01001 	mov	r1, #1	; 0x1
  573bc4:	e5903000 	ldr	r3, [r0]
  573bc8:	e3a05000 	mov	r5, #0	; 0x0
  573bcc:	e1a0e00f 	mov	lr, pc
  573bd0:	e593f038 	ldr	pc, [r3, #56]
  573bd4:	e5943008 	ldr	r3, [r4, #8]
  573bd8:	e1a00004 	mov	r0, r4
  573bdc:	e3833002 	orr	r3, r3, #2	; 0x2
  573be0:	e5843008 	str	r3, [r4, #8]
  573be4:	ebf95e2d 	bl	3cb4a0 <_ZN11LevelObject7OnSpawnEv>
  573be8:	e1a00004 	mov	r0, r4
  573bec:	e5943000 	ldr	r3, [r4]
  573bf0:	e1a0e00f 	mov	lr, pc
  573bf4:	e593f0c8 	ldr	pc, [r3, #200]
  573bf8:	e59fc040 	ldr	ip, [pc, #64]	; 573c40 <_ZN9Character7OnSpawnEv+0x8c>
  573bfc:	e1a03005 	mov	r3, r5
  573c00:	e3a0104f 	mov	r1, #79	; 0x4f
  573c04:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  573c08:	e1a00004 	mov	r0, r4
  573c0c:	e79f600c 	ldr	r6, [pc, ip]
  573c10:	e58d5004 	str	r5, [sp, #4]
  573c14:	e58d6000 	str	r6, [sp]
  573c18:	eb000d98 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  573c1c:	e1a00004 	mov	r0, r4
  573c20:	e1a03005 	mov	r3, r5
  573c24:	e3a01059 	mov	r1, #89	; 0x59
  573c28:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  573c2c:	e58d6000 	str	r6, [sp]
  573c30:	e58d5004 	str	r5, [sp, #4]
  573c34:	eb000d91 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  573c38:	e28dd008 	add	sp, sp, #8	; 0x8
  573c3c:	e8bd8070 	pop	{r4, r5, r6, pc}
  573c40:	00913bd8 	.word	0x00913bd8
