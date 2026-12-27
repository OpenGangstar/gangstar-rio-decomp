/* _ZN14ScriptCommands16VehicleLockDoors6createEP6Script
 * ScriptCommands::VehicleLockDoors::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24194
 * Address: 0x00603e8c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24194
 * Status: analysis listing
 */

00603e8c <_ZN14ScriptCommands16VehicleLockDoors6createEP6Script>:
  603e8c:	e59f102c 	ldr	r1, [pc, #44]	; 603ec0 <_ZN14ScriptCommands16VehicleLockDoors6createEP6Script+0x34>
  603e90:	e3002b45 	movw	r2, #2885	; 0xb45
  603e94:	e92d4070 	push	{r4, r5, r6, lr}
  603e98:	e3a03001 	mov	r3, #1	; 0x1
  603e9c:	e1a04000 	mov	r4, r0
  603ea0:	e08f1001 	add	r1, pc, r1
  603ea4:	e3a00014 	mov	r0, #20	; 0x14
  603ea8:	ebf620ff 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603eac:	e1a01004 	mov	r1, r4
  603eb0:	e1a05000 	mov	r5, r0
  603eb4:	eb00001b 	bl	603f28 <_ZN14ScriptCommands16VehicleLockDoorsC1EP6Script>
  603eb8:	e1a00005 	mov	r0, r5
  603ebc:	e8bd8070 	pop	{r4, r5, r6, pc}
  603ec0:	0074f544 	.word	0x0074f544
