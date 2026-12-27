/* _ZN10FileStreamC1EPKci
 * FileStream::FileStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7753
 * Address: 0x00535b40  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7753
 * Status: analysis listing
 */

00535b40 <_ZN10FileStreamC1EPKci>:
  535b40:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  535b44:	e59f5048 	ldr	r5, [pc, #72]	; 535b94 <_ZN10FileStreamC1EPKci+0x54>
  535b48:	e1a04000 	mov	r4, r0
  535b4c:	e1a07001 	mov	r7, r1
  535b50:	e1a06002 	mov	r6, r2
  535b54:	eb000204 	bl	53636c <_ZN6StreamC2Ev>
  535b58:	e59f3038 	ldr	r3, [pc, #56]	; 535b98 <_ZN10FileStreamC1EPKci+0x58>
  535b5c:	e08f5005 	add	r5, pc, r5
  535b60:	e1a00004 	mov	r0, r4
  535b64:	e7953003 	ldr	r3, [r5, r3]
  535b68:	e2833008 	add	r3, r3, #8	; 0x8
  535b6c:	e4803008 	str	r3, [r0], #8
  535b70:	eb0f5d54 	bl	90d0c8 <_ZN3glf10FileStreamC1Ev>
  535b74:	e3a03000 	mov	r3, #0	; 0x0
  535b78:	e1a01007 	mov	r1, r7
  535b7c:	e1a02006 	mov	r2, r6
  535b80:	e5843578 	str	r3, [r4, #1400]
  535b84:	e1a00004 	mov	r0, r4
  535b88:	eb000030 	bl	535c50 <_ZN10FileStream4OpenEPKci>
  535b8c:	e1a00004 	mov	r0, r4
  535b90:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  535b94:	0094f948 	.word	0x0094f948
  535b98:	00004374 	.word	0x00004374
