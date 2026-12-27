/* _ZN16CustomShopLayout24NativeBackKeyInClothshopEv
 * CustomShopLayout::NativeBackKeyInClothshop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2982
 * Address: 0x005c1300  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2982
 * Status: analysis listing
 */

005c1300 <_ZN16CustomShopLayout24NativeBackKeyInClothshopEv>:
  5c1300:	e59f305c 	ldr	r3, [pc, #92]	; 5c1364 <_ZN16CustomShopLayout24NativeBackKeyInClothshopEv+0x64>
  5c1304:	e92d4030 	push	{r4, r5, lr}
  5c1308:	e79f5003 	ldr	r5, [pc, r3]
  5c130c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5c1310:	e5953000 	ldr	r3, [r5]
  5c1314:	e1a0400d 	mov	r4, sp
  5c1318:	e58d3024 	str	r3, [sp, #36]
  5c131c:	e5901004 	ldr	r1, [r0, #4]
  5c1320:	e1a0000d 	mov	r0, sp
  5c1324:	eb117437 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c1328:	e59f1038 	ldr	r1, [pc, #56]	; 5c1368 <_ZN16CustomShopLayout24NativeBackKeyInClothshopEv+0x68>
  5c132c:	e3a02000 	mov	r2, #0	; 0x0
  5c1330:	e1a0000d 	mov	r0, sp
  5c1334:	e1a03002 	mov	r3, r2
  5c1338:	e08f1001 	add	r1, pc, r1
  5c133c:	eb0f65fa 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c1340:	e1a0000d 	mov	r0, sp
  5c1344:	eb0f61a7 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c1348:	e59d2024 	ldr	r2, [sp, #36]
  5c134c:	e5953000 	ldr	r3, [r5]
  5c1350:	e1520003 	cmp	r2, r3
  5c1354:	1a000001 	bne	5c1360 <_ZN16CustomShopLayout24NativeBackKeyInClothshopEv+0x60>
  5c1358:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5c135c:	e8bd8030 	pop	{r4, r5, pc}
  5c1360:	ebf6bdb1 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c1364:	008c81d4 	.word	0x008c81d4
  5c1368:	0079075c 	.word	0x0079075c
