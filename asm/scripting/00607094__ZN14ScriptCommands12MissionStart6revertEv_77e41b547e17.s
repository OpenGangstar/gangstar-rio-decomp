/* _ZN14ScriptCommands12MissionStart6revertEv
 * ScriptCommands::MissionStart::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24479
 * Address: 0x00607094  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24479
 * Status: analysis listing
 */

00607094 <_ZN14ScriptCommands12MissionStart6revertEv>:
  607094:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  607098:	ebf626e0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60709c:	e59f40a4 	ldr	r4, [pc, #164]	; 607148 <_ZN14ScriptCommands12MissionStart6revertEv+0xb4>
  6070a0:	ebfd3fdf 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  6070a4:	ebf9677c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6070a8:	e08f4004 	add	r4, pc, r4
  6070ac:	e5900004 	ldr	r0, [r0, #4]
  6070b0:	e3500000 	cmp	r0, #0	; 0x0
  6070b4:	0a000000 	beq	6070bc <_ZN14ScriptCommands12MissionStart6revertEv+0x28>
  6070b8:	ebff149d 	bl	5cc334 <_ZN7Mission4idleEv>
  6070bc:	ebf96776 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6070c0:	ebf96cd9 	bl	46242c <_ZN12StoryManager16clearProtectListEv>
  6070c4:	e59f2080 	ldr	r2, [pc, #128]	; 60714c <_ZN14ScriptCommands12MissionStart6revertEv+0xb8>
  6070c8:	e59f1080 	ldr	r1, [pc, #128]	; 607150 <_ZN14ScriptCommands12MissionStart6revertEv+0xbc>
  6070cc:	e3a03001 	mov	r3, #1	; 0x1
  6070d0:	e7942002 	ldr	r2, [r4, r2]
  6070d4:	e7946001 	ldr	r6, [r4, r1]
  6070d8:	e5921000 	ldr	r1, [r2]
  6070dc:	e5c13621 	strb	r3, [r1, #1569]
  6070e0:	e5922000 	ldr	r2, [r2]
  6070e4:	e5c23622 	strb	r3, [r2, #1570]
  6070e8:	e5963000 	ldr	r3, [r6]
  6070ec:	e3130001 	tst	r3, #1	; 0x1
  6070f0:	0a000003 	beq	607104 <_ZN14ScriptCommands12MissionStart6revertEv+0x70>
  6070f4:	e59f5058 	ldr	r5, [pc, #88]	; 607154 <_ZN14ScriptCommands12MissionStart6revertEv+0xc0>
  6070f8:	e7940005 	ldr	r0, [r4, r5]
  6070fc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  607100:	eaf9ede8 	b	4828a8 <_ZN22RandomEncounterManager5StartEv>
  607104:	e1a00006 	mov	r0, r6
  607108:	ebf5a76a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  60710c:	e3500000 	cmp	r0, #0	; 0x0
  607110:	0afffff7 	beq	6070f4 <_ZN14ScriptCommands12MissionStart6revertEv+0x60>
  607114:	e59f5038 	ldr	r5, [pc, #56]	; 607154 <_ZN14ScriptCommands12MissionStart6revertEv+0xc0>
  607118:	e7947005 	ldr	r7, [r4, r5]
  60711c:	e1a00007 	mov	r0, r7
  607120:	ebf9e968 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  607124:	e1a00006 	mov	r0, r6
  607128:	ebf5a810 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  60712c:	e59f3024 	ldr	r3, [pc, #36]	; 607158 <_ZN14ScriptCommands12MissionStart6revertEv+0xc4>
  607130:	e1a00007 	mov	r0, r7
  607134:	e7941003 	ldr	r1, [r4, r3]
  607138:	e59f301c 	ldr	r3, [pc, #28]	; 60715c <_ZN14ScriptCommands12MissionStart6revertEv+0xc8>
  60713c:	e7942003 	ldr	r2, [r4, r3]
  607140:	ebf5a636 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  607144:	eaffffeb 	b	6070f8 <_ZN14ScriptCommands12MissionStart6revertEv+0x64>
  607148:	0087e3fc 	.word	0x0087e3fc
  60714c:	00003748 	.word	0x00003748
  607150:	000016dc 	.word	0x000016dc
  607154:	00003804 	.word	0x00003804
  607158:	0000265c 	.word	0x0000265c
  60715c:	00001838 	.word	0x00001838
