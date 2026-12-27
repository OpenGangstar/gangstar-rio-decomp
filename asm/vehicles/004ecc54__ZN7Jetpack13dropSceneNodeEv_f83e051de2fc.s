/* _ZN7Jetpack13dropSceneNodeEv
 * Jetpack::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4039
 * Address: 0x004ecc54  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 4039
 * Status: analysis listing
 */

004ecc54 <_ZN7Jetpack13dropSceneNodeEv>:
  4ecc54:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ecc58:	e1a04000 	mov	r4, r0
  4ecc5c:	eb04bd5e 	bl	61c1dc <_ZN7Vehicle13dropSceneNodeEv>
  4ecc60:	e3a05000 	mov	r5, #0	; 0x0
  4ecc64:	e59438d8 	ldr	r3, [r4, #2264]
  4ecc68:	e5835000 	str	r5, [r3]
  4ecc6c:	e59438d8 	ldr	r3, [r4, #2264]
  4ecc70:	e5835004 	str	r5, [r3, #4]
  4ecc74:	ebfbe2db 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4ecc78:	e59f20cc 	ldr	r2, [pc, #204]	; 4ecd4c <_ZN7Jetpack13dropSceneNodeEv+0xf8>
  4ecc7c:	e59438b4 	ldr	r3, [r4, #2228]
  4ecc80:	e79fa002 	ldr	sl, [pc, r2]
  4ecc84:	e5932000 	ldr	r2, [r3]
  4ecc88:	e59a1000 	ldr	r1, [sl]
  4ecc8c:	e1a06000 	mov	r6, r0
  4ecc90:	ebfbe707 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4ecc94:	e59f20b4 	ldr	r2, [pc, #180]	; 4ecd50 <_ZN7Jetpack13dropSceneNodeEv+0xfc>
  4ecc98:	e1a00006 	mov	r0, r6
  4ecc9c:	e59438c0 	ldr	r3, [r4, #2240]
  4ecca0:	e79f8002 	ldr	r8, [pc, r2]
  4ecca4:	e5932000 	ldr	r2, [r3]
  4ecca8:	e5981000 	ldr	r1, [r8]
  4eccac:	ebfbe700 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4eccb0:	e59f209c 	ldr	r2, [pc, #156]	; 4ecd54 <_ZN7Jetpack13dropSceneNodeEv+0x100>
  4eccb4:	e59438cc 	ldr	r3, [r4, #2252]
  4eccb8:	e1a00006 	mov	r0, r6
  4eccbc:	e79f7002 	ldr	r7, [pc, r2]
  4eccc0:	e5932000 	ldr	r2, [r3]
  4eccc4:	e5971000 	ldr	r1, [r7]
  4eccc8:	ebfbe6f9 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4ecccc:	e59438b4 	ldr	r3, [r4, #2228]
  4eccd0:	e1a00006 	mov	r0, r6
  4eccd4:	e5835000 	str	r5, [r3]
  4eccd8:	e59438c0 	ldr	r3, [r4, #2240]
  4eccdc:	e5835000 	str	r5, [r3]
  4ecce0:	e59438cc 	ldr	r3, [r4, #2252]
  4ecce4:	e5835000 	str	r5, [r3]
  4ecce8:	e59438b4 	ldr	r3, [r4, #2228]
  4eccec:	e59a1000 	ldr	r1, [sl]
  4eccf0:	e5932004 	ldr	r2, [r3, #4]
  4eccf4:	ebfbe6ee 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4eccf8:	e59438c0 	ldr	r3, [r4, #2240]
  4eccfc:	e5981000 	ldr	r1, [r8]
  4ecd00:	e1a00006 	mov	r0, r6
  4ecd04:	e5932004 	ldr	r2, [r3, #4]
  4ecd08:	ebfbe6e9 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4ecd0c:	e59438cc 	ldr	r3, [r4, #2252]
  4ecd10:	e5971000 	ldr	r1, [r7]
  4ecd14:	e1a00006 	mov	r0, r6
  4ecd18:	e5932004 	ldr	r2, [r3, #4]
  4ecd1c:	ebfbe6e4 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4ecd20:	e59438b4 	ldr	r3, [r4, #2228]
  4ecd24:	e2840e8e 	add	r0, r4, #2272	; 0x8e0
  4ecd28:	e1a01005 	mov	r1, r5
  4ecd2c:	e2800008 	add	r0, r0, #8	; 0x8
  4ecd30:	e5835004 	str	r5, [r3, #4]
  4ecd34:	e59438c0 	ldr	r3, [r4, #2240]
  4ecd38:	e5835004 	str	r5, [r3, #4]
  4ecd3c:	e59438cc 	ldr	r3, [r4, #2252]
  4ecd40:	e5835004 	str	r5, [r3, #4]
  4ecd44:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ecd48:	ea04b2b9 	b	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  4ecd4c:	0099b260 	.word	0x0099b260
  4ecd50:	00999af4 	.word	0x00999af4
  4ecd54:	00999b90 	.word	0x00999b90
