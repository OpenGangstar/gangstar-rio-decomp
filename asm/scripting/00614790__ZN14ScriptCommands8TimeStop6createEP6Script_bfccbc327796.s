/* _ZN14ScriptCommands8TimeStop6createEP6Script
 * ScriptCommands::TimeStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23056
 * Address: 0x00614790  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23056
 * Status: analysis listing
 */

00614790 <_ZN14ScriptCommands8TimeStop6createEP6Script>:
  614790:	e59f102c 	ldr	r1, [pc, #44]	; 6147c4 <_ZN14ScriptCommands8TimeStop6createEP6Script+0x34>
  614794:	e3012ef1 	movw	r2, #7921	; 0x1ef1
  614798:	e92d4070 	push	{r4, r5, r6, lr}
  61479c:	e3a03001 	mov	r3, #1	; 0x1
  6147a0:	e1a04000 	mov	r4, r0
  6147a4:	e08f1001 	add	r1, pc, r1
  6147a8:	e3a00014 	mov	r0, #20	; 0x14
  6147ac:	ebf5debe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6147b0:	e1a01004 	mov	r1, r4
  6147b4:	e1a05000 	mov	r5, r0
  6147b8:	eb000017 	bl	61481c <_ZN14ScriptCommands8TimeStopC1EP6Script>
  6147bc:	e1a00005 	mov	r0, r5
  6147c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6147c4:	0073ec40 	.word	0x0073ec40
