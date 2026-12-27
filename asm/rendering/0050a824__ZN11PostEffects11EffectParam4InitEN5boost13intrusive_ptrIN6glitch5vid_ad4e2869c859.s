/* _ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * PostEffects::EffectParam::Init(boost::intrusive_ptr<glitch::video::CMaterial>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12865
 * Address: 0x0050a824  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 12865
 * Status: analysis listing
 */

0050a824 <_ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  50a824:	e92d4070 	push	{r4, r5, r6, lr}
  50a828:	e5915000 	ldr	r5, [r1]
  50a82c:	e1a06000 	mov	r6, r0
  50a830:	e3550000 	cmp	r5, #0	; 0x0
  50a834:	0a000002 	beq	50a844 <_ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x20>
  50a838:	e1a00005 	mov	r0, r5
  50a83c:	e3a01001 	mov	r1, #1	; 0x1
  50a840:	ebf9f0fe 	bl	386c40 <__aeabi_uwrite8+0x610>
  50a844:	e5964004 	ldr	r4, [r6, #4]
  50a848:	e5865004 	str	r5, [r6, #4]
  50a84c:	e3540000 	cmp	r4, #0	; 0x0
  50a850:	08bd8070 	popeq	{r4, r5, r6, pc}
  50a854:	e5943000 	ldr	r3, [r4]
  50a858:	e3530002 	cmp	r3, #2	; 0x2
  50a85c:	0a000009 	beq	50a888 <_ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x64>
  50a860:	e1a00004 	mov	r0, r4
  50a864:	e3a01001 	mov	r1, #1	; 0x1
  50a868:	ebf9f102 	bl	386c78 <__aeabi_uwrite8+0x648>
  50a86c:	e3500000 	cmp	r0, #0	; 0x0
  50a870:	18bd8070 	popne	{r4, r5, r6, pc}
  50a874:	e1a00004 	mov	r0, r4
  50a878:	eb0902d1 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50a87c:	e1a00004 	mov	r0, r4
  50a880:	e8bd4070 	pop	{r4, r5, r6, lr}
  50a884:	eafa0776 	b	38c664 <_ZdlPv>
  50a888:	e1a00004 	mov	r0, r4
  50a88c:	eb090957 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50a890:	e1a00004 	mov	r0, r4
  50a894:	e3a01001 	mov	r1, #1	; 0x1
  50a898:	ebf9f0f6 	bl	386c78 <__aeabi_uwrite8+0x648>
  50a89c:	e3500000 	cmp	r0, #0	; 0x0
  50a8a0:	18bd8070 	popne	{r4, r5, r6, pc}
  50a8a4:	eafffff2 	b	50a874 <_ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x50>
