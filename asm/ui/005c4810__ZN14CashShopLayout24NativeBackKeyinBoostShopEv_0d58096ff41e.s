/* _ZN14CashShopLayout24NativeBackKeyinBoostShopEv
 * CashShopLayout::NativeBackKeyinBoostShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23371
 * Address: 0x005c4810  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23371
 * Status: analysis listing
 */

005c4810 <_ZN14CashShopLayout24NativeBackKeyinBoostShopEv>:
  5c4810:	e59f3064 	ldr	r3, [pc, #100]	; 5c487c <_ZN14CashShopLayout24NativeBackKeyinBoostShopEv+0x6c>
  5c4814:	e92d4030 	push	{r4, r5, lr}
  5c4818:	e79f5003 	ldr	r5, [pc, r3]
  5c481c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5c4820:	e5953000 	ldr	r3, [r5]
  5c4824:	e1a0400d 	mov	r4, sp
  5c4828:	e58d3024 	str	r3, [sp, #36]
  5c482c:	ebf73076 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c4830:	eb000456 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c4834:	e1a01000 	mov	r1, r0
  5c4838:	e1a0000d 	mov	r0, sp
  5c483c:	eb1166f1 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c4840:	e59f1038 	ldr	r1, [pc, #56]	; 5c4880 <_ZN14CashShopLayout24NativeBackKeyinBoostShopEv+0x70>
  5c4844:	e3a02000 	mov	r2, #0	; 0x0
  5c4848:	e1a0000d 	mov	r0, sp
  5c484c:	e1a03002 	mov	r3, r2
  5c4850:	e08f1001 	add	r1, pc, r1
  5c4854:	eb0f58b4 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c4858:	e1a0000d 	mov	r0, sp
  5c485c:	eb0f5461 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c4860:	e59d2024 	ldr	r2, [sp, #36]
  5c4864:	e5953000 	ldr	r3, [r5]
  5c4868:	e1520003 	cmp	r2, r3
  5c486c:	1a000001 	bne	5c4878 <_ZN14CashShopLayout24NativeBackKeyinBoostShopEv+0x68>
  5c4870:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5c4874:	e8bd8030 	pop	{r4, r5, pc}
  5c4878:	ebf6b06b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c487c:	008c4cc4 	.word	0x008c4cc4
  5c4880:	0078bd34 	.word	0x0078bd34
