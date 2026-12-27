/* _ZN14ScriptCommands35ActorActivateScriptedBehaviorScript6revertEv
 * ScriptCommands::ActorActivateScriptedBehaviorScript::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22893
 * Address: 0x006029d4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22893
 * Status: analysis listing
 */

006029d4 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScript6revertEv>:
  6029d4:	e92d4010 	push	{r4, lr}
  6029d8:	e2801010 	add	r1, r0, #16	; 0x10
  6029dc:	e5900004 	ldr	r0, [r0, #4]
  6029e0:	ebfa0025 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6029e4:	e5903600 	ldr	r3, [r0, #1536]
  6029e8:	e1a04000 	mov	r4, r0
  6029ec:	e3530000 	cmp	r3, #0	; 0x0
  6029f0:	b8bd8010 	poplt	{r4, pc}
  6029f4:	ebf63889 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6029f8:	e5941600 	ldr	r1, [r4, #1536]
  6029fc:	e3a02000 	mov	r2, #0	; 0x0
  602a00:	ebfd4f3e 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  602a04:	e8bd4010 	pop	{r4, lr}
  602a08:	eafa030c 	b	483640 <_ZN6Script4lockEv>
