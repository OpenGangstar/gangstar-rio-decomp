/* _ZN19CustomTexturePolicyC2EPN6glitch5video25CTextureMemoryPoolManagerE
 * CustomTexturePolicy::CustomTexturePolicy(glitch::video::CTextureMemoryPoolManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22235
 * Address: 0x004685ac  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22235
 * Status: analysis listing
 */

004685ac <_ZN19CustomTexturePolicyC2EPN6glitch5video25CTextureMemoryPoolManagerE>:
  4685ac:	e92d4070 	push	{r4, r5, r6, lr}
  4685b0:	e59f4020 	ldr	r4, [pc, #32]	; 4685d8 <_ZN19CustomTexturePolicyC2EPN6glitch5video25CTextureMemoryPoolManagerE+0x2c>
  4685b4:	e1a05000 	mov	r5, r0
  4685b8:	eb0bb96b 	bl	756b6c <_ZN6glitch5video21CDefaultTexturePolicyC2EPNS0_25CTextureMemoryPoolManagerE>
  4685bc:	e59f3018 	ldr	r3, [pc, #24]	; 4685dc <_ZN19CustomTexturePolicyC2EPN6glitch5video25CTextureMemoryPoolManagerE+0x30>
  4685c0:	e08f4004 	add	r4, pc, r4
  4685c4:	e1a00005 	mov	r0, r5
  4685c8:	e7943003 	ldr	r3, [r4, r3]
  4685cc:	e2833008 	add	r3, r3, #8	; 0x8
  4685d0:	e5853000 	str	r3, [r5]
  4685d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4685d8:	00a1cee4 	.word	0x00a1cee4
  4685dc:	00000f50 	.word	0x00000f50
