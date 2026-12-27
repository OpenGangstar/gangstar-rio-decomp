/* _ZN14ScriptCommands15StoryWaitKilled5setupEv
 * ScriptCommands::StoryWaitKilled::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31101
 * Address: 0x00610fa4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31101
 * Status: analysis listing
 */

00610fa4 <_ZN14ScriptCommands15StoryWaitKilled5setupEv>:
  610fa4:	e92d4010 	push	{r4, lr}
  610fa8:	e5d03010 	ldrb	r3, [r0, #16]
  610fac:	e590c03c 	ldr	ip, [r0, #60]
  610fb0:	e1a04000 	mov	r4, r0
  610fb4:	e1a02003 	mov	r2, r3
  610fb8:	e5901014 	ldr	r1, [r0, #20]
  610fbc:	e5c03048 	strb	r3, [r0, #72]
  610fc0:	e580c040 	str	ip, [r0, #64]
  610fc4:	eb00003e 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  610fc8:	e1a00004 	mov	r0, r4
  610fcc:	e594101c 	ldr	r1, [r4, #28]
  610fd0:	e5d42010 	ldrb	r2, [r4, #16]
  610fd4:	eb00003a 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  610fd8:	e1a00004 	mov	r0, r4
  610fdc:	e5941020 	ldr	r1, [r4, #32]
  610fe0:	e5d42010 	ldrb	r2, [r4, #16]
  610fe4:	eb000036 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  610fe8:	e1a00004 	mov	r0, r4
  610fec:	e5941024 	ldr	r1, [r4, #36]
  610ff0:	e5d42010 	ldrb	r2, [r4, #16]
  610ff4:	eb000032 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  610ff8:	e1a00004 	mov	r0, r4
  610ffc:	e5941028 	ldr	r1, [r4, #40]
  611000:	e5d42010 	ldrb	r2, [r4, #16]
  611004:	eb00002e 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  611008:	e1a00004 	mov	r0, r4
  61100c:	e594102c 	ldr	r1, [r4, #44]
  611010:	e5d42010 	ldrb	r2, [r4, #16]
  611014:	eb00002a 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  611018:	e1a00004 	mov	r0, r4
  61101c:	e5941030 	ldr	r1, [r4, #48]
  611020:	e5d42010 	ldrb	r2, [r4, #16]
  611024:	eb000026 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  611028:	e1a00004 	mov	r0, r4
  61102c:	e5941034 	ldr	r1, [r4, #52]
  611030:	e5d42010 	ldrb	r2, [r4, #16]
  611034:	eb000022 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  611038:	e1a00004 	mov	r0, r4
  61103c:	e5941038 	ldr	r1, [r4, #56]
  611040:	e5d42010 	ldrb	r2, [r4, #16]
  611044:	eb00001e 	bl	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
  611048:	e1a00004 	mov	r0, r4
  61104c:	e5941018 	ldr	r1, [r4, #24]
  611050:	e5d42010 	ldrb	r2, [r4, #16]
  611054:	e8bd4010 	pop	{r4, lr}
  611058:	ea000019 	b	6110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>
