/* _ZN3Car13dropSceneNodeEv
 * Car::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3390
 * Address: 0x004dea0c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 3390
 * Status: analysis listing
 */

004dea0c <_ZN3Car13dropSceneNodeEv>:
  4dea0c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4dea10:	e1a05000 	mov	r5, r0
  4dea14:	eb04f5f0 	bl	61c1dc <_ZN7Vehicle13dropSceneNodeEv>
  4dea18:	ebfc1b72 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4dea1c:	e59521a4 	ldr	r2, [r5, #420]
  4dea20:	e3520000 	cmp	r2, #0	; 0x0
  4dea24:	e1a07000 	mov	r7, r0
  4dea28:	0a000001 	beq	4dea34 <_ZN3Car13dropSceneNodeEv+0x28>
  4dea2c:	e595181c 	ldr	r1, [r5, #2076]
  4dea30:	ebfc1f9f 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4dea34:	e59532dc 	ldr	r3, [r5, #732]
  4dea38:	e3530000 	cmp	r3, #0	; 0x0
  4dea3c:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  4dea40:	e59f3048 	ldr	r3, [pc, #72]	; 4dea90 <_ZN3Car13dropSceneNodeEv+0x84>
  4dea44:	e3a04000 	mov	r4, #0	; 0x0
  4dea48:	e1a06004 	mov	r6, r4
  4dea4c:	e1a0a004 	mov	sl, r4
  4dea50:	e79f8003 	ldr	r8, [pc, r3]
  4dea54:	e59532e0 	ldr	r3, [r5, #736]
  4dea58:	e1a00007 	mov	r0, r7
  4dea5c:	e5981000 	ldr	r1, [r8]
  4dea60:	e2866001 	add	r6, r6, #1	; 0x1
  4dea64:	e0833004 	add	r3, r3, r4
  4dea68:	e5932004 	ldr	r2, [r3, #4]
  4dea6c:	ebfc1f90 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  4dea70:	e59532e0 	ldr	r3, [r5, #736]
  4dea74:	e0833004 	add	r3, r3, r4
  4dea78:	e2844050 	add	r4, r4, #80	; 0x50
  4dea7c:	e583a004 	str	sl, [r3, #4]
  4dea80:	e59532dc 	ldr	r3, [r5, #732]
  4dea84:	e1530006 	cmp	r3, r6
  4dea88:	cafffff1 	bgt	4dea54 <_ZN3Car13dropSceneNodeEv+0x48>
  4dea8c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4dea90:	009a9a20 	.word	0x009a9a20
