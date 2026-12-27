/* _ZN11CWalkingHud11notNearShopEv
 * CWalkingHud::notNearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11714
 * Address: 0x004266c4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11714
 * Status: analysis listing
 */

004266c4 <_ZN11CWalkingHud11notNearShopEv>:
  4266c4:	e59f3044 	ldr	r3, [pc, #68]	; 426710 <_ZN11CWalkingHud11notNearShopEv+0x4c>
  4266c8:	e3a02000 	mov	r2, #0	; 0x0
  4266cc:	e92d40d0 	push	{r4, r6, r7, lr}
  4266d0:	e79f3003 	ldr	r3, [pc, r3]
  4266d4:	e1a04000 	mov	r4, r0
  4266d8:	e5c32000 	strb	r2, [r3]
  4266dc:	e5903010 	ldr	r3, [r0, #16]
  4266e0:	e5933060 	ldr	r3, [r3, #96]
  4266e4:	e1a00003 	mov	r0, r3
  4266e8:	e5933000 	ldr	r3, [r3]
  4266ec:	e1a0e00f 	mov	lr, pc
  4266f0:	e593f010 	ldr	pc, [r3, #16]
  4266f4:	e1c460d8 	ldrd	r6, [r4, #8]
  4266f8:	e3e00301 	mvn	r0, #67108864	; 0x4000000
  4266fc:	e3e01000 	mvn	r1, #0	; 0x0
  426700:	e0062000 	and	r2, r6, r0
  426704:	e0073001 	and	r3, r7, r1
  426708:	e1c420f8 	strd	r2, [r4, #8]
  42670c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  426710:	00a60dc0 	.word	0x00a60dc0
