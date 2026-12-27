/* _ZN19CustomTexturePolicyD1Ev
 * CustomTexturePolicy::~CustomTexturePolicy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25797
 * Address: 0x004680d0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25797
 * Status: analysis listing
 */

004680d0 <_ZN19CustomTexturePolicyD1Ev>:
  4680d0:	e59f304c 	ldr	r3, [pc, #76]	; 468124 <_ZN19CustomTexturePolicyD1Ev+0x54>
  4680d4:	e59f204c 	ldr	r2, [pc, #76]	; 468128 <_ZN19CustomTexturePolicyD1Ev+0x58>
  4680d8:	e92d4070 	push	{r4, r5, r6, lr}
  4680dc:	e08f3003 	add	r3, pc, r3
  4680e0:	e5904004 	ldr	r4, [r0, #4]
  4680e4:	e1a05000 	mov	r5, r0
  4680e8:	e7932002 	ldr	r2, [r3, r2]
  4680ec:	e3540000 	cmp	r4, #0	; 0x0
  4680f0:	e2822008 	add	r2, r2, #8	; 0x8
  4680f4:	e5802000 	str	r2, [r0]
  4680f8:	0a000007 	beq	46811c <_ZN19CustomTexturePolicyD1Ev+0x4c>
  4680fc:	e2840018 	add	r0, r4, #24	; 0x18
  468100:	eb127050 	bl	904248 <_ZN3glf18ReadWriteMutexLockD1Ev>
  468104:	e5940000 	ldr	r0, [r4]
  468108:	e3500000 	cmp	r0, #0	; 0x0
  46810c:	0a000000 	beq	468114 <_ZN19CustomTexturePolicyD1Ev+0x44>
  468110:	ebfc90f9 	bl	38c4fc <_Z10GlitchFreePv>
  468114:	e1a00004 	mov	r0, r4
  468118:	ebfc9151 	bl	38c664 <_ZdlPv>
  46811c:	e1a00005 	mov	r0, r5
  468120:	e8bd8070 	pop	{r4, r5, r6, pc}
  468124:	00a1d3c8 	.word	0x00a1d3c8
  468128:	000013c4 	.word	0x000013c4
