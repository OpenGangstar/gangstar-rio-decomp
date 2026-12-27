/* _ZN14ScriptCommands24ActorSetScriptedBehavior6revertEv
 * ScriptCommands::ActorSetScriptedBehavior::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16141
 * Address: 0x00602864  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16141
 * Status: analysis listing
 */

00602864 <_ZN14ScriptCommands24ActorSetScriptedBehavior6revertEv>:
  602864:	e92d4070 	push	{r4, r5, r6, lr}
  602868:	e2801018 	add	r1, r0, #24	; 0x18
  60286c:	e1a05000 	mov	r5, r0
  602870:	e5900004 	ldr	r0, [r0, #4]
  602874:	ebfa0080 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602878:	e3a01078 	mov	r1, #120	; 0x78
  60287c:	e5d5201c 	ldrb	r2, [r5, #28]
  602880:	e2222001 	eor	r2, r2, #1	; 0x1
  602884:	e1a04000 	mov	r4, r0
  602888:	e5903000 	ldr	r3, [r0]
  60288c:	e1a0e00f 	mov	lr, pc
  602890:	e593f028 	ldr	pc, [r3, #40]
  602894:	e3e03000 	mvn	r3, #0	; 0x0
  602898:	e5843600 	str	r3, [r4, #1536]
  60289c:	e3a03000 	mov	r3, #0	; 0x0
  6028a0:	e5c43902 	strb	r3, [r4, #2306]
  6028a4:	e8bd8070 	pop	{r4, r5, r6, pc}
