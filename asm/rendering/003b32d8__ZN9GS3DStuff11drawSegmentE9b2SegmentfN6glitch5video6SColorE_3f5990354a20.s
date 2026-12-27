/* _ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE
 * GS3DStuff::drawSegment(b2Segment, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21894
 * Address: 0x003b32d8  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 21894
 * Status: analysis listing
 */

003b32d8 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>:
  3b32d8:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  3b32dc:	eddf7a18 	flds	s15, [pc, #96]
  3b32e0:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3b32e4:	ed9f7a17 	flds	s14, [pc, #92]
  3b32e8:	e1a0c00d 	mov	ip, sp
  3b32ec:	ed8d7a06 	fsts	s14, [sp, #24]
  3b32f0:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  3b32f4:	ed8d7a09 	fsts	s14, [sp, #36]
  3b32f8:	eddd6a02 	flds	s13, [sp, #8]
  3b32fc:	ed9d7a03 	flds	s14, [sp, #12]
  3b3300:	ee266aa7 	fmuls	s12, s13, s15
  3b3304:	e28d001c 	add	r0, sp, #28	; 0x1c
  3b3308:	e28d1010 	add	r1, sp, #16	; 0x10
  3b330c:	e59d2030 	ldr	r2, [sp, #48]
  3b3310:	e59d3034 	ldr	r3, [sp, #52]
  3b3314:	ee676a27 	fmuls	s13, s14, s15
  3b3318:	ed9d7a00 	flds	s14, [sp]
  3b331c:	ed8d6a04 	fsts	s12, [sp, #16]
  3b3320:	ee277a27 	fmuls	s14, s14, s15
  3b3324:	edcd6a05 	fsts	s13, [sp, #20]
  3b3328:	eddd6a01 	flds	s13, [sp, #4]
  3b332c:	ee667aa7 	fmuls	s15, s13, s15
  3b3330:	ed8d7a07 	fsts	s14, [sp, #28]
  3b3334:	edcd7a08 	fsts	s15, [sp, #32]
  3b3338:	eb000003 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  3b333c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3b3340:	e8bd8000 	pop	{pc}
  3b3344:	42c80000 	.word	0x42c80000
  3b3348:	00000000 	.word	0x00000000
