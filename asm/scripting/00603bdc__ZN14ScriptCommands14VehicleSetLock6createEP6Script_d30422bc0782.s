/* _ZN14ScriptCommands14VehicleSetLock6createEP6Script
 * ScriptCommands::VehicleSetLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2835
 * Address: 0x00603bdc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2835
 * Status: analysis listing
 */

00603bdc <_ZN14ScriptCommands14VehicleSetLock6createEP6Script>:
  603bdc:	e59f102c 	ldr	r1, [pc, #44]	; 603c10 <_ZN14ScriptCommands14VehicleSetLock6createEP6Script+0x34>
  603be0:	e3002b18 	movw	r2, #2840	; 0xb18
  603be4:	e92d4070 	push	{r4, r5, r6, lr}
  603be8:	e3a03001 	mov	r3, #1	; 0x1
  603bec:	e1a04000 	mov	r4, r0
  603bf0:	e08f1001 	add	r1, pc, r1
  603bf4:	e3a00018 	mov	r0, #24	; 0x18
  603bf8:	ebf621ab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603bfc:	e1a01004 	mov	r1, r4
  603c00:	e1a05000 	mov	r5, r0
  603c04:	eb00001c 	bl	603c7c <_ZN14ScriptCommands14VehicleSetLockC1EP6Script>
  603c08:	e1a00005 	mov	r0, r5
  603c0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  603c10:	0074f7f4 	.word	0x0074f7f4
