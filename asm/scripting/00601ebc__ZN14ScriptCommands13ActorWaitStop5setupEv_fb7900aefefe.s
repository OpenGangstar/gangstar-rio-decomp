/* _ZN14ScriptCommands13ActorWaitStop5setupEv
 * ScriptCommands::ActorWaitStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13030
 * Address: 0x00601ebc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13030
 * Status: analysis listing
 */

00601ebc <_ZN14ScriptCommands13ActorWaitStop5setupEv>:
  601ebc:	e92d4070 	push	{r4, r5, r6, lr}
  601ec0:	e5905004 	ldr	r5, [r0, #4]
  601ec4:	e1a04000 	mov	r4, r0
  601ec8:	e2801010 	add	r1, r0, #16	; 0x10
  601ecc:	e1a00005 	mov	r0, r5
  601ed0:	ebfa02e9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601ed4:	e3a03001 	mov	r3, #1	; 0x1
  601ed8:	e5850018 	str	r0, [r5, #24]
  601edc:	e5c43014 	strb	r3, [r4, #20]
  601ee0:	e8bd8070 	pop	{r4, r5, r6, pc}
