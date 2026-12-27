/* _ZN14ScriptCommands20WaitForPlayerLanding6createEP6Script
 * ScriptCommands::WaitForPlayerLanding::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5470
 * Address: 0x006115a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5470
 * Status: analysis listing
 */

006115a0 <_ZN14ScriptCommands20WaitForPlayerLanding6createEP6Script>:
  6115a0:	e59f102c 	ldr	r1, [pc, #44]	; 6115d4 <_ZN14ScriptCommands20WaitForPlayerLanding6createEP6Script+0x34>
  6115a4:	e3012b2c 	movw	r2, #6956	; 0x1b2c
  6115a8:	e92d4070 	push	{r4, r5, r6, lr}
  6115ac:	e3a03001 	mov	r3, #1	; 0x1
  6115b0:	e1a04000 	mov	r4, r0
  6115b4:	e08f1001 	add	r1, pc, r1
  6115b8:	e3a00010 	mov	r0, #16	; 0x10
  6115bc:	ebf5eb3a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6115c0:	e1a01004 	mov	r1, r4
  6115c4:	e1a05000 	mov	r5, r0
  6115c8:	eb000014 	bl	611620 <_ZN14ScriptCommands20WaitForPlayerLandingC1EP6Script>
  6115cc:	e1a00005 	mov	r0, r5
  6115d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6115d4:	00741e30 	.word	0x00741e30
