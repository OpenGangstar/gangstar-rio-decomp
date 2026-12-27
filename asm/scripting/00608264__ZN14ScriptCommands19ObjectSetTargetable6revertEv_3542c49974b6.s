/* _ZN14ScriptCommands19ObjectSetTargetable6revertEv
 * ScriptCommands::ObjectSetTargetable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22974
 * Address: 0x00608264  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22974
 * Status: analysis listing
 */

00608264 <_ZN14ScriptCommands19ObjectSetTargetable6revertEv>:
  608264:	e92d4010 	push	{r4, lr}
  608268:	e2801010 	add	r1, r0, #16	; 0x10
  60826c:	e1a04000 	mov	r4, r0
  608270:	e5900004 	ldr	r0, [r0, #4]
  608274:	ebf9ea00 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  608278:	e5d43015 	ldrb	r3, [r4, #21]
  60827c:	e3530000 	cmp	r3, #0	; 0x0
  608280:	e5903008 	ldr	r3, [r0, #8]
  608284:	13833004 	orrne	r3, r3, #4	; 0x4
  608288:	03c33004 	biceq	r3, r3, #4	; 0x4
  60828c:	e5803008 	str	r3, [r0, #8]
  608290:	e8bd8010 	pop	{r4, pc}
