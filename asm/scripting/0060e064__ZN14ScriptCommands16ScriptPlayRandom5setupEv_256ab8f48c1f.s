/* _ZN14ScriptCommands16ScriptPlayRandom5setupEv
 * ScriptCommands::ScriptPlayRandom::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29929
 * Address: 0x0060e064  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29929
 * Status: analysis listing
 */

0060e064 <_ZN14ScriptCommands16ScriptPlayRandom5setupEv>:
  60e064:	e92d4070 	push	{r4, r5, r6, lr}
  60e068:	e1a04000 	mov	r4, r0
  60e06c:	e5905014 	ldr	r5, [r0, #20]
  60e070:	ebf58d1c 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  60e074:	e5941010 	ldr	r1, [r4, #16]
  60e078:	ebf5cd26 	bl	381518 <__aeabi_uidivmod>
  60e07c:	e5940004 	ldr	r0, [r4, #4]
  60e080:	e7953101 	ldr	r3, [r5, r1, lsl #2]
  60e084:	e1a01003 	mov	r1, r3
  60e088:	e5843018 	str	r3, [r4, #24]
  60e08c:	e8bd4070 	pop	{r4, r5, r6, lr}
  60e090:	eaf9d55a 	b	483600 <_ZN6Script10playScriptEi>
