/* _ZN10DP_Driving8activateEv
 * DP_Driving::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22674
 * Address: 0x00527290  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Driving
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22674
 * Status: analysis listing
 */

00527290 <_ZN10DP_Driving8activateEv>:
  527290:	e59f2048 	ldr	r2, [pc, #72]	; 5272e0 <_ZN10DP_Driving8activateEv+0x50>
  527294:	e3073af4 	movw	r3, #31476	; 0x7af4
  527298:	e92d4010 	push	{r4, lr}
  52729c:	e79f2002 	ldr	r2, [pc, r2]
  5272a0:	e3403001 	movt	r3, #1	; 0x1
  5272a4:	e1a04000 	mov	r4, r0
  5272a8:	e5922000 	ldr	r2, [r2]
  5272ac:	e7920003 	ldr	r0, [r2, r3]
  5272b0:	ebfc5d38 	bl	43e798 <_ZNK15CControlManager9getTargetEv>
  5272b4:	e3500000 	cmp	r0, #0	; 0x0
  5272b8:	0a000003 	beq	5272cc <_ZN10DP_Driving8activateEv+0x3c>
  5272bc:	e590304c 	ldr	r3, [r0, #76]
  5272c0:	e5d33020 	ldrb	r3, [r3, #32]
  5272c4:	e3530000 	cmp	r3, #0	; 0x0
  5272c8:	1584000c 	strne	r0, [r4, #12]
  5272cc:	e3e03000 	mvn	r3, #0	; 0x0
  5272d0:	e1a00004 	mov	r0, r4
  5272d4:	e5843010 	str	r3, [r4, #16]
  5272d8:	e8bd4010 	pop	{r4, lr}
  5272dc:	ea0008a3 	b	529570 <_ZN12DebugProfile8activateEv>
  5272e0:	009629e8 	.word	0x009629e8
