/* _ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv
 * CarRentalShopLayout::NativeBackKeyinCarShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24518
 * Address: 0x005c19ac  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24518
 * Status: analysis listing
 */

005c19ac <_ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv>:
  5c19ac:	e59f305c 	ldr	r3, [pc, #92]	; 5c1a10 <_ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv+0x64>
  5c19b0:	e92d4030 	push	{r4, r5, lr}
  5c19b4:	e79f5003 	ldr	r5, [pc, r3]
  5c19b8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5c19bc:	e5953000 	ldr	r3, [r5]
  5c19c0:	e1a0400d 	mov	r4, sp
  5c19c4:	e58d3024 	str	r3, [sp, #36]
  5c19c8:	e5901004 	ldr	r1, [r0, #4]
  5c19cc:	e1a0000d 	mov	r0, sp
  5c19d0:	eb11728c 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c19d4:	e59f1038 	ldr	r1, [pc, #56]	; 5c1a14 <_ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv+0x68>
  5c19d8:	e3a02000 	mov	r2, #0	; 0x0
  5c19dc:	e1a0000d 	mov	r0, sp
  5c19e0:	e1a03002 	mov	r3, r2
  5c19e4:	e08f1001 	add	r1, pc, r1
  5c19e8:	eb0f644f 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c19ec:	e1a0000d 	mov	r0, sp
  5c19f0:	eb0f5ffc 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c19f4:	e59d2024 	ldr	r2, [sp, #36]
  5c19f8:	e5953000 	ldr	r3, [r5]
  5c19fc:	e1520003 	cmp	r2, r3
  5c1a00:	1a000001 	bne	5c1a0c <_ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv+0x60>
  5c1a04:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5c1a08:	e8bd8030 	pop	{r4, r5, pc}
  5c1a0c:	ebf6bc06 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c1a10:	008c7b28 	.word	0x008c7b28
  5c1a14:	007900b0 	.word	0x007900b0
