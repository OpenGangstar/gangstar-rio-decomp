/* _ZN14ScriptCommands13RaceWaitEnded6createEP6Script
 * ScriptCommands::RaceWaitEnded::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12965
 * Address: 0x006143a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12965
 * Status: analysis listing
 */

006143a0 <_ZN14ScriptCommands13RaceWaitEnded6createEP6Script>:
  6143a0:	e59f102c 	ldr	r1, [pc, #44]	; 6143d4 <_ZN14ScriptCommands13RaceWaitEnded6createEP6Script+0x34>
  6143a4:	e3012e9d 	movw	r2, #7837	; 0x1e9d
  6143a8:	e92d4070 	push	{r4, r5, r6, lr}
  6143ac:	e3a03001 	mov	r3, #1	; 0x1
  6143b0:	e1a04000 	mov	r4, r0
  6143b4:	e08f1001 	add	r1, pc, r1
  6143b8:	e3a00010 	mov	r0, #16	; 0x10
  6143bc:	ebf5dfba 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6143c0:	e1a01004 	mov	r1, r4
  6143c4:	e1a05000 	mov	r5, r0
  6143c8:	eb000014 	bl	614420 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script>
  6143cc:	e1a00005 	mov	r0, r5
  6143d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6143d4:	0073f030 	.word	0x0073f030
