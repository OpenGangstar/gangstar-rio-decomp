/* _ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE
 * JumpParentMarker::Load(Structs::JumpParentMarker const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25519
 * Address: 0x004ad2ec  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25519
 * Status: analysis listing
 */

004ad2ec <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE>:
  4ad2ec:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ad2f0:	e59f60c4 	ldr	r6, [pc, #196]	; 4ad3bc <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0xd0>
  4ad2f4:	e59f30c4 	ldr	r3, [pc, #196]	; 4ad3c0 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0xd4>
  4ad2f8:	e1a04000 	mov	r4, r0
  4ad2fc:	e08f6006 	add	r6, pc, r6
  4ad300:	e1a05001 	mov	r5, r1
  4ad304:	e7968003 	ldr	r8, [r6, r3]
  4ad308:	e598a000 	ldr	sl, [r8]
  4ad30c:	e21aa001 	ands	sl, sl, #1	; 0x1
  4ad310:	0a000017 	beq	4ad374 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0x88>
  4ad314:	e59f70a8 	ldr	r7, [pc, #168]	; 4ad3c4 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0xd8>
  4ad318:	e7962007 	ldr	r2, [r6, r7]
  4ad31c:	e1a00004 	mov	r0, r4
  4ad320:	e1a01005 	mov	r1, r5
  4ad324:	ebfffbd7 	bl	4ac288 <_ZN12ParentMarker4LoadERKN7Structs12ParentMarkerEPN6glitch7collada15CColladaFactoryE>
  4ad328:	ed955a1e 	flds	s10, [r5, #120]
  4ad32c:	edd55a1f 	flds	s11, [r5, #124]
  4ad330:	ed956a20 	flds	s12, [r5, #128]
  4ad334:	edd56a21 	flds	s13, [r5, #132]
  4ad338:	ed957a1c 	flds	s14, [r5, #112]
  4ad33c:	edd57a1d 	flds	s15, [r5, #116]
  4ad340:	eeb85ac5 	fsitos	s10, s10
  4ad344:	eef85ae5 	fsitos	s11, s11
  4ad348:	ed845a2c 	fsts	s10, [r4, #176]
  4ad34c:	eeb86ac6 	fsitos	s12, s12
  4ad350:	edc45a27 	fsts	s11, [r4, #156]
  4ad354:	eef86ae6 	fsitos	s13, s13
  4ad358:	ed846a28 	fsts	s12, [r4, #160]
  4ad35c:	eeb87ac7 	fsitos	s14, s14
  4ad360:	edc46a29 	fsts	s13, [r4, #164]
  4ad364:	eef87ae7 	fsitos	s15, s15
  4ad368:	ed847a2a 	fsts	s14, [r4, #168]
  4ad36c:	edc47a2b 	fsts	s15, [r4, #172]
  4ad370:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ad374:	e1a00008 	mov	r0, r8
  4ad378:	ebfb0ece 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4ad37c:	e3500000 	cmp	r0, #0	; 0x0
  4ad380:	0affffe3 	beq	4ad314 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0x28>
  4ad384:	e59f7038 	ldr	r7, [pc, #56]	; 4ad3c4 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0xd8>
  4ad388:	e1a0100a 	mov	r1, sl
  4ad38c:	e796a007 	ldr	sl, [r6, r7]
  4ad390:	e1a0000a 	mov	r0, sl
  4ad394:	ebfefd16 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4ad398:	e1a00008 	mov	r0, r8
  4ad39c:	ebfb0f73 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4ad3a0:	e59f3020 	ldr	r3, [pc, #32]	; 4ad3c8 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0xdc>
  4ad3a4:	e1a0000a 	mov	r0, sl
  4ad3a8:	e7961003 	ldr	r1, [r6, r3]
  4ad3ac:	e59f3018 	ldr	r3, [pc, #24]	; 4ad3cc <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0xe0>
  4ad3b0:	e7962003 	ldr	r2, [r6, r3]
  4ad3b4:	ebfb0d99 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4ad3b8:	eaffffd6 	b	4ad318 <_ZN16JumpParentMarker4LoadERKN7Structs16JumpParentMarkerEPN6glitch7collada15CColladaFactoryE+0x2c>
  4ad3bc:	009d81a8 	.word	0x009d81a8
  4ad3c0:	00000f54 	.word	0x00000f54
  4ad3c4:	00004470 	.word	0x00004470
  4ad3c8:	000045e4 	.word	0x000045e4
  4ad3cc:	00001838 	.word	0x00001838
