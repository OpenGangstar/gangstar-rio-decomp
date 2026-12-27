/* _ZN13FileSystemGlf12openSavefileEPKc
 * FileSystemGlf::openSavefile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36311
 * Address: 0x0052f320  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36311
 * Status: analysis listing
 */

0052f320 <_ZN13FileSystemGlf12openSavefileEPKc>:
  52f320:	e92d4070 	push	{r4, r5, r6, lr}
  52f324:	e1a05001 	mov	r5, r1
  52f328:	e59f1044 	ldr	r1, [pc, #68]	; 52f374 <_ZN13FileSystemGlf12openSavefileEPKc+0x54>
  52f32c:	e3a020aa 	mov	r2, #170	; 0xaa
  52f330:	e3a03001 	mov	r3, #1	; 0x1
  52f334:	e3a00008 	mov	r0, #8	; 0x8
  52f338:	e08f1001 	add	r1, pc, r1
  52f33c:	e59f4034 	ldr	r4, [pc, #52]	; 52f378 <_ZN13FileSystemGlf12openSavefileEPKc+0x58>
  52f340:	ebf973d9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52f344:	e59f3030 	ldr	r3, [pc, #48]	; 52f37c <_ZN13FileSystemGlf12openSavefileEPKc+0x5c>
  52f348:	e08f4004 	add	r4, pc, r4
  52f34c:	e3a02000 	mov	r2, #0	; 0x0
  52f350:	e1a01005 	mov	r1, r5
  52f354:	e7943003 	ldr	r3, [r4, r3]
  52f358:	e2833008 	add	r3, r3, #8	; 0x8
  52f35c:	e1a06000 	mov	r6, r0
  52f360:	e5802004 	str	r2, [r0, #4]
  52f364:	e5803000 	str	r3, [r0]
  52f368:	ebfffed8 	bl	52eed0 <_ZN14IFileStreamGlf4OpenEPKc>
  52f36c:	e1a00006 	mov	r0, r6
  52f370:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f374:	00816d8c 	.word	0x00816d8c
  52f378:	0095615c 	.word	0x0095615c
  52f37c:	00001e0c 	.word	0x00001e0c
