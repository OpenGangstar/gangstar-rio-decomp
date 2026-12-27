/* _ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script
 * ScriptCommands::StoryLockWantedLevel::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1956
 * Address: 0x0060ec20  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1956
 * Status: analysis listing
 */

0060ec20 <_ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script>:
  60ec20:	e59f102c 	ldr	r1, [pc, #44]	; 60ec54 <_ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script+0x34>
  60ec24:	e3012782 	movw	r2, #6018	; 0x1782
  60ec28:	e92d4070 	push	{r4, r5, r6, lr}
  60ec2c:	e3a03001 	mov	r3, #1	; 0x1
  60ec30:	e1a04000 	mov	r4, r0
  60ec34:	e08f1001 	add	r1, pc, r1
  60ec38:	e3a0001c 	mov	r0, #28	; 0x1c
  60ec3c:	ebf5f59a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ec40:	e1a01004 	mov	r1, r4
  60ec44:	e1a05000 	mov	r5, r0
  60ec48:	eb000019 	bl	60ecb4 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script>
  60ec4c:	e1a00005 	mov	r0, r5
  60ec50:	e8bd8070 	pop	{r4, r5, r6, pc}
  60ec54:	007447b0 	.word	0x007447b0
