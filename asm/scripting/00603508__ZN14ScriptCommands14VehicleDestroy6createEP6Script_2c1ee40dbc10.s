/* _ZN14ScriptCommands14VehicleDestroy6createEP6Script
 * ScriptCommands::VehicleDestroy::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26054
 * Address: 0x00603508  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26054
 * Status: analysis listing
 */

00603508 <_ZN14ScriptCommands14VehicleDestroy6createEP6Script>:
  603508:	e59f102c 	ldr	r1, [pc, #44]	; 60353c <_ZN14ScriptCommands14VehicleDestroy6createEP6Script+0x34>
  60350c:	e3002a9a 	movw	r2, #2714	; 0xa9a
  603510:	e92d4070 	push	{r4, r5, r6, lr}
  603514:	e3a03001 	mov	r3, #1	; 0x1
  603518:	e1a04000 	mov	r4, r0
  60351c:	e08f1001 	add	r1, pc, r1
  603520:	e3a00018 	mov	r0, #24	; 0x18
  603524:	ebf62360 	bl	38c2ac <_Z11CustomAllocjPKcii>
  603528:	e1a01004 	mov	r1, r4
  60352c:	e1a05000 	mov	r5, r0
  603530:	eb00001d 	bl	6035ac <_ZN14ScriptCommands14VehicleDestroyC1EP6Script>
  603534:	e1a00005 	mov	r0, r5
  603538:	e8bd8070 	pop	{r4, r5, r6, pc}
  60353c:	0074fec8 	.word	0x0074fec8
