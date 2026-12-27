/* _ZN35CustomSceneNodeAnimatorTrackBlender9setFilterEii
 * CustomSceneNodeAnimatorTrackBlender::setFilter(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10418
 * Address: 0x0046e188  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10418
 * Status: analysis listing
 */

0046e188 <_ZN35CustomSceneNodeAnimatorTrackBlender9setFilterEii>:
  46e188:	e2422001 	sub	r2, r2, #1	; 0x1
  46e18c:	e3520007 	cmp	r2, #7	; 0x7
  46e190:	83a03000 	movhi	r3, #0	; 0x0
  46e194:	959f3018 	ldrls	r3, [pc, #24]	; 46e1b4 <_ZN35CustomSceneNodeAnimatorTrackBlender9setFilterEii+0x2c>
  46e198:	908f3003 	addls	r3, pc, r3
  46e19c:	97933102 	ldrls	r3, [r3, r2, lsl #2]
  46e1a0:	e0831101 	add	r1, r3, r1, lsl #2
  46e1a4:	e59f300c 	ldr	r3, [pc, #12]	; 46e1b8 <_ZN35CustomSceneNodeAnimatorTrackBlender9setFilterEii+0x30>
  46e1a8:	e79f3003 	ldr	r3, [pc, r3]
  46e1ac:	e0831101 	add	r1, r3, r1, lsl #2
  46e1b0:	ea0e4702 	b	7ffdc0 <_ZN6glitch7collada30CSceneNodeAnimatorTrackBlender15setTrackWeightsERN5boost13intrusive_ptrINS0_22CAnimationTrackWeightsEEE>
  46e1b4:	008cca2c 	.word	0x008cca2c
  46e1b8:	00a1b074 	.word	0x00a1b074
