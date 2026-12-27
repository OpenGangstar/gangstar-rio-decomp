/* _ZN10MyIoStream4SeekEiN3glf3ios4seekE
 * MyIoStream::Seek(int, glf::ios::seek)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3695
 * Address: 0x005b799c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3695
 * Status: analysis listing
 */

005b799c <_ZN10MyIoStream4SeekEiN3glf3ios4seekE>:
  5b799c:	e3520001 	cmp	r2, #1	; 0x1
  5b79a0:	e92d4070 	push	{r4, r5, r6, lr}
  5b79a4:	e1a04001 	mov	r4, r1
  5b79a8:	e1a05000 	mov	r5, r0
  5b79ac:	0a00001d 	beq	5b7a28 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0x8c>
  5b79b0:	e3520002 	cmp	r2, #2	; 0x2
  5b79b4:	0a00000a 	beq	5b79e4 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0x48>
  5b79b8:	e5953020 	ldr	r3, [r5, #32]
  5b79bc:	e3530000 	cmp	r3, #0	; 0x0
  5b79c0:	0a00000e 	beq	5b7a00 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0x64>
  5b79c4:	e1a00003 	mov	r0, r3
  5b79c8:	e1a01004 	mov	r1, r4
  5b79cc:	e5933000 	ldr	r3, [r3]
  5b79d0:	e3a02000 	mov	r2, #0	; 0x0
  5b79d4:	e1a0e00f 	mov	lr, pc
  5b79d8:	e593f018 	ldr	pc, [r3, #24]
  5b79dc:	e3a00001 	mov	r0, #1	; 0x1
  5b79e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b79e4:	e5903000 	ldr	r3, [r0]
  5b79e8:	e1a0e00f 	mov	lr, pc
  5b79ec:	e593f030 	ldr	pc, [r3, #48]
  5b79f0:	e5953020 	ldr	r3, [r5, #32]
  5b79f4:	e3530000 	cmp	r3, #0	; 0x0
  5b79f8:	e0804004 	add	r4, r0, r4
  5b79fc:	1afffff0 	bne	5b79c4 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0x28>
  5b7a00:	e59f0034 	ldr	r0, [pc, #52]	; 5b7a3c <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0xa0>
  5b7a04:	e3a010a6 	mov	r1, #166	; 0xa6
  5b7a08:	e59f2030 	ldr	r2, [pc, #48]	; 5b7a40 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0xa4>
  5b7a0c:	e59f3030 	ldr	r3, [pc, #48]	; 5b7a44 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0xa8>
  5b7a10:	e08f0000 	add	r0, pc, r0
  5b7a14:	e08f2002 	add	r2, pc, r2
  5b7a18:	e08f3003 	add	r3, pc, r3
  5b7a1c:	ebf6e657 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b7a20:	e5953020 	ldr	r3, [r5, #32]
  5b7a24:	eaffffe6 	b	5b79c4 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0x28>
  5b7a28:	e5903000 	ldr	r3, [r0]
  5b7a2c:	e1a0e00f 	mov	lr, pc
  5b7a30:	e593f03c 	ldr	pc, [r3, #60]
  5b7a34:	e0804004 	add	r4, r0, r4
  5b7a38:	eaffffde 	b	5b79b8 <_ZN10MyIoStream4SeekEiN3glf3ios4seekE+0x1c>
  5b7a3c:	00772384 	.word	0x00772384
  5b7a40:	0079a5e8 	.word	0x0079a5e8
  5b7a44:	007723b8 	.word	0x007723b8
