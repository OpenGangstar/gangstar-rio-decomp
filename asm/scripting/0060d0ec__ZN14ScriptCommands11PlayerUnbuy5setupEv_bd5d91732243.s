/* _ZN14ScriptCommands11PlayerUnbuy5setupEv
 * ScriptCommands::PlayerUnbuy::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30551
 * Address: 0x0060d0ec  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30551
 * Status: analysis listing
 */

0060d0ec <_ZN14ScriptCommands11PlayerUnbuy5setupEv>:
  60d0ec:	e59f3038 	ldr	r3, [pc, #56]	; 60d12c <_ZN14ScriptCommands11PlayerUnbuy5setupEv+0x40>
  60d0f0:	e92d4070 	push	{r4, r5, r6, lr}
  60d0f4:	e79f3003 	ldr	r3, [pc, r3]
  60d0f8:	e1a05000 	mov	r5, r0
  60d0fc:	e5930000 	ldr	r0, [r3]
  60d100:	ebfaa84d 	bl	4b723c <_ZNK6Player10getCustomsEv>
  60d104:	e5951010 	ldr	r1, [r5, #16]
  60d108:	e1a04000 	mov	r4, r0
  60d10c:	ebf9ec29 	bl	4881b8 <_ZNK13PlayerCustoms13GetCustomItemEi>
  60d110:	e2503000 	subs	r3, r0, #0	; 0x0
  60d114:	08bd8070 	popeq	{r4, r5, r6, pc}
  60d118:	e5933000 	ldr	r3, [r3]
  60d11c:	e5941034 	ldr	r1, [r4, #52]
  60d120:	e1a0e00f 	mov	lr, pc
  60d124:	e593f008 	ldr	pc, [r3, #8]
  60d128:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d12c:	0087baf8 	.word	0x0087baf8
