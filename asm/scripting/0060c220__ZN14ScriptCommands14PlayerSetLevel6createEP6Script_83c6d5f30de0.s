/* _ZN14ScriptCommands14PlayerSetLevel6createEP6Script
 * ScriptCommands::PlayerSetLevel::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14844
 * Address: 0x0060c220  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14844
 * Status: analysis listing
 */

0060c220 <_ZN14ScriptCommands14PlayerSetLevel6createEP6Script>:
  60c220:	e59f102c 	ldr	r1, [pc, #44]	; 60c254 <_ZN14ScriptCommands14PlayerSetLevel6createEP6Script+0x34>
  60c224:	e30124ff 	movw	r2, #5375	; 0x14ff
  60c228:	e92d4070 	push	{r4, r5, r6, lr}
  60c22c:	e3a03001 	mov	r3, #1	; 0x1
  60c230:	e1a04000 	mov	r4, r0
  60c234:	e08f1001 	add	r1, pc, r1
  60c238:	e3a00014 	mov	r0, #20	; 0x14
  60c23c:	ebf6001a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60c240:	e1a01004 	mov	r1, r4
  60c244:	e1a05000 	mov	r5, r0
  60c248:	eb000017 	bl	60c2ac <_ZN14ScriptCommands14PlayerSetLevelC1EP6Script>
  60c24c:	e1a00005 	mov	r0, r5
  60c250:	e8bd8070 	pop	{r4, r5, r6, pc}
  60c254:	007471b0 	.word	0x007471b0
