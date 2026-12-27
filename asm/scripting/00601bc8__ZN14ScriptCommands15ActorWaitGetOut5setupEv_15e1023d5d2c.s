/* _ZN14ScriptCommands15ActorWaitGetOut5setupEv
 * ScriptCommands::ActorWaitGetOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1098
 * Address: 0x00601bc8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1098
 * Status: analysis listing
 */

00601bc8 <_ZN14ScriptCommands15ActorWaitGetOut5setupEv>:
  601bc8:	e92d4070 	push	{r4, r5, r6, lr}
  601bcc:	e5905004 	ldr	r5, [r0, #4]
  601bd0:	e1a04000 	mov	r4, r0
  601bd4:	e2801010 	add	r1, r0, #16	; 0x10
  601bd8:	e1a00005 	mov	r0, r5
  601bdc:	ebfa03a6 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601be0:	e3a03001 	mov	r3, #1	; 0x1
  601be4:	e5850018 	str	r0, [r5, #24]
  601be8:	e5c43014 	strb	r3, [r4, #20]
  601bec:	e8bd8070 	pop	{r4, r5, r6, pc}
