/* _ZN27CustomTexturePolicySelectorC2EPN6glitch5video15CTextureManagerE
 * CustomTexturePolicySelector::CustomTexturePolicySelector(glitch::video::CTextureManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26962
 * Address: 0x004687ac  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicySelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26962
 * Status: analysis listing
 */

004687ac <_ZN27CustomTexturePolicySelectorC2EPN6glitch5video15CTextureManagerE>:
  4687ac:	e59fc074 	ldr	ip, [pc, #116]	; 468828 <_ZN27CustomTexturePolicySelectorC2EPN6glitch5video15CTextureManagerE+0x7c>
  4687b0:	e3a03001 	mov	r3, #1	; 0x1
  4687b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4687b8:	e59fe06c 	ldr	lr, [pc, #108]	; 46882c <_ZN27CustomTexturePolicySelectorC2EPN6glitch5video15CTextureManagerE+0x80>
  4687bc:	e08fc00c 	add	ip, pc, ip
  4687c0:	e59f4068 	ldr	r4, [pc, #104]	; 468830 <_ZN27CustomTexturePolicySelectorC2EPN6glitch5video15CTextureManagerE+0x84>
  4687c4:	e1a05000 	mov	r5, r0
  4687c8:	e1a07001 	mov	r7, r1
  4687cc:	e79ce00e 	ldr	lr, [ip, lr]
  4687d0:	e08f4004 	add	r4, pc, r4
  4687d4:	e1a01004 	mov	r1, r4
  4687d8:	e3a0207e 	mov	r2, #126	; 0x7e
  4687dc:	e28ee008 	add	lr, lr, #8	; 0x8
  4687e0:	e3a000c8 	mov	r0, #200	; 0xc8
  4687e4:	e585e000 	str	lr, [r5]
  4687e8:	ebfc8eaf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4687ec:	e1a02007 	mov	r2, r7
  4687f0:	e3a01301 	mov	r1, #67108864	; 0x4000000
  4687f4:	e1a06000 	mov	r6, r0
  4687f8:	eb0bd2fe 	bl	75d3f8 <_ZN6glitch5video25CTextureMemoryPoolManagerC1EjPNS0_15CTextureManagerE>
  4687fc:	e1a01004 	mov	r1, r4
  468800:	e3a0207d 	mov	r2, #125	; 0x7d
  468804:	e3a03001 	mov	r3, #1	; 0x1
  468808:	e3a00008 	mov	r0, #8	; 0x8
  46880c:	ebfc8ea6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  468810:	e1a01006 	mov	r1, r6
  468814:	e1a04000 	mov	r4, r0
  468818:	ebffff70 	bl	4685e0 <_ZN19CustomTexturePolicyC1EPN6glitch5video25CTextureMemoryPoolManagerE>
  46881c:	e5854004 	str	r4, [r5, #4]
  468820:	e1a00005 	mov	r0, r5
  468824:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  468828:	00a1cce8 	.word	0x00a1cce8
  46882c:	00004248 	.word	0x00004248
  468830:	008cf4f0 	.word	0x008cf4f0
