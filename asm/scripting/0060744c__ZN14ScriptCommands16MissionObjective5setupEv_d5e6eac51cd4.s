/* _ZN14ScriptCommands16MissionObjective5setupEv
 * ScriptCommands::MissionObjective::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1028
 * Address: 0x0060744c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1028
 * Status: analysis listing
 */

0060744c <_ZN14ScriptCommands16MissionObjective5setupEv>:
  60744c:	e59f303c 	ldr	r3, [pc, #60]	; 607490 <_ZN14ScriptCommands16MissionObjective5setupEv+0x44>
  607450:	e92d4010 	push	{r4, lr}
  607454:	e79f3003 	ldr	r3, [pc, r3]
  607458:	e1a04000 	mov	r4, r0
  60745c:	e5d33000 	ldrb	r3, [r3]
  607460:	e3530000 	cmp	r3, #0	; 0x0
  607464:	0a000004 	beq	60747c <_ZN14ScriptCommands16MissionObjective5setupEv+0x30>
  607468:	e1a01000 	mov	r1, r0
  60746c:	e5902010 	ldr	r2, [r0, #16]
  607470:	e59f001c 	ldr	r0, [pc, #28]	; 607494 <_ZN14ScriptCommands16MissionObjective5setupEv+0x48>
  607474:	e08f0000 	add	r0, pc, r0
  607478:	eb0bf6a2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60747c:	ebf96686 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  607480:	e5941010 	ldr	r1, [r4, #16]
  607484:	e3a02000 	mov	r2, #0	; 0x0
  607488:	e8bd4010 	pop	{r4, lr}
  60748c:	eaf96a12 	b	461cdc <_ZN12StoryManager16missionObjectiveEib>
  607490:	00882534 	.word	0x00882534
  607494:	0074cddc 	.word	0x0074cddc
