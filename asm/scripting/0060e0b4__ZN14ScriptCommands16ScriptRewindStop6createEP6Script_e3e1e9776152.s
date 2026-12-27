/* _ZN14ScriptCommands16ScriptRewindStop6createEP6Script
 * ScriptCommands::ScriptRewindStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1960
 * Address: 0x0060e0b4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1960
 * Status: analysis listing
 */

0060e0b4 <_ZN14ScriptCommands16ScriptRewindStop6createEP6Script>:
  60e0b4:	e59f102c 	ldr	r1, [pc, #44]	; 60e0e8 <_ZN14ScriptCommands16ScriptRewindStop6createEP6Script+0x34>
  60e0b8:	e30126ca 	movw	r2, #5834	; 0x16ca
  60e0bc:	e92d4070 	push	{r4, r5, r6, lr}
  60e0c0:	e3a03001 	mov	r3, #1	; 0x1
  60e0c4:	e1a04000 	mov	r4, r0
  60e0c8:	e08f1001 	add	r1, pc, r1
  60e0cc:	e3a00010 	mov	r0, #16	; 0x10
  60e0d0:	ebf5f875 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e0d4:	e1a01004 	mov	r1, r4
  60e0d8:	e1a05000 	mov	r5, r0
  60e0dc:	eb000014 	bl	60e134 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script>
  60e0e0:	e1a00005 	mov	r0, r5
  60e0e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e0e8:	0074531c 	.word	0x0074531c
