/* _ZN11LevelObject22AttachedParticleSystem4fadeEf
 * LevelObject::AttachedParticleSystem::fade(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34031
 * Address: 0x003ce83c  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 34031
 * Status: analysis listing
 */

003ce83c <_ZN11LevelObject22AttachedParticleSystem4fadeEf>:
  3ce83c:	e92d4070 	push	{r4, r5, r6, lr}
  3ce840:	e1a06000 	mov	r6, r0
  3ce844:	e24dd010 	sub	sp, sp, #16	; 0x10
  3ce848:	e3a02000 	mov	r2, #0	; 0x0
  3ce84c:	e28d400c 	add	r4, sp, #12	; 0xc
  3ce850:	e58d1004 	str	r1, [sp, #4]
  3ce854:	e1a00004 	mov	r0, r4
  3ce858:	e5963000 	ldr	r3, [r6]
  3ce85c:	e1a01003 	mov	r1, r3
  3ce860:	e5933000 	ldr	r3, [r3]
  3ce864:	e1a0e00f 	mov	lr, pc
  3ce868:	e593f08c 	ldr	pc, [r3, #140]
  3ce86c:	e59d500c 	ldr	r5, [sp, #12]
  3ce870:	e3550000 	cmp	r5, #0	; 0x0
  3ce874:	0a000011 	beq	3ce8c0 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x84>
  3ce878:	e5950004 	ldr	r0, [r5, #4]
  3ce87c:	e3500000 	cmp	r0, #0	; 0x0
  3ce880:	0a000018 	beq	3ce8e8 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0xac>
  3ce884:	e59f10ac 	ldr	r1, [pc, #172]	; 3ce938 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0xfc>
  3ce888:	e3a02000 	mov	r2, #0	; 0x0
  3ce88c:	e08f1001 	add	r1, pc, r1
  3ce890:	eb0dff6f 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3ce894:	e30f3fff 	movw	r3, #65535	; 0xffff
  3ce898:	e1500003 	cmp	r0, r3
  3ce89c:	e1a05000 	mov	r5, r0
  3ce8a0:	0a000006 	beq	3ce8c0 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x84>
  3ce8a4:	e59d000c 	ldr	r0, [sp, #12]
  3ce8a8:	e3500000 	cmp	r0, #0	; 0x0
  3ce8ac:	0a000017 	beq	3ce910 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0xd4>
  3ce8b0:	e1a01005 	mov	r1, r5
  3ce8b4:	e3a02000 	mov	r2, #0	; 0x0
  3ce8b8:	e28d3004 	add	r3, sp, #4	; 0x4
  3ce8bc:	eb0ed003 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3ce8c0:	eddd7a01 	flds	s15, [sp, #4]
  3ce8c4:	eef57a40 	fcmpzs	s15
  3ce8c8:	eef1fa10 	fmstat
  3ce8cc:	1a000001 	bne	3ce8d8 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x9c>
  3ce8d0:	e1a00006 	mov	r0, r6
  3ce8d4:	ebffffc9 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  3ce8d8:	e1a00004 	mov	r0, r4
  3ce8dc:	eb009850 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3ce8e0:	e28dd010 	add	sp, sp, #16	; 0x10
  3ce8e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ce8e8:	e59f004c 	ldr	r0, [pc, #76]	; 3ce93c <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x100>
  3ce8ec:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce8f0:	e59f2048 	ldr	r2, [pc, #72]	; 3ce940 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x104>
  3ce8f4:	e59f3048 	ldr	r3, [pc, #72]	; 3ce944 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x108>
  3ce8f8:	e08f0000 	add	r0, pc, r0
  3ce8fc:	e08f2002 	add	r2, pc, r2
  3ce900:	e08f3003 	add	r3, pc, r3
  3ce904:	ebfe8a9d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce908:	e5950004 	ldr	r0, [r5, #4]
  3ce90c:	eaffffdc 	b	3ce884 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x48>
  3ce910:	e59f0030 	ldr	r0, [pc, #48]	; 3ce948 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x10c>
  3ce914:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce918:	e59f202c 	ldr	r2, [pc, #44]	; 3ce94c <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x110>
  3ce91c:	e59f302c 	ldr	r3, [pc, #44]	; 3ce950 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x114>
  3ce920:	e08f0000 	add	r0, pc, r0
  3ce924:	e08f2002 	add	r2, pc, r2
  3ce928:	e08f3003 	add	r3, pc, r3
  3ce92c:	ebfe8a93 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce930:	e59d000c 	ldr	r0, [sp, #12]
  3ce934:	eaffffdd 	b	3ce8b0 <_ZN11LevelObject22AttachedParticleSystem4fadeEf+0x74>
  3ce938:	0095e180 	.word	0x0095e180
  3ce93c:	0095b49c 	.word	0x0095b49c
  3ce940:	00960c80 	.word	0x00960c80
  3ce944:	0095b4d0 	.word	0x0095b4d0
  3ce948:	0095b474 	.word	0x0095b474
  3ce94c:	00960c04 	.word	0x00960c04
  3ce950:	0095b4a8 	.word	0x0095b4a8
