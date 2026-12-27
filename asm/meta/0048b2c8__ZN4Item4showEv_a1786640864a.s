/* _ZN4Item4showEv
 * Item::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14133
 * Address: 0x0048b2c8  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14133
 * Status: analysis listing
 */

0048b2c8 <_ZN4Item4showEv>:
  48b2c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  48b2cc:	e3a01000 	mov	r1, #0	; 0x0
  48b2d0:	e1a04000 	mov	r4, r0
  48b2d4:	e1a02001 	mov	r2, r1
  48b2d8:	e3a03001 	mov	r3, #1	; 0x1
  48b2dc:	e590c000 	ldr	ip, [r0]
  48b2e0:	e1a0e00f 	mov	lr, pc
  48b2e4:	e59cf004 	ldr	pc, [ip, #4]
  48b2e8:	e5943008 	ldr	r3, [r4, #8]
  48b2ec:	e1a00004 	mov	r0, r4
  48b2f0:	e3833002 	orr	r3, r3, #2	; 0x2
  48b2f4:	e5843008 	str	r3, [r4, #8]
  48b2f8:	ebfcfe6b 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  48b2fc:	e3700001 	cmn	r0, #1	; 0x1
  48b300:	0a000013 	beq	48b354 <_ZN4Item4showEv+0x8c>
  48b304:	e5942050 	ldr	r2, [r4, #80]
  48b308:	e300316f 	movw	r3, #367	; 0x16f
  48b30c:	e1520003 	cmp	r2, r3
  48b310:	0a00000f 	beq	48b354 <_ZN4Item4showEv+0x8c>
  48b314:	e3a01001 	mov	r1, #1	; 0x1
  48b318:	e1a00004 	mov	r0, r4
  48b31c:	e1a02001 	mov	r2, r1
  48b320:	ebfe5478 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  48b324:	ebfc15b8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b328:	e1a06000 	mov	r6, r0
  48b32c:	e5b670fc 	ldr	r7, [r6, #252]!
  48b330:	e1570006 	cmp	r7, r6
  48b334:	0a000006 	beq	48b354 <_ZN4Item4showEv+0x8c>
  48b338:	e5973008 	ldr	r3, [r7, #8]
  48b33c:	e5975000 	ldr	r5, [r7]
  48b340:	e1540003 	cmp	r4, r3
  48b344:	0a00000d 	beq	48b380 <_ZN4Item4showEv+0xb8>
  48b348:	e1560005 	cmp	r6, r5
  48b34c:	e1a07005 	mov	r7, r5
  48b350:	1afffff8 	bne	48b338 <_ZN4Item4showEv+0x70>
  48b354:	e5943034 	ldr	r3, [r4, #52]
  48b358:	e1a01004 	mov	r1, r4
  48b35c:	e1a00003 	mov	r0, r3
  48b360:	e5933000 	ldr	r3, [r3]
  48b364:	e1a0e00f 	mov	lr, pc
  48b368:	e593f00c 	ldr	pc, [r3, #12]
  48b36c:	e1a01004 	mov	r1, r4
  48b370:	e594000c 	ldr	r0, [r4, #12]
  48b374:	e3a02000 	mov	r2, #0	; 0x0
  48b378:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48b37c:	ea054a35 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  48b380:	e1a00007 	mov	r0, r7
  48b384:	eb1ec02b 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  48b388:	e1a00007 	mov	r0, r7
  48b38c:	e3a01000 	mov	r1, #0	; 0x0
  48b390:	ebfc03fa 	bl	38c380 <_Z10CustomFreePvi>
  48b394:	eaffffeb 	b	48b348 <_ZN4Item4showEv+0x80>
