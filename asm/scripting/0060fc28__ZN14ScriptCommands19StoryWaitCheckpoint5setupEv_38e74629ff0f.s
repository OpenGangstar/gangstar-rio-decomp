/* _ZN14ScriptCommands19StoryWaitCheckpoint5setupEv
 * ScriptCommands::StoryWaitCheckpoint::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2442
 * Address: 0x0060fc28  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2442
 * Status: analysis listing
 */

0060fc28 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv>:
  60fc28:	e92d4070 	push	{r4, r5, r6, lr}
  60fc2c:	e2801010 	add	r1, r0, #16	; 0x10
  60fc30:	e1a04000 	mov	r4, r0
  60fc34:	e24dd010 	sub	sp, sp, #16	; 0x10
  60fc38:	e5900004 	ldr	r0, [r0, #4]
  60fc3c:	ebf9cb8e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60fc40:	e5943004 	ldr	r3, [r4, #4]
  60fc44:	e5830018 	str	r0, [r3, #24]
  60fc48:	e1a05000 	mov	r5, r0
  60fc4c:	e59f309c 	ldr	r3, [pc, #156]	; 60fcf0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xc8>
  60fc50:	e1a01000 	mov	r1, r0
  60fc54:	e79f0003 	ldr	r0, [pc, r3]
  60fc58:	ebff3ccc 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  60fc5c:	e5943014 	ldr	r3, [r4, #20]
  60fc60:	e3530000 	cmp	r3, #0	; 0x0
  60fc64:	a5853088 	strge	r3, [r5, #136]
  60fc68:	e5d4301c 	ldrb	r3, [r4, #28]
  60fc6c:	e3530000 	cmp	r3, #0	; 0x0
  60fc70:	0a000018 	beq	60fcd8 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xb0>
  60fc74:	e5d53096 	ldrb	r3, [r5, #150]
  60fc78:	e3530000 	cmp	r3, #0	; 0x0
  60fc7c:	0a000013 	beq	60fcd0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xa8>
  60fc80:	e5953050 	ldr	r3, [r5, #80]
  60fc84:	e3530080 	cmp	r3, #128	; 0x80
  60fc88:	0a000010 	beq	60fcd0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xa8>
  60fc8c:	e3530089 	cmp	r3, #137	; 0x89
  60fc90:	0a00000e 	beq	60fcd0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xa8>
  60fc94:	e3530098 	cmp	r3, #152	; 0x98
  60fc98:	0a00000c 	beq	60fcd0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xa8>
  60fc9c:	e353008a 	cmp	r3, #138	; 0x8a
  60fca0:	0a00000a 	beq	60fcd0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xa8>
  60fca4:	ebf88586 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  60fca8:	e28d4004 	add	r4, sp, #4	; 0x4
  60fcac:	e1a01005 	mov	r1, r5
  60fcb0:	e5953000 	ldr	r3, [r5]
  60fcb4:	e1a06000 	mov	r6, r0
  60fcb8:	e1a00004 	mov	r0, r4
  60fcbc:	e1a0e00f 	mov	lr, pc
  60fcc0:	e593f06c 	ldr	pc, [r3, #108]
  60fcc4:	e1a00006 	mov	r0, r6
  60fcc8:	e1a01004 	mov	r1, r4
  60fccc:	ebf885ac 	bl	431384 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE>
  60fcd0:	e28dd010 	add	sp, sp, #16	; 0x10
  60fcd4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60fcd8:	e5c53096 	strb	r3, [r5, #150]
  60fcdc:	e1a00005 	mov	r0, r5
  60fce0:	e5953000 	ldr	r3, [r5]
  60fce4:	e1a0e00f 	mov	lr, pc
  60fce8:	e593f108 	ldr	pc, [r3, #264]
  60fcec:	eafffff7 	b	60fcd0 <_ZN14ScriptCommands19StoryWaitCheckpoint5setupEv+0xa8>
  60fcf0:	00878e50 	.word	0x00878e50
