/* _ZN14ScriptCommands17ActorSetThrowable5setupEv
 * ScriptCommands::ActorSetThrowable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8848
 * Address: 0x005fc084  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8848
 * Status: analysis listing
 */

005fc084 <_ZN14ScriptCommands17ActorSetThrowable5setupEv>:
  5fc084:	e92d4010 	push	{r4, lr}
  5fc088:	e2801010 	add	r1, r0, #16	; 0x10
  5fc08c:	e1a04000 	mov	r4, r0
  5fc090:	e5900004 	ldr	r0, [r0, #4]
  5fc094:	ebfa1a78 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc098:	e5d43014 	ldrb	r3, [r4, #20]
  5fc09c:	e5c03622 	strb	r3, [r0, #1570]
  5fc0a0:	e8bd8010 	pop	{r4, pc}
