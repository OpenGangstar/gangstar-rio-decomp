/* _ZN10FileStream4OpenEPKci
 * FileStream::Open(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27631
 * Address: 0x00535c50  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27631
 * Status: analysis listing
 */

00535c50 <_ZN10FileStream4OpenEPKci>:
  535c50:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  535c54:	e3120002 	tst	r2, #2	; 0x2
  535c58:	e2027001 	and	r7, r2, #1	; 0x1
  535c5c:	e1a04000 	mov	r4, r0
  535c60:	13877002 	orrne	r7, r7, #2	; 0x2
  535c64:	e3120008 	tst	r2, #8	; 0x8
  535c68:	13877004 	orrne	r7, r7, #4	; 0x4
  535c6c:	e1a00001 	mov	r0, r1
  535c70:	e3120010 	tst	r2, #16	; 0x10
  535c74:	e1a06001 	mov	r6, r1
  535c78:	e59f110c 	ldr	r1, [pc, #268]	; 535d8c <_ZN10FileStream4OpenEPKci+0x13c>
  535c7c:	13877008 	orrne	r7, r7, #8	; 0x8
  535c80:	e3120020 	tst	r2, #32	; 0x20
  535c84:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535c88:	13877012 	orrne	r7, r7, #18	; 0x12
  535c8c:	e08f1001 	add	r1, pc, r1
  535c90:	e3120080 	tst	r2, #128	; 0x80
  535c94:	13877b01 	orrne	r7, r7, #1024	; 0x400
  535c98:	03877b02 	orreq	r7, r7, #2048	; 0x800
  535c9c:	ebf8ed96 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  535ca0:	e3500000 	cmp	r0, #0	; 0x0
  535ca4:	0a000011 	beq	535cf0 <_ZN10FileStream4OpenEPKci+0xa0>
  535ca8:	e2845008 	add	r5, r4, #8	; 0x8
  535cac:	e1a02007 	mov	r2, r7
  535cb0:	e1a01006 	mov	r1, r6
  535cb4:	e1a00005 	mov	r0, r5
  535cb8:	eb0f5de3 	bl	90d44c <_ZN3glf10FileStream4OpenEPKcNS_3ios8openflagE>
  535cbc:	e1a00005 	mov	r0, r5
  535cc0:	eb0f4fa1 	bl	909b4c <_ZNK3glf6Stream8IsOpenedEv>
  535cc4:	e5943578 	ldr	r3, [r4, #1400]
  535cc8:	e3a02000 	mov	r2, #0	; 0x0
  535ccc:	e5842578 	str	r2, [r4, #1400]
  535cd0:	e1530002 	cmp	r3, r2
  535cd4:	e5c40004 	strb	r0, [r4, #4]
  535cd8:	0a000002 	beq	535ce8 <_ZN10FileStream4OpenEPKci+0x98>
  535cdc:	e1a00003 	mov	r0, r3
  535ce0:	ebf94e3d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  535ce4:	e5d40004 	ldrb	r0, [r4, #4]
  535ce8:	e28dd00c 	add	sp, sp, #12	; 0xc
  535cec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  535cf0:	e59f1098 	ldr	r1, [pc, #152]	; 535d90 <_ZN10FileStream4OpenEPKci+0x140>
  535cf4:	e1a00006 	mov	r0, r6
  535cf8:	e08f1001 	add	r1, pc, r1
  535cfc:	ebf8ed7e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  535d00:	e3500000 	cmp	r0, #0	; 0x0
  535d04:	1affffe7 	bne	535ca8 <_ZN10FileStream4OpenEPKci+0x58>
  535d08:	e59f1084 	ldr	r1, [pc, #132]	; 535d94 <_ZN10FileStream4OpenEPKci+0x144>
  535d0c:	e3073abc 	movw	r3, #31420	; 0x7abc
  535d10:	e3403001 	movt	r3, #1	; 0x1
  535d14:	e1a02006 	mov	r2, r6
  535d18:	e79f1001 	ldr	r1, [pc, r1]
  535d1c:	e28d0004 	add	r0, sp, #4	; 0x4
  535d20:	e5911000 	ldr	r1, [r1]
  535d24:	e7913003 	ldr	r3, [r1, r3]
  535d28:	e593302c 	ldr	r3, [r3, #44]
  535d2c:	e1a01003 	mov	r1, r3
  535d30:	e5933000 	ldr	r3, [r3]
  535d34:	e1a0e00f 	mov	lr, pc
  535d38:	e593f00c 	ldr	pc, [r3, #12]
  535d3c:	e59d5004 	ldr	r5, [sp, #4]
  535d40:	e3550000 	cmp	r5, #0	; 0x0
  535d44:	0a000002 	beq	535d54 <_ZN10FileStream4OpenEPKci+0x104>
  535d48:	e2850004 	add	r0, r5, #4	; 0x4
  535d4c:	e3a01001 	mov	r1, #1	; 0x1
  535d50:	ebf943ba 	bl	386c40 <__aeabi_uwrite8+0x610>
  535d54:	e5940578 	ldr	r0, [r4, #1400]
  535d58:	e5845578 	str	r5, [r4, #1400]
  535d5c:	e3500000 	cmp	r0, #0	; 0x0
  535d60:	0a000000 	beq	535d68 <_ZN10FileStream4OpenEPKci+0x118>
  535d64:	ebf94e1c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  535d68:	e59d0004 	ldr	r0, [sp, #4]
  535d6c:	e3500000 	cmp	r0, #0	; 0x0
  535d70:	0a000000 	beq	535d78 <_ZN10FileStream4OpenEPKci+0x128>
  535d74:	ebf94e18 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  535d78:	e5940578 	ldr	r0, [r4, #1400]
  535d7c:	e2500000 	subs	r0, r0, #0	; 0x0
  535d80:	13a00001 	movne	r0, #1	; 0x1
  535d84:	e5c40004 	strb	r0, [r4, #4]
  535d88:	eaffffd6 	b	535ce8 <_ZN10FileStream4OpenEPKci+0x98>
  535d8c:	0081666c 	.word	0x0081666c
  535d90:	00810574 	.word	0x00810574
  535d94:	00953f6c 	.word	0x00953f6c
