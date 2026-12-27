/* _ZN11CWalkingHud8nearShopEv
 * CWalkingHud::nearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20648
 * Address: 0x00426624  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20648
 * Status: analysis listing
 */

00426624 <_ZN11CWalkingHud8nearShopEv>:
  426624:	e59f3058 	ldr	r3, [pc, #88]	; 426684 <_ZN11CWalkingHud8nearShopEv+0x60>
  426628:	e3a02001 	mov	r2, #1	; 0x1
  42662c:	e92d40d0 	push	{r4, r6, r7, lr}
  426630:	e79f3003 	ldr	r3, [pc, r3]
  426634:	e1a04000 	mov	r4, r0
  426638:	e5c32000 	strb	r2, [r3]
  42663c:	e5903000 	ldr	r3, [r0]
  426640:	e1a0e00f 	mov	lr, pc
  426644:	e593f008 	ldr	pc, [r3, #8]
  426648:	e3500000 	cmp	r0, #0	; 0x0
  42664c:	0a000005 	beq	426668 <_ZN11CWalkingHud8nearShopEv+0x44>
  426650:	e5943010 	ldr	r3, [r4, #16]
  426654:	e5933060 	ldr	r3, [r3, #96]
  426658:	e1a00003 	mov	r0, r3
  42665c:	e5933000 	ldr	r3, [r3]
  426660:	e1a0e00f 	mov	lr, pc
  426664:	e593f014 	ldr	pc, [r3, #20]
  426668:	e1c460d8 	ldrd	r6, [r4, #8]
  42666c:	e3a00301 	mov	r0, #67108864	; 0x4000000
  426670:	e3a01000 	mov	r1, #0	; 0x0
  426674:	e1862000 	orr	r2, r6, r0
  426678:	e1873001 	orr	r3, r7, r1
  42667c:	e1c420f8 	strd	r2, [r4, #8]
  426680:	e8bd80d0 	pop	{r4, r6, r7, pc}
  426684:	00a60e60 	.word	0x00a60e60
