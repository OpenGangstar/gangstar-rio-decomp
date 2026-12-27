/* _ZN14ScriptCommands13FactionStatus6createEP6Script
 * ScriptCommands::FactionStatus::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13136
 * Address: 0x00606bb8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13136
 * Status: analysis listing
 */

00606bb8 <_ZN14ScriptCommands13FactionStatus6createEP6Script>:
  606bb8:	e59f102c 	ldr	r1, [pc, #44]	; 606bec <_ZN14ScriptCommands13FactionStatus6createEP6Script+0x34>
  606bbc:	e3002f17 	movw	r2, #3863	; 0xf17
  606bc0:	e92d4070 	push	{r4, r5, r6, lr}
  606bc4:	e3a03001 	mov	r3, #1	; 0x1
  606bc8:	e1a04000 	mov	r4, r0
  606bcc:	e08f1001 	add	r1, pc, r1
  606bd0:	e3a00018 	mov	r0, #24	; 0x18
  606bd4:	ebf615b4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606bd8:	e1a01004 	mov	r1, r4
  606bdc:	e1a05000 	mov	r5, r0
  606be0:	eb000018 	bl	606c48 <_ZN14ScriptCommands13FactionStatusC1EP6Script>
  606be4:	e1a00005 	mov	r0, r5
  606be8:	e8bd8070 	pop	{r4, r5, r6, pc}
  606bec:	0074c818 	.word	0x0074c818
