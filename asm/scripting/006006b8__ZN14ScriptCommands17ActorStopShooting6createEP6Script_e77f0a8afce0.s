/* _ZN14ScriptCommands17ActorStopShooting6createEP6Script
 * ScriptCommands::ActorStopShooting::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4860
 * Address: 0x006006b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4860
 * Status: analysis listing
 */

006006b8 <_ZN14ScriptCommands17ActorStopShooting6createEP6Script>:
  6006b8:	e59f102c 	ldr	r1, [pc, #44]	; 6006ec <_ZN14ScriptCommands17ActorStopShooting6createEP6Script+0x34>
  6006bc:	e3002763 	movw	r2, #1891	; 0x763
  6006c0:	e92d4070 	push	{r4, r5, r6, lr}
  6006c4:	e3a03001 	mov	r3, #1	; 0x1
  6006c8:	e1a04000 	mov	r4, r0
  6006cc:	e08f1001 	add	r1, pc, r1
  6006d0:	e3a00014 	mov	r0, #20	; 0x14
  6006d4:	ebf62ef4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6006d8:	e1a01004 	mov	r1, r4
  6006dc:	e1a05000 	mov	r5, r0
  6006e0:	eb00001b 	bl	600754 <_ZN14ScriptCommands17ActorStopShootingC1EP6Script>
  6006e4:	e1a00005 	mov	r0, r5
  6006e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6006ec:	00752d18 	.word	0x00752d18
