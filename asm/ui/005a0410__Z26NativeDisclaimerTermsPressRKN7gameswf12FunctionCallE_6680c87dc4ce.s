/* _Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE
 * NativeDisclaimerTermsPress(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20635
 * Address: 0x005a0410  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20635
 * Status: analysis listing
 */

005a0410 <_Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE>:
  5a0410:	e92d4010 	push	{r4, lr}
  5a0414:	e59f406c 	ldr	r4, [pc, #108]	; 5a0488 <_Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE+0x78>
  5a0418:	e59f206c 	ldr	r2, [pc, #108]	; 5a048c <_Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE+0x7c>
  5a041c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5a0420:	e08f4004 	add	r4, pc, r4
  5a0424:	e3a00004 	mov	r0, #4	; 0x4
  5a0428:	e1a01004 	mov	r1, r4
  5a042c:	e08f2002 	add	r2, pc, r2
  5a0430:	ebf7411d 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a0434:	e59f1054 	ldr	r1, [pc, #84]	; 5a0490 <_Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE+0x80>
  5a0438:	e28d200c 	add	r2, sp, #12	; 0xc
  5a043c:	e28d0004 	add	r0, sp, #4	; 0x4
  5a0440:	e08f1001 	add	r1, pc, r1
  5a0444:	eb1b3934 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5a0448:	e59d0004 	ldr	r0, [sp, #4]
  5a044c:	ebf74696 	bl	371eac <_ZN3glf17AndroidSetBaseUrlEPKc>
  5a0450:	e59f003c 	ldr	r0, [pc, #60]	; 5a0494 <_Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE+0x84>
  5a0454:	e08f0000 	add	r0, pc, r0
  5a0458:	ebf746b3 	bl	371f2c <_ZN3glf14AndroidOpenUrlEPKc>
  5a045c:	e59f2034 	ldr	r2, [pc, #52]	; 5a0498 <_Z26NativeDisclaimerTermsPressRKN7gameswf12FunctionCallE+0x88>
  5a0460:	e1a01004 	mov	r1, r4
  5a0464:	e3a00004 	mov	r0, #4	; 0x4
  5a0468:	e08f2002 	add	r2, pc, r2
  5a046c:	ebf7410e 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a0470:	e59d0004 	ldr	r0, [sp, #4]
  5a0474:	e28d1008 	add	r1, sp, #8	; 0x8
  5a0478:	e240000c 	sub	r0, r0, #12	; 0xc
  5a047c:	eb1b36bd 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5a0480:	e28dd010 	add	sp, sp, #16	; 0x10
  5a0484:	e8bd8010 	pop	{r4, pc}
  5a0488:	006ef3e0 	.word	0x006ef3e0
  5a048c:	007af8c8 	.word	0x007af8c8
  5a0490:	007d40a4 	.word	0x007d40a4
  5a0494:	007af8b4 	.word	0x007af8b4
  5a0498:	007af8ac 	.word	0x007af8ac
