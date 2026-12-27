/* _ZN14ScriptCommands15ActorTurnToward6createEP6Script
 * ScriptCommands::ActorTurnToward::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28881
 * Address: 0x00602dd0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28881
 * Status: analysis listing
 */

00602dd0 <_ZN14ScriptCommands15ActorTurnToward6createEP6Script>:
  602dd0:	e59f104c 	ldr	r1, [pc, #76]	; 602e24 <_ZN14ScriptCommands15ActorTurnToward6createEP6Script+0x54>
  602dd4:	e3002a0c 	movw	r2, #2572	; 0xa0c
  602dd8:	e92d4070 	push	{r4, r5, r6, lr}
  602ddc:	e08f1001 	add	r1, pc, r1
  602de0:	e1a05000 	mov	r5, r0
  602de4:	e3a03001 	mov	r3, #1	; 0x1
  602de8:	e3a00014 	mov	r0, #20	; 0x14
  602dec:	e59f4034 	ldr	r4, [pc, #52]	; 602e28 <_ZN14ScriptCommands15ActorTurnToward6createEP6Script+0x58>
  602df0:	ebf6252d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602df4:	e59f2030 	ldr	r2, [pc, #48]	; 602e2c <_ZN14ScriptCommands15ActorTurnToward6createEP6Script+0x5c>
  602df8:	e08f4004 	add	r4, pc, r4
  602dfc:	e3a01000 	mov	r1, #0	; 0x0
  602e00:	e7942002 	ldr	r2, [r4, r2]
  602e04:	e5801010 	str	r1, [r0, #16]
  602e08:	e580100c 	str	r1, [r0, #12]
  602e0c:	e2821040 	add	r1, r2, #64	; 0x40
  602e10:	e5805004 	str	r5, [r0, #4]
  602e14:	e2822008 	add	r2, r2, #8	; 0x8
  602e18:	e5801008 	str	r1, [r0, #8]
  602e1c:	e5802000 	str	r2, [r0]
  602e20:	e8bd8070 	pop	{r4, r5, r6, pc}
  602e24:	00750608 	.word	0x00750608
  602e28:	008826ac 	.word	0x008826ac
  602e2c:	000030bc 	.word	0x000030bc
