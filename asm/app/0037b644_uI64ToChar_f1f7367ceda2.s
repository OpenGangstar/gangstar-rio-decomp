/* uI64ToChar
 * uI64ToChar
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24812
 * Address: 0x0037b644  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:uI64ToChar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24812
 * Status: analysis listing
 */

0037b644 <uI64ToChar>:
  37b644:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  37b648:	e59fa0d0 	ldr	sl, [pc, #208]	; 37b720 <uI64ToChar+0xdc>
  37b64c:	e28db020 	add	fp, sp, #32	; 0x20
  37b650:	e59f90cc 	ldr	r9, [pc, #204]	; 37b724 <uI64ToChar+0xe0>
  37b654:	e24dd00c 	sub	sp, sp, #12	; 0xc
  37b658:	e08fa00a 	add	sl, pc, sl
  37b65c:	e1a05003 	mov	r5, r3
  37b660:	e1a07001 	mov	r7, r1
  37b664:	e1a04002 	mov	r4, r2
  37b668:	e79a3009 	ldr	r3, [sl, r9]
  37b66c:	e1a02007 	mov	r2, r7
  37b670:	e3a01000 	mov	r1, #0	; 0x0
  37b674:	e1a06000 	mov	r6, r0
  37b678:	e287700e 	add	r7, r7, #14	; 0xe
  37b67c:	e5933000 	ldr	r3, [r3]
  37b680:	e3c77007 	bic	r7, r7, #7	; 0x7
  37b684:	e50b3028 	str	r3, [fp, #-40]
  37b688:	ebffd538 	bl	370b70 <memset@plt>
  37b68c:	e1943005 	orrs	r3, r4, r5
  37b690:	e04dd007 	sub	sp, sp, r7
  37b694:	03a03030 	moveq	r3, #48	; 0x30
  37b698:	e1a0700d 	mov	r7, sp
  37b69c:	05c63000 	strbeq	r3, [r6]
  37b6a0:	0a000016 	beq	37b700 <uI64ToChar+0xbc>
  37b6a4:	e2868001 	add	r8, r6, #1	; 0x1
  37b6a8:	e1a01006 	mov	r1, r6
  37b6ac:	e1a00007 	mov	r0, r7
  37b6b0:	ebffd564 	bl	370c48 <strcpy@plt>
  37b6b4:	e1a00004 	mov	r0, r4
  37b6b8:	e1a01005 	mov	r1, r5
  37b6bc:	e3a0200a 	mov	r2, #10	; 0xa
  37b6c0:	e3a03000 	mov	r3, #0	; 0x0
  37b6c4:	eb001de0 	bl	382e4c <__aeabi_uldivmod>
  37b6c8:	e1a01007 	mov	r1, r7
  37b6cc:	e1a00008 	mov	r0, r8
  37b6d0:	e2822030 	add	r2, r2, #48	; 0x30
  37b6d4:	e5c62000 	strb	r2, [r6]
  37b6d8:	ebffd55a 	bl	370c48 <strcpy@plt>
  37b6dc:	e1a00004 	mov	r0, r4
  37b6e0:	e1a01005 	mov	r1, r5
  37b6e4:	e3a03000 	mov	r3, #0	; 0x0
  37b6e8:	e3a0200a 	mov	r2, #10	; 0xa
  37b6ec:	eb001dd6 	bl	382e4c <__aeabi_uldivmod>
  37b6f0:	e1903001 	orrs	r3, r0, r1
  37b6f4:	e1a04000 	mov	r4, r0
  37b6f8:	e1a05001 	mov	r5, r1
  37b6fc:	1affffe9 	bne	37b6a8 <uI64ToChar+0x64>
  37b700:	e79a3009 	ldr	r3, [sl, r9]
  37b704:	e51b2028 	ldr	r2, [fp, #-40]
  37b708:	e5933000 	ldr	r3, [r3]
  37b70c:	e1520003 	cmp	r2, r3
  37b710:	1a000001 	bne	37b71c <uI64ToChar+0xd8>
  37b714:	e24bd020 	sub	sp, fp, #32	; 0x20
  37b718:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  37b71c:	ebffd4c2 	bl	370a2c <__stack_chk_fail@plt>
  37b720:	00b09e4c 	.word	0x00b09e4c
  37b724:	00004038 	.word	0x00004038
