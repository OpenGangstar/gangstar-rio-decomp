/* _ZN14ScriptCommands8ActorRun6createEP6Script
 * ScriptCommands::ActorRun::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15470
 * Address: 0x00601060  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15470
 * Status: analysis listing
 */

00601060 <_ZN14ScriptCommands8ActorRun6createEP6Script>:
  601060:	e59f102c 	ldr	r1, [pc, #44]	; 601094 <_ZN14ScriptCommands8ActorRun6createEP6Script+0x34>
  601064:	e3002802 	movw	r2, #2050	; 0x802
  601068:	e92d4070 	push	{r4, r5, r6, lr}
  60106c:	e3a03001 	mov	r3, #1	; 0x1
  601070:	e1a04000 	mov	r4, r0
  601074:	e08f1001 	add	r1, pc, r1
  601078:	e3a00014 	mov	r0, #20	; 0x14
  60107c:	ebf62c8a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  601080:	e1a01004 	mov	r1, r4
  601084:	e1a05000 	mov	r5, r0
  601088:	eb00001b 	bl	6010fc <_ZN14ScriptCommands8ActorRunC1EP6Script>
  60108c:	e1a00005 	mov	r0, r5
  601090:	e8bd8070 	pop	{r4, r5, r6, pc}
  601094:	00752370 	.word	0x00752370
