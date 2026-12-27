/* _ZN14ScriptCommands14ActorWaitGetIn6createEP6Script
 * ScriptCommands::ActorWaitGetIn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11746
 * Address: 0x00601888  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11746
 * Status: analysis listing
 */

00601888 <_ZN14ScriptCommands14ActorWaitGetIn6createEP6Script>:
  601888:	e59f102c 	ldr	r1, [pc, #44]	; 6018bc <_ZN14ScriptCommands14ActorWaitGetIn6createEP6Script+0x34>
  60188c:	e3002883 	movw	r2, #2179	; 0x883
  601890:	e92d4070 	push	{r4, r5, r6, lr}
  601894:	e3a03001 	mov	r3, #1	; 0x1
  601898:	e1a04000 	mov	r4, r0
  60189c:	e08f1001 	add	r1, pc, r1
  6018a0:	e3a0001c 	mov	r0, #28	; 0x1c
  6018a4:	ebf62a80 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6018a8:	e1a01004 	mov	r1, r4
  6018ac:	e1a05000 	mov	r5, r0
  6018b0:	eb00001c 	bl	601928 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script>
  6018b4:	e1a00005 	mov	r0, r5
  6018b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6018bc:	00751b48 	.word	0x00751b48
