/* _ZN19CustomTexturePolicyC1EPN6glitch5video25CTextureMemoryPoolManagerE
 * CustomTexturePolicy::CustomTexturePolicy(glitch::video::CTextureMemoryPoolManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 943
 * Address: 0x004685e0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 943
 * Status: analysis listing
 */

004685e0 <_ZN19CustomTexturePolicyC1EPN6glitch5video25CTextureMemoryPoolManagerE>:
  4685e0:	e92d4070 	push	{r4, r5, r6, lr}
  4685e4:	e59f4020 	ldr	r4, [pc, #32]	; 46860c <_ZN19CustomTexturePolicyC1EPN6glitch5video25CTextureMemoryPoolManagerE+0x2c>
  4685e8:	e1a05000 	mov	r5, r0
  4685ec:	eb0bb95e 	bl	756b6c <_ZN6glitch5video21CDefaultTexturePolicyC2EPNS0_25CTextureMemoryPoolManagerE>
  4685f0:	e59f3018 	ldr	r3, [pc, #24]	; 468610 <_ZN19CustomTexturePolicyC1EPN6glitch5video25CTextureMemoryPoolManagerE+0x30>
  4685f4:	e08f4004 	add	r4, pc, r4
  4685f8:	e1a00005 	mov	r0, r5
  4685fc:	e7943003 	ldr	r3, [r4, r3]
  468600:	e2833008 	add	r3, r3, #8	; 0x8
  468604:	e5853000 	str	r3, [r5]
  468608:	e8bd8070 	pop	{r4, r5, r6, pc}
  46860c:	00a1ceb0 	.word	0x00a1ceb0
  468610:	00000f50 	.word	0x00000f50
