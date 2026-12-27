/* _ZN14TouchScreenGlfC1Ev
 * TouchScreenGlf::TouchScreenGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31321
 * Address: 0x00531e34  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31321
 * Status: analysis listing
 */

00531e34 <_ZN14TouchScreenGlfC1Ev>:
  531e34:	e92d4070 	push	{r4, r5, r6, lr}
  531e38:	e59f4034 	ldr	r4, [pc, #52]	; 531e74 <_ZN14TouchScreenGlfC1Ev+0x40>
  531e3c:	e1a05000 	mov	r5, r0
  531e40:	ebfff55a 	bl	52f3b0 <_ZN15TouchScreenBaseC2Ev>
  531e44:	e59f202c 	ldr	r2, [pc, #44]	; 531e78 <_ZN14TouchScreenGlfC1Ev+0x44>
  531e48:	e08f4004 	add	r4, pc, r4
  531e4c:	e59f3028 	ldr	r3, [pc, #40]	; 531e7c <_ZN14TouchScreenGlfC1Ev+0x48>
  531e50:	e1a00005 	mov	r0, r5
  531e54:	e7942002 	ldr	r2, [r4, r2]
  531e58:	e7943003 	ldr	r3, [r4, r3]
  531e5c:	e2833008 	add	r3, r3, #8	; 0x8
  531e60:	e5853000 	str	r3, [r5]
  531e64:	e5825000 	str	r5, [r2]
  531e68:	e3a03000 	mov	r3, #0	; 0x0
  531e6c:	e58531d4 	str	r3, [r5, #468]
  531e70:	e8bd8070 	pop	{r4, r5, r6, pc}
  531e74:	0095365c 	.word	0x0095365c
  531e78:	00000654 	.word	0x00000654
  531e7c:	00003f8c 	.word	0x00003f8c
