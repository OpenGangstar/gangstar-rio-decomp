/* _ZN17RespectShopLayoutC2Ev
 * RespectShopLayout::RespectShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15495
 * Address: 0x005c4ac0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:RespectShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15495
 * Status: analysis listing
 */

005c4ac0 <_ZN17RespectShopLayoutC2Ev>:
  5c4ac0:	e92d4010 	push	{r4, lr}
  5c4ac4:	e1a04000 	mov	r4, r0
  5c4ac8:	ebf72fcf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c4acc:	eb0003af 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c4ad0:	e59f3024 	ldr	r3, [pc, #36]	; 5c4afc <_ZN17RespectShopLayoutC2Ev+0x3c>
  5c4ad4:	e59f2024 	ldr	r2, [pc, #36]	; 5c4b00 <_ZN17RespectShopLayoutC2Ev+0x40>
  5c4ad8:	e3a01000 	mov	r1, #0	; 0x0
  5c4adc:	e08f3003 	add	r3, pc, r3
  5c4ae0:	e5c41008 	strb	r1, [r4, #8]
  5c4ae4:	e7932002 	ldr	r2, [r3, r2]
  5c4ae8:	e2822008 	add	r2, r2, #8	; 0x8
  5c4aec:	e5842000 	str	r2, [r4]
  5c4af0:	e5840004 	str	r0, [r4, #4]
  5c4af4:	e1a00004 	mov	r0, r4
  5c4af8:	e8bd8010 	pop	{r4, pc}
  5c4afc:	008c09c8 	.word	0x008c09c8
  5c4b00:	00003420 	.word	0x00003420
