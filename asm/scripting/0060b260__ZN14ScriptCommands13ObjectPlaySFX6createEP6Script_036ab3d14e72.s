/* _ZN14ScriptCommands13ObjectPlaySFX6createEP6Script
 * ScriptCommands::ObjectPlaySFX::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26710
 * Address: 0x0060b260  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26710
 * Status: analysis listing
 */

0060b260 <_ZN14ScriptCommands13ObjectPlaySFX6createEP6Script>:
  60b260:	e59f102c 	ldr	r1, [pc, #44]	; 60b294 <_ZN14ScriptCommands13ObjectPlaySFX6createEP6Script+0x34>
  60b264:	e30123a7 	movw	r2, #5031	; 0x13a7
  60b268:	e92d4070 	push	{r4, r5, r6, lr}
  60b26c:	e3a03001 	mov	r3, #1	; 0x1
  60b270:	e1a04000 	mov	r4, r0
  60b274:	e08f1001 	add	r1, pc, r1
  60b278:	e3a00018 	mov	r0, #24	; 0x18
  60b27c:	ebf6040a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b280:	e1a01004 	mov	r1, r4
  60b284:	e1a05000 	mov	r5, r0
  60b288:	eb00001c 	bl	60b300 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script>
  60b28c:	e1a00005 	mov	r0, r5
  60b290:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b294:	00748170 	.word	0x00748170
