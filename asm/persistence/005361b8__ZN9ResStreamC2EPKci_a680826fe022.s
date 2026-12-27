/* _ZN9ResStreamC2EPKci
 * ResStream::ResStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8500
 * Address: 0x005361b8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8500
 * Status: analysis listing
 */

005361b8 <_ZN9ResStreamC2EPKci>:
  5361b8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5361bc:	e59f506c 	ldr	r5, [pc, #108]	; 536230 <_ZN9ResStreamC2EPKci+0x78>
  5361c0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5361c4:	e1a06001 	mov	r6, r1
  5361c8:	e1a04000 	mov	r4, r0
  5361cc:	e1a07002 	mov	r7, r2
  5361d0:	ebfff076 	bl	5323b0 <_ZN12BufferStreamC2Ev>
  5361d4:	e59f3058 	ldr	r3, [pc, #88]	; 536234 <_ZN9ResStreamC2EPKci+0x7c>
  5361d8:	e08f5005 	add	r5, pc, r5
  5361dc:	e1a00006 	mov	r0, r6
  5361e0:	e28d1004 	add	r1, sp, #4	; 0x4
  5361e4:	e7953003 	ldr	r3, [r5, r3]
  5361e8:	e2833008 	add	r3, r3, #8	; 0x8
  5361ec:	e5843000 	str	r3, [r4]
  5361f0:	ebffff82 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  5361f4:	e2503000 	subs	r3, r0, #0	; 0x0
  5361f8:	13a03001 	movne	r3, #1	; 0x1
  5361fc:	e5c43004 	strb	r3, [r4, #4]
  536200:	e3530000 	cmp	r3, #0	; 0x0
  536204:	0a000006 	beq	536224 <_ZN9ResStreamC2EPKci+0x6c>
  536208:	e1a03000 	mov	r3, r0
  53620c:	e1a01007 	mov	r1, r7
  536210:	e1a00004 	mov	r0, r4
  536214:	e59d2004 	ldr	r2, [sp, #4]
  536218:	ebfff127 	bl	5326bc <_ZN12BufferStream4OpenEiiPv>
  53621c:	e3a03001 	mov	r3, #1	; 0x1
  536220:	e5c4341d 	strb	r3, [r4, #1053]
  536224:	e1a00004 	mov	r0, r4
  536228:	e28dd00c 	add	sp, sp, #12	; 0xc
  53622c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  536230:	0094f2cc 	.word	0x0094f2cc
  536234:	0000326c 	.word	0x0000326c
