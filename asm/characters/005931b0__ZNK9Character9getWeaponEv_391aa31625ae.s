/* _ZNK9Character9getWeaponEv
 * Character::getWeapon() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16827
 * Address: 0x005931b0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16827
 * Status: analysis listing
 */

005931b0 <_ZNK9Character9getWeaponEv>:
  5931b0:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  5931b4:	e5903884 	ldr	r3, [r0, #2180]
  5931b8:	e1a04000 	mov	r4, r0
  5931bc:	e3530000 	cmp	r3, #0	; 0x0
  5931c0:	0a000007 	beq	5931e4 <_ZNK9Character9getWeaponEv+0x34>
  5931c4:	e30028b8 	movw	r2, #2232	; 0x8b8
  5931c8:	e3a06c01 	mov	r6, #256	; 0x100
  5931cc:	e3a07000 	mov	r7, #0	; 0x0
  5931d0:	e18080d2 	ldrd	r8, [r0, r2]
  5931d4:	e0080006 	and	r0, r8, r6
  5931d8:	e0091007 	and	r1, r9, r7
  5931dc:	e3500c01 	cmp	r0, #256	; 0x100
  5931e0:	0a000003 	beq	5931f4 <_ZNK9Character9getWeaponEv+0x44>
  5931e4:	ebf7f70e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5931e8:	e5941700 	ldr	r1, [r4, #1792]
  5931ec:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  5931f0:	eafae3f3 	b	44c1c4 <_ZN13WeaponManager16getCurrentWeaponER11WeaponInfos>
  5931f4:	e3510000 	cmp	r1, #0	; 0x0
  5931f8:	1afffff9 	bne	5931e4 <_ZNK9Character9getWeaponEv+0x34>
  5931fc:	e5930364 	ldr	r0, [r3, #868]
  593200:	e3500000 	cmp	r0, #0	; 0x0
  593204:	18bd83d0 	popne	{r4, r6, r7, r8, r9, pc}
  593208:	eafffff5 	b	5931e4 <_ZNK9Character9getWeaponEv+0x34>
