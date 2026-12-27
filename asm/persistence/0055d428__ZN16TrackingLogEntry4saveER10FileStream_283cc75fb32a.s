/* _ZN16TrackingLogEntry4saveER10FileStream
 * TrackingLogEntry::save(FileStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2391
 * Address: 0x0055d428  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLogEntry
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2391
 * Status: analysis listing
 */

0055d428 <_ZN16TrackingLogEntry4saveER10FileStream>:
  55d428:	e92d4030 	push	{r4, r5, lr}
  55d42c:	e1a04001 	mov	r4, r1
  55d430:	e24dd00c 	sub	sp, sp, #12	; 0xc
  55d434:	e1a05000 	mov	r5, r0
  55d438:	e1a01000 	mov	r1, r0
  55d43c:	e5943000 	ldr	r3, [r4]
  55d440:	e3a02004 	mov	r2, #4	; 0x4
  55d444:	e1a00004 	mov	r0, r4
  55d448:	e1a0e00f 	mov	lr, pc
  55d44c:	e593f010 	ldr	pc, [r3, #16]
  55d450:	e2851004 	add	r1, r5, #4	; 0x4
  55d454:	e5943000 	ldr	r3, [r4]
  55d458:	e3a02004 	mov	r2, #4	; 0x4
  55d45c:	e1a00004 	mov	r0, r4
  55d460:	e1a0e00f 	mov	lr, pc
  55d464:	e593f010 	ldr	pc, [r3, #16]
  55d468:	e285100c 	add	r1, r5, #12	; 0xc
  55d46c:	e5943000 	ldr	r3, [r4]
  55d470:	e3a02004 	mov	r2, #4	; 0x4
  55d474:	e1a00004 	mov	r0, r4
  55d478:	e1a0e00f 	mov	lr, pc
  55d47c:	e593f010 	ldr	pc, [r3, #16]
  55d480:	e2851010 	add	r1, r5, #16	; 0x10
  55d484:	e5943000 	ldr	r3, [r4]
  55d488:	e3a02004 	mov	r2, #4	; 0x4
  55d48c:	e1a00004 	mov	r0, r4
  55d490:	e1a0e00f 	mov	lr, pc
  55d494:	e593f010 	ldr	pc, [r3, #16]
  55d498:	e2851014 	add	r1, r5, #20	; 0x14
  55d49c:	e5943000 	ldr	r3, [r4]
  55d4a0:	e3a02004 	mov	r2, #4	; 0x4
  55d4a4:	e1a00004 	mov	r0, r4
  55d4a8:	e1a0e00f 	mov	lr, pc
  55d4ac:	e593f010 	ldr	pc, [r3, #16]
  55d4b0:	e2851018 	add	r1, r5, #24	; 0x18
  55d4b4:	e5943000 	ldr	r3, [r4]
  55d4b8:	e3a02004 	mov	r2, #4	; 0x4
  55d4bc:	e1a00004 	mov	r0, r4
  55d4c0:	e1a0e00f 	mov	lr, pc
  55d4c4:	e593f010 	ldr	pc, [r3, #16]
  55d4c8:	e285101c 	add	r1, r5, #28	; 0x1c
  55d4cc:	e5943000 	ldr	r3, [r4]
  55d4d0:	e3a02004 	mov	r2, #4	; 0x4
  55d4d4:	e1a00004 	mov	r0, r4
  55d4d8:	e1a0e00f 	mov	lr, pc
  55d4dc:	e593f010 	ldr	pc, [r3, #16]
  55d4e0:	e2851020 	add	r1, r5, #32	; 0x20
  55d4e4:	e5943000 	ldr	r3, [r4]
  55d4e8:	e3a02004 	mov	r2, #4	; 0x4
  55d4ec:	e1a00004 	mov	r0, r4
  55d4f0:	e1a0e00f 	mov	lr, pc
  55d4f4:	e593f010 	ldr	pc, [r3, #16]
  55d4f8:	e2851024 	add	r1, r5, #36	; 0x24
  55d4fc:	e5943000 	ldr	r3, [r4]
  55d500:	e3a02004 	mov	r2, #4	; 0x4
  55d504:	e1a00004 	mov	r0, r4
  55d508:	e1a0e00f 	mov	lr, pc
  55d50c:	e593f010 	ldr	pc, [r3, #16]
  55d510:	e595c030 	ldr	ip, [r5, #48]
  55d514:	e28d1008 	add	r1, sp, #8	; 0x8
  55d518:	e5943000 	ldr	r3, [r4]
  55d51c:	e3a02004 	mov	r2, #4	; 0x4
  55d520:	e1a00004 	mov	r0, r4
  55d524:	e51cc00c 	ldr	ip, [ip, #-12]
  55d528:	e521c004 	str	ip, [r1, #-4]!
  55d52c:	e1a0e00f 	mov	lr, pc
  55d530:	e593f010 	ldr	pc, [r3, #16]
  55d534:	e1a00004 	mov	r0, r4
  55d538:	e5951030 	ldr	r1, [r5, #48]
  55d53c:	e5943000 	ldr	r3, [r4]
  55d540:	e59d2004 	ldr	r2, [sp, #4]
  55d544:	e1a0e00f 	mov	lr, pc
  55d548:	e593f010 	ldr	pc, [r3, #16]
  55d54c:	e28dd00c 	add	sp, sp, #12	; 0xc
  55d550:	e8bd8030 	pop	{r4, r5, pc}
