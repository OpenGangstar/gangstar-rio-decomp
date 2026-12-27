/* _ZNK21CustomSkyBoxSceneNode5cloneEv
 * CustomSkyBoxSceneNode::clone() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35947
 * Address: 0x0047395c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 35947
 * Status: analysis listing
 */

0047395c <_ZNK21CustomSkyBoxSceneNode5cloneEv>:
  47395c:	e92d4070 	push	{r4, r5, r6, lr}
  473960:	e1a06001 	mov	r6, r1
  473964:	e1a05000 	mov	r5, r0
  473968:	e3a00000 	mov	r0, #0	; 0x0
  47396c:	eb08969d 	bl	6993e8 <_ZN6glitch5scene10ISceneNode12cloneMembersEPKS1_>
  473970:	e5964164 	ldr	r4, [r6, #356]
  473974:	e3540000 	cmp	r4, #0	; 0x0
  473978:	0a000002 	beq	473988 <_ZNK21CustomSkyBoxSceneNode5cloneEv+0x2c>
  47397c:	e1a00004 	mov	r0, r4
  473980:	e3a01001 	mov	r1, #1	; 0x1
  473984:	ebfc4cad 	bl	386c40 <__aeabi_uwrite8+0x610>
  473988:	e3a03000 	mov	r3, #0	; 0x0
  47398c:	e5930164 	ldr	r0, [r3, #356]
  473990:	e5834164 	str	r4, [r3, #356]
  473994:	e1500003 	cmp	r0, r3
  473998:	0a000000 	beq	4739a0 <_ZNK21CustomSkyBoxSceneNode5cloneEv+0x44>
  47399c:	ebfeace0 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4739a0:	e5964160 	ldr	r4, [r6, #352]
  4739a4:	e3540000 	cmp	r4, #0	; 0x0
  4739a8:	0a000002 	beq	4739b8 <_ZNK21CustomSkyBoxSceneNode5cloneEv+0x5c>
  4739ac:	e1a00004 	mov	r0, r4
  4739b0:	e3a01001 	mov	r1, #1	; 0x1
  4739b4:	ebfc4ca1 	bl	386c40 <__aeabi_uwrite8+0x610>
  4739b8:	e3a03000 	mov	r3, #0	; 0x0
  4739bc:	e5930160 	ldr	r0, [r3, #352]
  4739c0:	e5834160 	str	r4, [r3, #352]
  4739c4:	e1500003 	cmp	r0, r3
  4739c8:	0a000000 	beq	4739d0 <_ZNK21CustomSkyBoxSceneNode5cloneEv+0x74>
  4739cc:	ebfeacd4 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4739d0:	e3a03000 	mov	r3, #0	; 0x0
  4739d4:	e1a00005 	mov	r0, r5
  4739d8:	e5853000 	str	r3, [r5]
  4739dc:	e8bd8070 	pop	{r4, r5, r6, pc}
