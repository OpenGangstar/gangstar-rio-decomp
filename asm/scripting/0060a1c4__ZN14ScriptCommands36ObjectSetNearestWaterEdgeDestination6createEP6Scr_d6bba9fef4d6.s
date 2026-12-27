/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34396
 * Address: 0x0060a1c4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34396
 * Status: analysis listing
 */

0060a1c4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script>:
  60a1c4:	e59f102c 	ldr	r1, [pc, #44]	; 60a1f8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script+0x34>
  60a1c8:	e30122ab 	movw	r2, #4779	; 0x12ab
  60a1cc:	e92d4070 	push	{r4, r5, r6, lr}
  60a1d0:	e3a03001 	mov	r3, #1	; 0x1
  60a1d4:	e1a04000 	mov	r4, r0
  60a1d8:	e08f1001 	add	r1, pc, r1
  60a1dc:	e3a00014 	mov	r0, #20	; 0x14
  60a1e0:	ebf60831 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60a1e4:	e1a01004 	mov	r1, r4
  60a1e8:	e1a05000 	mov	r5, r0
  60a1ec:	eb00001b 	bl	60a260 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script>
  60a1f0:	e1a00005 	mov	r0, r5
  60a1f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60a1f8:	0074920c 	.word	0x0074920c
