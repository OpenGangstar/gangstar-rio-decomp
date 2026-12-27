/* _ZN17RespectShopLayoutC1Ev
 * RespectShopLayout::RespectShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22278
 * Address: 0x005c4b04  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:RespectShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22278
 * Status: analysis listing
 */

005c4b04 <_ZN17RespectShopLayoutC1Ev>:
  5c4b04:	e92d4010 	push	{r4, lr}
  5c4b08:	e1a04000 	mov	r4, r0
  5c4b0c:	ebf72fbe 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c4b10:	eb00039e 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c4b14:	e59f3024 	ldr	r3, [pc, #36]	; 5c4b40 <_ZN17RespectShopLayoutC1Ev+0x3c>
  5c4b18:	e59f2024 	ldr	r2, [pc, #36]	; 5c4b44 <_ZN17RespectShopLayoutC1Ev+0x40>
  5c4b1c:	e3a01000 	mov	r1, #0	; 0x0
  5c4b20:	e08f3003 	add	r3, pc, r3
  5c4b24:	e5c41008 	strb	r1, [r4, #8]
  5c4b28:	e7932002 	ldr	r2, [r3, r2]
  5c4b2c:	e2822008 	add	r2, r2, #8	; 0x8
  5c4b30:	e5842000 	str	r2, [r4]
  5c4b34:	e5840004 	str	r0, [r4, #4]
  5c4b38:	e1a00004 	mov	r0, r4
  5c4b3c:	e8bd8010 	pop	{r4, pc}
  5c4b40:	008c0984 	.word	0x008c0984
  5c4b44:	00003420 	.word	0x00003420
