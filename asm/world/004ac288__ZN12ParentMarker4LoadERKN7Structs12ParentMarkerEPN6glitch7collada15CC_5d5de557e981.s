/* _ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE
 * ParentMarker::Load(Structs::ParentMarker const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36269
 * Address: 0x004ac288  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 36269
 * Status: analysis listing
 */

004ac288 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE>:
  4ac288:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ac28c:	e59f41d0 	ldr	r4, [pc, #464]	; 4ac464 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1dc>
  4ac290:	e59f31d0 	ldr	r3, [pc, #464]	; 4ac468 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1e0>
  4ac294:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4ac298:	e08f4004 	add	r4, pc, r4
  4ac29c:	e1a05000 	mov	r5, r0
  4ac2a0:	e1a08001 	mov	r8, r1
  4ac2a4:	e7947003 	ldr	r7, [r4, r3]
  4ac2a8:	e597a000 	ldr	sl, [r7]
  4ac2ac:	e21aa001 	ands	sl, sl, #1	; 0x1
  4ac2b0:	0a000042 	beq	4ac3c0 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x138>
  4ac2b4:	e59f61b0 	ldr	r6, [pc, #432]	; 4ac46c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1e4>
  4ac2b8:	e7942006 	ldr	r2, [r4, r6]
  4ac2bc:	e1a00005 	mov	r0, r5
  4ac2c0:	e1a01008 	mov	r1, r8
  4ac2c4:	e59f71a4 	ldr	r7, [pc, #420]	; 4ac470 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1e8>
  4ac2c8:	eb007181 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  4ac2cc:	e5981068 	ldr	r1, [r8, #104]
  4ac2d0:	e5983064 	ldr	r3, [r8, #100]
  4ac2d4:	e28d2008 	add	r2, sp, #8	; 0x8
  4ac2d8:	e7947007 	ldr	r7, [r4, r7]
  4ac2dc:	e2850088 	add	r0, r5, #136	; 0x88
  4ac2e0:	e0633001 	rsb	r3, r3, r1
  4ac2e4:	e287100c 	add	r1, r7, #12	; 0xc
  4ac2e8:	e5221008 	str	r1, [r2, #-8]!
  4ac2ec:	e1a03143 	asr	r3, r3, #2
  4ac2f0:	e5853098 	str	r3, [r5, #152]
  4ac2f4:	e5981068 	ldr	r1, [r8, #104]
  4ac2f8:	e1a0200d 	mov	r2, sp
  4ac2fc:	e5983064 	ldr	r3, [r8, #100]
  4ac300:	e0631001 	rsb	r1, r3, r1
  4ac304:	e1a01141 	asr	r1, r1, #2
  4ac308:	ebfd2525 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  4ac30c:	e59d4000 	ldr	r4, [sp]
  4ac310:	e244400c 	sub	r4, r4, #12	; 0xc
  4ac314:	e1540007 	cmp	r4, r7
  4ac318:	1a000048 	bne	4ac440 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1b8>
  4ac31c:	e595008c 	ldr	r0, [r5, #140]
  4ac320:	e5952088 	ldr	r2, [r5, #136]
  4ac324:	e0623000 	rsb	r3, r2, r0
  4ac328:	e1b03123 	lsrs	r3, r3, #2
  4ac32c:	0a00001a 	beq	4ac39c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x114>
  4ac330:	e3a03000 	mov	r3, #0	; 0x0
  4ac334:	e28da004 	add	sl, sp, #4	; 0x4
  4ac338:	e1a04003 	mov	r4, r3
  4ac33c:	e5981064 	ldr	r1, [r8, #100]
  4ac340:	e0826103 	add	r6, r2, r3, lsl #2
  4ac344:	e792b103 	ldr	fp, [r2, r3, lsl #2]
  4ac348:	e7919103 	ldr	r9, [r1, r3, lsl #2]
  4ac34c:	e15b0009 	cmp	fp, r9
  4ac350:	0a00000c 	beq	4ac388 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x100>
  4ac354:	e249900c 	sub	r9, r9, #12	; 0xc
  4ac358:	e5993008 	ldr	r3, [r9, #8]
  4ac35c:	e3530000 	cmp	r3, #0	; 0x0
  4ac360:	ba00000f 	blt	4ac3a4 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x11c>
  4ac364:	e1570009 	cmp	r7, r9
  4ac368:	1a000026 	bne	4ac408 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x180>
  4ac36c:	e289900c 	add	r9, r9, #12	; 0xc
  4ac370:	e24bb00c 	sub	fp, fp, #12	; 0xc
  4ac374:	e157000b 	cmp	r7, fp
  4ac378:	1a000027 	bne	4ac41c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x194>
  4ac37c:	e5869000 	str	r9, [r6]
  4ac380:	e595008c 	ldr	r0, [r5, #140]
  4ac384:	e5952088 	ldr	r2, [r5, #136]
  4ac388:	e0621000 	rsb	r1, r2, r0
  4ac38c:	e2844001 	add	r4, r4, #1	; 0x1
  4ac390:	e1a03004 	mov	r3, r4
  4ac394:	e1540141 	cmp	r4, r1, asr #2
  4ac398:	3affffe7 	bcc	4ac33c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0xb4>
  4ac39c:	e28dd00c 	add	sp, sp, #12	; 0xc
  4ac3a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ac3a4:	e1a00009 	mov	r0, r9
  4ac3a8:	e1a0100a 	mov	r1, sl
  4ac3ac:	e3a02000 	mov	r2, #0	; 0x0
  4ac3b0:	ebfd7882 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4ac3b4:	e596b000 	ldr	fp, [r6]
  4ac3b8:	e1a09000 	mov	r9, r0
  4ac3bc:	eaffffeb 	b	4ac370 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0xe8>
  4ac3c0:	e1a00007 	mov	r0, r7
  4ac3c4:	ebfb12bb 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4ac3c8:	e3500000 	cmp	r0, #0	; 0x0
  4ac3cc:	0affffb8 	beq	4ac2b4 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x2c>
  4ac3d0:	e59f6094 	ldr	r6, [pc, #148]	; 4ac46c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1e4>
  4ac3d4:	e1a0100a 	mov	r1, sl
  4ac3d8:	e794a006 	ldr	sl, [r4, r6]
  4ac3dc:	e1a0000a 	mov	r0, sl
  4ac3e0:	ebff0103 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4ac3e4:	e1a00007 	mov	r0, r7
  4ac3e8:	ebfb1360 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4ac3ec:	e59f3080 	ldr	r3, [pc, #128]	; 4ac474 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1ec>
  4ac3f0:	e1a0000a 	mov	r0, sl
  4ac3f4:	e7941003 	ldr	r1, [r4, r3]
  4ac3f8:	e59f3078 	ldr	r3, [pc, #120]	; 4ac478 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x1f0>
  4ac3fc:	e7942003 	ldr	r2, [r4, r3]
  4ac400:	ebfb1186 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4ac404:	eaffffab 	b	4ac2b8 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x30>
  4ac408:	e2890008 	add	r0, r9, #8	; 0x8
  4ac40c:	e3a01001 	mov	r1, #1	; 0x1
  4ac410:	eb1f5efb 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4ac414:	e596b000 	ldr	fp, [r6]
  4ac418:	eaffffd3 	b	4ac36c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0xe4>
  4ac41c:	e28b0008 	add	r0, fp, #8	; 0x8
  4ac420:	e3e01000 	mvn	r1, #0	; 0x0
  4ac424:	eb1f5ead 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ac428:	e3500000 	cmp	r0, #0	; 0x0
  4ac42c:	caffffd2 	bgt	4ac37c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0xf4>
  4ac430:	e1a0000b 	mov	r0, fp
  4ac434:	e3a01000 	mov	r1, #0	; 0x0
  4ac438:	ebfb7fd0 	bl	38c380 <_Z10CustomFreePvi>
  4ac43c:	eaffffce 	b	4ac37c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0xf4>
  4ac440:	e2840008 	add	r0, r4, #8	; 0x8
  4ac444:	e3e01000 	mvn	r1, #0	; 0x0
  4ac448:	eb1f5ea4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ac44c:	e3500000 	cmp	r0, #0	; 0x0
  4ac450:	caffffb1 	bgt	4ac31c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x94>
  4ac454:	e1a00004 	mov	r0, r4
  4ac458:	e3a01000 	mov	r1, #0	; 0x0
  4ac45c:	ebfb7fc7 	bl	38c380 <_Z10CustomFreePvi>
  4ac460:	eaffffad 	b	4ac31c <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE+0x94>
  4ac464:	009d920c 	.word	0x009d920c
  4ac468:	00000f54 	.word	0x00000f54
  4ac46c:	00004470 	.word	0x00004470
  4ac470:	000041b8 	.word	0x000041b8
  4ac474:	000045e4 	.word	0x000045e4
  4ac478:	00001838 	.word	0x00001838
