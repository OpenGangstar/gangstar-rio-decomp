/* _ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE
 * MemoryMappedFile::write(Persistence::BlockString const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31986
 * Address: 0x0038c810  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:MemoryMappedFile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31986
 * Status: analysis listing
 */

0038c810 <_ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE>:
  38c810:	e59f3080 	ldr	r3, [pc, #128]	; 38c898 <_ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE+0x88>
  38c814:	e3a0200c 	mov	r2, #12	; 0xc
  38c818:	e92d4070 	push	{r4, r5, r6, lr}
  38c81c:	e59fc078 	ldr	ip, [pc, #120]	; 38c89c <_ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE+0x8c>
  38c820:	e1a04001 	mov	r4, r1
  38c824:	e08f3003 	add	r3, pc, r3
  38c828:	e24dd010 	sub	sp, sp, #16	; 0x10
  38c82c:	e1a05000 	mov	r5, r0
  38c830:	e594e00c 	ldr	lr, [r4, #12]
  38c834:	e1a0100d 	mov	r1, sp
  38c838:	e5946004 	ldr	r6, [r4, #4]
  38c83c:	e793c00c 	ldr	ip, [r3, ip]
  38c840:	e58d6004 	str	r6, [sp, #4]
  38c844:	e28cc008 	add	ip, ip, #8	; 0x8
  38c848:	e58dc000 	str	ip, [sp]
  38c84c:	e51e300c 	ldr	r3, [lr, #-12]
  38c850:	e58d300c 	str	r3, [sp, #12]
  38c854:	ebffffdc 	bl	38c7cc <_ZN16MemoryMappedFile5writeEPKvj>
  38c858:	e3500000 	cmp	r0, #0	; 0x0
  38c85c:	1a000001 	bne	38c868 <_ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE+0x58>
  38c860:	e28dd010 	add	sp, sp, #16	; 0x10
  38c864:	e8bd8070 	pop	{r4, r5, r6, pc}
  38c868:	e1a00005 	mov	r0, r5
  38c86c:	e28d100c 	add	r1, sp, #12	; 0xc
  38c870:	e3a02004 	mov	r2, #4	; 0x4
  38c874:	ebffffd4 	bl	38c7cc <_ZN16MemoryMappedFile5writeEPKvj>
  38c878:	e3500000 	cmp	r0, #0	; 0x0
  38c87c:	0afffff7 	beq	38c860 <_ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE+0x50>
  38c880:	e59d200c 	ldr	r2, [sp, #12]
  38c884:	e1a00005 	mov	r0, r5
  38c888:	e594100c 	ldr	r1, [r4, #12]
  38c88c:	e2822001 	add	r2, r2, #1	; 0x1
  38c890:	ebffffcd 	bl	38c7cc <_ZN16MemoryMappedFile5writeEPKvj>
  38c894:	eafffff1 	b	38c860 <_ZN16MemoryMappedFile5writeERKN11Persistence11BlockStringE+0x50>
  38c898:	00af8c80 	.word	0x00af8c80
  38c89c:	00003e40 	.word	0x00003e40
