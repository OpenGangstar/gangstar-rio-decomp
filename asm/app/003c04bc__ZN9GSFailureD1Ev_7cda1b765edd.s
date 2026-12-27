/* _ZN9GSFailureD1Ev
 * GSFailure::~GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21545
 * Address: 0x003c04bc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21545
 * Status: analysis listing
 */

003c04bc <_ZN9GSFailureD1Ev>:
  3c04bc:	e92d4070 	push	{r4, r5, r6, lr}
  3c04c0:	e59f4078 	ldr	r4, [pc, #120]	; 3c0540 <_ZN9GSFailureD1Ev+0x84>
  3c04c4:	e59f2078 	ldr	r2, [pc, #120]	; 3c0544 <_ZN9GSFailureD1Ev+0x88>
  3c04c8:	e1a05000 	mov	r5, r0
  3c04cc:	e08f4004 	add	r4, pc, r4
  3c04d0:	e59f3070 	ldr	r3, [pc, #112]	; 3c0548 <_ZN9GSFailureD1Ev+0x8c>
  3c04d4:	e7946002 	ldr	r6, [r4, r2]
  3c04d8:	e7943003 	ldr	r3, [r4, r3]
  3c04dc:	e2833008 	add	r3, r3, #8	; 0x8
  3c04e0:	e5803000 	str	r3, [r0]
  3c04e4:	e5963000 	ldr	r3, [r6]
  3c04e8:	e1a00003 	mov	r0, r3
  3c04ec:	e5933000 	ldr	r3, [r3]
  3c04f0:	e1a0e00f 	mov	lr, pc
  3c04f4:	e593f140 	ldr	pc, [r3, #320]
  3c04f8:	e3500000 	cmp	r0, #0	; 0x0
  3c04fc:	0a000007 	beq	3c0520 <_ZN9GSFailureD1Ev+0x64>
  3c0500:	e5963000 	ldr	r3, [r6]
  3c0504:	e1a00003 	mov	r0, r3
  3c0508:	e5933000 	ldr	r3, [r3]
  3c050c:	e1a0e00f 	mov	lr, pc
  3c0510:	e593f140 	ldr	pc, [r3, #320]
  3c0514:	e5903000 	ldr	r3, [r0]
  3c0518:	e1a0e00f 	mov	lr, pc
  3c051c:	e593f118 	ldr	pc, [r3, #280]
  3c0520:	ebff4202 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c0524:	eb0604c7 	bl	541848 <_ZN12SoundManager12resumeAllSfxEv>
  3c0528:	e59f301c 	ldr	r3, [pc, #28]	; 3c054c <_ZN9GSFailureD1Ev+0x90>
  3c052c:	e3a02000 	mov	r2, #0	; 0x0
  3c0530:	e1a00005 	mov	r0, r5
  3c0534:	e7943003 	ldr	r3, [r4, r3]
  3c0538:	e5c32000 	strb	r2, [r3]
  3c053c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c0540:	00ac4fd8 	.word	0x00ac4fd8
  3c0544:	00003748 	.word	0x00003748
  3c0548:	0000188c 	.word	0x0000188c
  3c054c:	0000329c 	.word	0x0000329c
