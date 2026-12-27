/* _ZN13StringManager8Str2LangEPKc
 * StringManager::Str2Lang(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35331
 * Address: 0x00522370  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35331
 * Status: analysis listing
 */

00522370 <_ZN13StringManager8Str2LangEPKc>:
  522370:	e59f2080 	ldr	r2, [pc, #128]	; 5223f8 <_ZN13StringManager8Str2LangEPKc+0x88>
  522374:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  522378:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  52237c:	e79f2002 	ldr	r2, [pc, r2]
  522380:	e3403001 	movt	r3, #1	; 0x1
  522384:	e1a08000 	mov	r8, r0
  522388:	e5922000 	ldr	r2, [r2]
  52238c:	e7923003 	ldr	r3, [r2, r3]
  522390:	e5935008 	ldr	r5, [r3, #8]
  522394:	e5937004 	ldr	r7, [r3, #4]
  522398:	e0675005 	rsb	r5, r7, r5
  52239c:	e1b05145 	asrs	r5, r5, #2
  5223a0:	0a000012 	beq	5223f0 <_ZN13StringManager8Str2LangEPKc+0x80>
  5223a4:	ebf9386e 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5223a8:	e3a05000 	mov	r5, #0	; 0x0
  5223ac:	e1a06000 	mov	r6, r0
  5223b0:	e7973105 	ldr	r3, [r7, r5, lsl #2]
  5223b4:	e1a01008 	mov	r1, r8
  5223b8:	e1a00003 	mov	r0, r3
  5223bc:	e513400c 	ldr	r4, [r3, #-12]
  5223c0:	e1560004 	cmp	r6, r4
  5223c4:	31a02006 	movcc	r2, r6
  5223c8:	21a02004 	movcs	r2, r4
  5223cc:	ebf93a50 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5223d0:	e3500000 	cmp	r0, #0	; 0x0
  5223d4:	1a000001 	bne	5223e0 <_ZN13StringManager8Str2LangEPKc+0x70>
  5223d8:	e1540006 	cmp	r4, r6
  5223dc:	0a000001 	beq	5223e8 <_ZN13StringManager8Str2LangEPKc+0x78>
  5223e0:	e2855001 	add	r5, r5, #1	; 0x1
  5223e4:	eafffff1 	b	5223b0 <_ZN13StringManager8Str2LangEPKc+0x40>
  5223e8:	e1a00005 	mov	r0, r5
  5223ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5223f0:	e1a00005 	mov	r0, r5
  5223f4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5223f8:	00967908 	.word	0x00967908
