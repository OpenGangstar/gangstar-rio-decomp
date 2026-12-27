/* _ZN14ScriptCommands24ActorSetScriptedBehavior5setupEv
 * ScriptCommands::ActorSetScriptedBehavior::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7569
 * Address: 0x00602824  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7569
 * Status: analysis listing
 */

00602824 <_ZN14ScriptCommands24ActorSetScriptedBehavior5setupEv>:
  602824:	e92d4070 	push	{r4, r5, r6, lr}
  602828:	e2801018 	add	r1, r0, #24	; 0x18
  60282c:	e1a04000 	mov	r4, r0
  602830:	e5900004 	ldr	r0, [r0, #4]
  602834:	ebfa0090 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602838:	e3a01078 	mov	r1, #120	; 0x78
  60283c:	e5d4201c 	ldrb	r2, [r4, #28]
  602840:	e5903000 	ldr	r3, [r0]
  602844:	e1a05000 	mov	r5, r0
  602848:	e1a0e00f 	mov	lr, pc
  60284c:	e593f028 	ldr	pc, [r3, #40]
  602850:	e5943014 	ldr	r3, [r4, #20]
  602854:	e5853600 	str	r3, [r5, #1536]
  602858:	e5d43010 	ldrb	r3, [r4, #16]
  60285c:	e5c53902 	strb	r3, [r5, #2306]
  602860:	e8bd8070 	pop	{r4, r5, r6, pc}
