/* _ZN14TouchScreenGlfD0Ev
 * TouchScreenGlf::~TouchScreenGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33489
 * Address: 0x00521ed4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33489
 * Status: analysis listing
 */

00521ed4 <_ZN14TouchScreenGlfD0Ev>:
  521ed4:	e59f302c 	ldr	r3, [pc, #44]	; 521f08 <_ZN14TouchScreenGlfD0Ev+0x34>
  521ed8:	e59f202c 	ldr	r2, [pc, #44]	; 521f0c <_ZN14TouchScreenGlfD0Ev+0x38>
  521edc:	e08f3003 	add	r3, pc, r3
  521ee0:	e92d4010 	push	{r4, lr}
  521ee4:	e7932002 	ldr	r2, [r3, r2]
  521ee8:	e1a04000 	mov	r4, r0
  521eec:	e2822008 	add	r2, r2, #8	; 0x8
  521ef0:	e5802000 	str	r2, [r0]
  521ef4:	eb003585 	bl	52f510 <_ZN15TouchScreenBaseD2Ev>
  521ef8:	e1a00004 	mov	r0, r4
  521efc:	ebf9a9d8 	bl	38c664 <_ZdlPv>
  521f00:	e1a00004 	mov	r0, r4
  521f04:	e8bd8010 	pop	{r4, pc}
  521f08:	009635c8 	.word	0x009635c8
  521f0c:	00003f8c 	.word	0x00003f8c
