/* _ZN14ScriptCommands10CamDefault6createEP6Script
 * ScriptCommands::CamDefault::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8912
 * Address: 0x006040cc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8912
 * Status: analysis listing
 */

006040cc <_ZN14ScriptCommands10CamDefault6createEP6Script>:
  6040cc:	e59f102c 	ldr	r1, [pc, #44]	; 604100 <_ZN14ScriptCommands10CamDefault6createEP6Script+0x34>
  6040d0:	e3002b71 	movw	r2, #2929	; 0xb71
  6040d4:	e92d4070 	push	{r4, r5, r6, lr}
  6040d8:	e3a03001 	mov	r3, #1	; 0x1
  6040dc:	e1a04000 	mov	r4, r0
  6040e0:	e08f1001 	add	r1, pc, r1
  6040e4:	e3a00014 	mov	r0, #20	; 0x14
  6040e8:	ebf6206f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6040ec:	e1a01004 	mov	r1, r4
  6040f0:	e1a05000 	mov	r5, r0
  6040f4:	eb000017 	bl	604158 <_ZN14ScriptCommands10CamDefaultC1EP6Script>
  6040f8:	e1a00005 	mov	r0, r5
  6040fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  604100:	0074f304 	.word	0x0074f304
