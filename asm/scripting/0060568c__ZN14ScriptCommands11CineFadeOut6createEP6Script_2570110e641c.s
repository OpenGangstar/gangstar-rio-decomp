/* _ZN14ScriptCommands11CineFadeOut6createEP6Script
 * ScriptCommands::CineFadeOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6622
 * Address: 0x0060568c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6622
 * Status: analysis listing
 */

0060568c <_ZN14ScriptCommands11CineFadeOut6createEP6Script>:
  60568c:	e59f102c 	ldr	r1, [pc, #44]	; 6056c0 <_ZN14ScriptCommands11CineFadeOut6createEP6Script+0x34>
  605690:	e3002d3b 	movw	r2, #3387	; 0xd3b
  605694:	e92d4070 	push	{r4, r5, r6, lr}
  605698:	e3a03001 	mov	r3, #1	; 0x1
  60569c:	e1a04000 	mov	r4, r0
  6056a0:	e08f1001 	add	r1, pc, r1
  6056a4:	e3a00014 	mov	r0, #20	; 0x14
  6056a8:	ebf61aff 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6056ac:	e1a01004 	mov	r1, r4
  6056b0:	e1a05000 	mov	r5, r0
  6056b4:	eb000017 	bl	605718 <_ZN14ScriptCommands11CineFadeOutC1EP6Script>
  6056b8:	e1a00005 	mov	r0, r5
  6056bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  6056c0:	0074dd44 	.word	0x0074dd44
