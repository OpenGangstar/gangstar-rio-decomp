/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::ObjectSetNearestWaterEdgeDestination(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7303
 * Address: 0x0060a20c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7303
 * Status: analysis listing
 */

0060a20c <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script>:
  60a20c:	e59f2040 	ldr	r2, [pc, #64]	; 60a254 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script+0x48>
  60a210:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60a214:	e59fc03c 	ldr	ip, [pc, #60]	; 60a258 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script+0x4c>
  60a218:	e59f403c 	ldr	r4, [pc, #60]	; 60a25c <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC2EP6Script+0x50>
  60a21c:	e08f2002 	add	r2, pc, r2
  60a220:	e5801004 	str	r1, [r0, #4]
  60a224:	e792c00c 	ldr	ip, [r2, ip]
  60a228:	e7924004 	ldr	r4, [r2, r4]
  60a22c:	e3a02000 	mov	r2, #0	; 0x0
  60a230:	e580200c 	str	r2, [r0, #12]
  60a234:	e28c2040 	add	r2, ip, #64	; 0x40
  60a238:	e284400c 	add	r4, r4, #12	; 0xc
  60a23c:	e28cc008 	add	ip, ip, #8	; 0x8
  60a240:	e5804010 	str	r4, [r0, #16]
  60a244:	e5802008 	str	r2, [r0, #8]
  60a248:	e580c000 	str	ip, [r0]
  60a24c:	e8bd0010 	pop	{r4}
  60a250:	e12fff1e 	bx	lr
  60a254:	0087b288 	.word	0x0087b288
  60a258:	00003da4 	.word	0x00003da4
  60a25c:	000041b8 	.word	0x000041b8
