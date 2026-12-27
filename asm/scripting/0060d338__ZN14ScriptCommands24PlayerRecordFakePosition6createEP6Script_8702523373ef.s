/* _ZN14ScriptCommands24PlayerRecordFakePosition6createEP6Script
 * ScriptCommands::PlayerRecordFakePosition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18127
 * Address: 0x0060d338  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18127
 * Status: analysis listing
 */

0060d338 <_ZN14ScriptCommands24PlayerRecordFakePosition6createEP6Script>:
  60d338:	e59f102c 	ldr	r1, [pc, #44]	; 60d36c <_ZN14ScriptCommands24PlayerRecordFakePosition6createEP6Script+0x34>
  60d33c:	e30125d7 	movw	r2, #5591	; 0x15d7
  60d340:	e92d4070 	push	{r4, r5, r6, lr}
  60d344:	e3a03001 	mov	r3, #1	; 0x1
  60d348:	e1a04000 	mov	r4, r0
  60d34c:	e08f1001 	add	r1, pc, r1
  60d350:	e3a00010 	mov	r0, #16	; 0x10
  60d354:	ebf5fbd4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d358:	e1a01004 	mov	r1, r4
  60d35c:	e1a05000 	mov	r5, r0
  60d360:	eb000014 	bl	60d3b8 <_ZN14ScriptCommands24PlayerRecordFakePositionC1EP6Script>
  60d364:	e1a00005 	mov	r0, r5
  60d368:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d36c:	00746098 	.word	0x00746098
