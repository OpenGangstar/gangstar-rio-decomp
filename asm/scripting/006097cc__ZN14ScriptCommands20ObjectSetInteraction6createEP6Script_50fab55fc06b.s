/* _ZN14ScriptCommands20ObjectSetInteraction6createEP6Script
 * ScriptCommands::ObjectSetInteraction::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7428
 * Address: 0x006097cc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7428
 * Status: analysis listing
 */

006097cc <_ZN14ScriptCommands20ObjectSetInteraction6createEP6Script>:
  6097cc:	e59f102c 	ldr	r1, [pc, #44]	; 609800 <_ZN14ScriptCommands20ObjectSetInteraction6createEP6Script+0x34>
  6097d0:	e3012212 	movw	r2, #4626	; 0x1212
  6097d4:	e92d4070 	push	{r4, r5, r6, lr}
  6097d8:	e3a03001 	mov	r3, #1	; 0x1
  6097dc:	e1a04000 	mov	r4, r0
  6097e0:	e08f1001 	add	r1, pc, r1
  6097e4:	e3a00028 	mov	r0, #40	; 0x28
  6097e8:	ebf60aaf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6097ec:	e1a01004 	mov	r1, r4
  6097f0:	e1a05000 	mov	r5, r0
  6097f4:	eb000020 	bl	60987c <_ZN14ScriptCommands20ObjectSetInteractionC1EP6Script>
  6097f8:	e1a00005 	mov	r0, r5
  6097fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  609800:	00749c04 	.word	0x00749c04
