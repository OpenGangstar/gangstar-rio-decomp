/* _ZN14ScriptCommands11MissionStop5setupEv
 * ScriptCommands::MissionStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2535
 * Address: 0x00607238  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2535
 * Status: analysis listing
 */

00607238 <_ZN14ScriptCommands11MissionStop5setupEv>:
  607238:	e59f3054 	ldr	r3, [pc, #84]	; 607294 <_ZN14ScriptCommands11MissionStop5setupEv+0x5c>
  60723c:	e92d4010 	push	{r4, lr}
  607240:	e79f3003 	ldr	r3, [pc, r3]
  607244:	e1a04000 	mov	r4, r0
  607248:	e5d33000 	ldrb	r3, [r3]
  60724c:	e3530000 	cmp	r3, #0	; 0x0
  607250:	0a000003 	beq	607264 <_ZN14ScriptCommands11MissionStop5setupEv+0x2c>
  607254:	e1a01000 	mov	r1, r0
  607258:	e59f0038 	ldr	r0, [pc, #56]	; 607298 <_ZN14ScriptCommands11MissionStop5setupEv+0x60>
  60725c:	e08f0000 	add	r0, pc, r0
  607260:	eb0bf728 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  607264:	ebf9670c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  607268:	e5d41010 	ldrb	r1, [r4, #16]
  60726c:	ebf96a17 	bl	461ad0 <_ZN12StoryManager11missionStopEb>
  607270:	ebf6266a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  607274:	e5941004 	ldr	r1, [r4, #4]
  607278:	ebfd4299 	bl	557ce4 <_ZN13ScriptManager18setSaveOnScriptEndEPK6Script>
  60727c:	ebf62667 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  607280:	ebfd3f67 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  607284:	ebf62665 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  607288:	e3a03000 	mov	r3, #0	; 0x0
  60728c:	e5803014 	str	r3, [r0, #20]
  607290:	e8bd8010 	pop	{r4, pc}
  607294:	00882748 	.word	0x00882748
  607298:	0074cfac 	.word	0x0074cfac
