/* _ZN14ScriptCommands19ObjectSetTargetable5setupEv
 * ScriptCommands::ObjectSetTargetable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33221
 * Address: 0x00608224  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33221
 * Status: analysis listing
 */

00608224 <_ZN14ScriptCommands19ObjectSetTargetable5setupEv>:
  608224:	e92d4010 	push	{r4, lr}
  608228:	e2801010 	add	r1, r0, #16	; 0x10
  60822c:	e1a04000 	mov	r4, r0
  608230:	e5900004 	ldr	r0, [r0, #4]
  608234:	ebf9ea10 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  608238:	e3500000 	cmp	r0, #0	; 0x0
  60823c:	15903008 	ldrne	r3, [r0, #8]
  608240:	17e03153 	ubfxne	r3, r3, #2, #1
  608244:	15c43015 	strbne	r3, [r4, #21]
  608248:	e5d43014 	ldrb	r3, [r4, #20]
  60824c:	e3530000 	cmp	r3, #0	; 0x0
  608250:	e5903008 	ldr	r3, [r0, #8]
  608254:	13833004 	orrne	r3, r3, #4	; 0x4
  608258:	03c33004 	biceq	r3, r3, #4	; 0x4
  60825c:	e5803008 	str	r3, [r0, #8]
  608260:	e8bd8010 	pop	{r4, pc}
