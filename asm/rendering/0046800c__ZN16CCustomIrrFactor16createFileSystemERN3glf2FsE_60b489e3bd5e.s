/* _ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE
 * CCustomIrrFactor::createFileSystem(glf::Fs&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30431
 * Address: 0x0046800c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30431
 * Status: analysis listing
 */

0046800c <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE>:
  46800c:	e59f1048 	ldr	r1, [pc, #72]	; 46805c <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE+0x50>
  468010:	e3a03001 	mov	r3, #1	; 0x1
  468014:	e92d4070 	push	{r4, r5, r6, lr}
  468018:	e08f1001 	add	r1, pc, r1
  46801c:	e1a04000 	mov	r4, r0
  468020:	e1a05002 	mov	r5, r2
  468024:	e3a00048 	mov	r0, #72	; 0x48
  468028:	e3a02018 	mov	r2, #24	; 0x18
  46802c:	ebfc909e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  468030:	e1a01005 	mov	r1, r5
  468034:	e1a06000 	mov	r6, r0
  468038:	ebfffc69 	bl	4671e4 <_ZN17CCustomFileSystemC1ERN3glf2FsE>
  46803c:	e3560000 	cmp	r6, #0	; 0x0
  468040:	e5846000 	str	r6, [r4]
  468044:	0a000002 	beq	468054 <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE+0x48>
  468048:	e2860004 	add	r0, r6, #4	; 0x4
  46804c:	e3a01001 	mov	r1, #1	; 0x1
  468050:	ebfc7afa 	bl	386c40 <__aeabi_uwrite8+0x610>
  468054:	e1a00004 	mov	r0, r4
  468058:	e8bd8070 	pop	{r4, r5, r6, pc}
  46805c:	008cfc44 	.word	0x008cfc44
