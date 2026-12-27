/* _ZN9ResStreamC1EPKci
 * ResStream::ResStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 643
 * Address: 0x00536238  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 643
 * Status: analysis listing
 */

00536238 <_ZN9ResStreamC1EPKci>:
  536238:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  53623c:	e59f506c 	ldr	r5, [pc, #108]	; 5362b0 <_ZN9ResStreamC1EPKci+0x78>
  536240:	e24dd00c 	sub	sp, sp, #12	; 0xc
  536244:	e1a06001 	mov	r6, r1
  536248:	e1a04000 	mov	r4, r0
  53624c:	e1a07002 	mov	r7, r2
  536250:	ebfff056 	bl	5323b0 <_ZN12BufferStreamC2Ev>
  536254:	e59f3058 	ldr	r3, [pc, #88]	; 5362b4 <_ZN9ResStreamC1EPKci+0x7c>
  536258:	e08f5005 	add	r5, pc, r5
  53625c:	e1a00006 	mov	r0, r6
  536260:	e28d1004 	add	r1, sp, #4	; 0x4
  536264:	e7953003 	ldr	r3, [r5, r3]
  536268:	e2833008 	add	r3, r3, #8	; 0x8
  53626c:	e5843000 	str	r3, [r4]
  536270:	ebffff62 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  536274:	e2503000 	subs	r3, r0, #0	; 0x0
  536278:	13a03001 	movne	r3, #1	; 0x1
  53627c:	e5c43004 	strb	r3, [r4, #4]
  536280:	e3530000 	cmp	r3, #0	; 0x0
  536284:	0a000006 	beq	5362a4 <_ZN9ResStreamC1EPKci+0x6c>
  536288:	e1a03000 	mov	r3, r0
  53628c:	e1a01007 	mov	r1, r7
  536290:	e1a00004 	mov	r0, r4
  536294:	e59d2004 	ldr	r2, [sp, #4]
  536298:	ebfff107 	bl	5326bc <_ZN12BufferStream4OpenEiiPv>
  53629c:	e3a03001 	mov	r3, #1	; 0x1
  5362a0:	e5c4341d 	strb	r3, [r4, #1053]
  5362a4:	e1a00004 	mov	r0, r4
  5362a8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5362ac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5362b0:	0094f24c 	.word	0x0094f24c
  5362b4:	0000326c 	.word	0x0000326c
