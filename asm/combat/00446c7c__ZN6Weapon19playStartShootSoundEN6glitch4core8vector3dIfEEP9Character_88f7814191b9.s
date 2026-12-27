/* _ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character
 * Weapon::playStartShootSound(glitch::core::vector3d<float>, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20111
 * Address: 0x00446c7c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20111
 * Status: analysis listing
 */

00446c7c <_ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character>:
  446c7c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  446c80:	e5d0314c 	ldrb	r3, [r0, #332]
  446c84:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  446c88:	e1a04000 	mov	r4, r0
  446c8c:	e3530000 	cmp	r3, #0	; 0x0
  446c90:	e1a07001 	mov	r7, r1
  446c94:	e1a05002 	mov	r5, r2
  446c98:	0a000016 	beq	446cf8 <_ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character+0x7c>
  446c9c:	e3520000 	cmp	r2, #0	; 0x0
  446ca0:	0a000003 	beq	446cb4 <_ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character+0x38>
  446ca4:	e1a00002 	mov	r0, r2
  446ca8:	eb049015 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  446cac:	e3500000 	cmp	r0, #0	; 0x0
  446cb0:	0a000012 	beq	446d00 <_ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character+0x84>
  446cb4:	ebfd281d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446cb8:	e5942108 	ldr	r2, [r4, #264]
  446cbc:	e28d6030 	add	r6, sp, #48	; 0x30
  446cc0:	e1a01000 	mov	r1, r0
  446cc4:	e1a03007 	mov	r3, r7
  446cc8:	e1a00006 	mov	r0, r6
  446ccc:	e3a0c001 	mov	ip, #1	; 0x1
  446cd0:	e58dc000 	str	ip, [sp]
  446cd4:	eb0036c0 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  446cd8:	e2850ea7 	add	r0, r5, #2672	; 0xa70
  446cdc:	e1a01006 	mov	r1, r6
  446ce0:	e2800008 	add	r0, r0, #8	; 0x8
  446ce4:	eb134726 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  446ce8:	e1a00006 	mov	r0, r6
  446cec:	eb1346c1 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  446cf0:	e3a03000 	mov	r3, #0	; 0x0
  446cf4:	e5c43158 	strb	r3, [r4, #344]
  446cf8:	e28dd05c 	add	sp, sp, #92	; 0x5c
  446cfc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  446d00:	ebfd280a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446d04:	e28d6008 	add	r6, sp, #8	; 0x8
  446d08:	e5942118 	ldr	r2, [r4, #280]
  446d0c:	e1a01000 	mov	r1, r0
  446d10:	eaffffeb 	b	446cc4 <_ZN6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEEP9Character+0x48>
