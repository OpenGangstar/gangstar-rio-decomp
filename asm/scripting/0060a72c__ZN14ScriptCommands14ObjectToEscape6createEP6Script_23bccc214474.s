/* _ZN14ScriptCommands14ObjectToEscape6createEP6Script
 * ScriptCommands::ObjectToEscape::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13274
 * Address: 0x0060a72c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13274
 * Status: analysis listing
 */

0060a72c <_ZN14ScriptCommands14ObjectToEscape6createEP6Script>:
  60a72c:	e59f102c 	ldr	r1, [pc, #44]	; 60a760 <_ZN14ScriptCommands14ObjectToEscape6createEP6Script+0x34>
  60a730:	e30122d8 	movw	r2, #4824	; 0x12d8
  60a734:	e92d4070 	push	{r4, r5, r6, lr}
  60a738:	e3a03001 	mov	r3, #1	; 0x1
  60a73c:	e1a04000 	mov	r4, r0
  60a740:	e08f1001 	add	r1, pc, r1
  60a744:	e3a0001c 	mov	r0, #28	; 0x1c
  60a748:	ebf606d7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60a74c:	e1a01004 	mov	r1, r4
  60a750:	e1a05000 	mov	r5, r0
  60a754:	eb00001d 	bl	60a7d0 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script>
  60a758:	e1a00005 	mov	r0, r5
  60a75c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60a760:	00748ca4 	.word	0x00748ca4
