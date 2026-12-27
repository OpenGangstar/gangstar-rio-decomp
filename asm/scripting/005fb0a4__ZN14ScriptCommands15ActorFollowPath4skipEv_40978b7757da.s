/* _ZN14ScriptCommands15ActorFollowPath4skipEv
 * ScriptCommands::ActorFollowPath::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18504
 * Address: 0x005fb0a4  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18504
 * Status: analysis listing
 */

005fb0a4 <_ZN14ScriptCommands15ActorFollowPath4skipEv>:
  5fb0a4:	e59f30f8 	ldr	r3, [pc, #248]	; 5fb1a4 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x100>
  5fb0a8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5fb0ac:	e79f3003 	ldr	r3, [pc, r3]
  5fb0b0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5fb0b4:	e1a04000 	mov	r4, r0
  5fb0b8:	e5d33000 	ldrb	r3, [r3]
  5fb0bc:	e3530000 	cmp	r3, #0	; 0x0
  5fb0c0:	1a00001d 	bne	5fb13c <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x98>
  5fb0c4:	e5943004 	ldr	r3, [r4, #4]
  5fb0c8:	e5934018 	ldr	r4, [r3, #24]
  5fb0cc:	e5d4391c 	ldrb	r3, [r4, #2332]
  5fb0d0:	e3530000 	cmp	r3, #0	; 0x0
  5fb0d4:	1a000016 	bne	5fb134 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x90>
  5fb0d8:	e28d5004 	add	r5, sp, #4	; 0x4
  5fb0dc:	e1a00004 	mov	r0, r4
  5fb0e0:	e1a01005 	mov	r1, r5
  5fb0e4:	eddf7a2d 	flds	s15, [pc, #180]
  5fb0e8:	edcd7a03 	fsts	s15, [sp, #12]
  5fb0ec:	edcd7a01 	fsts	s15, [sp, #4]
  5fb0f0:	edcd7a02 	fsts	s15, [sp, #8]
  5fb0f4:	ebfdbaa6 	bl	569b94 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  5fb0f8:	e3500000 	cmp	r0, #0	; 0x0
  5fb0fc:	0a00000c 	beq	5fb134 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x90>
  5fb100:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fb104:	e3a06c01 	mov	r6, #256	; 0x100
  5fb108:	e3a07000 	mov	r7, #0	; 0x0
  5fb10c:	e18400d3 	ldrd	r0, [r4, r3]
  5fb110:	e0002006 	and	r2, r0, r6
  5fb114:	e0013007 	and	r3, r1, r7
  5fb118:	e3520c01 	cmp	r2, #256	; 0x100
  5fb11c:	0a00000c 	beq	5fb154 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0xb0>
  5fb120:	e1a00004 	mov	r0, r4
  5fb124:	e1a01005 	mov	r1, r5
  5fb128:	e5943000 	ldr	r3, [r4]
  5fb12c:	e1a0e00f 	mov	lr, pc
  5fb130:	e593f07c 	ldr	pc, [r3, #124]
  5fb134:	e28dd014 	add	sp, sp, #20	; 0x14
  5fb138:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5fb13c:	e1a01000 	mov	r1, r0
  5fb140:	e5902010 	ldr	r2, [r0, #16]
  5fb144:	e59f005c 	ldr	r0, [pc, #92]	; 5fb1a8 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x104>
  5fb148:	e08f0000 	add	r0, pc, r0
  5fb14c:	eb0c276d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fb150:	eaffffdb 	b	5fb0c4 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x20>
  5fb154:	e3530000 	cmp	r3, #0	; 0x0
  5fb158:	1afffff0 	bne	5fb120 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x7c>
  5fb15c:	e3a06502 	mov	r6, #8388608	; 0x800000
  5fb160:	e3a07000 	mov	r7, #0	; 0x0
  5fb164:	e0002006 	and	r2, r0, r6
  5fb168:	e0013007 	and	r3, r1, r7
  5fb16c:	e3520502 	cmp	r2, #8388608	; 0x800000
  5fb170:	1affffea 	bne	5fb120 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x7c>
  5fb174:	e3530000 	cmp	r3, #0	; 0x0
  5fb178:	1affffe8 	bne	5fb120 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x7c>
  5fb17c:	e5943000 	ldr	r3, [r4]
  5fb180:	e1a00004 	mov	r0, r4
  5fb184:	e1a0e00f 	mov	lr, pc
  5fb188:	e593f140 	ldr	pc, [r3, #320]
  5fb18c:	e1a01005 	mov	r1, r5
  5fb190:	e5903000 	ldr	r3, [r0]
  5fb194:	e1a0e00f 	mov	lr, pc
  5fb198:	e593f07c 	ldr	pc, [r3, #124]
  5fb19c:	eaffffe4 	b	5fb134 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x90>
  5fb1a0:	00000000 	.word	0x00000000
  5fb1a4:	0088e8dc 	.word	0x0088e8dc
  5fb1a8:	00758344 	.word	0x00758344
