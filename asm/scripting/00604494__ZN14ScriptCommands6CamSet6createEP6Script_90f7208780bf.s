/* _ZN14ScriptCommands6CamSet6createEP6Script
 * ScriptCommands::CamSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13020
 * Address: 0x00604494  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13020
 * Status: analysis listing
 */

00604494 <_ZN14ScriptCommands6CamSet6createEP6Script>:
  604494:	e59f102c 	ldr	r1, [pc, #44]	; 6044c8 <_ZN14ScriptCommands6CamSet6createEP6Script+0x34>
  604498:	e3002bac 	movw	r2, #2988	; 0xbac
  60449c:	e92d4070 	push	{r4, r5, r6, lr}
  6044a0:	e3a03001 	mov	r3, #1	; 0x1
  6044a4:	e1a04000 	mov	r4, r0
  6044a8:	e08f1001 	add	r1, pc, r1
  6044ac:	e3a00020 	mov	r0, #32	; 0x20
  6044b0:	ebf61f7d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6044b4:	e1a01004 	mov	r1, r4
  6044b8:	e1a05000 	mov	r5, r0
  6044bc:	eb00001e 	bl	60453c <_ZN14ScriptCommands6CamSetC1EP6Script>
  6044c0:	e1a00005 	mov	r0, r5
  6044c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6044c8:	0074ef3c 	.word	0x0074ef3c
