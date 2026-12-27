/* _ZN14ScriptCommands8TimeWait6createEP6Script
 * ScriptCommands::TimeWait::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29099
 * Address: 0x006148f4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29099
 * Status: analysis listing
 */

006148f4 <_ZN14ScriptCommands8TimeWait6createEP6Script>:
  6148f4:	e59f102c 	ldr	r1, [pc, #44]	; 614928 <_ZN14ScriptCommands8TimeWait6createEP6Script+0x34>
  6148f8:	e3012f04 	movw	r2, #7940	; 0x1f04
  6148fc:	e92d4070 	push	{r4, r5, r6, lr}
  614900:	e3a03001 	mov	r3, #1	; 0x1
  614904:	e1a04000 	mov	r4, r0
  614908:	e08f1001 	add	r1, pc, r1
  61490c:	e3a00020 	mov	r0, #32	; 0x20
  614910:	ebf5de65 	bl	38c2ac <_Z11CustomAllocjPKcii>
  614914:	e1a01004 	mov	r1, r4
  614918:	e1a05000 	mov	r5, r0
  61491c:	eb000019 	bl	614988 <_ZN14ScriptCommands8TimeWaitC1EP6Script>
  614920:	e1a00005 	mov	r0, r5
  614924:	e8bd8070 	pop	{r4, r5, r6, pc}
  614928:	0073eadc 	.word	0x0073eadc
