/* _ZN10FileStream6DeleteEPKci
 * FileStream::Delete(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35551
 * Address: 0x00535ec0  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35551
 * Status: analysis listing
 */

00535ec0 <_ZN10FileStream6DeleteEPKci>:
  535ec0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  535ec4:	e59f50c4 	ldr	r5, [pc, #196]	; 535f90 <_ZN10FileStream6DeleteEPKci+0xd0>
  535ec8:	e59f70c4 	ldr	r7, [pc, #196]	; 535f94 <_ZN10FileStream6DeleteEPKci+0xd4>
  535ecc:	e24ddd1e 	sub	sp, sp, #1920	; 0x780
  535ed0:	e08f5005 	add	r5, pc, r5
  535ed4:	e24dd004 	sub	sp, sp, #4	; 0x4
  535ed8:	e1a02001 	mov	r2, r1
  535edc:	e1a04000 	mov	r4, r0
  535ee0:	e7953007 	ldr	r3, [r5, r7]
  535ee4:	e1a01000 	mov	r1, r0
  535ee8:	e1a0000d 	mov	r0, sp
  535eec:	e1a0600d 	mov	r6, sp
  535ef0:	e5933000 	ldr	r3, [r3]
  535ef4:	e58d377c 	str	r3, [sp, #1916]
  535ef8:	ebffff10 	bl	535b40 <_ZN10FileStreamC1EPKci>
  535efc:	e59f1094 	ldr	r1, [pc, #148]	; 535f98 <_ZN10FileStream6DeleteEPKci+0xd8>
  535f00:	e1a00004 	mov	r0, r4
  535f04:	e08f1001 	add	r1, pc, r1
  535f08:	ebf8ecfb 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  535f0c:	e3500000 	cmp	r0, #0	; 0x0
  535f10:	0a000014 	beq	535f68 <_ZN10FileStream6DeleteEPKci+0xa8>
  535f14:	e28d4e57 	add	r4, sp, #1392	; 0x570
  535f18:	e2860008 	add	r0, r6, #8	; 0x8
  535f1c:	e284400c 	add	r4, r4, #12	; 0xc
  535f20:	e3a02c02 	mov	r2, #512	; 0x200
  535f24:	e1a01004 	mov	r1, r4
  535f28:	eb0f6179 	bl	90e514 <_ZNK3glf10FileStream8CopyPathEPcj>
  535f2c:	e1a00004 	mov	r0, r4
  535f30:	ebf8ea60 	bl	3708b8 <_ZN3glf11GlobalsBaseD1Ev-0xc90>
  535f34:	e3500000 	cmp	r0, #0	; 0x0
  535f38:	0afffffb 	beq	535f2c <_ZN10FileStream6DeleteEPKci+0x6c>
  535f3c:	e1a0000d 	mov	r0, sp
  535f40:	ebffff28 	bl	535be8 <_ZN10FileStreamD1Ev>
  535f44:	e7953007 	ldr	r3, [r5, r7]
  535f48:	e59d277c 	ldr	r2, [sp, #1916]
  535f4c:	e3a00001 	mov	r0, #1	; 0x1
  535f50:	e5933000 	ldr	r3, [r3]
  535f54:	e1520003 	cmp	r2, r3
  535f58:	1a00000b 	bne	535f8c <_ZN10FileStream6DeleteEPKci+0xcc>
  535f5c:	e28ddfe1 	add	sp, sp, #900	; 0x384
  535f60:	e28ddb01 	add	sp, sp, #1024	; 0x400
  535f64:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  535f68:	e59f102c 	ldr	r1, [pc, #44]	; 535f9c <_ZN10FileStream6DeleteEPKci+0xdc>
  535f6c:	e1a00004 	mov	r0, r4
  535f70:	e08f1001 	add	r1, pc, r1
  535f74:	ebf8ece0 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  535f78:	e3500000 	cmp	r0, #0	; 0x0
  535f7c:	028d4e57 	addeq	r4, sp, #1392	; 0x570
  535f80:	0284400c 	addeq	r4, r4, #12	; 0xc
  535f84:	1affffe2 	bne	535f14 <_ZN10FileStream6DeleteEPKci+0x54>
  535f88:	eaffffe7 	b	535f2c <_ZN10FileStream6DeleteEPKci+0x6c>
  535f8c:	ebf8eaa6 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  535f90:	0094f5d4 	.word	0x0094f5d4
  535f94:	00004038 	.word	0x00004038
  535f98:	008163f4 	.word	0x008163f4
  535f9c:	008102fc 	.word	0x008102fc
