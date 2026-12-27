/* _ZN13DP_Jetpacking8activateEv
 * DP_Jetpacking::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30974
 * Address: 0x005282b0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Jetpacking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30974
 * Status: analysis listing
 */

005282b0 <_ZN13DP_Jetpacking8activateEv>:
  5282b0:	e59f2048 	ldr	r2, [pc, #72]	; 528300 <_ZN13DP_Jetpacking8activateEv+0x50>
  5282b4:	e3073af4 	movw	r3, #31476	; 0x7af4
  5282b8:	e92d4070 	push	{r4, r5, r6, lr}
  5282bc:	e79f2002 	ldr	r2, [pc, r2]
  5282c0:	e3403001 	movt	r3, #1	; 0x1
  5282c4:	e1a04000 	mov	r4, r0
  5282c8:	e5922000 	ldr	r2, [r2]
  5282cc:	e7920003 	ldr	r0, [r2, r3]
  5282d0:	ebfc5930 	bl	43e798 <_ZNK15CControlManager9getTargetEv>
  5282d4:	e2505000 	subs	r5, r0, #0	; 0x0
  5282d8:	0a000003 	beq	5282ec <_ZN13DP_Jetpacking8activateEv+0x3c>
  5282dc:	e5950050 	ldr	r0, [r5, #80]
  5282e0:	eb02c9c7 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  5282e4:	e3500000 	cmp	r0, #0	; 0x0
  5282e8:	1584500c 	strne	r5, [r4, #12]
  5282ec:	e3e03000 	mvn	r3, #0	; 0x0
  5282f0:	e1a00004 	mov	r0, r4
  5282f4:	e5843010 	str	r3, [r4, #16]
  5282f8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5282fc:	ea00049b 	b	529570 <_ZN12DebugProfile8activateEv>
  528300:	009619c8 	.word	0x009619c8
