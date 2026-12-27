/* _ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE
 * GameObjectManager::setupAndConstruct(int, Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18126
 * Address: 0x005d9774  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 18126
 * Status: analysis listing
 */

005d9774 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>:
  5d9774:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5d9778:	e1a04000 	mov	r4, r0
  5d977c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5d9780:	e2520000 	subs	r0, r2, #0	; 0x0
  5d9784:	e1a06003 	mov	r6, r3
  5d9788:	e3a03000 	mov	r3, #0	; 0x0
  5d978c:	e5843000 	str	r3, [r4]
  5d9790:	e59d7028 	ldr	r7, [sp, #40]
  5d9794:	ba000017 	blt	5d97f8 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x84>
  5d9798:	e596c030 	ldr	ip, [r6, #48]
  5d979c:	e5911010 	ldr	r1, [r1, #16]
  5d97a0:	e51c300c 	ldr	r3, [ip, #-12]
  5d97a4:	e3530000 	cmp	r3, #0	; 0x0
  5d97a8:	0a000012 	beq	5d97f8 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x84>
  5d97ac:	e5962034 	ldr	r2, [r6, #52]
  5d97b0:	e512300c 	ldr	r3, [r2, #-12]
  5d97b4:	e3530000 	cmp	r3, #0	; 0x0
  5d97b8:	1a00001c 	bne	5d9830 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xbc>
  5d97bc:	e5962018 	ldr	r2, [r6, #24]
  5d97c0:	e3120b01 	tst	r2, #1024	; 0x400
  5d97c4:	1a00000e 	bne	5d9804 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x90>
  5d97c8:	e28d5008 	add	r5, sp, #8	; 0x8
  5d97cc:	e1a0100c 	mov	r1, ip
  5d97d0:	e1a00005 	mov	r0, r5
  5d97d4:	ebfe241b 	bl	562848 <_Z12grabAllInOnePKc>
  5d97d8:	e1a01005 	mov	r1, r5
  5d97dc:	e1a00004 	mov	r0, r4
  5d97e0:	ebf8737b 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  5d97e4:	e1a00005 	mov	r0, r5
  5d97e8:	ebf86d34 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d97ec:	e5943000 	ldr	r3, [r4]
  5d97f0:	e3530000 	cmp	r3, #0	; 0x0
  5d97f4:	0a000018 	beq	5d985c <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xe8>
  5d97f8:	e1a00004 	mov	r0, r4
  5d97fc:	e28dd014 	add	sp, sp, #20	; 0x14
  5d9800:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5d9804:	e1a05300 	lsl	r5, r0, #6
  5d9808:	e0455180 	sub	r5, r5, r0, lsl #3
  5d980c:	e0815005 	add	r5, r1, r5
  5d9810:	e5c53031 	strb	r3, [r5, #49]
  5d9814:	ebf82ff3 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  5d9818:	e5961030 	ldr	r1, [r6, #48]
  5d981c:	e1a03007 	mov	r3, r7
  5d9820:	e5d52031 	ldrb	r2, [r5, #49]
  5d9824:	ebf830e4 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  5d9828:	e5c50030 	strb	r0, [r5, #48]
  5d982c:	eafffff1 	b	5d97f8 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x84>
  5d9830:	e28d500c 	add	r5, sp, #12	; 0xc
  5d9834:	e1a03007 	mov	r3, r7
  5d9838:	e1a0100c 	mov	r1, ip
  5d983c:	e1a00005 	mov	r0, r5
  5d9840:	ebf6deaf 	bl	391304 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE>
  5d9844:	e1a00004 	mov	r0, r4
  5d9848:	e1a01005 	mov	r1, r5
  5d984c:	ebf87360 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  5d9850:	e1a00005 	mov	r0, r5
  5d9854:	ebf86d19 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d9858:	eaffffe6 	b	5d97f8 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x84>
  5d985c:	e28d5004 	add	r5, sp, #4	; 0x4
  5d9860:	e1a02007 	mov	r2, r7
  5d9864:	e5961030 	ldr	r1, [r6, #48]
  5d9868:	e1a00005 	mov	r0, r5
  5d986c:	ebf6de9d 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  5d9870:	eafffff3 	b	5d9844 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xd0>
