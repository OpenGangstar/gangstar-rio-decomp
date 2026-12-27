/* _ZN10FileStreamC2EPKci
 * FileStream::FileStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18304
 * Address: 0x00535ae4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18304
 * Status: analysis listing
 */

00535ae4 <_ZN10FileStreamC2EPKci>:
  535ae4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  535ae8:	e59f5048 	ldr	r5, [pc, #72]	; 535b38 <_ZN10FileStreamC2EPKci+0x54>
  535aec:	e1a04000 	mov	r4, r0
  535af0:	e1a07001 	mov	r7, r1
  535af4:	e1a06002 	mov	r6, r2
  535af8:	eb00021b 	bl	53636c <_ZN6StreamC2Ev>
  535afc:	e59f3038 	ldr	r3, [pc, #56]	; 535b3c <_ZN10FileStreamC2EPKci+0x58>
  535b00:	e08f5005 	add	r5, pc, r5
  535b04:	e1a00004 	mov	r0, r4
  535b08:	e7953003 	ldr	r3, [r5, r3]
  535b0c:	e2833008 	add	r3, r3, #8	; 0x8
  535b10:	e4803008 	str	r3, [r0], #8
  535b14:	eb0f5d6b 	bl	90d0c8 <_ZN3glf10FileStreamC1Ev>
  535b18:	e3a03000 	mov	r3, #0	; 0x0
  535b1c:	e1a01007 	mov	r1, r7
  535b20:	e1a02006 	mov	r2, r6
  535b24:	e5843578 	str	r3, [r4, #1400]
  535b28:	e1a00004 	mov	r0, r4
  535b2c:	eb000047 	bl	535c50 <_ZN10FileStream4OpenEPKci>
  535b30:	e1a00004 	mov	r0, r4
  535b34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  535b38:	0094f9a4 	.word	0x0094f9a4
  535b3c:	00004374 	.word	0x00004374
