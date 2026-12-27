/* _ZN14ScriptCommands8ActorRun5setupEv
 * ScriptCommands::ActorRun::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12083
 * Address: 0x00601150  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12083
 * Status: analysis listing
 */

00601150 <_ZN14ScriptCommands8ActorRun5setupEv>:
  601150:	e92d4010 	push	{r4, lr}
  601154:	e2801010 	add	r1, r0, #16	; 0x10
  601158:	e5900004 	ldr	r0, [r0, #4]
  60115c:	ebfa0646 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  601160:	e3a01099 	mov	r1, #153	; 0x99
  601164:	e3a02001 	mov	r2, #1	; 0x1
  601168:	e5903000 	ldr	r3, [r0]
  60116c:	e1a0e00f 	mov	lr, pc
  601170:	e593f028 	ldr	pc, [r3, #40]
  601174:	e8bd8010 	pop	{r4, pc}
