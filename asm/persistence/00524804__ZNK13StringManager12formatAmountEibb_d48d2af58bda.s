/* _ZNK13StringManager12formatAmountEibb
 * StringManager::formatAmount(int, bool, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32609
 * Address: 0x00524804  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32609
 * Status: analysis listing
 */

00524804 <_ZNK13StringManager12formatAmountEibb>:
  524804:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  524808:	e59f510c 	ldr	r5, [pc, #268]	; 52491c <_ZNK13StringManager12formatAmountEibb+0x118>
  52480c:	e1a06003 	mov	r6, r3
  524810:	e1a04001 	mov	r4, r1
  524814:	e08f5005 	add	r5, pc, r5
  524818:	e5953000 	ldr	r3, [r5]
  52481c:	e3130001 	tst	r3, #1	; 0x1
  524820:	0a000030 	beq	5248e8 <_ZNK13StringManager12formatAmountEibb+0xe4>
  524824:	e59f50f4 	ldr	r5, [pc, #244]	; 524920 <_ZNK13StringManager12formatAmountEibb+0x11c>
  524828:	e3a01000 	mov	r1, #0	; 0x0
  52482c:	e3a02040 	mov	r2, #64	; 0x40
  524830:	e08f5005 	add	r5, pc, r5
  524834:	e1a00005 	mov	r0, r5
  524838:	ebf930cc 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  52483c:	e3540000 	cmp	r4, #0	; 0x0
  524840:	03a03030 	moveq	r3, #48	; 0x30
  524844:	04c53001 	strbeq	r3, [r5], #1
  524848:	0a000016 	beq	5248a8 <_ZNK13StringManager12formatAmountEibb+0xa4>
  52484c:	e306e667 	movw	lr, #26215	; 0x6667
  524850:	e3a03000 	mov	r3, #0	; 0x0
  524854:	e346e666 	movt	lr, #26214	; 0x6666
  524858:	e3a0702e 	mov	r7, #46	; 0x2e
  52485c:	e0c1249e 	smull	r2, r1, lr, r4
  524860:	e1a02fc4 	asr	r2, r4, #31
  524864:	e2840030 	add	r0, r4, #48	; 0x30
  524868:	e2833001 	add	r3, r3, #1	; 0x1
  52486c:	e0624141 	rsb	r4, r2, r1, asr #2
  524870:	e2542000 	subs	r2, r4, #0	; 0x0
  524874:	13a02001 	movne	r2, #1	; 0x1
  524878:	e3530003 	cmp	r3, #3	; 0x3
  52487c:	13a0c000 	movne	ip, #0	; 0x0
  524880:	0202c001 	andeq	ip, r2, #1	; 0x1
  524884:	e0841104 	add	r1, r4, r4, lsl #2
  524888:	e35c0000 	cmp	ip, #0	; 0x0
  52488c:	e0401081 	sub	r1, r0, r1, lsl #1
  524890:	13a03000 	movne	r3, #0	; 0x0
  524894:	e4c51001 	strb	r1, [r5], #1
  524898:	14c57001 	strbne	r7, [r5], #1
  52489c:	1affffee 	bne	52485c <_ZNK13StringManager12formatAmountEibb+0x58>
  5248a0:	e3520000 	cmp	r2, #0	; 0x0
  5248a4:	1affffec 	bne	52485c <_ZNK13StringManager12formatAmountEibb+0x58>
  5248a8:	e3560000 	cmp	r6, #0	; 0x0
  5248ac:	0a000005 	beq	5248c8 <_ZNK13StringManager12formatAmountEibb+0xc4>
  5248b0:	e1a03005 	mov	r3, r5
  5248b4:	e3a02024 	mov	r2, #36	; 0x24
  5248b8:	e4c32001 	strb	r2, [r3], #1
  5248bc:	e3a02052 	mov	r2, #82	; 0x52
  5248c0:	e5c52001 	strb	r2, [r5, #1]
  5248c4:	e2835001 	add	r5, r3, #1	; 0x1
  5248c8:	e59f4054 	ldr	r4, [pc, #84]	; 524924 <_ZNK13StringManager12formatAmountEibb+0x120>
  5248cc:	e3a03000 	mov	r3, #0	; 0x0
  5248d0:	e5c53000 	strb	r3, [r5]
  5248d4:	e08f4004 	add	r4, pc, r4
  5248d8:	e1a00004 	mov	r0, r4
  5248dc:	ebffffba 	bl	5247cc <_Z6strRevPc>
  5248e0:	e1a00004 	mov	r0, r4
  5248e4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5248e8:	e1a00005 	mov	r0, r5
  5248ec:	ebf93171 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5248f0:	e3500000 	cmp	r0, #0	; 0x0
  5248f4:	0affffca 	beq	524824 <_ZNK13StringManager12formatAmountEibb+0x20>
  5248f8:	e59f3028 	ldr	r3, [pc, #40]	; 524928 <_ZNK13StringManager12formatAmountEibb+0x124>
  5248fc:	e79f0003 	ldr	r0, [pc, r3]
  524900:	ebf92f17 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  524904:	e59f3020 	ldr	r3, [pc, #32]	; 52492c <_ZNK13StringManager12formatAmountEibb+0x128>
  524908:	e08f3003 	add	r3, pc, r3
  52490c:	e5830000 	str	r0, [r3]
  524910:	e1a00005 	mov	r0, r5
  524914:	ebf93215 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  524918:	eaffffc1 	b	524824 <_ZNK13StringManager12formatAmountEibb+0x20>
  52491c:	00b0b738 	.word	0x00b0b738
  524920:	00b0b76c 	.word	0x00b0b76c
  524924:	00b0b6c8 	.word	0x00b0b6c8
  524928:	00904ed8 	.word	0x00904ed8
  52492c:	00b0b690 	.word	0x00b0b690
