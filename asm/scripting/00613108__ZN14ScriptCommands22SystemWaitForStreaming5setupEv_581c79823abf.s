/* _ZN14ScriptCommands22SystemWaitForStreaming5setupEv
 * ScriptCommands::SystemWaitForStreaming::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29241
 * Address: 0x00613108  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29241
 * Status: analysis listing
 */

00613108 <_ZN14ScriptCommands22SystemWaitForStreaming5setupEv>:
  613108:	e92d4010 	push	{r4, lr}
  61310c:	e5d03010 	ldrb	r3, [r0, #16]
  613110:	e1a04000 	mov	r4, r0
  613114:	e3530000 	cmp	r3, #0	; 0x0
  613118:	0a000002 	beq	613128 <_ZN14ScriptCommands22SystemWaitForStreaming5setupEv+0x20>
  61311c:	ebf5f6bf 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  613120:	e3a01001 	mov	r1, #1	; 0x1
  613124:	ebfd15b1 	bl	5587f0 <_ZN13ScriptManager16WaitForStreamingEb>
  613128:	e3a03000 	mov	r3, #0	; 0x0
  61312c:	e5c43024 	strb	r3, [r4, #36]
  613130:	e5843014 	str	r3, [r4, #20]
  613134:	e584301c 	str	r3, [r4, #28]
  613138:	e5843018 	str	r3, [r4, #24]
  61313c:	e5843020 	str	r3, [r4, #32]
  613140:	e8bd8010 	pop	{r4, pc}
