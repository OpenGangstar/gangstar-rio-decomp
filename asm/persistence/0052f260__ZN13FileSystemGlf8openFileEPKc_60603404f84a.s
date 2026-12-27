/* _ZN13FileSystemGlf8openFileEPKc
 * FileSystemGlf::openFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26571
 * Address: 0x0052f260  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26571
 * Status: analysis listing
 */

0052f260 <_ZN13FileSystemGlf8openFileEPKc>:
  52f260:	e92d4070 	push	{r4, r5, r6, lr}
  52f264:	e1a05001 	mov	r5, r1
  52f268:	e59f1044 	ldr	r1, [pc, #68]	; 52f2b4 <_ZN13FileSystemGlf8openFileEPKc+0x54>
  52f26c:	e3a0209c 	mov	r2, #156	; 0x9c
  52f270:	e3a03001 	mov	r3, #1	; 0x1
  52f274:	e3a00008 	mov	r0, #8	; 0x8
  52f278:	e08f1001 	add	r1, pc, r1
  52f27c:	e59f4034 	ldr	r4, [pc, #52]	; 52f2b8 <_ZN13FileSystemGlf8openFileEPKc+0x58>
  52f280:	ebf97409 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52f284:	e59f3030 	ldr	r3, [pc, #48]	; 52f2bc <_ZN13FileSystemGlf8openFileEPKc+0x5c>
  52f288:	e08f4004 	add	r4, pc, r4
  52f28c:	e3a02000 	mov	r2, #0	; 0x0
  52f290:	e1a01005 	mov	r1, r5
  52f294:	e7943003 	ldr	r3, [r4, r3]
  52f298:	e2833008 	add	r3, r3, #8	; 0x8
  52f29c:	e1a06000 	mov	r6, r0
  52f2a0:	e5802004 	str	r2, [r0, #4]
  52f2a4:	e5803000 	str	r3, [r0]
  52f2a8:	ebffff08 	bl	52eed0 <_ZN14IFileStreamGlf4OpenEPKc>
  52f2ac:	e1a00006 	mov	r0, r6
  52f2b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f2b4:	00816e4c 	.word	0x00816e4c
  52f2b8:	0095621c 	.word	0x0095621c
  52f2bc:	00001e0c 	.word	0x00001e0c
