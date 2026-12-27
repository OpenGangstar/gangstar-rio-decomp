/* _ZN14ScriptCommands20CamToggleSniperScope6createEP6Script
 * ScriptCommands::CamToggleSniperScope::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19163
 * Address: 0x0060469c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19163
 * Status: analysis listing
 */

0060469c <_ZN14ScriptCommands20CamToggleSniperScope6createEP6Script>:
  60469c:	e59f102c 	ldr	r1, [pc, #44]	; 6046d0 <_ZN14ScriptCommands20CamToggleSniperScope6createEP6Script+0x34>
  6046a0:	e3002bca 	movw	r2, #3018	; 0xbca
  6046a4:	e92d4070 	push	{r4, r5, r6, lr}
  6046a8:	e3a03001 	mov	r3, #1	; 0x1
  6046ac:	e1a04000 	mov	r4, r0
  6046b0:	e08f1001 	add	r1, pc, r1
  6046b4:	e3a00014 	mov	r0, #20	; 0x14
  6046b8:	ebf61efb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6046bc:	e1a01004 	mov	r1, r4
  6046c0:	e1a05000 	mov	r5, r0
  6046c4:	eb000017 	bl	604728 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script>
  6046c8:	e1a00005 	mov	r0, r5
  6046cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  6046d0:	0074ed34 	.word	0x0074ed34
