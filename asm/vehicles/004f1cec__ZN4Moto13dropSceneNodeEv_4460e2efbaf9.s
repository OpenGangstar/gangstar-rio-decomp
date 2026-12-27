/* _ZN4Moto13dropSceneNodeEv
 * Moto::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13190
 * Address: 0x004f1cec  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 13190
 * Status: analysis listing
 */

004f1cec <_ZN4Moto13dropSceneNodeEv>:
  4f1cec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f1cf0:	e1a04000 	mov	r4, r0
  4f1cf4:	eb04a938 	bl	61c1dc <_ZN7Vehicle13dropSceneNodeEv>
  4f1cf8:	e3a05000 	mov	r5, #0	; 0x0
  4f1cfc:	e5845824 	str	r5, [r4, #2084]
  4f1d00:	ebfbceb8 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4f1d04:	e59f203c 	ldr	r2, [pc, #60]	; 4f1d48 <_ZN4Moto13dropSceneNodeEv+0x5c>
  4f1d08:	e59432e0 	ldr	r3, [r4, #736]
  4f1d0c:	e79f6002 	ldr	r6, [pc, r2]
  4f1d10:	e5932004 	ldr	r2, [r3, #4]
  4f1d14:	e5961000 	ldr	r1, [r6]
  4f1d18:	e1a07000 	mov	r7, r0
  4f1d1c:	ebfbd2e4 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4f1d20:	e59432e0 	ldr	r3, [r4, #736]
  4f1d24:	e1a00007 	mov	r0, r7
  4f1d28:	e5961000 	ldr	r1, [r6]
  4f1d2c:	e5932054 	ldr	r2, [r3, #84]
  4f1d30:	ebfbd2df 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4f1d34:	e59432e0 	ldr	r3, [r4, #736]
  4f1d38:	e5835004 	str	r5, [r3, #4]
  4f1d3c:	e59432e0 	ldr	r3, [r4, #736]
  4f1d40:	e5835054 	str	r5, [r3, #84]
  4f1d44:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f1d48:	00996764 	.word	0x00996764
