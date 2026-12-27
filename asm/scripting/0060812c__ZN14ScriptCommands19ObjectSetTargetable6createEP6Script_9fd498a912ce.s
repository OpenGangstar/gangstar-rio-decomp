/* _ZN14ScriptCommands19ObjectSetTargetable6createEP6Script
 * ScriptCommands::ObjectSetTargetable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5163
 * Address: 0x0060812c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5163
 * Status: analysis listing
 */

0060812c <_ZN14ScriptCommands19ObjectSetTargetable6createEP6Script>:
  60812c:	e59f102c 	ldr	r1, [pc, #44]	; 608160 <_ZN14ScriptCommands19ObjectSetTargetable6createEP6Script+0x34>
  608130:	e30120cd 	movw	r2, #4301	; 0x10cd
  608134:	e92d4070 	push	{r4, r5, r6, lr}
  608138:	e3a03001 	mov	r3, #1	; 0x1
  60813c:	e1a04000 	mov	r4, r0
  608140:	e08f1001 	add	r1, pc, r1
  608144:	e3a00018 	mov	r0, #24	; 0x18
  608148:	ebf61057 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60814c:	e1a01004 	mov	r1, r4
  608150:	e1a05000 	mov	r5, r0
  608154:	eb00001c 	bl	6081cc <_ZN14ScriptCommands19ObjectSetTargetableC1EP6Script>
  608158:	e1a00005 	mov	r0, r5
  60815c:	e8bd8070 	pop	{r4, r5, r6, pc}
  608160:	0074b2a4 	.word	0x0074b2a4
