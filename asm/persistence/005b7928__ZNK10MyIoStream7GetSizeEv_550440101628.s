/* _ZNK10MyIoStream7GetSizeEv
 * MyIoStream::GetSize() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27264
 * Address: 0x005b7928  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MyIoStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27264
 * Status: analysis listing
 */

005b7928 <_ZNK10MyIoStream7GetSizeEv>:
  5b7928:	e92d4010 	push	{r4, lr}
  5b792c:	e5903020 	ldr	r3, [r0, #32]
  5b7930:	e1a04000 	mov	r4, r0
  5b7934:	e3530000 	cmp	r3, #0	; 0x0
  5b7938:	0a000004 	beq	5b7950 <_ZNK10MyIoStream7GetSizeEv+0x28>
  5b793c:	e1a00003 	mov	r0, r3
  5b7940:	e5933000 	ldr	r3, [r3]
  5b7944:	e1a0e00f 	mov	lr, pc
  5b7948:	e593f020 	ldr	pc, [r3, #32]
  5b794c:	e8bd8010 	pop	{r4, pc}
  5b7950:	e59f0030 	ldr	r0, [pc, #48]	; 5b7988 <_ZNK10MyIoStream7GetSizeEv+0x60>
  5b7954:	e3a010a6 	mov	r1, #166	; 0xa6
  5b7958:	e59f202c 	ldr	r2, [pc, #44]	; 5b798c <_ZNK10MyIoStream7GetSizeEv+0x64>
  5b795c:	e59f302c 	ldr	r3, [pc, #44]	; 5b7990 <_ZNK10MyIoStream7GetSizeEv+0x68>
  5b7960:	e08f0000 	add	r0, pc, r0
  5b7964:	e08f2002 	add	r2, pc, r2
  5b7968:	e08f3003 	add	r3, pc, r3
  5b796c:	ebf6e683 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5b7970:	e5943020 	ldr	r3, [r4, #32]
  5b7974:	e1a00003 	mov	r0, r3
  5b7978:	e5933000 	ldr	r3, [r3]
  5b797c:	e1a0e00f 	mov	lr, pc
  5b7980:	e593f020 	ldr	pc, [r3, #32]
  5b7984:	e8bd8010 	pop	{r4, pc}
  5b7988:	00772434 	.word	0x00772434
  5b798c:	0079a698 	.word	0x0079a698
  5b7990:	00772468 	.word	0x00772468
