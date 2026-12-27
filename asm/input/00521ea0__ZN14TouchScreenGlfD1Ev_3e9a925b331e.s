/* _ZN14TouchScreenGlfD1Ev
 * TouchScreenGlf::~TouchScreenGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8746
 * Address: 0x00521ea0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8746
 * Status: analysis listing
 */

00521ea0 <_ZN14TouchScreenGlfD1Ev>:
  521ea0:	e59f3024 	ldr	r3, [pc, #36]	; 521ecc <_ZN14TouchScreenGlfD1Ev+0x2c>
  521ea4:	e59f2024 	ldr	r2, [pc, #36]	; 521ed0 <_ZN14TouchScreenGlfD1Ev+0x30>
  521ea8:	e08f3003 	add	r3, pc, r3
  521eac:	e92d4010 	push	{r4, lr}
  521eb0:	e7932002 	ldr	r2, [r3, r2]
  521eb4:	e1a04000 	mov	r4, r0
  521eb8:	e2822008 	add	r2, r2, #8	; 0x8
  521ebc:	e5802000 	str	r2, [r0]
  521ec0:	eb003592 	bl	52f510 <_ZN15TouchScreenBaseD2Ev>
  521ec4:	e1a00004 	mov	r0, r4
  521ec8:	e8bd8010 	pop	{r4, pc}
  521ecc:	009635fc 	.word	0x009635fc
  521ed0:	00003f8c 	.word	0x00003f8c
