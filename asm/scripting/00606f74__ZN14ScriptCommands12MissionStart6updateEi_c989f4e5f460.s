/* _ZN14ScriptCommands12MissionStart6updateEi
 * ScriptCommands::MissionStart::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14359
 * Address: 0x00606f74  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14359
 * Status: analysis listing
 */

00606f74 <_ZN14ScriptCommands12MissionStart6updateEi>:
  606f74:	e59f30dc 	ldr	r3, [pc, #220]	; 607058 <_ZN14ScriptCommands12MissionStart6updateEi+0xe4>
  606f78:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  606f7c:	e79f3003 	ldr	r3, [pc, r3]
  606f80:	e1a04000 	mov	r4, r0
  606f84:	e5d33000 	ldrb	r3, [r3]
  606f88:	e3530000 	cmp	r3, #0	; 0x0
  606f8c:	1a000013 	bne	606fe0 <_ZN14ScriptCommands12MissionStart6updateEi+0x6c>
  606f90:	ebf967c1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  606f94:	e5900004 	ldr	r0, [r0, #4]
  606f98:	ebff17be 	bl	5cce98 <_ZNK7Mission8getStateEv>
  606f9c:	e2505000 	subs	r5, r0, #0	; 0x0
  606fa0:	1a000005 	bne	606fbc <_ZN14ScriptCommands12MissionStart6updateEi+0x48>
  606fa4:	ebf62698 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606fa8:	e5d030e0 	ldrb	r3, [r0, #224]
  606fac:	e3530000 	cmp	r3, #0	; 0x0
  606fb0:	1a000010 	bne	606ff8 <_ZN14ScriptCommands12MissionStart6updateEi+0x84>
  606fb4:	e3a00000 	mov	r0, #0	; 0x0
  606fb8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  606fbc:	bafffffc 	blt	606fb4 <_ZN14ScriptCommands12MissionStart6updateEi+0x40>
  606fc0:	e2455004 	sub	r5, r5, #4	; 0x4
  606fc4:	e3550001 	cmp	r5, #1	; 0x1
  606fc8:	8afffff9 	bhi	606fb4 <_ZN14ScriptCommands12MissionStart6updateEi+0x40>
  606fcc:	e5d43015 	ldrb	r3, [r4, #21]
  606fd0:	e3530000 	cmp	r3, #0	; 0x0
  606fd4:	1a00001b 	bne	607048 <_ZN14ScriptCommands12MissionStart6updateEi+0xd4>
  606fd8:	e3a00001 	mov	r0, #1	; 0x1
  606fdc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  606fe0:	e1a01000 	mov	r1, r0
  606fe4:	e5902010 	ldr	r2, [r0, #16]
  606fe8:	e59f006c 	ldr	r0, [pc, #108]	; 60705c <_ZN14ScriptCommands12MissionStart6updateEi+0xe8>
  606fec:	e08f0000 	add	r0, pc, r0
  606ff0:	eb0bf7c4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  606ff4:	eaffffe5 	b	606f90 <_ZN14ScriptCommands12MissionStart6updateEi+0x1c>
  606ff8:	ebf967a7 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  606ffc:	e5947010 	ldr	r7, [r4, #16]
  607000:	e1a06000 	mov	r6, r0
  607004:	ebf62705 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  607008:	ebfd3e3a 	bl	5568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  60700c:	e5d43014 	ldrb	r3, [r4, #20]
  607010:	e1a01007 	mov	r1, r7
  607014:	e2233001 	eor	r3, r3, #1	; 0x1
  607018:	e3500000 	cmp	r0, #0	; 0x0
  60701c:	e1a00006 	mov	r0, r6
  607020:	03e02000 	mvneq	r2, #0	; 0x0
  607024:	13a02000 	movne	r2, #0	; 0x0
  607028:	ebf96a98 	bl	461a90 <_ZN12StoryManager12missionStartEiib>
  60702c:	ebf626fb 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  607030:	e3e02000 	mvn	r2, #0	; 0x0
  607034:	e5941004 	ldr	r1, [r4, #4]
  607038:	e1a03002 	mov	r3, r2
  60703c:	ebfd3fd3 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  607040:	e1a00005 	mov	r0, r5
  607044:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  607048:	ebf626f4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60704c:	e3a01001 	mov	r1, #1	; 0x1
  607050:	ebfd45e6 	bl	5587f0 <_ZN13ScriptManager16WaitForStreamingEb>
  607054:	eaffffdf 	b	606fd8 <_ZN14ScriptCommands12MissionStart6updateEi+0x64>
  607058:	00882a0c 	.word	0x00882a0c
  60705c:	0074d1e8 	.word	0x0074d1e8
