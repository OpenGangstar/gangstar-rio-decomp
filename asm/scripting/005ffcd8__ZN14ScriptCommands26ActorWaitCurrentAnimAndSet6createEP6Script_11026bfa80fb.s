/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script
 * ScriptCommands::ActorWaitCurrentAnimAndSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3110
 * Address: 0x005ffcd8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3110
 * Status: analysis listing
 */

005ffcd8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script>:
  5ffcd8:	e59f102c 	ldr	r1, [pc, #44]	; 5ffd0c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script+0x34>
  5ffcdc:	e30026cc 	movw	r2, #1740	; 0x6cc
  5ffce0:	e92d4070 	push	{r4, r5, r6, lr}
  5ffce4:	e3a03001 	mov	r3, #1	; 0x1
  5ffce8:	e1a04000 	mov	r4, r0
  5ffcec:	e08f1001 	add	r1, pc, r1
  5ffcf0:	e3a00020 	mov	r0, #32	; 0x20
  5ffcf4:	ebf6316c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ffcf8:	e1a01004 	mov	r1, r4
  5ffcfc:	e1a05000 	mov	r5, r0
  5ffd00:	eb00001e 	bl	5ffd80 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script>
  5ffd04:	e1a00005 	mov	r0, r5
  5ffd08:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffd0c:	007536f8 	.word	0x007536f8
