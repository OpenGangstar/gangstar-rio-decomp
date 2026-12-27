/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::ObjectSetNearestWaterEdgeDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23328
 * Address: 0x0060a260  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23328
 * Status: analysis listing
 */

0060a260 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script>:
  60a260:	e59f2040 	ldr	r2, [pc, #64]	; 60a2a8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script+0x48>
  60a264:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60a268:	e59fc03c 	ldr	ip, [pc, #60]	; 60a2ac <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script+0x4c>
  60a26c:	e59f403c 	ldr	r4, [pc, #60]	; 60a2b0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script+0x50>
  60a270:	e08f2002 	add	r2, pc, r2
  60a274:	e5801004 	str	r1, [r0, #4]
  60a278:	e792c00c 	ldr	ip, [r2, ip]
  60a27c:	e7924004 	ldr	r4, [r2, r4]
  60a280:	e3a02000 	mov	r2, #0	; 0x0
  60a284:	e580200c 	str	r2, [r0, #12]
  60a288:	e28c2040 	add	r2, ip, #64	; 0x40
  60a28c:	e284400c 	add	r4, r4, #12	; 0xc
  60a290:	e28cc008 	add	ip, ip, #8	; 0x8
  60a294:	e5804010 	str	r4, [r0, #16]
  60a298:	e5802008 	str	r2, [r0, #8]
  60a29c:	e580c000 	str	ip, [r0]
  60a2a0:	e8bd0010 	pop	{r4}
  60a2a4:	e12fff1e 	bx	lr
  60a2a8:	0087b234 	.word	0x0087b234
  60a2ac:	00003da4 	.word	0x00003da4
  60a2b0:	000041b8 	.word	0x000041b8
