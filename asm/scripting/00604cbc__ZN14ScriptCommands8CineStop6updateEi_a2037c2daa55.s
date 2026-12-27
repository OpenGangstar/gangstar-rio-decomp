/* _ZN14ScriptCommands8CineStop6updateEi
 * ScriptCommands::CineStop::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28465
 * Address: 0x00604cbc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28465
 * Status: analysis listing
 */

00604cbc <_ZN14ScriptCommands8CineStop6updateEi>:
  604cbc:	e59f3034 	ldr	r3, [pc, #52]	; 604cf8 <_ZN14ScriptCommands8CineStop6updateEi+0x3c>
  604cc0:	e92d4010 	push	{r4, lr}
  604cc4:	e79f3003 	ldr	r3, [pc, r3]
  604cc8:	e5d33000 	ldrb	r3, [r3]
  604ccc:	e3530000 	cmp	r3, #0	; 0x0
  604cd0:	0a000003 	beq	604ce4 <_ZN14ScriptCommands8CineStop6updateEi+0x28>
  604cd4:	e1a01000 	mov	r1, r0
  604cd8:	e59f001c 	ldr	r0, [pc, #28]	; 604cfc <_ZN14ScriptCommands8CineStop6updateEi+0x40>
  604cdc:	e08f0000 	add	r0, pc, r0
  604ce0:	eb0c0088 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  604ce4:	ebf62fcd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604ce8:	e590000c 	ldr	r0, [r0, #12]
  604cec:	e2700001 	rsbs	r0, r0, #1	; 0x1
  604cf0:	33a00000 	movcc	r0, #0	; 0x0
  604cf4:	e8bd8010 	pop	{r4, pc}
  604cf8:	00884cc4 	.word	0x00884cc4
  604cfc:	0074f234 	.word	0x0074f234
