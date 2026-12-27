/* _ZN14ScriptCommands13IngameTextSet6createEP6Script
 * ScriptCommands::IngameTextSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18438
 * Address: 0x00606688  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18438
 * Status: analysis listing
 */

00606688 <_ZN14ScriptCommands13IngameTextSet6createEP6Script>:
  606688:	e59f102c 	ldr	r1, [pc, #44]	; 6066bc <_ZN14ScriptCommands13IngameTextSet6createEP6Script+0x34>
  60668c:	e3002ead 	movw	r2, #3757	; 0xead
  606690:	e92d4070 	push	{r4, r5, r6, lr}
  606694:	e3a03001 	mov	r3, #1	; 0x1
  606698:	e1a04000 	mov	r4, r0
  60669c:	e08f1001 	add	r1, pc, r1
  6066a0:	e3a00014 	mov	r0, #20	; 0x14
  6066a4:	ebf61700 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6066a8:	e1a01004 	mov	r1, r4
  6066ac:	e1a05000 	mov	r5, r0
  6066b0:	eb000017 	bl	606714 <_ZN14ScriptCommands13IngameTextSetC1EP6Script>
  6066b4:	e1a00005 	mov	r0, r5
  6066b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6066bc:	0074cd48 	.word	0x0074cd48
