/* _ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf
 * GS3DStuff::SetAlpha(glitch::scene::ISceneNode*, std::basic_string<char, std::char_traits<char>, GameAllocator<char> >, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6491
 * Address: 0x003a96bc  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 6491
 * Status: analysis listing
 */

003a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>:
  3a96bc:	e92d4070 	push	{r4, r5, r6, lr}
  3a96c0:	e3064164 	movw	r4, #24932	; 0x6164
  3a96c4:	e24dd010 	sub	sp, sp, #16	; 0x10
  3a96c8:	e1a06001 	mov	r6, r1
  3a96cc:	e1a05000 	mov	r5, r0
  3a96d0:	e3474265 	movt	r4, #29285	; 0x7265
  3a96d4:	e58d2004 	str	r2, [sp, #4]
  3a96d8:	e5953000 	ldr	r3, [r5]
  3a96dc:	e1a00005 	mov	r0, r5
  3a96e0:	e1a0e00f 	mov	lr, pc
  3a96e4:	e593f0c4 	ldr	pc, [r3, #196]
  3a96e8:	e1500004 	cmp	r0, r4
  3a96ec:	0a000004 	beq	3a9704 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0x48>
  3a96f0:	e59550d8 	ldr	r5, [r5, #216]
  3a96f4:	e3550000 	cmp	r5, #0	; 0x0
  3a96f8:	1afffff6 	bne	3a96d8 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0x1c>
  3a96fc:	e28dd010 	add	sp, sp, #16	; 0x10
  3a9700:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a9704:	e5966000 	ldr	r6, [r6]
  3a9708:	ebff9fae 	bl	3915c8 <_Z14GetVideoDriverv>
  3a970c:	e28d400c 	add	r4, sp, #12	; 0xc
  3a9710:	e1a01005 	mov	r1, r5
  3a9714:	e1a02006 	mov	r2, r6
  3a9718:	e1a03000 	mov	r3, r0
  3a971c:	e1a00004 	mov	r0, r4
  3a9720:	eb109289 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  3a9724:	e59d300c 	ldr	r3, [sp, #12]
  3a9728:	e3530000 	cmp	r3, #0	; 0x0
  3a972c:	0a000013 	beq	3a9780 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0xc4>
  3a9730:	e1a00004 	mov	r0, r4
  3a9734:	eb012cd0 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3a9738:	e1a05000 	mov	r5, r0
  3a973c:	e5900004 	ldr	r0, [r0, #4]
  3a9740:	e3500000 	cmp	r0, #0	; 0x0
  3a9744:	0a000010 	beq	3a978c <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0xd0>
  3a9748:	e59f1064 	ldr	r1, [pc, #100]	; 3a97b4 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0xf8>
  3a974c:	e3a02000 	mov	r2, #0	; 0x0
  3a9750:	e08f1001 	add	r1, pc, r1
  3a9754:	eb0e93be 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3a9758:	e30f3fff 	movw	r3, #65535	; 0xffff
  3a975c:	e1500003 	cmp	r0, r3
  3a9760:	e1a05000 	mov	r5, r0
  3a9764:	0a000005 	beq	3a9780 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0xc4>
  3a9768:	e1a00004 	mov	r0, r4
  3a976c:	eb012cc2 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3a9770:	e1a01005 	mov	r1, r5
  3a9774:	e3a02000 	mov	r2, #0	; 0x0
  3a9778:	e28d3004 	add	r3, sp, #4	; 0x4
  3a977c:	eb0f6453 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3a9780:	e1a00004 	mov	r0, r4
  3a9784:	eb012ca6 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a9788:	eaffffdb 	b	3a96fc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0x40>
  3a978c:	e59f0024 	ldr	r0, [pc, #36]	; 3a97b8 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0xfc>
  3a9790:	e3a010a6 	mov	r1, #166	; 0xa6
  3a9794:	e59f2020 	ldr	r2, [pc, #32]	; 3a97bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0x100>
  3a9798:	e59f3020 	ldr	r3, [pc, #32]	; 3a97c0 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0x104>
  3a979c:	e08f0000 	add	r0, pc, r0
  3a97a0:	e08f2002 	add	r2, pc, r2
  3a97a4:	e08f3003 	add	r3, pc, r3
  3a97a8:	ebff1ef4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a97ac:	e5950004 	ldr	r0, [r5, #4]
  3a97b0:	eaffffe4 	b	3a9748 <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf+0x8c>
  3a97b4:	009832bc 	.word	0x009832bc
  3a97b8:	009805f8 	.word	0x009805f8
  3a97bc:	00985ddc 	.word	0x00985ddc
  3a97c0:	0098062c 	.word	0x0098062c
