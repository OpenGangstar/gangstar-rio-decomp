/* _ZN4Item4hideEv
 * Item::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 339
 * Address: 0x0048b398  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 339
 * Status: analysis listing
 */

0048b398 <_ZN4Item4hideEv>:
  48b398:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  48b39c:	e1a04000 	mov	r4, r0
  48b3a0:	e5903000 	ldr	r3, [r0]
  48b3a4:	e1a0e00f 	mov	lr, pc
  48b3a8:	e593f008 	ldr	pc, [r3, #8]
  48b3ac:	e5943008 	ldr	r3, [r4, #8]
  48b3b0:	e1a00004 	mov	r0, r4
  48b3b4:	e3c33002 	bic	r3, r3, #2	; 0x2
  48b3b8:	e5843008 	str	r3, [r4, #8]
  48b3bc:	ebfcfe3a 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  48b3c0:	e3700001 	cmn	r0, #1	; 0x1
  48b3c4:	0a000013 	beq	48b418 <_ZN4Item4hideEv+0x80>
  48b3c8:	e5942050 	ldr	r2, [r4, #80]
  48b3cc:	e300316f 	movw	r3, #367	; 0x16f
  48b3d0:	e1520003 	cmp	r2, r3
  48b3d4:	0a00000f 	beq	48b418 <_ZN4Item4hideEv+0x80>
  48b3d8:	e1a00004 	mov	r0, r4
  48b3dc:	e3a01000 	mov	r1, #0	; 0x0
  48b3e0:	e3a02001 	mov	r2, #1	; 0x1
  48b3e4:	ebfe5447 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  48b3e8:	ebfc1587 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48b3ec:	e1a06000 	mov	r6, r0
  48b3f0:	e5b670fc 	ldr	r7, [r6, #252]!
  48b3f4:	e1570006 	cmp	r7, r6
  48b3f8:	0a000006 	beq	48b418 <_ZN4Item4hideEv+0x80>
  48b3fc:	e5973008 	ldr	r3, [r7, #8]
  48b400:	e5975000 	ldr	r5, [r7]
  48b404:	e1540003 	cmp	r4, r3
  48b408:	0a00000d 	beq	48b444 <_ZN4Item4hideEv+0xac>
  48b40c:	e1560005 	cmp	r6, r5
  48b410:	e1a07005 	mov	r7, r5
  48b414:	1afffff8 	bne	48b3fc <_ZN4Item4hideEv+0x64>
  48b418:	e5943034 	ldr	r3, [r4, #52]
  48b41c:	e1a01004 	mov	r1, r4
  48b420:	e1a00003 	mov	r0, r3
  48b424:	e5933000 	ldr	r3, [r3]
  48b428:	e1a0e00f 	mov	lr, pc
  48b42c:	e593f00c 	ldr	pc, [r3, #12]
  48b430:	e1a01004 	mov	r1, r4
  48b434:	e594000c 	ldr	r0, [r4, #12]
  48b438:	e3a02001 	mov	r2, #1	; 0x1
  48b43c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  48b440:	ea054a04 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  48b444:	e1a00007 	mov	r0, r7
  48b448:	eb1ebffa 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  48b44c:	e1a00007 	mov	r0, r7
  48b450:	e3a01000 	mov	r1, #0	; 0x0
  48b454:	ebfc03c9 	bl	38c380 <_Z10CustomFreePvi>
  48b458:	eaffffeb 	b	48b40c <_ZN4Item4hideEv+0x74>
