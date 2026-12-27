/* _Z10ComputeCRCPhi
 * ComputeCRC(unsigned char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10042
 * Address: 0x00534284  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ComputeCRC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10042
 * Status: analysis listing
 */

00534284 <_Z10ComputeCRCPhi>:
  534284:	e3510000 	cmp	r1, #0	; 0x0
  534288:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  53428c:	01a00001 	moveq	r0, r1
  534290:	0a00000c 	beq	5342c8 <_Z10ComputeCRCPhi+0x44>
  534294:	e59f4034 	ldr	r4, [pc, #52]	; 5342d0 <_Z10ComputeCRCPhi+0x4c>
  534298:	e3a03000 	mov	r3, #0	; 0x0
  53429c:	e3e02000 	mvn	r2, #0	; 0x0
  5342a0:	e08f4004 	add	r4, pc, r4
  5342a4:	e7d0c003 	ldrb	ip, [r0, r3]
  5342a8:	e2833001 	add	r3, r3, #1	; 0x1
  5342ac:	e1530001 	cmp	r3, r1
  5342b0:	e022c00c 	eor	ip, r2, ip
  5342b4:	e6efc07c 	uxtb	ip, ip
  5342b8:	e794c10c 	ldr	ip, [r4, ip, lsl #2]
  5342bc:	e02c2422 	eor	r2, ip, r2, lsr #8
  5342c0:	1afffff7 	bne	5342a4 <_Z10ComputeCRCPhi+0x20>
  5342c4:	e1e00002 	mvn	r0, r2
  5342c8:	e8bd0010 	pop	{r4}
  5342cc:	e12fff1e 	bx	lr
  5342d0:	00812ca4 	.word	0x00812ca4
