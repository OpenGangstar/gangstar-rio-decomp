/* _ZN14TouchScreenGlfC2Ev
 * TouchScreenGlf::TouchScreenGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29345
 * Address: 0x00531de8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29345
 * Status: analysis listing
 */

00531de8 <_ZN14TouchScreenGlfC2Ev>:
  531de8:	e92d4070 	push	{r4, r5, r6, lr}
  531dec:	e59f4034 	ldr	r4, [pc, #52]	; 531e28 <_ZN14TouchScreenGlfC2Ev+0x40>
  531df0:	e1a05000 	mov	r5, r0
  531df4:	ebfff56d 	bl	52f3b0 <_ZN15TouchScreenBaseC2Ev>
  531df8:	e59f202c 	ldr	r2, [pc, #44]	; 531e2c <_ZN14TouchScreenGlfC2Ev+0x44>
  531dfc:	e08f4004 	add	r4, pc, r4
  531e00:	e59f3028 	ldr	r3, [pc, #40]	; 531e30 <_ZN14TouchScreenGlfC2Ev+0x48>
  531e04:	e1a00005 	mov	r0, r5
  531e08:	e7942002 	ldr	r2, [r4, r2]
  531e0c:	e7943003 	ldr	r3, [r4, r3]
  531e10:	e2833008 	add	r3, r3, #8	; 0x8
  531e14:	e5853000 	str	r3, [r5]
  531e18:	e5825000 	str	r5, [r2]
  531e1c:	e3a03000 	mov	r3, #0	; 0x0
  531e20:	e58531d4 	str	r3, [r5, #468]
  531e24:	e8bd8070 	pop	{r4, r5, r6, pc}
  531e28:	009536a8 	.word	0x009536a8
  531e2c:	00000654 	.word	0x00000654
  531e30:	00003f8c 	.word	0x00003f8c
