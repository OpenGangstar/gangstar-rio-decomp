/* _ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE
 * CustomTexturePolicy::getMipmapCountForSubstitute(glitch::video::ITexture const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1309
 * Address: 0x00468734  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1309
 * Status: analysis listing
 */

00468734 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE>:
  468734:	e591201c 	ldr	r2, [r1, #28]
  468738:	e5913018 	ldr	r3, [r1, #24]
  46873c:	e1520003 	cmp	r2, r3
  468740:	b1a03002 	movlt	r3, r2
  468744:	a1a03003 	movge	r3, r3
  468748:	e3530000 	cmp	r3, #0	; 0x0
  46874c:	0a000001 	beq	468758 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE+0x24>
  468750:	e1b030c3 	asrs	r3, r3, #1
  468754:	1afffffd 	bne	468750 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE+0x1c>
  468758:	e59f3040 	ldr	r3, [pc, #64]	; 4687a0 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE+0x6c>
  46875c:	e5d1203b 	ldrb	r2, [r1, #59]
  468760:	e79f3003 	ldr	r3, [pc, r3]
  468764:	e5933000 	ldr	r3, [r3]
  468768:	e1530001 	cmp	r3, r1
  46876c:	0a000005 	beq	468788 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE+0x54>
  468770:	e59f302c 	ldr	r3, [pc, #44]	; 4687a4 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE+0x70>
  468774:	e79f3003 	ldr	r3, [pc, r3]
  468778:	e5933000 	ldr	r3, [r3]
  46877c:	e59300fc 	ldr	r0, [r3, #252]
  468780:	e0600002 	rsb	r0, r0, r2
  468784:	e12fff1e 	bx	lr
  468788:	e59f3018 	ldr	r3, [pc, #24]	; 4687a8 <_ZNK19CustomTexturePolicy27getMipmapCountForSubstituteEPKN6glitch5video8ITextureE+0x74>
  46878c:	e79f3003 	ldr	r3, [pc, r3]
  468790:	e5933000 	ldr	r3, [r3]
  468794:	e5930004 	ldr	r0, [r3, #4]
  468798:	e0600002 	rsb	r0, r0, r2
  46879c:	e12fff1e 	bx	lr
  4687a0:	00a21004 	.word	0x00a21004
  4687a4:	00a1e728 	.word	0x00a1e728
  4687a8:	00a203a8 	.word	0x00a203a8
