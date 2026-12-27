/* _ZN14GSCashShopMenuD1Ev
 * GSCashShopMenu::~GSCashShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32599
 * Address: 0x003be9e8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32599
 * Status: analysis listing
 */

003be9e8 <_ZN14GSCashShopMenuD1Ev>:
  3be9e8:	e59f3048 	ldr	r3, [pc, #72]	; 3bea38 <_ZN14GSCashShopMenuD1Ev+0x50>
  3be9ec:	e3a02000 	mov	r2, #0	; 0x0
  3be9f0:	e92d4010 	push	{r4, lr}
  3be9f4:	e59fc040 	ldr	ip, [pc, #64]	; 3bea3c <_ZN14GSCashShopMenuD1Ev+0x54>
  3be9f8:	e59fe040 	ldr	lr, [pc, #64]	; 3bea40 <_ZN14GSCashShopMenuD1Ev+0x58>
  3be9fc:	e08f3003 	add	r3, pc, r3
  3bea00:	e59f103c 	ldr	r1, [pc, #60]	; 3bea44 <_ZN14GSCashShopMenuD1Ev+0x5c>
  3bea04:	e1a04000 	mov	r4, r0
  3bea08:	e793c00c 	ldr	ip, [r3, ip]
  3bea0c:	e7931001 	ldr	r1, [r3, r1]
  3bea10:	e28cc008 	add	ip, ip, #8	; 0x8
  3bea14:	e793300e 	ldr	r3, [r3, lr]
  3bea18:	e480c014 	str	ip, [r0], #20
  3bea1c:	e5c12000 	strb	r2, [r1]
  3bea20:	e5c32000 	strb	r2, [r3]
  3bea24:	eb00e1c7 	bl	3f7148 <_ZNSt6vectorI10PayToCheat13GameAllocatorIS0_EED1Ev>
  3bea28:	e2840004 	add	r0, r4, #4	; 0x4
  3bea2c:	eb00e199 	bl	3f7098 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EED1Ev>
  3bea30:	e1a00004 	mov	r0, r4
  3bea34:	e8bd8010 	pop	{r4, pc}
  3bea38:	00ac6aa8 	.word	0x00ac6aa8
  3bea3c:	00001cbc 	.word	0x00001cbc
  3bea40:	00003ee8 	.word	0x00003ee8
  3bea44:	00003e4c 	.word	0x00003e4c
