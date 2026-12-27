/* _ZN14ScriptCommands13FactionStatus6revertEv
 * ScriptCommands::FactionStatus::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1044
 * Address: 0x00606d00  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1044
 * Status: analysis listing
 */

00606d00 <_ZN14ScriptCommands13FactionStatus6revertEv>:
  606d00:	e59f305c 	ldr	r3, [pc, #92]	; 606d64 <_ZN14ScriptCommands13FactionStatus6revertEv+0x64>
  606d04:	e92d4070 	push	{r4, r5, r6, lr}
  606d08:	e79f4003 	ldr	r4, [pc, r3]
  606d0c:	e1a05000 	mov	r5, r0
  606d10:	e5943000 	ldr	r3, [r4]
  606d14:	e3530000 	cmp	r3, #0	; 0x0
  606d18:	0a000005 	beq	606d34 <_ZN14ScriptCommands13FactionStatus6revertEv+0x34>
  606d1c:	e59f2044 	ldr	r2, [pc, #68]	; 606d68 <_ZN14ScriptCommands13FactionStatus6revertEv+0x68>
  606d20:	e3a01001 	mov	r1, #1	; 0x1
  606d24:	e5953014 	ldr	r3, [r5, #20]
  606d28:	e79f2002 	ldr	r2, [pc, r2]
  606d2c:	e7c21003 	strb	r1, [r2, r3]
  606d30:	e8bd8070 	pop	{r4, r5, r6, pc}
  606d34:	e59f1030 	ldr	r1, [pc, #48]	; 606d6c <_ZN14ScriptCommands13FactionStatus6revertEv+0x6c>
  606d38:	e3a00001 	mov	r0, #1	; 0x1
  606d3c:	e3a02036 	mov	r2, #54	; 0x36
  606d40:	e1a03000 	mov	r3, r0
  606d44:	e08f1001 	add	r1, pc, r1
  606d48:	ebf61557 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606d4c:	e1a06000 	mov	r6, r0
  606d50:	ebfa0bf4 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  606d54:	e1a00006 	mov	r0, r6
  606d58:	e5846000 	str	r6, [r4]
  606d5c:	ebfa0bf4 	bl	489d34 <_ZN15FactionsManager4initEv>
  606d60:	eaffffed 	b	606d1c <_ZN14ScriptCommands13FactionStatus6revertEv+0x1c>
  606d64:	00881680 	.word	0x00881680
  606d68:	00881dcc 	.word	0x00881dcc
  606d6c:	007231c4 	.word	0x007231c4
