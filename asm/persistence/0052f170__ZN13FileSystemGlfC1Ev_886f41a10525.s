/* _ZN13FileSystemGlfC1Ev
 * FileSystemGlf::FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7600
 * Address: 0x0052f170  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7600
 * Status: analysis listing
 */

0052f170 <_ZN13FileSystemGlfC1Ev>:
  52f170:	e92d4070 	push	{r4, r5, r6, lr}
  52f174:	e59f4020 	ldr	r4, [pc, #32]	; 52f19c <_ZN13FileSystemGlfC1Ev+0x2c>
  52f178:	e1a05000 	mov	r5, r0
  52f17c:	ebfffee7 	bl	52ed20 <_ZN14FileSystemBaseC2Ev>
  52f180:	e59f3018 	ldr	r3, [pc, #24]	; 52f1a0 <_ZN13FileSystemGlfC1Ev+0x30>
  52f184:	e08f4004 	add	r4, pc, r4
  52f188:	e1a00005 	mov	r0, r5
  52f18c:	e7943003 	ldr	r3, [r4, r3]
  52f190:	e2833008 	add	r3, r3, #8	; 0x8
  52f194:	e5853000 	str	r3, [r5]
  52f198:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f19c:	00956320 	.word	0x00956320
  52f1a0:	00001e54 	.word	0x00001e54
