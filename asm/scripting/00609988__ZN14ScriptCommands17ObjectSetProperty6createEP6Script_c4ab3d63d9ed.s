/* _ZN14ScriptCommands17ObjectSetProperty6createEP6Script
 * ScriptCommands::ObjectSetProperty::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15839
 * Address: 0x00609988  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15839
 * Status: analysis listing
 */

00609988 <_ZN14ScriptCommands17ObjectSetProperty6createEP6Script>:
  609988:	e59f102c 	ldr	r1, [pc, #44]	; 6099bc <_ZN14ScriptCommands17ObjectSetProperty6createEP6Script+0x34>
  60998c:	e3012227 	movw	r2, #4647	; 0x1227
  609990:	e92d4070 	push	{r4, r5, r6, lr}
  609994:	e3a03001 	mov	r3, #1	; 0x1
  609998:	e1a04000 	mov	r4, r0
  60999c:	e08f1001 	add	r1, pc, r1
  6099a0:	e3a0001c 	mov	r0, #28	; 0x1c
  6099a4:	ebf60a40 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6099a8:	e1a01004 	mov	r1, r4
  6099ac:	e1a05000 	mov	r5, r0
  6099b0:	eb00001d 	bl	609a2c <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script>
  6099b4:	e1a00005 	mov	r0, r5
  6099b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6099bc:	00749a48 	.word	0x00749a48
