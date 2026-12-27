/* _ZNK15ItemsComparator7CompareERKPN3iap9StoreItemES4_
 * ItemsComparator::Compare(iap::StoreItem* const&, iap::StoreItem* const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25964
 * Address: 0x00543de0  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ItemsComparator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25964
 * Status: analysis listing
 */

00543de0 <_ZNK15ItemsComparator7CompareERKPN3iap9StoreItemES4_>:
  543de0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  543de4:	ed2d8b02 	vstmdb	sp!, {d8}
  543de8:	e59f4080 	ldr	r4, [pc, #128]	; 543e70 <_ZNK15ItemsComparator7CompareERKPN3iap9StoreItemES4_+0x90>
  543dec:	e5910000 	ldr	r0, [r1]
  543df0:	e1a05001 	mov	r5, r1
  543df4:	e08f4004 	add	r4, pc, r4
  543df8:	e1a06002 	mov	r6, r2
  543dfc:	e1a01004 	mov	r1, r4
  543e00:	eb146a50 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  543e04:	e1a01004 	mov	r1, r4
  543e08:	e1a07000 	mov	r7, r0
  543e0c:	e5960000 	ldr	r0, [r6]
  543e10:	eb146a4c 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  543e14:	e1a01000 	mov	r1, r0
  543e18:	e1a00007 	mov	r0, r7
  543e1c:	ebf8b305 	bl	370a38 <strcmp@plt>
  543e20:	e3500000 	cmp	r0, #0	; 0x0
  543e24:	11a00fa0 	lsrne	r0, r0, #31
  543e28:	0a000001 	beq	543e34 <_ZNK15ItemsComparator7CompareERKPN3iap9StoreItemES4_+0x54>
  543e2c:	ecbd8b02 	vldmia	sp!, {d8}
  543e30:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  543e34:	e59f4038 	ldr	r4, [pc, #56]	; 543e74 <_ZNK15ItemsComparator7CompareERKPN3iap9StoreItemES4_+0x94>
  543e38:	e5950000 	ldr	r0, [r5]
  543e3c:	e08f4004 	add	r4, pc, r4
  543e40:	e1a01004 	mov	r1, r4
  543e44:	eb146ae5 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  543e48:	ec410b18 	vmov	d8, r0, r1
  543e4c:	e5960000 	ldr	r0, [r6]
  543e50:	e1a01004 	mov	r1, r4
  543e54:	eb146ae1 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  543e58:	ec410b17 	vmov	d7, r0, r1
  543e5c:	eeb48bc7 	fcmped	d8, d7
  543e60:	eef1fa10 	fmstat
  543e64:	53a00000 	movpl	r0, #0	; 0x0
  543e68:	43a00001 	movmi	r0, #1	; 0x1
  543e6c:	eaffffee 	b	543e2c <_ZNK15ItemsComparator7CompareERKPN3iap9StoreItemES4_+0x4c>
  543e70:	00802cb0 	.word	0x00802cb0
  543e74:	008512a4 	.word	0x008512a4
