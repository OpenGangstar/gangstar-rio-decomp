/* _ZN17RespectShopLayoutD1Ev
 * RespectShopLayout::~RespectShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33707
 * Address: 0x005c4b88  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:RespectShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33707
 * Status: analysis listing
 */

005c4b88 <_ZN17RespectShopLayoutD1Ev>:
  5c4b88:	e59f3030 	ldr	r3, [pc, #48]	; 5c4bc0 <_ZN17RespectShopLayoutD1Ev+0x38>
  5c4b8c:	e59f2030 	ldr	r2, [pc, #48]	; 5c4bc4 <_ZN17RespectShopLayoutD1Ev+0x3c>
  5c4b90:	e92d4010 	push	{r4, lr}
  5c4b94:	e08f3003 	add	r3, pc, r3
  5c4b98:	e5d01008 	ldrb	r1, [r0, #8]
  5c4b9c:	e1a04000 	mov	r4, r0
  5c4ba0:	e7932002 	ldr	r2, [r3, r2]
  5c4ba4:	e3510000 	cmp	r1, #0	; 0x0
  5c4ba8:	e2822008 	add	r2, r2, #8	; 0x8
  5c4bac:	e5802000 	str	r2, [r0]
  5c4bb0:	0a000000 	beq	5c4bb8 <_ZN17RespectShopLayoutD1Ev+0x30>
  5c4bb4:	ebffcc7a 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c4bb8:	e1a00004 	mov	r0, r4
  5c4bbc:	e8bd8010 	pop	{r4, pc}
  5c4bc0:	008c0910 	.word	0x008c0910
  5c4bc4:	000038d4 	.word	0x000038d4
