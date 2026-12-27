/* _ZN14ScriptCommands7VarWait6createEP6Script
 * ScriptCommands::VarWait::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33653
 * Address: 0x00615cc4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33653
 * Status: analysis listing
 */

00615cc4 <_ZN14ScriptCommands7VarWait6createEP6Script>:
  615cc4:	e59f102c 	ldr	r1, [pc, #44]	; 615cf8 <_ZN14ScriptCommands7VarWait6createEP6Script+0x34>
  615cc8:	e302211d 	movw	r2, #8477	; 0x211d
  615ccc:	e92d4070 	push	{r4, r5, r6, lr}
  615cd0:	e3a03001 	mov	r3, #1	; 0x1
  615cd4:	e1a04000 	mov	r4, r0
  615cd8:	e08f1001 	add	r1, pc, r1
  615cdc:	e3a0001c 	mov	r0, #28	; 0x1c
  615ce0:	ebf5d971 	bl	38c2ac <_Z11CustomAllocjPKcii>
  615ce4:	e1a01004 	mov	r1, r4
  615ce8:	e1a05000 	mov	r5, r0
  615cec:	eb000019 	bl	615d58 <_ZN14ScriptCommands7VarWaitC1EP6Script>
  615cf0:	e1a00005 	mov	r0, r5
  615cf4:	e8bd8070 	pop	{r4, r5, r6, pc}
  615cf8:	0073d70c 	.word	0x0073d70c
