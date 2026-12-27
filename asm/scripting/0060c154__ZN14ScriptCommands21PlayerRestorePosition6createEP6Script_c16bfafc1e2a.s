/* _ZN14ScriptCommands21PlayerRestorePosition6createEP6Script
 * ScriptCommands::PlayerRestorePosition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3397
 * Address: 0x0060c154  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3397
 * Status: analysis listing
 */

0060c154 <_ZN14ScriptCommands21PlayerRestorePosition6createEP6Script>:
  60c154:	e59f102c 	ldr	r1, [pc, #44]	; 60c188 <_ZN14ScriptCommands21PlayerRestorePosition6createEP6Script+0x34>
  60c158:	e30124f3 	movw	r2, #5363	; 0x14f3
  60c15c:	e92d4070 	push	{r4, r5, r6, lr}
  60c160:	e3a03001 	mov	r3, #1	; 0x1
  60c164:	e1a04000 	mov	r4, r0
  60c168:	e08f1001 	add	r1, pc, r1
  60c16c:	e3a00010 	mov	r0, #16	; 0x10
  60c170:	ebf6004d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60c174:	e1a01004 	mov	r1, r4
  60c178:	e1a05000 	mov	r5, r0
  60c17c:	eb000014 	bl	60c1d4 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script>
  60c180:	e1a00005 	mov	r0, r5
  60c184:	e8bd8070 	pop	{r4, r5, r6, pc}
  60c188:	0074727c 	.word	0x0074727c
