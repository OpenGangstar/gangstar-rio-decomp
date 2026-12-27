/* _ZN14ScriptCommands8CineStop6createEP6Script
 * ScriptCommands::CineStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19089
 * Address: 0x00604b54  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19089
 * Status: analysis listing
 */

00604b54 <_ZN14ScriptCommands8CineStop6createEP6Script>:
  604b54:	e59f102c 	ldr	r1, [pc, #44]	; 604b88 <_ZN14ScriptCommands8CineStop6createEP6Script+0x34>
  604b58:	e3002c2f 	movw	r2, #3119	; 0xc2f
  604b5c:	e92d4070 	push	{r4, r5, r6, lr}
  604b60:	e3a03001 	mov	r3, #1	; 0x1
  604b64:	e1a04000 	mov	r4, r0
  604b68:	e08f1001 	add	r1, pc, r1
  604b6c:	e3a00010 	mov	r0, #16	; 0x10
  604b70:	ebf61dcd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  604b74:	e1a01004 	mov	r1, r4
  604b78:	e1a05000 	mov	r5, r0
  604b7c:	eb000014 	bl	604bd4 <_ZN14ScriptCommands8CineStopC1EP6Script>
  604b80:	e1a00005 	mov	r0, r5
  604b84:	e8bd8070 	pop	{r4, r5, r6, pc}
  604b88:	0074e87c 	.word	0x0074e87c
