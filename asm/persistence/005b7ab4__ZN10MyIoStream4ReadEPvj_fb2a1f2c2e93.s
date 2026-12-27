/* _ZN10MyIoStream4ReadEPvj
 * MyIoStream::Read(void*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14073
 * Address: 0x005b7ab4  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14073
 * Status: analysis listing
 */

005b7ab4 <_ZN10MyIoStream4ReadEPvj>:
  5b7ab4:	e92d4070 	push	{r4, r5, r6, lr}
  5b7ab8:	e5903020 	ldr	r3, [r0, #32]
  5b7abc:	e1a04000 	mov	r4, r0
  5b7ac0:	e1a06001 	mov	r6, r1
  5b7ac4:	e3530000 	cmp	r3, #0	; 0x0
  5b7ac8:	e1a05002 	mov	r5, r2
  5b7acc:	0a000006 	beq	5b7aec <_ZN10MyIoStream4ReadEPvj+0x38>
  5b7ad0:	e1a00003 	mov	r0, r3
  5b7ad4:	e1a01006 	mov	r1, r6
  5b7ad8:	e1a02005 	mov	r2, r5
  5b7adc:	e5933000 	ldr	r3, [r3]
  5b7ae0:	e1a0e00f 	mov	lr, pc
  5b7ae4:	e593f00c 	ldr	pc, [r3, #12]
  5b7ae8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b7aec:	e59f0020 	ldr	r0, [pc, #32]	; 5b7b14 <_ZN10MyIoStream4ReadEPvj+0x60>
  5b7af0:	e3a010a6 	mov	r1, #166	; 0xa6
  5b7af4:	e59f201c 	ldr	r2, [pc, #28]	; 5b7b18 <_ZN10MyIoStream4ReadEPvj+0x64>
  5b7af8:	e59f301c 	ldr	r3, [pc, #28]	; 5b7b1c <_ZN10MyIoStream4ReadEPvj+0x68>
  5b7afc:	e08f0000 	add	r0, pc, r0
  5b7b00:	e08f2002 	add	r2, pc, r2
  5b7b04:	e08f3003 	add	r3, pc, r3
  5b7b08:	ebf6e61c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b7b0c:	e5943020 	ldr	r3, [r4, #32]
  5b7b10:	eaffffee 	b	5b7ad0 <_ZN10MyIoStream4ReadEPvj+0x1c>
  5b7b14:	00772298 	.word	0x00772298
  5b7b18:	0079a4fc 	.word	0x0079a4fc
  5b7b1c:	007722cc 	.word	0x007722cc
