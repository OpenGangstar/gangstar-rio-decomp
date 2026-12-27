/* _ZN14ScriptCommands13SystemStopSfx6createEP6Script
 * ScriptCommands::SystemStopSfx::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33674
 * Address: 0x006128b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33674
 * Status: analysis listing
 */

006128b8 <_ZN14ScriptCommands13SystemStopSfx6createEP6Script>:
  6128b8:	e59f102c 	ldr	r1, [pc, #44]	; 6128ec <_ZN14ScriptCommands13SystemStopSfx6createEP6Script+0x34>
  6128bc:	e3012c61 	movw	r2, #7265	; 0x1c61
  6128c0:	e92d4070 	push	{r4, r5, r6, lr}
  6128c4:	e3a03001 	mov	r3, #1	; 0x1
  6128c8:	e1a04000 	mov	r4, r0
  6128cc:	e08f1001 	add	r1, pc, r1
  6128d0:	e3a00014 	mov	r0, #20	; 0x14
  6128d4:	ebf5e674 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6128d8:	e1a01004 	mov	r1, r4
  6128dc:	e1a05000 	mov	r5, r0
  6128e0:	eb00001b 	bl	612954 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script>
  6128e4:	e1a00005 	mov	r0, r5
  6128e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6128ec:	00740b18 	.word	0x00740b18
