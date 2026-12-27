/* _ZN14ScriptCommands18VehicleEnableRadio6createEP6Script
 * ScriptCommands::VehicleEnableRadio::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17464
 * Address: 0x0060367c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17464
 * Status: analysis listing
 */

0060367c <_ZN14ScriptCommands18VehicleEnableRadio6createEP6Script>:
  60367c:	e59f102c 	ldr	r1, [pc, #44]	; 6036b0 <_ZN14ScriptCommands18VehicleEnableRadio6createEP6Script+0x34>
  603680:	e3002ab6 	movw	r2, #2742	; 0xab6
  603684:	e92d4070 	push	{r4, r5, r6, lr}
  603688:	e3a03001 	mov	r3, #1	; 0x1
  60368c:	e1a04000 	mov	r4, r0
  603690:	e08f1001 	add	r1, pc, r1
  603694:	e3a00014 	mov	r0, #20	; 0x14
  603698:	ebf62303 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60369c:	e1a01004 	mov	r1, r4
  6036a0:	e1a05000 	mov	r5, r0
  6036a4:	eb000017 	bl	603708 <_ZN14ScriptCommands18VehicleEnableRadioC1EP6Script>
  6036a8:	e1a00005 	mov	r0, r5
  6036ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  6036b0:	0074fd54 	.word	0x0074fd54
