/* _ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script
 * ScriptCommands::MissionChapterEndAchievement::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12957
 * Address: 0x00607498  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12957
 * Status: analysis listing
 */

00607498 <_ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script>:
  607498:	e59f102c 	ldr	r1, [pc, #44]	; 6074cc <_ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script+0x34>
  60749c:	e3002fbd 	movw	r2, #4029	; 0xfbd
  6074a0:	e92d4070 	push	{r4, r5, r6, lr}
  6074a4:	e3a03001 	mov	r3, #1	; 0x1
  6074a8:	e1a04000 	mov	r4, r0
  6074ac:	e08f1001 	add	r1, pc, r1
  6074b0:	e3a00014 	mov	r0, #20	; 0x14
  6074b4:	ebf6137c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6074b8:	e1a01004 	mov	r1, r4
  6074bc:	e1a05000 	mov	r5, r0
  6074c0:	eb000017 	bl	607524 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script>
  6074c4:	e1a00005 	mov	r0, r5
  6074c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6074cc:	0074bf38 	.word	0x0074bf38
