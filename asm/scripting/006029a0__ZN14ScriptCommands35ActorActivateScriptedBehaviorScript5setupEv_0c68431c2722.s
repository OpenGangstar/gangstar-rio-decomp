/* _ZN14ScriptCommands35ActorActivateScriptedBehaviorScript5setupEv
 * ScriptCommands::ActorActivateScriptedBehaviorScript::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28055
 * Address: 0x006029a0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28055
 * Status: analysis listing
 */

006029a0 <_ZN14ScriptCommands35ActorActivateScriptedBehaviorScript5setupEv>:
  6029a0:	e92d4010 	push	{r4, lr}
  6029a4:	e2801010 	add	r1, r0, #16	; 0x10
  6029a8:	e5900004 	ldr	r0, [r0, #4]
  6029ac:	ebfa0032 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6029b0:	e5904600 	ldr	r4, [r0, #1536]
  6029b4:	e3540000 	cmp	r4, #0	; 0x0
  6029b8:	b8bd8010 	poplt	{r4, pc}
  6029bc:	ebf63897 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6029c0:	e1a01004 	mov	r1, r4
  6029c4:	e3a02000 	mov	r2, #0	; 0x0
  6029c8:	ebfd4f4c 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  6029cc:	e8bd4010 	pop	{r4, lr}
  6029d0:	eafa032d 	b	48368c <_ZN6Script3runEv>
