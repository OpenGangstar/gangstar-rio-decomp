/* _ZN17RespectShopLayoutD2Ev
 * RespectShopLayout::~RespectShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32158
 * Address: 0x005c4b48  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:RespectShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32158
 * Status: analysis listing
 */

005c4b48 <_ZN17RespectShopLayoutD2Ev>:
  5c4b48:	e59f3030 	ldr	r3, [pc, #48]	; 5c4b80 <_ZN17RespectShopLayoutD2Ev+0x38>
  5c4b4c:	e59f2030 	ldr	r2, [pc, #48]	; 5c4b84 <_ZN17RespectShopLayoutD2Ev+0x3c>
  5c4b50:	e92d4010 	push	{r4, lr}
  5c4b54:	e08f3003 	add	r3, pc, r3
  5c4b58:	e5d01008 	ldrb	r1, [r0, #8]
  5c4b5c:	e1a04000 	mov	r4, r0
  5c4b60:	e7932002 	ldr	r2, [r3, r2]
  5c4b64:	e3510000 	cmp	r1, #0	; 0x0
  5c4b68:	e2822008 	add	r2, r2, #8	; 0x8
  5c4b6c:	e5802000 	str	r2, [r0]
  5c4b70:	0a000000 	beq	5c4b78 <_ZN17RespectShopLayoutD2Ev+0x30>
  5c4b74:	ebffcc8a 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c4b78:	e1a00004 	mov	r0, r4
  5c4b7c:	e8bd8010 	pop	{r4, pc}
  5c4b80:	008c0950 	.word	0x008c0950
  5c4b84:	000038d4 	.word	0x000038d4
