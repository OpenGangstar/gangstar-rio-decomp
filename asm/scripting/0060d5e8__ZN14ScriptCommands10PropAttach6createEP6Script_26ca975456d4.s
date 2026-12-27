/* _ZN14ScriptCommands10PropAttach6createEP6Script
 * ScriptCommands::PropAttach::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3665
 * Address: 0x0060d5e8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3665
 * Status: analysis listing
 */

0060d5e8 <_ZN14ScriptCommands10PropAttach6createEP6Script>:
  60d5e8:	e59f102c 	ldr	r1, [pc, #44]	; 60d61c <_ZN14ScriptCommands10PropAttach6createEP6Script+0x34>
  60d5ec:	e30125f9 	movw	r2, #5625	; 0x15f9
  60d5f0:	e92d4070 	push	{r4, r5, r6, lr}
  60d5f4:	e3a03001 	mov	r3, #1	; 0x1
  60d5f8:	e1a04000 	mov	r4, r0
  60d5fc:	e08f1001 	add	r1, pc, r1
  60d600:	e3a00018 	mov	r0, #24	; 0x18
  60d604:	ebf5fb28 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d608:	e1a01004 	mov	r1, r4
  60d60c:	e1a05000 	mov	r5, r0
  60d610:	eb00001c 	bl	60d688 <_ZN14ScriptCommands10PropAttachC1EP6Script>
  60d614:	e1a00005 	mov	r0, r5
  60d618:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d61c:	00745de8 	.word	0x00745de8
