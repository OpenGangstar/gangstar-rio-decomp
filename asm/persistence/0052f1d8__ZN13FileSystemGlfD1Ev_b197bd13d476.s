/* _ZN13FileSystemGlfD1Ev
 * FileSystemGlf::~FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3592
 * Address: 0x0052f1d8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3592
 * Status: analysis listing
 */

0052f1d8 <_ZN13FileSystemGlfD1Ev>:
  52f1d8:	e59f3024 	ldr	r3, [pc, #36]	; 52f204 <_ZN13FileSystemGlfD1Ev+0x2c>
  52f1dc:	e59f2024 	ldr	r2, [pc, #36]	; 52f208 <_ZN13FileSystemGlfD1Ev+0x30>
  52f1e0:	e08f3003 	add	r3, pc, r3
  52f1e4:	e92d4010 	push	{r4, lr}
  52f1e8:	e7932002 	ldr	r2, [r3, r2]
  52f1ec:	e1a04000 	mov	r4, r0
  52f1f0:	e2822008 	add	r2, r2, #8	; 0x8
  52f1f4:	e5802000 	str	r2, [r0]
  52f1f8:	ebfffee2 	bl	52ed88 <_ZN14FileSystemBaseD2Ev>
  52f1fc:	e1a00004 	mov	r0, r4
  52f200:	e8bd8010 	pop	{r4, pc}
  52f204:	009562c4 	.word	0x009562c4
  52f208:	00001e54 	.word	0x00001e54
