/* _ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE
 * GS3DStuff::drawBox(glitch::core::aabbox3d<float> const&, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6349
 * Address: 0x003ad38c  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 6349
 * Status: analysis listing
 */

003ad38c <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE>:
  3ad38c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ad390:	e1a04001 	mov	r4, r1
  3ad394:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  3ad398:	e1a03000 	mov	r3, r0
  3ad39c:	e28da05c 	add	sl, sp, #92	; 0x5c
  3ad3a0:	e28d7050 	add	r7, sp, #80	; 0x50
  3ad3a4:	e5942000 	ldr	r2, [r4]
  3ad3a8:	e28db044 	add	fp, sp, #68	; 0x44
  3ad3ac:	e1a0000a 	mov	r0, sl
  3ad3b0:	e1a01007 	mov	r1, r7
  3ad3b4:	ed937a01 	flds	s14, [r3, #4]
  3ad3b8:	ed8d7a03 	fsts	s14, [sp, #12]
  3ad3bc:	ed8d7a0c 	fsts	s14, [sp, #48]
  3ad3c0:	ed935a04 	flds	s10, [r3, #16]
  3ad3c4:	ed8d5a0f 	fsts	s10, [sp, #60]
  3ad3c8:	edd37a05 	flds	s15, [r3, #20]
  3ad3cc:	edcd7a04 	fsts	s15, [sp, #16]
  3ad3d0:	edd36a03 	flds	s13, [r3, #12]
  3ad3d4:	edcd6a05 	fsts	s13, [sp, #20]
  3ad3d8:	ed936a02 	flds	s12, [r3, #8]
  3ad3dc:	ed8d6a0a 	fsts	s12, [sp, #40]
  3ad3e0:	edd35a00 	flds	s11, [r3]
  3ad3e4:	e28d3038 	add	r3, sp, #56	; 0x38
  3ad3e8:	edcd5a02 	fsts	s11, [sp, #8]
  3ad3ec:	e58d3004 	str	r3, [sp, #4]
  3ad3f0:	edcd6a17 	fsts	s13, [sp, #92]
  3ad3f4:	ed8d5a18 	fsts	s10, [sp, #96]
  3ad3f8:	edcd7a19 	fsts	s15, [sp, #100]
  3ad3fc:	edcd6a14 	fsts	s13, [sp, #80]
  3ad400:	ed8d5a15 	fsts	s10, [sp, #84]
  3ad404:	ed8d6a16 	fsts	s12, [sp, #88]
  3ad408:	edcd5a11 	fsts	s11, [sp, #68]
  3ad40c:	ed8d5a12 	fsts	s10, [sp, #72]
  3ad410:	ed8d6a13 	fsts	s12, [sp, #76]
  3ad414:	edcd5a0e 	fsts	s11, [sp, #56]
  3ad418:	edcd7a10 	fsts	s15, [sp, #64]
  3ad41c:	edcd5a0b 	fsts	s11, [sp, #44]
  3ad420:	ed8d6a0d 	fsts	s12, [sp, #52]
  3ad424:	edcd6a08 	fsts	s13, [sp, #32]
  3ad428:	ed8d7a09 	fsts	s14, [sp, #36]
  3ad42c:	ed8d7a06 	fsts	s14, [sp, #24]
  3ad430:	edcd7a07 	fsts	s15, [sp, #28]
  3ad434:	eb0017f2 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad438:	e1a00007 	mov	r0, r7
  3ad43c:	e1a0100b 	mov	r1, fp
  3ad440:	e5942000 	ldr	r2, [r4]
  3ad444:	eb0017ee 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad448:	e5942000 	ldr	r2, [r4]
  3ad44c:	e1a0000b 	mov	r0, fp
  3ad450:	e59d1004 	ldr	r1, [sp, #4]
  3ad454:	eb0017ea 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad458:	e28d902c 	add	r9, sp, #44	; 0x2c
  3ad45c:	e28d6020 	add	r6, sp, #32	; 0x20
  3ad460:	e59d0004 	ldr	r0, [sp, #4]
  3ad464:	e1a0100a 	mov	r1, sl
  3ad468:	e5942000 	ldr	r2, [r4]
  3ad46c:	eb0017e4 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad470:	e28d8014 	add	r8, sp, #20	; 0x14
  3ad474:	e1a00009 	mov	r0, r9
  3ad478:	e1a01006 	mov	r1, r6
  3ad47c:	e5942000 	ldr	r2, [r4]
  3ad480:	e28d5008 	add	r5, sp, #8	; 0x8
  3ad484:	eb0017de 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad488:	e1a00006 	mov	r0, r6
  3ad48c:	e1a01008 	mov	r1, r8
  3ad490:	e5942000 	ldr	r2, [r4]
  3ad494:	eb0017da 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad498:	e5942000 	ldr	r2, [r4]
  3ad49c:	e1a00008 	mov	r0, r8
  3ad4a0:	e1a01005 	mov	r1, r5
  3ad4a4:	eb0017d6 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad4a8:	e1a00005 	mov	r0, r5
  3ad4ac:	e1a01009 	mov	r1, r9
  3ad4b0:	e5942000 	ldr	r2, [r4]
  3ad4b4:	eb0017d2 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad4b8:	e1a0000a 	mov	r0, sl
  3ad4bc:	e1a01008 	mov	r1, r8
  3ad4c0:	e5942000 	ldr	r2, [r4]
  3ad4c4:	eb0017ce 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad4c8:	e1a00007 	mov	r0, r7
  3ad4cc:	e1a01006 	mov	r1, r6
  3ad4d0:	e5942000 	ldr	r2, [r4]
  3ad4d4:	eb0017ca 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad4d8:	e1a00009 	mov	r0, r9
  3ad4dc:	e1a0100b 	mov	r1, fp
  3ad4e0:	e5942000 	ldr	r2, [r4]
  3ad4e4:	eb0017c6 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad4e8:	e59d0004 	ldr	r0, [sp, #4]
  3ad4ec:	e1a01005 	mov	r1, r5
  3ad4f0:	e5942000 	ldr	r2, [r4]
  3ad4f4:	eb0017c2 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad4f8:	e28dd06c 	add	sp, sp, #108	; 0x6c
  3ad4fc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
