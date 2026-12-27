/* _ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE
 * CLightFactory::createMorph(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SController*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5775
 * Address: 0x0046c81c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5775
 * Status: analysis listing
 */

0046c81c <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE>:
  46c81c:	e59f1064 	ldr	r1, [pc, #100]	; 46c888 <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE+0x6c>
  46c820:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  46c824:	e08f1001 	add	r1, pc, r1
  46c828:	e24dd00c 	sub	sp, sp, #12	; 0xc
  46c82c:	e1a05000 	mov	r5, r0
  46c830:	e1a07002 	mov	r7, r2
  46c834:	e1a06003 	mov	r6, r3
  46c838:	e3a020f6 	mov	r2, #246	; 0xf6
  46c83c:	e3a03001 	mov	r3, #1	; 0x1
  46c840:	e3a00058 	mov	r0, #88	; 0x58
  46c844:	ebfc7e98 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46c848:	e59dc024 	ldr	ip, [sp, #36]
  46c84c:	e1a01007 	mov	r1, r7
  46c850:	e1a02006 	mov	r2, r6
  46c854:	e59d3020 	ldr	r3, [sp, #32]
  46c858:	e58dc000 	str	ip, [sp]
  46c85c:	e1a04000 	mov	r4, r0
  46c860:	eb000223 	bl	46d0f4 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE>
  46c864:	e3540000 	cmp	r4, #0	; 0x0
  46c868:	e5854000 	str	r4, [r5]
  46c86c:	0a000002 	beq	46c87c <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE+0x60>
  46c870:	e2840004 	add	r0, r4, #4	; 0x4
  46c874:	e3a01001 	mov	r1, #1	; 0x1
  46c878:	ebfc68f0 	bl	386c40 <__aeabi_uwrite8+0x610>
  46c87c:	e1a00005 	mov	r0, r5
  46c880:	e28dd00c 	add	sp, sp, #12	; 0xc
  46c884:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  46c888:	008cb634 	.word	0x008cb634
