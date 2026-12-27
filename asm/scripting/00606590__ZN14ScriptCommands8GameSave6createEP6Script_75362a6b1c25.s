/* _ZN14ScriptCommands8GameSave6createEP6Script
 * ScriptCommands::GameSave::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34567
 * Address: 0x00606590  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34567
 * Status: analysis listing
 */

00606590 <_ZN14ScriptCommands8GameSave6createEP6Script>:
  606590:	e59f102c 	ldr	r1, [pc, #44]	; 6065c4 <_ZN14ScriptCommands8GameSave6createEP6Script+0x34>
  606594:	e3002e9b 	movw	r2, #3739	; 0xe9b
  606598:	e92d4070 	push	{r4, r5, r6, lr}
  60659c:	e3a03001 	mov	r3, #1	; 0x1
  6065a0:	e1a04000 	mov	r4, r0
  6065a4:	e08f1001 	add	r1, pc, r1
  6065a8:	e3a00010 	mov	r0, #16	; 0x10
  6065ac:	ebf6173e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6065b0:	e1a01004 	mov	r1, r4
  6065b4:	e1a05000 	mov	r5, r0
  6065b8:	eb000014 	bl	606610 <_ZN14ScriptCommands8GameSaveC1EP6Script>
  6065bc:	e1a00005 	mov	r0, r5
  6065c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6065c4:	0074ce40 	.word	0x0074ce40
