/* _ZN4Shop10NewAndLoadERKN7Structs14CheckpointShopEb
 * Shop::NewAndLoad(Structs::CheckpointShop const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27630
 * Address: 0x0062f890  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27630
 * Status: analysis listing
 */

0062f890 <_ZN4Shop10NewAndLoadERKN7Structs14CheckpointShopEb>:
  62f890:	e92d4070 	push	{r4, r5, r6, lr}
  62f894:	e1a05000 	mov	r5, r0
  62f898:	e1a00001 	mov	r0, r1
  62f89c:	ebffffec 	bl	62f854 <_ZN4Shop3NewEb>
  62f8a0:	e1a01005 	mov	r1, r5
  62f8a4:	e1a04000 	mov	r4, r0
  62f8a8:	eb000050 	bl	62f9f0 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE>
  62f8ac:	e1a00004 	mov	r0, r4
  62f8b0:	e5943000 	ldr	r3, [r4]
  62f8b4:	e1a0e00f 	mov	lr, pc
  62f8b8:	e593f03c 	ldr	pc, [r3, #60]
  62f8bc:	e1a00004 	mov	r0, r4
  62f8c0:	e8bd8070 	pop	{r4, r5, r6, pc}
