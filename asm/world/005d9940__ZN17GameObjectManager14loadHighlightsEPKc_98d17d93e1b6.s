/* _ZN17GameObjectManager14loadHighlightsEPKc
 * GameObjectManager::loadHighlights(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7862
 * Address: 0x005d9940  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 7862
 * Status: analysis listing
 */

005d9940 <_ZN17GameObjectManager14loadHighlightsEPKc>:
  5d9940:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d9944:	e59f2148 	ldr	r2, [pc, #328]	; 5d9a94 <_ZN17GameObjectManager14loadHighlightsEPKc+0x154>
  5d9948:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  5d994c:	e59f9144 	ldr	r9, [pc, #324]	; 5d9a98 <_ZN17GameObjectManager14loadHighlightsEPKc+0x158>
  5d9950:	e24dd004 	sub	sp, sp, #4	; 0x4
  5d9954:	e1a08000 	mov	r8, r0
  5d9958:	e08f9009 	add	r9, pc, r9
  5d995c:	e28db020 	add	fp, sp, #32	; 0x20
  5d9960:	e58d2004 	str	r2, [sp, #4]
  5d9964:	e24bb004 	sub	fp, fp, #4	; 0x4
  5d9968:	e59dc004 	ldr	ip, [sp, #4]
  5d996c:	e28d6010 	add	r6, sp, #16	; 0x10
  5d9970:	e3a02001 	mov	r2, #1	; 0x1
  5d9974:	e2466004 	sub	r6, r6, #4	; 0x4
  5d9978:	e1a0000b 	mov	r0, fp
  5d997c:	e799300c 	ldr	r3, [r9, ip]
  5d9980:	e5933000 	ldr	r3, [r3]
  5d9984:	e58d343c 	str	r3, [sp, #1084]
  5d9988:	ebfd722a 	bl	536238 <_ZN9ResStreamC1EPKci>
  5d998c:	e1a0100b 	mov	r1, fp
  5d9990:	e3a02000 	mov	r2, #0	; 0x0
  5d9994:	e1a00006 	mov	r0, r6
  5d9998:	ebfd6e33 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5d999c:	e1a00006 	mov	r0, r6
  5d99a0:	ebfd6e90 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d99a4:	e1a0a000 	mov	sl, r0
  5d99a8:	e1a01000 	mov	r1, r0
  5d99ac:	e2880028 	add	r0, r8, #40	; 0x28
  5d99b0:	eb00240b 	bl	5e29e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0xbc>
  5d99b4:	e35a0000 	cmp	sl, #0	; 0x0
  5d99b8:	da000011 	ble	5d9a04 <_ZN17GameObjectManager14loadHighlightsEPKc+0xc4>
  5d99bc:	e3a04000 	mov	r4, #0	; 0x0
  5d99c0:	e1a00006 	mov	r0, r6
  5d99c4:	ebfd6f47 	bl	5356e8 <_ZN10DataStream21ReadAndAllocateStringEv>
  5d99c8:	e5987028 	ldr	r7, [r8, #40]
  5d99cc:	e1a05000 	mov	r5, r0
  5d99d0:	ebf82f84 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  5d99d4:	e1a01005 	mov	r1, r5
  5d99d8:	e3a02006 	mov	r2, #6	; 0x6
  5d99dc:	e3a03000 	mov	r3, #0	; 0x0
  5d99e0:	ebf83075 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  5d99e4:	e3550000 	cmp	r5, #0	; 0x0
  5d99e8:	e7870104 	str	r0, [r7, r4, lsl #2]
  5d99ec:	0a000001 	beq	5d99f8 <_ZN17GameObjectManager14loadHighlightsEPKc+0xb8>
  5d99f0:	e1a00005 	mov	r0, r5
  5d99f4:	ebf6cb1c 	bl	38c66c <_ZdaPv>
  5d99f8:	e2844001 	add	r4, r4, #1	; 0x1
  5d99fc:	e154000a 	cmp	r4, sl
  5d9a00:	1affffee 	bne	5d99c0 <_ZN17GameObjectManager14loadHighlightsEPKc+0x80>
  5d9a04:	e1a00006 	mov	r0, r6
  5d9a08:	ebfd6e76 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d9a0c:	e1a04000 	mov	r4, r0
  5d9a10:	e1a01000 	mov	r1, r0
  5d9a14:	e2880034 	add	r0, r8, #52	; 0x34
  5d9a18:	eb0023f1 	bl	5e29e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0xbc>
  5d9a1c:	e3540000 	cmp	r4, #0	; 0x0
  5d9a20:	da000007 	ble	5d9a44 <_ZN17GameObjectManager14loadHighlightsEPKc+0x104>
  5d9a24:	e3a05000 	mov	r5, #0	; 0x0
  5d9a28:	e1a00006 	mov	r0, r6
  5d9a2c:	e5987034 	ldr	r7, [r8, #52]
  5d9a30:	ebfd6e6c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d9a34:	e7870105 	str	r0, [r7, r5, lsl #2]
  5d9a38:	e2855001 	add	r5, r5, #1	; 0x1
  5d9a3c:	e1550004 	cmp	r5, r4
  5d9a40:	1afffff8 	bne	5d9a28 <_ZN17GameObjectManager14loadHighlightsEPKc+0xe8>
  5d9a44:	e1a00006 	mov	r0, r6
  5d9a48:	ebfd725d 	bl	5363c4 <_ZN6Stream5CloseEv>
  5d9a4c:	e1a0000b 	mov	r0, fp
  5d9a50:	ebfd6339 	bl	53273c <_ZN12BufferStream5CloseEv>
  5d9a54:	e59f3040 	ldr	r3, [pc, #64]	; 5d9a9c <_ZN17GameObjectManager14loadHighlightsEPKc+0x15c>
  5d9a58:	e1a0000b 	mov	r0, fp
  5d9a5c:	e7993003 	ldr	r3, [r9, r3]
  5d9a60:	e2833008 	add	r3, r3, #8	; 0x8
  5d9a64:	e58d300c 	str	r3, [sp, #12]
  5d9a68:	ebfd7225 	bl	536304 <_ZN9ResStreamD1Ev>
  5d9a6c:	e59d2004 	ldr	r2, [sp, #4]
  5d9a70:	e7993002 	ldr	r3, [r9, r2]
  5d9a74:	e59d243c 	ldr	r2, [sp, #1084]
  5d9a78:	e5933000 	ldr	r3, [r3]
  5d9a7c:	e1520003 	cmp	r2, r3
  5d9a80:	1a000002 	bne	5d9a90 <_ZN17GameObjectManager14loadHighlightsEPKc+0x150>
  5d9a84:	e28dd044 	add	sp, sp, #68	; 0x44
  5d9a88:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5d9a8c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d9a90:	ebf65be5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5d9a94:	00004038 	.word	0x00004038
  5d9a98:	008abb4c 	.word	0x008abb4c
  5d9a9c:	00003058 	.word	0x00003058
