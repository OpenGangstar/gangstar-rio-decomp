/* _ZN27CustomTexturePolicySelectorC1EPN6glitch5video15CTextureManagerE
 * CustomTexturePolicySelector::CustomTexturePolicySelector(glitch::video::CTextureManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 392
 * Address: 0x00468834  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicySelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 392
 * Status: analysis listing
 */

00468834 <_ZN27CustomTexturePolicySelectorC1EPN6glitch5video15CTextureManagerE>:
  468834:	e59fc074 	ldr	ip, [pc, #116]	; 4688b0 <_ZN27CustomTexturePolicySelectorC1EPN6glitch5video15CTextureManagerE+0x7c>
  468838:	e3a03001 	mov	r3, #1	; 0x1
  46883c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  468840:	e59fe06c 	ldr	lr, [pc, #108]	; 4688b4 <_ZN27CustomTexturePolicySelectorC1EPN6glitch5video15CTextureManagerE+0x80>
  468844:	e08fc00c 	add	ip, pc, ip
  468848:	e59f4068 	ldr	r4, [pc, #104]	; 4688b8 <_ZN27CustomTexturePolicySelectorC1EPN6glitch5video15CTextureManagerE+0x84>
  46884c:	e1a05000 	mov	r5, r0
  468850:	e1a07001 	mov	r7, r1
  468854:	e79ce00e 	ldr	lr, [ip, lr]
  468858:	e08f4004 	add	r4, pc, r4
  46885c:	e1a01004 	mov	r1, r4
  468860:	e3a0207e 	mov	r2, #126	; 0x7e
  468864:	e28ee008 	add	lr, lr, #8	; 0x8
  468868:	e3a000c8 	mov	r0, #200	; 0xc8
  46886c:	e585e000 	str	lr, [r5]
  468870:	ebfc8e8d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  468874:	e1a02007 	mov	r2, r7
  468878:	e3a01301 	mov	r1, #67108864	; 0x4000000
  46887c:	e1a06000 	mov	r6, r0
  468880:	eb0bd2dc 	bl	75d3f8 <_ZN6glitch5video25CTextureMemoryPoolManagerC1EjPNS0_15CTextureManagerE>
  468884:	e1a01004 	mov	r1, r4
  468888:	e3a0207d 	mov	r2, #125	; 0x7d
  46888c:	e3a03001 	mov	r3, #1	; 0x1
  468890:	e3a00008 	mov	r0, #8	; 0x8
  468894:	ebfc8e84 	bl	38c2ac <_Z11CustomAllocjPKcii>
  468898:	e1a01006 	mov	r1, r6
  46889c:	e1a04000 	mov	r4, r0
  4688a0:	ebffff4e 	bl	4685e0 <_ZN19CustomTexturePolicyC1EPN6glitch5video25CTextureMemoryPoolManagerE>
  4688a4:	e5854004 	str	r4, [r5, #4]
  4688a8:	e1a00005 	mov	r0, r5
  4688ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4688b0:	00a1cc60 	.word	0x00a1cc60
  4688b4:	00004248 	.word	0x00004248
  4688b8:	008cf468 	.word	0x008cf468
