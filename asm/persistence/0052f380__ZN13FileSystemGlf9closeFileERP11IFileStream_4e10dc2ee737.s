/* _ZN13FileSystemGlf9closeFileERP11IFileStream
 * FileSystemGlf::closeFile(IFileStream*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21813
 * Address: 0x0052f380  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21813
 * Status: analysis listing
 */

0052f380 <_ZN13FileSystemGlf9closeFileERP11IFileStream>:
  52f380:	e5913000 	ldr	r3, [r1]
  52f384:	e92d4010 	push	{r4, lr}
  52f388:	e3530000 	cmp	r3, #0	; 0x0
  52f38c:	e1a04001 	mov	r4, r1
  52f390:	0a000003 	beq	52f3a4 <_ZN13FileSystemGlf9closeFileERP11IFileStream+0x24>
  52f394:	e1a00003 	mov	r0, r3
  52f398:	e5933000 	ldr	r3, [r3]
  52f39c:	e1a0e00f 	mov	lr, pc
  52f3a0:	e593f004 	ldr	pc, [r3, #4]
  52f3a4:	e3a03000 	mov	r3, #0	; 0x0
  52f3a8:	e5843000 	str	r3, [r4]
  52f3ac:	e8bd8010 	pop	{r4, pc}
