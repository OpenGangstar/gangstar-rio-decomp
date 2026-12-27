/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script
 * ScriptCommands::PlayerWaitForTargetInSniperSight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27745
 * Address: 0x0060be98  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27745
 * Status: analysis listing
 */

0060be98 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script>:
  60be98:	e59f102c 	ldr	r1, [pc, #44]	; 60becc <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script+0x34>
  60be9c:	e30124bd 	movw	r2, #5309	; 0x14bd
  60bea0:	e92d4070 	push	{r4, r5, r6, lr}
  60bea4:	e3a03001 	mov	r3, #1	; 0x1
  60bea8:	e1a04000 	mov	r4, r0
  60beac:	e08f1001 	add	r1, pc, r1
  60beb0:	e3a0001c 	mov	r0, #28	; 0x1c
  60beb4:	ebf600fc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60beb8:	e1a01004 	mov	r1, r4
  60bebc:	e1a05000 	mov	r5, r0
  60bec0:	eb00001c 	bl	60bf38 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script>
  60bec4:	e1a00005 	mov	r0, r5
  60bec8:	e8bd8070 	pop	{r4, r5, r6, pc}
  60becc:	00747538 	.word	0x00747538
