/* _ZN14ScriptCommands35ActorActivateScriptedBehaviorScript6createEP6Script
 * ScriptCommands::ActorActivateScriptedBehaviorScript::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20315
 * Address: 0x006028a8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20315
 * Status: analysis listing
 */

006028a8 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScript6createEP6Script>:
  6028a8:	e59f102c 	ldr	r1, [pc, #44]	; 6028dc <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScript6createEP6Script+0x34>
  6028ac:	e300299b 	movw	r2, #2459	; 0x99b
  6028b0:	e92d4070 	push	{r4, r5, r6, lr}
  6028b4:	e3a03001 	mov	r3, #1	; 0x1
  6028b8:	e1a04000 	mov	r4, r0
  6028bc:	e08f1001 	add	r1, pc, r1
  6028c0:	e3a00018 	mov	r0, #24	; 0x18
  6028c4:	ebf62678 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6028c8:	e1a01004 	mov	r1, r4
  6028cc:	e1a05000 	mov	r5, r0
  6028d0:	eb00001c 	bl	602948 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScriptC1EP6Script>
  6028d4:	e1a00005 	mov	r0, r5
  6028d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6028dc:	00750b28 	.word	0x00750b28
