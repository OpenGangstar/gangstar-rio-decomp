/* _ZN14ScriptCommands16MissionObjective6createEP6Script
 * ScriptCommands::MissionObjective::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1180
 * Address: 0x0060737c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1180
 * Status: analysis listing
 */

0060737c <_ZN14ScriptCommands16MissionObjective6createEP6Script>:
  60737c:	e59f102c 	ldr	r1, [pc, #44]	; 6073b0 <_ZN14ScriptCommands16MissionObjective6createEP6Script+0x34>
  607380:	e3a02efb 	mov	r2, #4016	; 0xfb0
  607384:	e92d4070 	push	{r4, r5, r6, lr}
  607388:	e3a03001 	mov	r3, #1	; 0x1
  60738c:	e1a04000 	mov	r4, r0
  607390:	e08f1001 	add	r1, pc, r1
  607394:	e3a00014 	mov	r0, #20	; 0x14
  607398:	ebf613c3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60739c:	e1a01004 	mov	r1, r4
  6073a0:	e1a05000 	mov	r5, r0
  6073a4:	eb000017 	bl	607408 <_ZN14ScriptCommands16MissionObjectiveC1EP6Script>
  6073a8:	e1a00005 	mov	r0, r5
  6073ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  6073b0:	0074c054 	.word	0x0074c054
