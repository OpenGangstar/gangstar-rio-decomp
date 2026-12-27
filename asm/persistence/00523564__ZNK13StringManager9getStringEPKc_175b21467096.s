/* _ZNK13StringManager9getStringEPKc
 * StringManager::getString(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34677
 * Address: 0x00523564  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34677
 * Status: analysis listing
 */

00523564 <_ZNK13StringManager9getStringEPKc>:
  523564:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  523568:	e59f40ec 	ldr	r4, [pc, #236]	; 52365c <_ZNK13StringManager9getStringEPKc+0xf8>
  52356c:	e59f70ec 	ldr	r7, [pc, #236]	; 523660 <_ZNK13StringManager9getStringEPKc+0xfc>
  523570:	e24dd048 	sub	sp, sp, #72	; 0x48
  523574:	e08f4004 	add	r4, pc, r4
  523578:	e28d6024 	add	r6, sp, #36	; 0x24
  52357c:	e28d5004 	add	r5, sp, #4	; 0x4
  523580:	e286c004 	add	ip, r6, #4	; 0x4
  523584:	e794e007 	ldr	lr, [r4, r7]
  523588:	e2852004 	add	r2, r5, #4	; 0x4
  52358c:	e1a09001 	mov	r9, r1
  523590:	e3a03000 	mov	r3, #0	; 0x0
  523594:	e1a08000 	mov	r8, r0
  523598:	e3a0102e 	mov	r1, #46	; 0x2e
  52359c:	e59ee000 	ldr	lr, [lr]
  5235a0:	e1a00009 	mov	r0, r9
  5235a4:	e58d3024 	str	r3, [sp, #36]
  5235a8:	e58d3004 	str	r3, [sp, #4]
  5235ac:	e58de044 	str	lr, [sp, #68]
  5235b0:	e48c3004 	str	r3, [ip], #4
  5235b4:	e4823004 	str	r3, [r2], #4
  5235b8:	e48c3004 	str	r3, [ip], #4
  5235bc:	e4823004 	str	r3, [r2], #4
  5235c0:	e48c3004 	str	r3, [ip], #4
  5235c4:	e4823004 	str	r3, [r2], #4
  5235c8:	e48c3004 	str	r3, [ip], #4
  5235cc:	e4823004 	str	r3, [r2], #4
  5235d0:	e48c3004 	str	r3, [ip], #4
  5235d4:	e4823004 	str	r3, [r2], #4
  5235d8:	e48c3004 	str	r3, [ip], #4
  5235dc:	e4823004 	str	r3, [r2], #4
  5235e0:	e58c3000 	str	r3, [ip]
  5235e4:	e5823000 	str	r3, [r2]
  5235e8:	ebf9375b 	bl	37135c <_ZN3glf11GlobalsBaseD1Ev-0x1ec>
  5235ec:	e250a000 	subs	sl, r0, #0	; 0x0
  5235f0:	0a000014 	beq	523648 <_ZNK13StringManager9getStringEPKc+0xe4>
  5235f4:	e069200a 	rsb	r2, r9, sl
  5235f8:	e1a01009 	mov	r1, r9
  5235fc:	e1a00006 	mov	r0, r6
  523600:	ebf93524 	bl	370a98 <_ZN3glf11GlobalsBaseD1Ev-0xab0>
  523604:	e28a1001 	add	r1, sl, #1	; 0x1
  523608:	e1a00005 	mov	r0, r5
  52360c:	ebf937af 	bl	3714d0 <_ZN3glf11GlobalsBaseD1Ev-0x78>
  523610:	e1a01006 	mov	r1, r6
  523614:	e1a00008 	mov	r0, r8
  523618:	e1a02005 	mov	r2, r5
  52361c:	eb000010 	bl	523664 <_ZNK13StringManager11getStringIdEPKcS1_>
  523620:	e1a01000 	mov	r1, r0
  523624:	e1a00008 	mov	r0, r8
  523628:	eb0003c6 	bl	524548 <_ZNK13StringManager9getStringEi>
  52362c:	e7943007 	ldr	r3, [r4, r7]
  523630:	e59d2044 	ldr	r2, [sp, #68]
  523634:	e5933000 	ldr	r3, [r3]
  523638:	e1520003 	cmp	r2, r3
  52363c:	1a000005 	bne	523658 <_ZNK13StringManager9getStringEPKc+0xf4>
  523640:	e28dd048 	add	sp, sp, #72	; 0x48
  523644:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  523648:	e1a00008 	mov	r0, r8
  52364c:	e3e01000 	mvn	r1, #0	; 0x0
  523650:	eb0003bc 	bl	524548 <_ZNK13StringManager9getStringEi>
  523654:	eafffff4 	b	52362c <_ZNK13StringManager9getStringEPKc+0xc8>
  523658:	ebf934f3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  52365c:	00961f30 	.word	0x00961f30
  523660:	00004038 	.word	0x00004038
