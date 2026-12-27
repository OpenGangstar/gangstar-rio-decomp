/* _ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE
 * GS3DStuff::drawBox(glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12375
 * Address: 0x003ad558  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 12375
 * Status: analysis listing
 */

003ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>:
  3ad558:	e3a02000 	mov	r2, #0	; 0x0
  3ad55c:	e1a03000 	mov	r3, r0
  3ad560:	e7c7201f 	bfc	r2, #0, #8
  3ad564:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ad568:	ed937a01 	flds	s14, [r3, #4]
  3ad56c:	e24dd064 	sub	sp, sp, #100	; 0x64
  3ad570:	ed8d7a01 	fsts	s14, [sp, #4]
  3ad574:	e7cf241f 	bfc	r2, #8, #8
  3ad578:	e28da054 	add	sl, sp, #84	; 0x54
  3ad57c:	e28d7048 	add	r7, sp, #72	; 0x48
  3ad580:	e7d7281f 	bfc	r2, #16, #8
  3ad584:	e1a0000a 	mov	r0, sl
  3ad588:	e1a01007 	mov	r1, r7
  3ad58c:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad590:	ed8d7a0a 	fsts	s14, [sp, #40]
  3ad594:	ed935a04 	flds	s10, [r3, #16]
  3ad598:	ed8d5a0d 	fsts	s10, [sp, #52]
  3ad59c:	edd37a05 	flds	s15, [r3, #20]
  3ad5a0:	edcd7a02 	fsts	s15, [sp, #8]
  3ad5a4:	edd36a03 	flds	s13, [r3, #12]
  3ad5a8:	edcd6a03 	fsts	s13, [sp, #12]
  3ad5ac:	ed936a02 	flds	s12, [r3, #8]
  3ad5b0:	ed8d6a08 	fsts	s12, [sp, #32]
  3ad5b4:	edd35a00 	flds	s11, [r3]
  3ad5b8:	edcd6a15 	fsts	s13, [sp, #84]
  3ad5bc:	edcd5a00 	fsts	s11, [sp]
  3ad5c0:	ed8d5a16 	fsts	s10, [sp, #88]
  3ad5c4:	edcd7a17 	fsts	s15, [sp, #92]
  3ad5c8:	edcd6a12 	fsts	s13, [sp, #72]
  3ad5cc:	ed8d5a13 	fsts	s10, [sp, #76]
  3ad5d0:	ed8d6a14 	fsts	s12, [sp, #80]
  3ad5d4:	edcd5a0f 	fsts	s11, [sp, #60]
  3ad5d8:	ed8d5a10 	fsts	s10, [sp, #64]
  3ad5dc:	ed8d6a11 	fsts	s12, [sp, #68]
  3ad5e0:	edcd5a0c 	fsts	s11, [sp, #48]
  3ad5e4:	edcd7a0e 	fsts	s15, [sp, #56]
  3ad5e8:	edcd5a09 	fsts	s11, [sp, #36]
  3ad5ec:	ed8d6a0b 	fsts	s12, [sp, #44]
  3ad5f0:	edcd6a06 	fsts	s13, [sp, #24]
  3ad5f4:	ed8d7a07 	fsts	s14, [sp, #28]
  3ad5f8:	ed8d7a04 	fsts	s14, [sp, #16]
  3ad5fc:	edcd7a05 	fsts	s15, [sp, #20]
  3ad600:	eb00177f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad604:	e3a02000 	mov	r2, #0	; 0x0
  3ad608:	e28d403c 	add	r4, sp, #60	; 0x3c
  3ad60c:	e7c7201f 	bfc	r2, #0, #8
  3ad610:	e1a00007 	mov	r0, r7
  3ad614:	e7cf241f 	bfc	r2, #8, #8
  3ad618:	e1a01004 	mov	r1, r4
  3ad61c:	e7d7281f 	bfc	r2, #16, #8
  3ad620:	e28d9030 	add	r9, sp, #48	; 0x30
  3ad624:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad628:	e28d5024 	add	r5, sp, #36	; 0x24
  3ad62c:	eb001774 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad630:	e3a02000 	mov	r2, #0	; 0x0
  3ad634:	e7c7201f 	bfc	r2, #0, #8
  3ad638:	e1a00004 	mov	r0, r4
  3ad63c:	e7cf241f 	bfc	r2, #8, #8
  3ad640:	e1a01009 	mov	r1, r9
  3ad644:	e7d7281f 	bfc	r2, #16, #8
  3ad648:	e28d6018 	add	r6, sp, #24	; 0x18
  3ad64c:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad650:	e28d800c 	add	r8, sp, #12	; 0xc
  3ad654:	eb00176a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad658:	e3a02000 	mov	r2, #0	; 0x0
  3ad65c:	e7c7201f 	bfc	r2, #0, #8
  3ad660:	e1a00009 	mov	r0, r9
  3ad664:	e7cf241f 	bfc	r2, #8, #8
  3ad668:	e1a0100a 	mov	r1, sl
  3ad66c:	e7d7281f 	bfc	r2, #16, #8
  3ad670:	e1a0b00d 	mov	fp, sp
  3ad674:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad678:	eb001761 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad67c:	e3a02000 	mov	r2, #0	; 0x0
  3ad680:	e7c7201f 	bfc	r2, #0, #8
  3ad684:	e1a00005 	mov	r0, r5
  3ad688:	e7cf241f 	bfc	r2, #8, #8
  3ad68c:	e1a01006 	mov	r1, r6
  3ad690:	e7d7281f 	bfc	r2, #16, #8
  3ad694:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad698:	eb001759 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad69c:	e3a02000 	mov	r2, #0	; 0x0
  3ad6a0:	e7c7201f 	bfc	r2, #0, #8
  3ad6a4:	e1a00006 	mov	r0, r6
  3ad6a8:	e7cf241f 	bfc	r2, #8, #8
  3ad6ac:	e1a01008 	mov	r1, r8
  3ad6b0:	e7d7281f 	bfc	r2, #16, #8
  3ad6b4:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad6b8:	eb001751 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad6bc:	e3a02000 	mov	r2, #0	; 0x0
  3ad6c0:	e7c7201f 	bfc	r2, #0, #8
  3ad6c4:	e1a00008 	mov	r0, r8
  3ad6c8:	e7cf241f 	bfc	r2, #8, #8
  3ad6cc:	e1a0100d 	mov	r1, sp
  3ad6d0:	e7d7281f 	bfc	r2, #16, #8
  3ad6d4:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad6d8:	eb001749 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad6dc:	e3a02000 	mov	r2, #0	; 0x0
  3ad6e0:	e7c7201f 	bfc	r2, #0, #8
  3ad6e4:	e1a0000d 	mov	r0, sp
  3ad6e8:	e7cf241f 	bfc	r2, #8, #8
  3ad6ec:	e1a01005 	mov	r1, r5
  3ad6f0:	e7d7281f 	bfc	r2, #16, #8
  3ad6f4:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad6f8:	eb001741 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad6fc:	e3a02000 	mov	r2, #0	; 0x0
  3ad700:	e7c7201f 	bfc	r2, #0, #8
  3ad704:	e1a0000a 	mov	r0, sl
  3ad708:	e7cf241f 	bfc	r2, #8, #8
  3ad70c:	e1a01008 	mov	r1, r8
  3ad710:	e7d7281f 	bfc	r2, #16, #8
  3ad714:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad718:	eb001739 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad71c:	e3a02000 	mov	r2, #0	; 0x0
  3ad720:	e7c7201f 	bfc	r2, #0, #8
  3ad724:	e1a00007 	mov	r0, r7
  3ad728:	e7cf241f 	bfc	r2, #8, #8
  3ad72c:	e1a01006 	mov	r1, r6
  3ad730:	e7d7281f 	bfc	r2, #16, #8
  3ad734:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad738:	eb001731 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad73c:	e3a02000 	mov	r2, #0	; 0x0
  3ad740:	e7c7201f 	bfc	r2, #0, #8
  3ad744:	e1a00005 	mov	r0, r5
  3ad748:	e7cf241f 	bfc	r2, #8, #8
  3ad74c:	e1a01004 	mov	r1, r4
  3ad750:	e7d7281f 	bfc	r2, #16, #8
  3ad754:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad758:	eb001729 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad75c:	e3a02000 	mov	r2, #0	; 0x0
  3ad760:	e7c7201f 	bfc	r2, #0, #8
  3ad764:	e1a00009 	mov	r0, r9
  3ad768:	e7cf241f 	bfc	r2, #8, #8
  3ad76c:	e1a0100d 	mov	r1, sp
  3ad770:	e7d7281f 	bfc	r2, #16, #8
  3ad774:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3ad778:	eb001721 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ad77c:	e28dd064 	add	sp, sp, #100	; 0x64
  3ad780:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
