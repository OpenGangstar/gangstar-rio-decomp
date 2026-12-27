/* _ZN14ScriptCommands18ActorStopForObject5setupEv
 * ScriptCommands::ActorStopForObject::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5948
 * Address: 0x005fddd0  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5948
 * Status: analysis listing
 */

005fddd0 <_ZN14ScriptCommands18ActorStopForObject5setupEv>:
  5fddd0:	e59f3074 	ldr	r3, [pc, #116]	; 5fde4c <_ZN14ScriptCommands18ActorStopForObject5setupEv+0x7c>
  5fddd4:	e92d4010 	push	{r4, lr}
  5fddd8:	e79f3003 	ldr	r3, [pc, r3]
  5fdddc:	e1a04000 	mov	r4, r0
  5fdde0:	e5d33000 	ldrb	r3, [r3]
  5fdde4:	e3530000 	cmp	r3, #0	; 0x0
  5fdde8:	1a000011 	bne	5fde34 <_ZN14ScriptCommands18ActorStopForObject5setupEv+0x64>
  5fddec:	e2841010 	add	r1, r4, #16	; 0x10
  5fddf0:	e5940004 	ldr	r0, [r4, #4]
  5fddf4:	ebfa1320 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fddf8:	e1a04000 	mov	r4, r0
  5fddfc:	ebfde323 	bl	576a90 <_ZN9Character13stopForObjectEv>
  5fde00:	e5d4361e 	ldrb	r3, [r4, #1566]
  5fde04:	e3530000 	cmp	r3, #0	; 0x0
  5fde08:	08bd8010 	popeq	{r4, pc}
  5fde0c:	e3a01000 	mov	r1, #0	; 0x0
  5fde10:	e1a00004 	mov	r0, r4
  5fde14:	e1a02001 	mov	r2, r1
  5fde18:	e5943000 	ldr	r3, [r4]
  5fde1c:	e1a0e00f 	mov	lr, pc
  5fde20:	e593f1e8 	ldr	pc, [r3, #488]
  5fde24:	e1a00004 	mov	r0, r4
  5fde28:	e3a01001 	mov	r1, #1	; 0x1
  5fde2c:	e8bd4010 	pop	{r4, lr}
  5fde30:	eafe0d49 	b	58135c <_ZN9Character4fleeEb>
  5fde34:	e1a01000 	mov	r1, r0
  5fde38:	e5902010 	ldr	r2, [r0, #16]
  5fde3c:	e59f000c 	ldr	r0, [pc, #12]	; 5fde50 <_ZN14ScriptCommands18ActorStopForObject5setupEv+0x80>
  5fde40:	e08f0000 	add	r0, pc, r0
  5fde44:	eb0c1c2f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fde48:	eaffffe7 	b	5fddec <_ZN14ScriptCommands18ActorStopForObject5setupEv+0x1c>
  5fde4c:	0088bbb0 	.word	0x0088bbb0
  5fde50:	0075592c 	.word	0x0075592c
