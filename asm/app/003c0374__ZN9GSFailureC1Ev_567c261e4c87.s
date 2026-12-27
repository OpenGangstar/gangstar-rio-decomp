/* _ZN9GSFailureC1Ev
 * GSFailure::GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11781
 * Address: 0x003c0374  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11781
 * Status: analysis listing
 */

003c0374 <_ZN9GSFailureC1Ev>:
  3c0374:	e92d4070 	push	{r4, r5, r6, lr}
  3c0378:	e59f5098 	ldr	r5, [pc, #152]	; 3c0418 <_ZN9GSFailureC1Ev+0xa4>
  3c037c:	e59f1098 	ldr	r1, [pc, #152]	; 3c041c <_ZN9GSFailureC1Ev+0xa8>
  3c0380:	e3a03000 	mov	r3, #0	; 0x0
  3c0384:	e08f5005 	add	r5, pc, r5
  3c0388:	e59f2090 	ldr	r2, [pc, #144]	; 3c0420 <_ZN9GSFailureC1Ev+0xac>
  3c038c:	e5803014 	str	r3, [r0, #20]
  3c0390:	e1a04000 	mov	r4, r0
  3c0394:	e7956001 	ldr	r6, [r5, r1]
  3c0398:	e7952002 	ldr	r2, [r5, r2]
  3c039c:	e5803004 	str	r3, [r0, #4]
  3c03a0:	e5803008 	str	r3, [r0, #8]
  3c03a4:	e2822008 	add	r2, r2, #8	; 0x8
  3c03a8:	e580300c 	str	r3, [r0, #12]
  3c03ac:	e5802000 	str	r2, [r0]
  3c03b0:	e5c03010 	strb	r3, [r0, #16]
  3c03b4:	e5c03011 	strb	r3, [r0, #17]
  3c03b8:	e5c03012 	strb	r3, [r0, #18]
  3c03bc:	e5963000 	ldr	r3, [r6]
  3c03c0:	e1a00003 	mov	r0, r3
  3c03c4:	e5933000 	ldr	r3, [r3]
  3c03c8:	e1a0e00f 	mov	lr, pc
  3c03cc:	e593f140 	ldr	pc, [r3, #320]
  3c03d0:	e3500000 	cmp	r0, #0	; 0x0
  3c03d4:	0a000007 	beq	3c03f8 <_ZN9GSFailureC1Ev+0x84>
  3c03d8:	e5963000 	ldr	r3, [r6]
  3c03dc:	e1a00003 	mov	r0, r3
  3c03e0:	e5933000 	ldr	r3, [r3]
  3c03e4:	e1a0e00f 	mov	lr, pc
  3c03e8:	e593f140 	ldr	pc, [r3, #320]
  3c03ec:	e5903000 	ldr	r3, [r0]
  3c03f0:	e1a0e00f 	mov	lr, pc
  3c03f4:	e593f11c 	ldr	pc, [r3, #284]
  3c03f8:	ebff424c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c03fc:	eb0604fe 	bl	5417fc <_ZN12SoundManager11pauseAllSfxEv>
  3c0400:	e59f301c 	ldr	r3, [pc, #28]	; 3c0424 <_ZN9GSFailureC1Ev+0xb0>
  3c0404:	e3a02001 	mov	r2, #1	; 0x1
  3c0408:	e1a00004 	mov	r0, r4
  3c040c:	e7953003 	ldr	r3, [r5, r3]
  3c0410:	e5c32000 	strb	r2, [r3]
  3c0414:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c0418:	00ac5120 	.word	0x00ac5120
  3c041c:	00003748 	.word	0x00003748
  3c0420:	0000188c 	.word	0x0000188c
  3c0424:	0000329c 	.word	0x0000329c
