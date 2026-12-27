/* _ZN14ScriptCommands23ObjectSetIndestructible5setupEv
 * ScriptCommands::ObjectSetIndestructible::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1344
 * Address: 0x0060838c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1344
 * Status: analysis listing
 */

0060838c <_ZN14ScriptCommands23ObjectSetIndestructible5setupEv>:
  60838c:	e92d4010 	push	{r4, lr}
  608390:	e2801014 	add	r1, r0, #20	; 0x14
  608394:	e1a04000 	mov	r4, r0
  608398:	e5900004 	ldr	r0, [r0, #4]
  60839c:	ebf9e9b6 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6083a0:	e3500000 	cmp	r0, #0	; 0x0
  6083a4:	15903008 	ldrne	r3, [r0, #8]
  6083a8:	17e037d3 	ubfxne	r3, r3, #15, #1
  6083ac:	15c43018 	strbne	r3, [r4, #24]
  6083b0:	e5d43010 	ldrb	r3, [r4, #16]
  6083b4:	e3530000 	cmp	r3, #0	; 0x0
  6083b8:	e5903008 	ldr	r3, [r0, #8]
  6083bc:	13833902 	orrne	r3, r3, #32768	; 0x8000
  6083c0:	03c33902 	biceq	r3, r3, #32768	; 0x8000
  6083c4:	e5803008 	str	r3, [r0, #8]
  6083c8:	e8bd8010 	pop	{r4, pc}
