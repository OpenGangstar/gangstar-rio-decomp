/* _ZN14ScriptCommands25ActorApproachIntersection5setupEv
 * ScriptCommands::ActorApproachIntersection::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9910
 * Address: 0x005fdb54  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9910
 * Status: analysis listing
 */

005fdb54 <_ZN14ScriptCommands25ActorApproachIntersection5setupEv>:
  5fdb54:	e59f3040 	ldr	r3, [pc, #64]	; 5fdb9c <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x48>
  5fdb58:	e92d4010 	push	{r4, lr}
  5fdb5c:	e79f3003 	ldr	r3, [pc, r3]
  5fdb60:	e1a04000 	mov	r4, r0
  5fdb64:	e5d33000 	ldrb	r3, [r3]
  5fdb68:	e3530000 	cmp	r3, #0	; 0x0
  5fdb6c:	0a000004 	beq	5fdb84 <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x30>
  5fdb70:	e1a01000 	mov	r1, r0
  5fdb74:	e5902014 	ldr	r2, [r0, #20]
  5fdb78:	e59f0020 	ldr	r0, [pc, #32]	; 5fdba0 <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x4c>
  5fdb7c:	e08f0000 	add	r0, pc, r0
  5fdb80:	eb0c1ce0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fdb84:	e2841014 	add	r1, r4, #20	; 0x14
  5fdb88:	e5940004 	ldr	r0, [r4, #4]
  5fdb8c:	ebfa13ba 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fdb90:	e5d41010 	ldrb	r1, [r4, #16]
  5fdb94:	e8bd4010 	pop	{r4, lr}
  5fdb98:	eafde1ce 	b	5762d8 <_ZN9Character10slowToStopEb>
  5fdb9c:	0088be2c 	.word	0x0088be2c
  5fdba0:	00755b68 	.word	0x00755b68
