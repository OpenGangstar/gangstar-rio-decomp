/* _ZN14ScriptCommands23SystemActivateStreaming6createEP6Script
 * ScriptCommands::SystemActivateStreaming::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23552
 * Address: 0x006135ac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23552
 * Status: analysis listing
 */

006135ac <_ZN14ScriptCommands23SystemActivateStreaming6createEP6Script>:
  6135ac:	e59f102c 	ldr	r1, [pc, #44]	; 6135e0 <_ZN14ScriptCommands23SystemActivateStreaming6createEP6Script+0x34>
  6135b0:	e3012da6 	movw	r2, #7590	; 0x1da6
  6135b4:	e92d4070 	push	{r4, r5, r6, lr}
  6135b8:	e3a03001 	mov	r3, #1	; 0x1
  6135bc:	e1a04000 	mov	r4, r0
  6135c0:	e08f1001 	add	r1, pc, r1
  6135c4:	e3a00014 	mov	r0, #20	; 0x14
  6135c8:	ebf5e337 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6135cc:	e1a01004 	mov	r1, r4
  6135d0:	e1a05000 	mov	r5, r0
  6135d4:	eb000017 	bl	613638 <_ZN14ScriptCommands23SystemActivateStreamingC1EP6Script>
  6135d8:	e1a00005 	mov	r0, r5
  6135dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  6135e0:	0073fe24 	.word	0x0073fe24
