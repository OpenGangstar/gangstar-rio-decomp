/* _ZN13FileSystemGlf12openResourceEPKc
 * FileSystemGlf::openResource(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4800
 * Address: 0x0052f2c0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4800
 * Status: analysis listing
 */

0052f2c0 <_ZN13FileSystemGlf12openResourceEPKc>:
  52f2c0:	e92d4070 	push	{r4, r5, r6, lr}
  52f2c4:	e1a05001 	mov	r5, r1
  52f2c8:	e59f1044 	ldr	r1, [pc, #68]	; 52f314 <_ZN13FileSystemGlf12openResourceEPKc+0x54>
  52f2cc:	e3a020a3 	mov	r2, #163	; 0xa3
  52f2d0:	e3a03001 	mov	r3, #1	; 0x1
  52f2d4:	e3a00008 	mov	r0, #8	; 0x8
  52f2d8:	e08f1001 	add	r1, pc, r1
  52f2dc:	e59f4034 	ldr	r4, [pc, #52]	; 52f318 <_ZN13FileSystemGlf12openResourceEPKc+0x58>
  52f2e0:	ebf973f1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52f2e4:	e59f3030 	ldr	r3, [pc, #48]	; 52f31c <_ZN13FileSystemGlf12openResourceEPKc+0x5c>
  52f2e8:	e08f4004 	add	r4, pc, r4
  52f2ec:	e3a02000 	mov	r2, #0	; 0x0
  52f2f0:	e1a01005 	mov	r1, r5
  52f2f4:	e7943003 	ldr	r3, [r4, r3]
  52f2f8:	e2833008 	add	r3, r3, #8	; 0x8
  52f2fc:	e1a06000 	mov	r6, r0
  52f300:	e5802004 	str	r2, [r0, #4]
  52f304:	e5803000 	str	r3, [r0]
  52f308:	ebfffef0 	bl	52eed0 <_ZN14IFileStreamGlf4OpenEPKc>
  52f30c:	e1a00006 	mov	r0, r6
  52f310:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f314:	00816dec 	.word	0x00816dec
  52f318:	009561bc 	.word	0x009561bc
  52f31c:	00001e0c 	.word	0x00001e0c
