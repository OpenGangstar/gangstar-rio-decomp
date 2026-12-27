/* _ZN13FileSystemGlfD2Ev
 * FileSystemGlf::~FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19152
 * Address: 0x0052f1a4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19152
 * Status: analysis listing
 */

0052f1a4 <_ZN13FileSystemGlfD2Ev>:
  52f1a4:	e59f3024 	ldr	r3, [pc, #36]	; 52f1d0 <_ZN13FileSystemGlfD2Ev+0x2c>
  52f1a8:	e59f2024 	ldr	r2, [pc, #36]	; 52f1d4 <_ZN13FileSystemGlfD2Ev+0x30>
  52f1ac:	e08f3003 	add	r3, pc, r3
  52f1b0:	e92d4010 	push	{r4, lr}
  52f1b4:	e7932002 	ldr	r2, [r3, r2]
  52f1b8:	e1a04000 	mov	r4, r0
  52f1bc:	e2822008 	add	r2, r2, #8	; 0x8
  52f1c0:	e5802000 	str	r2, [r0]
  52f1c4:	ebfffeef 	bl	52ed88 <_ZN14FileSystemBaseD2Ev>
  52f1c8:	e1a00004 	mov	r0, r4
  52f1cc:	e8bd8010 	pop	{r4, pc}
  52f1d0:	009562f8 	.word	0x009562f8
  52f1d4:	00001e54 	.word	0x00001e54
