/* _ZN14ScriptCommands7TimeSet6createEP6Script
 * ScriptCommands::TimeSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3977
 * Address: 0x00614688  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3977
 * Status: analysis listing
 */

00614688 <_ZN14ScriptCommands7TimeSet6createEP6Script>:
  614688:	e59f102c 	ldr	r1, [pc, #44]	; 6146bc <_ZN14ScriptCommands7TimeSet6createEP6Script+0x34>
  61468c:	e3012ee0 	movw	r2, #7904	; 0x1ee0
  614690:	e92d4070 	push	{r4, r5, r6, lr}
  614694:	e3a03001 	mov	r3, #1	; 0x1
  614698:	e1a04000 	mov	r4, r0
  61469c:	e08f1001 	add	r1, pc, r1
  6146a0:	e3a00018 	mov	r0, #24	; 0x18
  6146a4:	ebf5df00 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6146a8:	e1a01004 	mov	r1, r4
  6146ac:	e1a05000 	mov	r5, r0
  6146b0:	eb000018 	bl	614718 <_ZN14ScriptCommands7TimeSetC1EP6Script>
  6146b4:	e1a00005 	mov	r0, r5
  6146b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6146bc:	0073ed48 	.word	0x0073ed48
