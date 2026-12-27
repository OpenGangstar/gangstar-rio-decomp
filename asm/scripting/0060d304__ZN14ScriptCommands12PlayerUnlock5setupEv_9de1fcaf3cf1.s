/* _ZN14ScriptCommands12PlayerUnlock5setupEv
 * ScriptCommands::PlayerUnlock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11077
 * Address: 0x0060d304  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11077
 * Status: analysis listing
 */

0060d304 <_ZN14ScriptCommands12PlayerUnlock5setupEv>:
  60d304:	e59f3028 	ldr	r3, [pc, #40]	; 60d334 <_ZN14ScriptCommands12PlayerUnlock5setupEv+0x30>
  60d308:	e92d4010 	push	{r4, lr}
  60d30c:	e79f3003 	ldr	r3, [pc, r3]
  60d310:	e1a04000 	mov	r4, r0
  60d314:	e5930000 	ldr	r0, [r3]
  60d318:	ebfaa7c7 	bl	4b723c <_ZNK6Player10getCustomsEv>
  60d31c:	e5941010 	ldr	r1, [r4, #16]
  60d320:	ebf9eba4 	bl	4881b8 <_ZNK13PlayerCustoms13GetCustomItemEi>
  60d324:	e3500000 	cmp	r0, #0	; 0x0
  60d328:	13a03000 	movne	r3, #0	; 0x0
  60d32c:	1580304c 	strne	r3, [r0, #76]
  60d330:	e8bd8010 	pop	{r4, pc}
  60d334:	0087b8e0 	.word	0x0087b8e0
