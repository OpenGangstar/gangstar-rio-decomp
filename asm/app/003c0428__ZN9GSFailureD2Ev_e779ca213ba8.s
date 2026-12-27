/* _ZN9GSFailureD2Ev
 * GSFailure::~GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32661
 * Address: 0x003c0428  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32661
 * Status: analysis listing
 */

003c0428 <_ZN9GSFailureD2Ev>:
  3c0428:	e92d4070 	push	{r4, r5, r6, lr}
  3c042c:	e59f4078 	ldr	r4, [pc, #120]	; 3c04ac <_ZN9GSFailureD2Ev+0x84>
  3c0430:	e59f2078 	ldr	r2, [pc, #120]	; 3c04b0 <_ZN9GSFailureD2Ev+0x88>
  3c0434:	e1a05000 	mov	r5, r0
  3c0438:	e08f4004 	add	r4, pc, r4
  3c043c:	e59f3070 	ldr	r3, [pc, #112]	; 3c04b4 <_ZN9GSFailureD2Ev+0x8c>
  3c0440:	e7946002 	ldr	r6, [r4, r2]
  3c0444:	e7943003 	ldr	r3, [r4, r3]
  3c0448:	e2833008 	add	r3, r3, #8	; 0x8
  3c044c:	e5803000 	str	r3, [r0]
  3c0450:	e5963000 	ldr	r3, [r6]
  3c0454:	e1a00003 	mov	r0, r3
  3c0458:	e5933000 	ldr	r3, [r3]
  3c045c:	e1a0e00f 	mov	lr, pc
  3c0460:	e593f140 	ldr	pc, [r3, #320]
  3c0464:	e3500000 	cmp	r0, #0	; 0x0
  3c0468:	0a000007 	beq	3c048c <_ZN9GSFailureD2Ev+0x64>
  3c046c:	e5963000 	ldr	r3, [r6]
  3c0470:	e1a00003 	mov	r0, r3
  3c0474:	e5933000 	ldr	r3, [r3]
  3c0478:	e1a0e00f 	mov	lr, pc
  3c047c:	e593f140 	ldr	pc, [r3, #320]
  3c0480:	e5903000 	ldr	r3, [r0]
  3c0484:	e1a0e00f 	mov	lr, pc
  3c0488:	e593f118 	ldr	pc, [r3, #280]
  3c048c:	ebff4227 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c0490:	eb0604ec 	bl	541848 <_ZN12SoundManager12resumeAllSfxEv>
  3c0494:	e59f301c 	ldr	r3, [pc, #28]	; 3c04b8 <_ZN9GSFailureD2Ev+0x90>
  3c0498:	e3a02000 	mov	r2, #0	; 0x0
  3c049c:	e1a00005 	mov	r0, r5
  3c04a0:	e7943003 	ldr	r3, [r4, r3]
  3c04a4:	e5c32000 	strb	r2, [r3]
  3c04a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c04ac:	00ac506c 	.word	0x00ac506c
  3c04b0:	00003748 	.word	0x00003748
  3c04b4:	0000188c 	.word	0x0000188c
  3c04b8:	0000329c 	.word	0x0000329c
