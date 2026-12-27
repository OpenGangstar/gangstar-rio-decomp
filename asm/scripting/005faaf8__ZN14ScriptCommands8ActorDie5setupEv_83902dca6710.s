/* _ZN14ScriptCommands8ActorDie5setupEv
 * ScriptCommands::ActorDie::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35082
 * Address: 0x005faaf8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35082
 * Status: analysis listing
 */

005faaf8 <_ZN14ScriptCommands8ActorDie5setupEv>:
  5faaf8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5faafc:	e2801014 	add	r1, r0, #20	; 0x14
  5fab00:	e1a05000 	mov	r5, r0
  5fab04:	e5900004 	ldr	r0, [r0, #4]
  5fab08:	ebfa1fdb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fab0c:	e5953004 	ldr	r3, [r5, #4]
  5fab10:	e5830018 	str	r0, [r3, #24]
  5fab14:	e1a04000 	mov	r4, r0
  5fab18:	e5903000 	ldr	r3, [r0]
  5fab1c:	e1a0e00f 	mov	lr, pc
  5fab20:	e593f17c 	ldr	pc, [r3, #380]
  5fab24:	ebf94ede 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  5fab28:	e59f309c 	ldr	r3, [pc, #156]	; 5fabcc <_ZN14ScriptCommands8ActorDie5setupEv+0xd4>
  5fab2c:	e79f6003 	ldr	r6, [pc, r3]
  5fab30:	e5963000 	ldr	r3, [r6]
  5fab34:	e1530000 	cmp	r3, r0
  5fab38:	0a00000f 	beq	5fab7c <_ZN14ScriptCommands8ActorDie5setupEv+0x84>
  5fab3c:	e5943000 	ldr	r3, [r4]
  5fab40:	e1a00004 	mov	r0, r4
  5fab44:	e1a0e00f 	mov	lr, pc
  5fab48:	e593f17c 	ldr	pc, [r3, #380]
  5fab4c:	e5961000 	ldr	r1, [r6]
  5fab50:	ebf94ed1 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  5fab54:	e1a00004 	mov	r0, r4
  5fab58:	e3a01000 	mov	r1, #0	; 0x0
  5fab5c:	ebfe6521 	bl	593fe8 <_ZN9Character9setHealthEi>
  5fab60:	e1a00004 	mov	r0, r4
  5fab64:	e5d52011 	ldrb	r2, [r5, #17]
  5fab68:	e5943000 	ldr	r3, [r4]
  5fab6c:	e5d51010 	ldrb	r1, [r5, #16]
  5fab70:	e1a0e00f 	mov	lr, pc
  5fab74:	e593f11c 	ldr	pc, [r3, #284]
  5fab78:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5fab7c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fab80:	e3a06a02 	mov	r6, #8192	; 0x2000
  5fab84:	e3a07000 	mov	r7, #0	; 0x0
  5fab88:	e18320d4 	ldrd	r2, [r3, r4]
  5fab8c:	e0020006 	and	r0, r2, r6
  5fab90:	e0031007 	and	r1, r3, r7
  5fab94:	e3500a02 	cmp	r0, #8192	; 0x2000
  5fab98:	0a000008 	beq	5fabc0 <_ZN14ScriptCommands8ActorDie5setupEv+0xc8>
  5fab9c:	e3a06a01 	mov	r6, #4096	; 0x1000
  5faba0:	e3a07000 	mov	r7, #0	; 0x0
  5faba4:	e0020006 	and	r0, r2, r6
  5faba8:	e0031007 	and	r1, r3, r7
  5fabac:	e3500a01 	cmp	r0, #4096	; 0x1000
  5fabb0:	1affffea 	bne	5fab60 <_ZN14ScriptCommands8ActorDie5setupEv+0x68>
  5fabb4:	e3510000 	cmp	r1, #0	; 0x0
  5fabb8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5fabbc:	eaffffe7 	b	5fab60 <_ZN14ScriptCommands8ActorDie5setupEv+0x68>
  5fabc0:	e3510000 	cmp	r1, #0	; 0x0
  5fabc4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5fabc8:	eafffff3 	b	5fab9c <_ZN14ScriptCommands8ActorDie5setupEv+0xa4>
  5fabcc:	0088b6a8 	.word	0x0088b6a8
