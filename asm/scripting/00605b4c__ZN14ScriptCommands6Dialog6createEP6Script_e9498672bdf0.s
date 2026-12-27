/* _ZN14ScriptCommands6Dialog6createEP6Script
 * ScriptCommands::Dialog::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10315
 * Address: 0x00605b4c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10315
 * Status: analysis listing
 */

00605b4c <_ZN14ScriptCommands6Dialog6createEP6Script>:
  605b4c:	e59f102c 	ldr	r1, [pc, #44]	; 605b80 <_ZN14ScriptCommands6Dialog6createEP6Script+0x34>
  605b50:	e3002d8f 	movw	r2, #3471	; 0xd8f
  605b54:	e92d4070 	push	{r4, r5, r6, lr}
  605b58:	e3a03001 	mov	r3, #1	; 0x1
  605b5c:	e1a04000 	mov	r4, r0
  605b60:	e08f1001 	add	r1, pc, r1
  605b64:	e3a00068 	mov	r0, #104	; 0x68
  605b68:	ebf619cf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  605b6c:	e1a01004 	mov	r1, r4
  605b70:	e1a05000 	mov	r5, r0
  605b74:	eb000031 	bl	605c40 <_ZN14ScriptCommands6DialogC1EP6Script>
  605b78:	e1a00005 	mov	r0, r5
  605b7c:	e8bd8070 	pop	{r4, r5, r6, pc}
  605b80:	0074d884 	.word	0x0074d884
