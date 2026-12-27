/* _ZN14ScriptCommands9PlayerBuy5setupEv
 * ScriptCommands::PlayerBuy::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29535
 * Address: 0x0060cfd4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29535
 * Status: analysis listing
 */

0060cfd4 <_ZN14ScriptCommands9PlayerBuy5setupEv>:
  60cfd4:	e59f303c 	ldr	r3, [pc, #60]	; 60d018 <_ZN14ScriptCommands9PlayerBuy5setupEv+0x44>
  60cfd8:	e92d4070 	push	{r4, r5, r6, lr}
  60cfdc:	e79f3003 	ldr	r3, [pc, r3]
  60cfe0:	e1a05000 	mov	r5, r0
  60cfe4:	e5930000 	ldr	r0, [r3]
  60cfe8:	ebfaa893 	bl	4b723c <_ZNK6Player10getCustomsEv>
  60cfec:	e5951010 	ldr	r1, [r5, #16]
  60cff0:	e1a04000 	mov	r4, r0
  60cff4:	ebf9ec6f 	bl	4881b8 <_ZNK13PlayerCustoms13GetCustomItemEi>
  60cff8:	e2503000 	subs	r3, r0, #0	; 0x0
  60cffc:	08bd8070 	popeq	{r4, r5, r6, pc}
  60d000:	e5933000 	ldr	r3, [r3]
  60d004:	e3a02001 	mov	r2, #1	; 0x1
  60d008:	e5941034 	ldr	r1, [r4, #52]
  60d00c:	e1a0e00f 	mov	lr, pc
  60d010:	e593f004 	ldr	pc, [r3, #4]
  60d014:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d018:	0087bc10 	.word	0x0087bc10
