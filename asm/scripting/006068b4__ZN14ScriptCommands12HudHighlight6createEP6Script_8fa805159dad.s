/* _ZN14ScriptCommands12HudHighlight6createEP6Script
 * ScriptCommands::HudHighlight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7359
 * Address: 0x006068b4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7359
 * Status: analysis listing
 */

006068b4 <_ZN14ScriptCommands12HudHighlight6createEP6Script>:
  6068b4:	e59f102c 	ldr	r1, [pc, #44]	; 6068e8 <_ZN14ScriptCommands12HudHighlight6createEP6Script+0x34>
  6068b8:	e3002ed6 	movw	r2, #3798	; 0xed6
  6068bc:	e92d4070 	push	{r4, r5, r6, lr}
  6068c0:	e3a03001 	mov	r3, #1	; 0x1
  6068c4:	e1a04000 	mov	r4, r0
  6068c8:	e08f1001 	add	r1, pc, r1
  6068cc:	e3a00014 	mov	r0, #20	; 0x14
  6068d0:	ebf61675 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6068d4:	e1a01004 	mov	r1, r4
  6068d8:	e1a05000 	mov	r5, r0
  6068dc:	eb000017 	bl	606940 <_ZN14ScriptCommands12HudHighlightC1EP6Script>
  6068e0:	e1a00005 	mov	r0, r5
  6068e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6068e8:	0074cb1c 	.word	0x0074cb1c
