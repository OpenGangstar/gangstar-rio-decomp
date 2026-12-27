/* _ZN14GSCashShopMenuD2Ev
 * GSCashShopMenu::~GSCashShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6213
 * Address: 0x003be988  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6213
 * Status: analysis listing
 */

003be988 <_ZN14GSCashShopMenuD2Ev>:
  3be988:	e59f3048 	ldr	r3, [pc, #72]	; 3be9d8 <_ZN14GSCashShopMenuD2Ev+0x50>
  3be98c:	e3a02000 	mov	r2, #0	; 0x0
  3be990:	e92d4010 	push	{r4, lr}
  3be994:	e59fc040 	ldr	ip, [pc, #64]	; 3be9dc <_ZN14GSCashShopMenuD2Ev+0x54>
  3be998:	e59fe040 	ldr	lr, [pc, #64]	; 3be9e0 <_ZN14GSCashShopMenuD2Ev+0x58>
  3be99c:	e08f3003 	add	r3, pc, r3
  3be9a0:	e59f103c 	ldr	r1, [pc, #60]	; 3be9e4 <_ZN14GSCashShopMenuD2Ev+0x5c>
  3be9a4:	e1a04000 	mov	r4, r0
  3be9a8:	e793c00c 	ldr	ip, [r3, ip]
  3be9ac:	e7931001 	ldr	r1, [r3, r1]
  3be9b0:	e28cc008 	add	ip, ip, #8	; 0x8
  3be9b4:	e793300e 	ldr	r3, [r3, lr]
  3be9b8:	e480c014 	str	ip, [r0], #20
  3be9bc:	e5c12000 	strb	r2, [r1]
  3be9c0:	e5c32000 	strb	r2, [r3]
  3be9c4:	eb00e1df 	bl	3f7148 <_ZNSt6vectorI10PayToCheat13GameAllocatorIS0_EED1Ev>
  3be9c8:	e2840004 	add	r0, r4, #4	; 0x4
  3be9cc:	eb00e1b1 	bl	3f7098 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EED1Ev>
  3be9d0:	e1a00004 	mov	r0, r4
  3be9d4:	e8bd8010 	pop	{r4, pc}
  3be9d8:	00ac6b08 	.word	0x00ac6b08
  3be9dc:	00001cbc 	.word	0x00001cbc
  3be9e0:	00003ee8 	.word	0x00003ee8
  3be9e4:	00003e4c 	.word	0x00003e4c
