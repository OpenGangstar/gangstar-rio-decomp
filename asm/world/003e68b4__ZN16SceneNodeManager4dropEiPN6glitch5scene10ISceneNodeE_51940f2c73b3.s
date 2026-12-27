/* _ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE
 * SceneNodeManager::drop(int, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12682
 * Address: 0x003e68b4  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 12682
 * Status: analysis listing
 */

003e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>:
  3e68b4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3e68b8:	e1a04000 	mov	r4, r0
  3e68bc:	e59f0168 	ldr	r0, [pc, #360]	; 3e6a2c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x178>
  3e68c0:	e1a06002 	mov	r6, r2
  3e68c4:	e1a05001 	mov	r5, r1
  3e68c8:	e08f0000 	add	r0, pc, r0
  3e68cc:	eb14525c 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e68d0:	e2763001 	rsbs	r3, r6, #1	; 0x1
  3e68d4:	33a03000 	movcc	r3, #0	; 0x0
  3e68d8:	e1933fa5 	orrs	r3, r3, r5, lsr #31
  3e68dc:	0a000005 	beq	3e68f8 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x44>
  3e68e0:	e3a04000 	mov	r4, #0	; 0x0
  3e68e4:	e59f0144 	ldr	r0, [pc, #324]	; 3e6a30 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x17c>
  3e68e8:	e08f0000 	add	r0, pc, r0
  3e68ec:	eb14525c 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e68f0:	e1a00004 	mov	r0, r4
  3e68f4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3e68f8:	e594201c 	ldr	r2, [r4, #28]
  3e68fc:	e5943018 	ldr	r3, [r4, #24]
  3e6900:	e0632002 	rsb	r2, r3, r2
  3e6904:	e1550142 	cmp	r5, r2, asr #2
  3e6908:	2afffff4 	bcs	3e68e0 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x2c>
  3e690c:	e7938105 	ldr	r8, [r3, r5, lsl #2]
  3e6910:	e2889024 	add	r9, r8, #36	; 0x24
  3e6914:	e1a00009 	mov	r0, r9
  3e6918:	eb145249 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e691c:	e5982010 	ldr	r2, [r8, #16]
  3e6920:	e598a01c 	ldr	sl, [r8, #28]
  3e6924:	e3520000 	cmp	r2, #0	; 0x0
  3e6928:	e5981018 	ldr	r1, [r8, #24]
  3e692c:	0a000010 	beq	3e6974 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xc0>
  3e6930:	e061a00a 	rsb	sl, r1, sl
  3e6934:	e1a0a14a 	asr	sl, sl, #2
  3e6938:	e062200a 	rsb	r2, r2, sl
  3e693c:	e24a4001 	sub	r4, sl, #1	; 0x1
  3e6940:	e1540002 	cmp	r4, r2
  3e6944:	ba00000a 	blt	3e6974 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xc0>
  3e6948:	e1a05104 	lsl	r5, r4, #2
  3e694c:	e7917005 	ldr	r7, [r1, r5]
  3e6950:	e3570000 	cmp	r7, #0	; 0x0
  3e6954:	0a000002 	beq	3e6964 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xb0>
  3e6958:	e5973004 	ldr	r3, [r7, #4]
  3e695c:	e1560003 	cmp	r6, r3
  3e6960:	0a000007 	beq	3e6984 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xd0>
  3e6964:	e2444001 	sub	r4, r4, #1	; 0x1
  3e6968:	e2455004 	sub	r5, r5, #4	; 0x4
  3e696c:	e1540002 	cmp	r4, r2
  3e6970:	aafffff5 	bge	3e694c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x98>
  3e6974:	e3a04000 	mov	r4, #0	; 0x0
  3e6978:	e1a00009 	mov	r0, r9
  3e697c:	eb145238 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e6980:	eaffffd7 	b	3e68e4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x30>
  3e6984:	e1a00006 	mov	r0, r6
  3e6988:	e3a01000 	mov	r1, #0	; 0x0
  3e698c:	e5963000 	ldr	r3, [r6]
  3e6990:	e1a0e00f 	mov	lr, pc
  3e6994:	e593f054 	ldr	pc, [r3, #84]
  3e6998:	e59f2094 	ldr	r2, [pc, #148]	; 3e6a34 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x180>
  3e699c:	e3a03001 	mov	r3, #1	; 0x1
  3e69a0:	e5c73000 	strb	r3, [r7]
  3e69a4:	e79f2002 	ldr	r2, [pc, r2]
  3e69a8:	e5c73010 	strb	r3, [r7, #16]
  3e69ac:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e69b0:	e5922000 	ldr	r2, [r2]
  3e69b4:	e3403001 	movt	r3, #1	; 0x1
  3e69b8:	e7923003 	ldr	r3, [r2, r3]
  3e69bc:	e593301c 	ldr	r3, [r3, #28]
  3e69c0:	e1a00003 	mov	r0, r3
  3e69c4:	e5933000 	ldr	r3, [r3]
  3e69c8:	e1a0e00f 	mov	lr, pc
  3e69cc:	e593f00c 	ldr	pc, [r3, #12]
  3e69d0:	e587000c 	str	r0, [r7, #12]
  3e69d4:	e588000c 	str	r0, [r8, #12]
  3e69d8:	e59630fc 	ldr	r3, [r6, #252]
  3e69dc:	e3530000 	cmp	r3, #0	; 0x0
  3e69e0:	13a03000 	movne	r3, #0	; 0x0
  3e69e4:	1587300c 	strne	r3, [r7, #12]
  3e69e8:	1588300c 	strne	r3, [r8, #12]
  3e69ec:	e5983010 	ldr	r3, [r8, #16]
  3e69f0:	e063200a 	rsb	r2, r3, sl
  3e69f4:	e1520004 	cmp	r2, r4
  3e69f8:	0a000007 	beq	3e6a1c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x168>
  3e69fc:	e5983018 	ldr	r3, [r8, #24]
  3e6a00:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  3e6a04:	e7832005 	str	r2, [r3, r5]
  3e6a08:	e5982010 	ldr	r2, [r8, #16]
  3e6a0c:	e5983018 	ldr	r3, [r8, #24]
  3e6a10:	e062a00a 	rsb	sl, r2, sl
  3e6a14:	e783710a 	str	r7, [r3, sl, lsl #2]
  3e6a18:	e5983010 	ldr	r3, [r8, #16]
  3e6a1c:	e2433001 	sub	r3, r3, #1	; 0x1
  3e6a20:	e3a04001 	mov	r4, #1	; 0x1
  3e6a24:	e5883010 	str	r3, [r8, #16]
  3e6a28:	eaffffd2 	b	3e6978 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xc4>
  3e6a2c:	00ab7940 	.word	0x00ab7940
  3e6a30:	00ab7920 	.word	0x00ab7920
  3e6a34:	00aa32e0 	.word	0x00aa32e0
