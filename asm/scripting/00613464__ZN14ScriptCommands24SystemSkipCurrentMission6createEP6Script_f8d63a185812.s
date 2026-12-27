/* _ZN14ScriptCommands24SystemSkipCurrentMission6createEP6Script
 * ScriptCommands::SystemSkipCurrentMission::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28416
 * Address: 0x00613464  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28416
 * Status: analysis listing
 */

00613464 <_ZN14ScriptCommands24SystemSkipCurrentMission6createEP6Script>:
  613464:	e59f102c 	ldr	r1, [pc, #44]	; 613498 <_ZN14ScriptCommands24SystemSkipCurrentMission6createEP6Script+0x34>
  613468:	e3012d8b 	movw	r2, #7563	; 0x1d8b
  61346c:	e92d4070 	push	{r4, r5, r6, lr}
  613470:	e3a03001 	mov	r3, #1	; 0x1
  613474:	e1a04000 	mov	r4, r0
  613478:	e08f1001 	add	r1, pc, r1
  61347c:	e3a00010 	mov	r0, #16	; 0x10
  613480:	ebf5e389 	bl	38c2ac <_Z11CustomAllocjPKcii>
  613484:	e1a01004 	mov	r1, r4
  613488:	e1a05000 	mov	r5, r0
  61348c:	eb000014 	bl	6134e4 <_ZN14ScriptCommands24SystemSkipCurrentMissionC1EP6Script>
  613490:	e1a00005 	mov	r0, r5
  613494:	e8bd8070 	pop	{r4, r5, r6, pc}
  613498:	0073ff6c 	.word	0x0073ff6c
