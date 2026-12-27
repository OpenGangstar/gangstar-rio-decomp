/* _Z14NativeInitShopRKN7gameswf12FunctionCallE
 * NativeInitShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24830
 * Address: 0x0059ed00  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24830
 * Status: analysis listing
 */

0059ed00 <_Z14NativeInitShopRKN7gameswf12FunctionCallE>:
  59ed00:	e92d4070 	push	{r4, r5, r6, lr}
  59ed04:	e59f509c 	ldr	r5, [pc, #156]	; 59eda8 <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0xa8>
  59ed08:	e59f309c 	ldr	r3, [pc, #156]	; 59edac <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0xac>
  59ed0c:	e08f5005 	add	r5, pc, r5
  59ed10:	e7953003 	ldr	r3, [r5, r3]
  59ed14:	e5930000 	ldr	r0, [r3]
  59ed18:	e3500000 	cmp	r0, #0	; 0x0
  59ed1c:	08bd8070 	popeq	{r4, r5, r6, pc}
  59ed20:	ebfc6145 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59ed24:	e2504000 	subs	r4, r0, #0	; 0x0
  59ed28:	08bd8070 	popeq	{r4, r5, r6, pc}
  59ed2c:	ebf7c86a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59ed30:	ebf7c863 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  59ed34:	e2503000 	subs	r3, r0, #0	; 0x0
  59ed38:	08bd8070 	popeq	{r4, r5, r6, pc}
  59ed3c:	e5933000 	ldr	r3, [r3]
  59ed40:	e1a0e00f 	mov	lr, pc
  59ed44:	e593f008 	ldr	pc, [r3, #8]
  59ed48:	e3500000 	cmp	r0, #0	; 0x0
  59ed4c:	08bd8070 	popeq	{r4, r5, r6, pc}
  59ed50:	e59f2058 	ldr	r2, [pc, #88]	; 59edb0 <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0xb0>
  59ed54:	e7953002 	ldr	r3, [r5, r2]
  59ed58:	e1500003 	cmp	r0, r3
  59ed5c:	1a000003 	bne	59ed70 <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0x70>
  59ed60:	ea000006 	b	59ed80 <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0x80>
  59ed64:	e7953002 	ldr	r3, [r5, r2]
  59ed68:	e1500003 	cmp	r0, r3
  59ed6c:	0a000003 	beq	59ed80 <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0x80>
  59ed70:	e5900004 	ldr	r0, [r0, #4]
  59ed74:	e3500000 	cmp	r0, #0	; 0x0
  59ed78:	1afffff9 	bne	59ed64 <_Z14NativeInitShopRKN7gameswf12FunctionCallE+0x64>
  59ed7c:	e8bd8070 	pop	{r4, r5, r6, pc}
  59ed80:	ebffe91b 	bl	5991f4 <_Z12GetShopStatev>
  59ed84:	e5941010 	ldr	r1, [r4, #16]
  59ed88:	ebf8825d 	bl	3bf704 <_ZN16GSCustomShopMenu19SetBackUpCustomItemEP10CustomItem>
  59ed8c:	ebffe918 	bl	5991f4 <_Z12GetShopStatev>
  59ed90:	e5941014 	ldr	r1, [r4, #20]
  59ed94:	ebf8825a 	bl	3bf704 <_ZN16GSCustomShopMenu19SetBackUpCustomItemEP10CustomItem>
  59ed98:	ebffe915 	bl	5991f4 <_Z12GetShopStatev>
  59ed9c:	e5941018 	ldr	r1, [r4, #24]
  59eda0:	e8bd4070 	pop	{r4, r5, r6, lr}
  59eda4:	eaf88256 	b	3bf704 <_ZN16GSCustomShopMenu19SetBackUpCustomItemEP10CustomItem>
  59eda8:	008e6798 	.word	0x008e6798
  59edac:	00003748 	.word	0x00003748
  59edb0:	00003ae4 	.word	0x00003ae4
