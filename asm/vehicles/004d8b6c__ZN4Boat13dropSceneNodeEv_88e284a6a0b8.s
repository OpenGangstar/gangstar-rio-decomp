/* _ZN4Boat13dropSceneNodeEv
 * Boat::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3491
 * Address: 0x004d8b6c  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 3491
 * Status: analysis listing
 */

004d8b6c <_ZN4Boat13dropSceneNodeEv>:
  4d8b6c:	e92d4070 	push	{r4, r5, r6, lr}
  4d8b70:	e1a04000 	mov	r4, r0
  4d8b74:	eb050d98 	bl	61c1dc <_ZN7Vehicle13dropSceneNodeEv>
  4d8b78:	e3a03000 	mov	r3, #0	; 0x0
  4d8b7c:	e5843824 	str	r3, [r4, #2084]
  4d8b80:	e584381c 	str	r3, [r4, #2076]
  4d8b84:	e5843820 	str	r3, [r4, #2080]
  4d8b88:	ebfc3316 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d8b8c:	e5943828 	ldr	r3, [r4, #2088]
  4d8b90:	e3530000 	cmp	r3, #0	; 0x0
  4d8b94:	e1a05000 	mov	r5, r0
  4d8b98:	0a000002 	beq	4d8ba8 <_ZN4Boat13dropSceneNodeEv+0x3c>
  4d8b9c:	e5941838 	ldr	r1, [r4, #2104]
  4d8ba0:	e5942830 	ldr	r2, [r4, #2096]
  4d8ba4:	ebfc3742 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4d8ba8:	e594382c 	ldr	r3, [r4, #2092]
  4d8bac:	e3530000 	cmp	r3, #0	; 0x0
  4d8bb0:	0a000003 	beq	4d8bc4 <_ZN4Boat13dropSceneNodeEv+0x58>
  4d8bb4:	e1a00005 	mov	r0, r5
  4d8bb8:	e5941838 	ldr	r1, [r4, #2104]
  4d8bbc:	e5942834 	ldr	r2, [r4, #2100]
  4d8bc0:	ebfc373b 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4d8bc4:	e59421a4 	ldr	r2, [r4, #420]
  4d8bc8:	e3520000 	cmp	r2, #0	; 0x0
  4d8bcc:	0a000002 	beq	4d8bdc <_ZN4Boat13dropSceneNodeEv+0x70>
  4d8bd0:	e1a00005 	mov	r0, r5
  4d8bd4:	e5941878 	ldr	r1, [r4, #2168]
  4d8bd8:	ebfc3735 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4d8bdc:	e3a03000 	mov	r3, #0	; 0x0
  4d8be0:	e5843834 	str	r3, [r4, #2100]
  4d8be4:	e5843828 	str	r3, [r4, #2088]
  4d8be8:	e584382c 	str	r3, [r4, #2092]
  4d8bec:	e58431a4 	str	r3, [r4, #420]
  4d8bf0:	e5843830 	str	r3, [r4, #2096]
  4d8bf4:	e8bd8070 	pop	{r4, r5, r6, pc}
