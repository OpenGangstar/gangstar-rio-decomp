/* _ZN14ScriptCommands15ActorWaitGetOut6createEP6Script
 * ScriptCommands::ActorWaitGetOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8867
 * Address: 0x00601ad8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8867
 * Status: analysis listing
 */

00601ad8 <_ZN14ScriptCommands15ActorWaitGetOut6createEP6Script>:
  601ad8:	e59f102c 	ldr	r1, [pc, #44]	; 601b0c <_ZN14ScriptCommands15ActorWaitGetOut6createEP6Script+0x34>
  601adc:	e30028ad 	movw	r2, #2221	; 0x8ad
  601ae0:	e92d4070 	push	{r4, r5, r6, lr}
  601ae4:	e3a03001 	mov	r3, #1	; 0x1
  601ae8:	e1a04000 	mov	r4, r0
  601aec:	e08f1001 	add	r1, pc, r1
  601af0:	e3a00018 	mov	r0, #24	; 0x18
  601af4:	ebf629ec 	bl	38c2ac <_Z11CustomAllocjPKcii>
  601af8:	e1a01004 	mov	r1, r4
  601afc:	e1a05000 	mov	r5, r0
  601b00:	eb00001b 	bl	601b74 <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script>
  601b04:	e1a00005 	mov	r0, r5
  601b08:	e8bd8070 	pop	{r4, r5, r6, pc}
  601b0c:	007518f8 	.word	0x007518f8
