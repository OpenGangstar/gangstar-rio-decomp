/* _ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE
 * GS3DStuff::draw3DBoxBuffered(glitch::core::aabbox3d<float> const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21275
 * Address: 0x003b352c  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 21275
 * Status: analysis listing
 */

003b352c <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>:
  3b352c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b3530:	edd06a03 	flds	s13, [r0, #12]
  3b3534:	edd04a00 	flds	s9, [r0]
  3b3538:	eeb66a00 	fconsts	s12, #96
  3b353c:	edd07a05 	flds	s15, [r0, #20]
  3b3540:	ed907a04 	flds	s14, [r0, #16]
  3b3544:	edd05a01 	flds	s11, [r0, #4]
  3b3548:	ed905a02 	flds	s10, [r0, #8]
  3b354c:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  3b3550:	e1a04001 	mov	r4, r1
  3b3554:	e28d5008 	add	r5, sp, #8	; 0x8
  3b3558:	e1a02004 	mov	r2, r4
  3b355c:	e285a00c 	add	sl, r5, #12	; 0xc
  3b3560:	e2858018 	add	r8, r5, #24	; 0x18
  3b3564:	e1a00005 	mov	r0, r5
  3b3568:	e1a0100a 	mov	r1, sl
  3b356c:	e2853048 	add	r3, r5, #72	; 0x48
  3b3570:	e2859030 	add	r9, r5, #48	; 0x30
  3b3574:	e58d3004 	str	r3, [sp, #4]
  3b3578:	e2857024 	add	r7, r5, #36	; 0x24
  3b357c:	e285b03c 	add	fp, r5, #60	; 0x3c
  3b3580:	e2856054 	add	r6, r5, #84	; 0x54
  3b3584:	ee744aa6 	fadds	s9, s9, s13
  3b3588:	ee755a87 	fadds	s11, s11, s14
  3b358c:	ee244a86 	fmuls	s8, s9, s12
  3b3590:	ee355a27 	fadds	s10, s10, s15
  3b3594:	ee654a86 	fmuls	s9, s11, s12
  3b3598:	ee255a06 	fmuls	s10, s10, s12
  3b359c:	ee746a66 	fsubs	s13, s8, s13
  3b35a0:	ee347ac7 	fsubs	s14, s9, s14
  3b35a4:	ee346a26 	fadds	s12, s8, s13
  3b35a8:	ee757a67 	fsubs	s15, s10, s15
  3b35ac:	ed8d6a0b 	fsts	s12, [sp, #44]
  3b35b0:	ed8d6a02 	fsts	s12, [sp, #8]
  3b35b4:	ed8d6a05 	fsts	s12, [sp, #20]
  3b35b8:	ed8d6a08 	fsts	s12, [sp, #32]
  3b35bc:	ee745a87 	fadds	s11, s9, s14
  3b35c0:	ee356a67 	fsubs	s12, s10, s15
  3b35c4:	edcd5a15 	fsts	s11, [sp, #84]
  3b35c8:	edcd5a03 	fsts	s11, [sp, #12]
  3b35cc:	edcd5a09 	fsts	s11, [sp, #36]
  3b35d0:	edcd5a0f 	fsts	s11, [sp, #60]
  3b35d4:	ee746a66 	fsubs	s13, s8, s13
  3b35d8:	ed8d6a19 	fsts	s12, [sp, #100]
  3b35dc:	ed8d6a0a 	fsts	s12, [sp, #40]
  3b35e0:	ed8d6a0d 	fsts	s12, [sp, #52]
  3b35e4:	ed8d6a16 	fsts	s12, [sp, #88]
  3b35e8:	ee347ac7 	fsubs	s14, s9, s14
  3b35ec:	edcd6a17 	fsts	s13, [sp, #92]
  3b35f0:	edcd6a0e 	fsts	s13, [sp, #56]
  3b35f4:	edcd6a11 	fsts	s13, [sp, #68]
  3b35f8:	edcd6a14 	fsts	s13, [sp, #80]
  3b35fc:	ee757a27 	fadds	s15, s10, s15
  3b3600:	ed8d7a18 	fsts	s14, [sp, #96]
  3b3604:	ed8d7a06 	fsts	s14, [sp, #24]
  3b3608:	ed8d7a0c 	fsts	s14, [sp, #48]
  3b360c:	ed8d7a12 	fsts	s14, [sp, #72]
  3b3610:	edcd7a13 	fsts	s15, [sp, #76]
  3b3614:	edcd7a04 	fsts	s15, [sp, #16]
  3b3618:	edcd7a07 	fsts	s15, [sp, #28]
  3b361c:	edcd7a10 	fsts	s15, [sp, #64]
  3b3620:	ebffff77 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3624:	e1a00005 	mov	r0, r5
  3b3628:	e1a01008 	mov	r1, r8
  3b362c:	e1a02004 	mov	r2, r4
  3b3630:	ebffff73 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3634:	e1a00005 	mov	r0, r5
  3b3638:	e1a01009 	mov	r1, r9
  3b363c:	e1a02004 	mov	r2, r4
  3b3640:	ebffff6f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3644:	e1a0000a 	mov	r0, sl
  3b3648:	e1a01007 	mov	r1, r7
  3b364c:	e1a02004 	mov	r2, r4
  3b3650:	ebffff6b 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3654:	e1a0000a 	mov	r0, sl
  3b3658:	e1a0100b 	mov	r1, fp
  3b365c:	e1a02004 	mov	r2, r4
  3b3660:	ebffff67 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3664:	e1a00008 	mov	r0, r8
  3b3668:	e1a01007 	mov	r1, r7
  3b366c:	e1a02004 	mov	r2, r4
  3b3670:	ebffff63 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3674:	e1a00008 	mov	r0, r8
  3b3678:	e59d1004 	ldr	r1, [sp, #4]
  3b367c:	e1a02004 	mov	r2, r4
  3b3680:	ebffff5f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3684:	e1a00007 	mov	r0, r7
  3b3688:	e1a01006 	mov	r1, r6
  3b368c:	e1a02004 	mov	r2, r4
  3b3690:	ebffff5b 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b3694:	e1a00009 	mov	r0, r9
  3b3698:	e1a0100b 	mov	r1, fp
  3b369c:	e1a02004 	mov	r2, r4
  3b36a0:	ebffff57 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b36a4:	e1a00009 	mov	r0, r9
  3b36a8:	e59d1004 	ldr	r1, [sp, #4]
  3b36ac:	e1a02004 	mov	r2, r4
  3b36b0:	ebffff53 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b36b4:	e1a0000b 	mov	r0, fp
  3b36b8:	e1a01006 	mov	r1, r6
  3b36bc:	e1a02004 	mov	r2, r4
  3b36c0:	ebffff4f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b36c4:	e59d0004 	ldr	r0, [sp, #4]
  3b36c8:	e1a01006 	mov	r1, r6
  3b36cc:	e1a02004 	mov	r2, r4
  3b36d0:	ebffff4b 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b36d4:	e28dd06c 	add	sp, sp, #108	; 0x6c
  3b36d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
