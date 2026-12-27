/* _ZN14ScriptCommands6Dialog15computeTextTimeEi
 * ScriptCommands::Dialog::computeTextTime(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14059
 * Address: 0x00606528  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14059
 * Status: analysis listing
 */

00606528 <_ZN14ScriptCommands6Dialog15computeTextTimeEi>:
  606528:	e59f2030 	ldr	r2, [pc, #48]	; 606560 <_ZN14ScriptCommands6Dialog15computeTextTimeEi+0x38>
  60652c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  606530:	e92d4010 	push	{r4, lr}
  606534:	e79f2002 	ldr	r2, [pc, r2]
  606538:	e3403001 	movt	r3, #1	; 0x1
  60653c:	e1a04000 	mov	r4, r0
  606540:	e5922000 	ldr	r2, [r2]
  606544:	e7920003 	ldr	r0, [r2, r3]
  606548:	ebfc77fe 	bl	524548 <_ZNK13StringManager9getStringEi>
  60654c:	ebf5a804 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  606550:	e3a03032 	mov	r3, #50	; 0x32
  606554:	e0030093 	mul	r3, r3, r0
  606558:	e5843034 	str	r3, [r4, #52]
  60655c:	e8bd8010 	pop	{r4, pc}
  606560:	00883750 	.word	0x00883750
