/* _ZN14ScriptCommands10PlayerLock5setupEv
 * ScriptCommands::PlayerLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7665
 * Address: 0x0060d200  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7665
 * Status: analysis listing
 */

0060d200 <_ZN14ScriptCommands10PlayerLock5setupEv>:
  60d200:	e59f3028 	ldr	r3, [pc, #40]	; 60d230 <_ZN14ScriptCommands10PlayerLock5setupEv+0x30>
  60d204:	e92d4010 	push	{r4, lr}
  60d208:	e79f3003 	ldr	r3, [pc, r3]
  60d20c:	e1a04000 	mov	r4, r0
  60d210:	e5930000 	ldr	r0, [r3]
  60d214:	ebfaa808 	bl	4b723c <_ZNK6Player10getCustomsEv>
  60d218:	e5941010 	ldr	r1, [r4, #16]
  60d21c:	ebf9ebe5 	bl	4881b8 <_ZNK13PlayerCustoms13GetCustomItemEi>
  60d220:	e3500000 	cmp	r0, #0	; 0x0
  60d224:	13a03001 	movne	r3, #1	; 0x1
  60d228:	1580304c 	strne	r3, [r0, #76]
  60d22c:	e8bd8010 	pop	{r4, pc}
  60d230:	0087b9e4 	.word	0x0087b9e4
