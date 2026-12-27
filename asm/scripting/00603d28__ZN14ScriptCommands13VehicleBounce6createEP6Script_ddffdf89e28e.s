/* _ZN14ScriptCommands13VehicleBounce6createEP6Script
 * ScriptCommands::VehicleBounce::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9296
 * Address: 0x00603d28  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9296
 * Status: analysis listing
 */

00603d28 <_ZN14ScriptCommands13VehicleBounce6createEP6Script>:
  603d28:	e59f102c 	ldr	r1, [pc, #44]	; 603d5c <_ZN14ScriptCommands13VehicleBounce6createEP6Script+0x34>
  603d2c:	e3002b33 	movw	r2, #2867	; 0xb33
  603d30:	e92d4070 	push	{r4, r5, r6, lr}
  603d34:	e3a03001 	mov	r3, #1	; 0x1
  603d38:	e1a04000 	mov	r4, r0
  603d3c:	e08f1001 	add	r1, pc, r1
  603d40:	e3a0001c 	mov	r0, #28	; 0x1c
  603d44:	ebf62158 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603d48:	e1a01004 	mov	r1, r4
  603d4c:	e1a05000 	mov	r5, r0
  603d50:	eb00001d 	bl	603dcc <_ZN14ScriptCommands13VehicleBounceC1EP6Script>
  603d54:	e1a00005 	mov	r0, r5
  603d58:	e8bd8070 	pop	{r4, r5, r6, pc}
  603d5c:	0074f6a8 	.word	0x0074f6a8
