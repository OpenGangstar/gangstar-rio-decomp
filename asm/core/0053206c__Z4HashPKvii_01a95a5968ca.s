/* _Z4HashPKvii
 * Hash(void const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24934
 * Address: 0x0053206c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Hash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24934
 * Status: analysis listing
 */

0053206c <_Z4HashPKvii>:
  53206c:	e92d4070 	push	{r4, r5, r6, lr}
  532070:	e1a05000 	mov	r5, r0
  532074:	e1a04001 	mov	r4, r1
  532078:	e1a06002 	mov	r6, r2
  53207c:	ebffff81 	bl	531e88 <_Z17PrepareCryptTablev>
  532080:	e3540000 	cmp	r4, #0	; 0x0
  532084:	d3070fed 	movwle	r0, #32749	; 0x7fed
  532088:	d3470fed 	movtle	r0, #32749	; 0x7fed
  53208c:	d8bd8070 	pople	{r4, r5, r6, pc}
  532090:	e59f1048 	ldr	r1, [pc, #72]	; 5320e0 <_Z4HashPKvii+0x74>
  532094:	e30e3eee 	movw	r3, #61166	; 0xeeee
  532098:	e3070fed 	movw	r0, #32749	; 0x7fed
  53209c:	e1a02406 	lsl	r2, r6, #8
  5320a0:	e0854004 	add	r4, r5, r4
  5320a4:	e34e3eee 	movt	r3, #61166	; 0xeeee
  5320a8:	e3470fed 	movt	r0, #32749	; 0x7fed
  5320ac:	e79f6001 	ldr	r6, [pc, r1]
  5320b0:	e4d51001 	ldrb	r1, [r5], #1
  5320b4:	e0830000 	add	r0, r3, r0
  5320b8:	e082c001 	add	ip, r2, r1
  5320bc:	e2811003 	add	r1, r1, #3	; 0x3
  5320c0:	e0811003 	add	r1, r1, r3
  5320c4:	e1550004 	cmp	r5, r4
  5320c8:	e796c10c 	ldr	ip, [r6, ip, lsl #2]
  5320cc:	e0813283 	add	r3, r1, r3, lsl #5
  5320d0:	e020000c 	eor	r0, r0, ip
  5320d4:	e0833000 	add	r3, r3, r0
  5320d8:	1afffff4 	bne	5320b0 <_Z4HashPKvii+0x44>
  5320dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5320e0:	00956ce0 	.word	0x00956ce0
