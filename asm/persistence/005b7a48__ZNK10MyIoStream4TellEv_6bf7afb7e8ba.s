/* _ZNK10MyIoStream4TellEv
 * MyIoStream::Tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27122
 * Address: 0x005b7a48  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27122
 * Status: analysis listing
 */

005b7a48 <_ZNK10MyIoStream4TellEv>:
  5b7a48:	e92d4010 	push	{r4, lr}
  5b7a4c:	e5903020 	ldr	r3, [r0, #32]
  5b7a50:	e1a04000 	mov	r4, r0
  5b7a54:	e3530000 	cmp	r3, #0	; 0x0
  5b7a58:	0a000004 	beq	5b7a70 <_ZNK10MyIoStream4TellEv+0x28>
  5b7a5c:	e1a00003 	mov	r0, r3
  5b7a60:	e5933000 	ldr	r3, [r3]
  5b7a64:	e1a0e00f 	mov	lr, pc
  5b7a68:	e593f024 	ldr	pc, [r3, #36]
  5b7a6c:	e8bd8010 	pop	{r4, pc}
  5b7a70:	e59f0030 	ldr	r0, [pc, #48]	; 5b7aa8 <_ZNK10MyIoStream4TellEv+0x60>
  5b7a74:	e3a010a6 	mov	r1, #166	; 0xa6
  5b7a78:	e59f202c 	ldr	r2, [pc, #44]	; 5b7aac <_ZNK10MyIoStream4TellEv+0x64>
  5b7a7c:	e59f302c 	ldr	r3, [pc, #44]	; 5b7ab0 <_ZNK10MyIoStream4TellEv+0x68>
  5b7a80:	e08f0000 	add	r0, pc, r0
  5b7a84:	e08f2002 	add	r2, pc, r2
  5b7a88:	e08f3003 	add	r3, pc, r3
  5b7a8c:	ebf6e63b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b7a90:	e5943020 	ldr	r3, [r4, #32]
  5b7a94:	e1a00003 	mov	r0, r3
  5b7a98:	e5933000 	ldr	r3, [r3]
  5b7a9c:	e1a0e00f 	mov	lr, pc
  5b7aa0:	e593f024 	ldr	pc, [r3, #36]
  5b7aa4:	e8bd8010 	pop	{r4, pc}
  5b7aa8:	00772314 	.word	0x00772314
  5b7aac:	0079a578 	.word	0x0079a578
  5b7ab0:	00772348 	.word	0x00772348
