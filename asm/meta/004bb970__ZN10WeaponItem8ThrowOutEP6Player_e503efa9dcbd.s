/* _ZN10WeaponItem8ThrowOutEP6Player
 * WeaponItem::ThrowOut(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15033
 * Address: 0x004bb970  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15033
 * Status: analysis listing
 */

004bb970 <_ZN10WeaponItem8ThrowOutEP6Player>:
  4bb970:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bb974:	e3a06000 	mov	r6, #0	; 0x0
  4bb978:	e5c06010 	strb	r6, [r0, #16]
  4bb97c:	e1a05000 	mov	r5, r0
  4bb980:	e1a04001 	mov	r4, r1
  4bb984:	ebfb5526 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4bb988:	e5951048 	ldr	r1, [r5, #72]
  4bb98c:	e1a07000 	mov	r7, r0
  4bb990:	ebfe4634 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  4bb994:	e3700001 	cmn	r0, #1	; 0x1
  4bb998:	e1a01000 	mov	r1, r0
  4bb99c:	1a000007 	bne	4bb9c0 <_ZN10WeaponItem8ThrowOutEP6Player+0x50>
  4bb9a0:	e5951038 	ldr	r1, [r5, #56]
  4bb9a4:	e3710001 	cmn	r1, #1	; 0x1
  4bb9a8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4bb9ac:	e1a00007 	mov	r0, r7
  4bb9b0:	e1a02006 	mov	r2, r6
  4bb9b4:	e5943700 	ldr	r3, [r4, #1792]
  4bb9b8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4bb9bc:	eafe3ff6 	b	44b99c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  4bb9c0:	e1a00007 	mov	r0, r7
  4bb9c4:	e5942700 	ldr	r2, [r4, #1792]
  4bb9c8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4bb9cc:	eafe3eb5 	b	44b4a8 <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
