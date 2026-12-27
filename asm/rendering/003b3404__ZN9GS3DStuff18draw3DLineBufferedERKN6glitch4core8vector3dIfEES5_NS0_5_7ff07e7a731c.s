/* _ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE
 * GS3DStuff::draw3DLineBuffered(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24058
 * Address: 0x003b3404  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 24058
 * Status: analysis listing
 */

003b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>:
  3b3404:	e92d4070 	push	{r4, r5, r6, lr}
  3b3408:	e59f3080 	ldr	r3, [pc, #128]	; 3b3490 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x8c>
  3b340c:	e24dd010 	sub	sp, sp, #16	; 0x10
  3b3410:	e1a06001 	mov	r6, r1
  3b3414:	e28d4010 	add	r4, sp, #16	; 0x10
  3b3418:	e79f5003 	ldr	r5, [pc, r3]
  3b341c:	e1a01000 	mov	r1, r0
  3b3420:	e1a00005 	mov	r0, r5
  3b3424:	e524200c 	str	r2, [r4, #-12]!
  3b3428:	eb010cf5 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  3b342c:	e1a01006 	mov	r1, r6
  3b3430:	e1a00005 	mov	r0, r5
  3b3434:	eb010cf2 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  3b3438:	e1a00004 	mov	r0, r4
  3b343c:	eb019fc3 	bl	41b350 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2b38>
  3b3440:	e1a00004 	mov	r0, r4
  3b3444:	eb019fc1 	bl	41b350 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2b38>
  3b3448:	e59f3044 	ldr	r3, [pc, #68]	; 3b3494 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE+0x90>
  3b344c:	e28d0010 	add	r0, sp, #16	; 0x10
  3b3450:	e79f4003 	ldr	r4, [pc, r3]
  3b3454:	e5942004 	ldr	r2, [r4, #4]
  3b3458:	e5943000 	ldr	r3, [r4]
  3b345c:	e0633002 	rsb	r3, r3, r2
  3b3460:	e1a030c3 	asr	r3, r3, #1
  3b3464:	e16030b2 	strh	r3, [r0, #-2]!
  3b3468:	eb01a01a 	bl	41b4d8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2cc0>
  3b346c:	e5943000 	ldr	r3, [r4]
  3b3470:	e5942004 	ldr	r2, [r4, #4]
  3b3474:	e28d0010 	add	r0, sp, #16	; 0x10
  3b3478:	e0633002 	rsb	r3, r3, r2
  3b347c:	e1a030c3 	asr	r3, r3, #1
  3b3480:	e16030b4 	strh	r3, [r0, #-4]!
  3b3484:	eb01a013 	bl	41b4d8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2cc0>
  3b3488:	e28dd010 	add	sp, sp, #16	; 0x10
  3b348c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3b3490:	00ad35b4 	.word	0x00ad35b4
  3b3494:	00ad2ee0 	.word	0x00ad2ee0
