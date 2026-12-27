/* _ZN9GSFailureC2Ev
 * GSFailure::GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3096
 * Address: 0x003c02c0  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3096
 * Status: analysis listing
 */

003c02c0 <_ZN9GSFailureC2Ev>:
  3c02c0:	e92d4070 	push	{r4, r5, r6, lr}
  3c02c4:	e59f5098 	ldr	r5, [pc, #152]	; 3c0364 <_ZN9GSFailureC2Ev+0xa4>
  3c02c8:	e59f1098 	ldr	r1, [pc, #152]	; 3c0368 <_ZN9GSFailureC2Ev+0xa8>
  3c02cc:	e3a03000 	mov	r3, #0	; 0x0
  3c02d0:	e08f5005 	add	r5, pc, r5
  3c02d4:	e59f2090 	ldr	r2, [pc, #144]	; 3c036c <_ZN9GSFailureC2Ev+0xac>
  3c02d8:	e5803014 	str	r3, [r0, #20]
  3c02dc:	e1a04000 	mov	r4, r0
  3c02e0:	e7956001 	ldr	r6, [r5, r1]
  3c02e4:	e7952002 	ldr	r2, [r5, r2]
  3c02e8:	e5803004 	str	r3, [r0, #4]
  3c02ec:	e5803008 	str	r3, [r0, #8]
  3c02f0:	e2822008 	add	r2, r2, #8	; 0x8
  3c02f4:	e580300c 	str	r3, [r0, #12]
  3c02f8:	e5802000 	str	r2, [r0]
  3c02fc:	e5c03010 	strb	r3, [r0, #16]
  3c0300:	e5c03011 	strb	r3, [r0, #17]
  3c0304:	e5c03012 	strb	r3, [r0, #18]
  3c0308:	e5963000 	ldr	r3, [r6]
  3c030c:	e1a00003 	mov	r0, r3
  3c0310:	e5933000 	ldr	r3, [r3]
  3c0314:	e1a0e00f 	mov	lr, pc
  3c0318:	e593f140 	ldr	pc, [r3, #320]
  3c031c:	e3500000 	cmp	r0, #0	; 0x0
  3c0320:	0a000007 	beq	3c0344 <_ZN9GSFailureC2Ev+0x84>
  3c0324:	e5963000 	ldr	r3, [r6]
  3c0328:	e1a00003 	mov	r0, r3
  3c032c:	e5933000 	ldr	r3, [r3]
  3c0330:	e1a0e00f 	mov	lr, pc
  3c0334:	e593f140 	ldr	pc, [r3, #320]
  3c0338:	e5903000 	ldr	r3, [r0]
  3c033c:	e1a0e00f 	mov	lr, pc
  3c0340:	e593f11c 	ldr	pc, [r3, #284]
  3c0344:	ebff4279 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c0348:	eb06052b 	bl	5417fc <_ZN12SoundManager11pauseAllSfxEv>
  3c034c:	e59f301c 	ldr	r3, [pc, #28]	; 3c0370 <_ZN9GSFailureC2Ev+0xb0>
  3c0350:	e3a02001 	mov	r2, #1	; 0x1
  3c0354:	e1a00004 	mov	r0, r4
  3c0358:	e7953003 	ldr	r3, [r5, r3]
  3c035c:	e5c32000 	strb	r2, [r3]
  3c0360:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c0364:	00ac51d4 	.word	0x00ac51d4
  3c0368:	00003748 	.word	0x00003748
  3c036c:	0000188c 	.word	0x0000188c
  3c0370:	0000329c 	.word	0x0000329c
