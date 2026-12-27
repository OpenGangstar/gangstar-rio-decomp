/* _ZN13FileSystemGlfC2Ev
 * FileSystemGlf::FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25419
 * Address: 0x0052f13c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25419
 * Status: analysis listing
 */

0052f13c <_ZN13FileSystemGlfC2Ev>:
  52f13c:	e92d4070 	push	{r4, r5, r6, lr}
  52f140:	e59f4020 	ldr	r4, [pc, #32]	; 52f168 <_ZN13FileSystemGlfC2Ev+0x2c>
  52f144:	e1a05000 	mov	r5, r0
  52f148:	ebfffef4 	bl	52ed20 <_ZN14FileSystemBaseC2Ev>
  52f14c:	e59f3018 	ldr	r3, [pc, #24]	; 52f16c <_ZN13FileSystemGlfC2Ev+0x30>
  52f150:	e08f4004 	add	r4, pc, r4
  52f154:	e1a00005 	mov	r0, r5
  52f158:	e7943003 	ldr	r3, [r4, r3]
  52f15c:	e2833008 	add	r3, r3, #8	; 0x8
  52f160:	e5853000 	str	r3, [r5]
  52f164:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f168:	00956354 	.word	0x00956354
  52f16c:	00001e54 	.word	0x00001e54
