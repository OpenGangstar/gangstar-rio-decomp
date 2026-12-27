/* _ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_
 * GS3DStuff::draw3DLineBuffered(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::video::SColor, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8931
 * Address: 0x003b3498  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 8931
 * Status: analysis listing
 */

003b3498 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_>:
  3b3498:	e92d4030 	push	{r4, r5, lr}
  3b349c:	e1a05001 	mov	r5, r1
  3b34a0:	e1a01000 	mov	r1, r0
  3b34a4:	e59f0078 	ldr	r0, [pc, #120]	; 3b3524 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_+0x8c>
  3b34a8:	e24dd014 	sub	sp, sp, #20	; 0x14
  3b34ac:	e79f4000 	ldr	r4, [pc, r0]
  3b34b0:	e1a00004 	mov	r0, r4
  3b34b4:	e58d2004 	str	r2, [sp, #4]
  3b34b8:	e58d3000 	str	r3, [sp]
  3b34bc:	eb010cd0 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  3b34c0:	e1a01005 	mov	r1, r5
  3b34c4:	e1a00004 	mov	r0, r4
  3b34c8:	eb010ccd 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  3b34cc:	e28d0004 	add	r0, sp, #4	; 0x4
  3b34d0:	eb019f9e 	bl	41b350 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2b38>
  3b34d4:	e1a0000d 	mov	r0, sp
  3b34d8:	eb019f9c 	bl	41b350 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2b38>
  3b34dc:	e59f3044 	ldr	r3, [pc, #68]	; 3b3528 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_+0x90>
  3b34e0:	e28d0010 	add	r0, sp, #16	; 0x10
  3b34e4:	e79f4003 	ldr	r4, [pc, r3]
  3b34e8:	e5942004 	ldr	r2, [r4, #4]
  3b34ec:	e5943000 	ldr	r3, [r4]
  3b34f0:	e0633002 	rsb	r3, r3, r2
  3b34f4:	e1a030c3 	asr	r3, r3, #1
  3b34f8:	e16030b2 	strh	r3, [r0, #-2]!
  3b34fc:	eb019ff5 	bl	41b4d8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2cc0>
  3b3500:	e5943000 	ldr	r3, [r4]
  3b3504:	e5942004 	ldr	r2, [r4, #4]
  3b3508:	e28d0010 	add	r0, sp, #16	; 0x10
  3b350c:	e0633002 	rsb	r3, r3, r2
  3b3510:	e1a030c3 	asr	r3, r3, #1
  3b3514:	e16030b4 	strh	r3, [r0, #-4]!
  3b3518:	eb019fee 	bl	41b4d8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2cc0>
  3b351c:	e28dd014 	add	sp, sp, #20	; 0x14
  3b3520:	e8bd8030 	pop	{r4, r5, pc}
  3b3524:	00ad3520 	.word	0x00ad3520
  3b3528:	00ad2e4c 	.word	0x00ad2e4c
