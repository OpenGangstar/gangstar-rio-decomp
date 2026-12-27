/* _ZN9MenuFlashC2EPKcS1_
 * MenuFlash::MenuFlash(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26085
 * Address: 0x005b9564  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26085
 * Status: analysis listing
 */

005b9564 <_ZN9MenuFlashC2EPKcS1_>:
  5b9564:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b9568:	e59f5090 	ldr	r5, [pc, #144]	; 5b9600 <_ZN9MenuFlashC2EPKcS1_+0x9c>
  5b956c:	e1a04000 	mov	r4, r0
  5b9570:	e1a06002 	mov	r6, r2
  5b9574:	e1a07001 	mov	r7, r1
  5b9578:	eb1187de 	bl	a1b4f8 <_ZN7gameswf7FlashFXC2Ev>
  5b957c:	e59f3080 	ldr	r3, [pc, #128]	; 5b9604 <_ZN9MenuFlashC2EPKcS1_+0xa0>
  5b9580:	e08f5005 	add	r5, pc, r5
  5b9584:	e7953003 	ldr	r3, [r5, r3]
  5b9588:	e2832070 	add	r2, r3, #112	; 0x70
  5b958c:	e2833008 	add	r3, r3, #8	; 0x8
  5b9590:	e58420ec 	str	r2, [r4, #236]
  5b9594:	e5843000 	str	r3, [r4]
  5b9598:	ebf75d1b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b959c:	e59f1064 	ldr	r1, [pc, #100]	; 5b9608 <_ZN9MenuFlashC2EPKcS1_+0xa4>
  5b95a0:	e08f1001 	add	r1, pc, r1
  5b95a4:	e5840110 	str	r0, [r4, #272]
  5b95a8:	e1a00006 	mov	r0, r6
  5b95ac:	ebf6dd21 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5b95b0:	e3500000 	cmp	r0, #0	; 0x0
  5b95b4:	1a000004 	bne	5b95cc <_ZN9MenuFlashC2EPKcS1_+0x68>
  5b95b8:	e59f304c 	ldr	r3, [pc, #76]	; 5b960c <_ZN9MenuFlashC2EPKcS1_+0xa8>
  5b95bc:	e7953003 	ldr	r3, [r5, r3]
  5b95c0:	e5d33000 	ldrb	r3, [r3]
  5b95c4:	e3530000 	cmp	r3, #0	; 0x0
  5b95c8:	0a000005 	beq	5b95e4 <_ZN9MenuFlashC2EPKcS1_+0x80>
  5b95cc:	e1a01007 	mov	r1, r7
  5b95d0:	e1a02006 	mov	r2, r6
  5b95d4:	e1a00004 	mov	r0, r4
  5b95d8:	eb000064 	bl	5b9770 <_ZN9MenuFlash4LoadEPKcS1_>
  5b95dc:	e1a00004 	mov	r0, r4
  5b95e0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b95e4:	eb0f05e3 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5b95e8:	e1a01007 	mov	r1, r7
  5b95ec:	e1a02006 	mov	r2, r6
  5b95f0:	e1a00004 	mov	r0, r4
  5b95f4:	eb00005d 	bl	5b9770 <_ZN9MenuFlash4LoadEPKcS1_>
  5b95f8:	e1a00004 	mov	r0, r4
  5b95fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b9600:	008cbf24 	.word	0x008cbf24
  5b9604:	0000189c 	.word	0x0000189c
  5b9608:	00770a08 	.word	0x00770a08
  5b960c:	00003d30 	.word	0x00003d30
