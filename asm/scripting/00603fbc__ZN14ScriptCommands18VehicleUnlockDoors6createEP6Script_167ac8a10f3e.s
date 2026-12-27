/* _ZN14ScriptCommands18VehicleUnlockDoors6createEP6Script
 * ScriptCommands::VehicleUnlockDoors::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22633
 * Address: 0x00603fbc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22633
 * Status: analysis listing
 */

00603fbc <_ZN14ScriptCommands18VehicleUnlockDoors6createEP6Script>:
  603fbc:	e59f102c 	ldr	r1, [pc, #44]	; 603ff0 <_ZN14ScriptCommands18VehicleUnlockDoors6createEP6Script+0x34>
  603fc0:	e3002b5c 	movw	r2, #2908	; 0xb5c
  603fc4:	e92d4070 	push	{r4, r5, r6, lr}
  603fc8:	e3a03001 	mov	r3, #1	; 0x1
  603fcc:	e1a04000 	mov	r4, r0
  603fd0:	e08f1001 	add	r1, pc, r1
  603fd4:	e3a00014 	mov	r0, #20	; 0x14
  603fd8:	ebf620b3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603fdc:	e1a01004 	mov	r1, r4
  603fe0:	e1a05000 	mov	r5, r0
  603fe4:	eb00001b 	bl	604058 <_ZN14ScriptCommands18VehicleUnlockDoorsC1EP6Script>
  603fe8:	e1a00005 	mov	r0, r5
  603fec:	e8bd8070 	pop	{r4, r5, r6, pc}
  603ff0:	0074f414 	.word	0x0074f414
