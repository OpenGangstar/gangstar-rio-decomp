/* _ZN14ScriptCommands12ActorSetAnim6createEP6Script
 * ScriptCommands::ActorSetAnim::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11208
 * Address: 0x005fe708  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11208
 * Status: analysis listing
 */

005fe708 <_ZN14ScriptCommands12ActorSetAnim6createEP6Script>:
  5fe708:	e59f102c 	ldr	r1, [pc, #44]	; 5fe73c <_ZN14ScriptCommands12ActorSetAnim6createEP6Script+0x34>
  5fe70c:	e3002556 	movw	r2, #1366	; 0x556
  5fe710:	e92d4070 	push	{r4, r5, r6, lr}
  5fe714:	e3a03001 	mov	r3, #1	; 0x1
  5fe718:	e1a04000 	mov	r4, r0
  5fe71c:	e08f1001 	add	r1, pc, r1
  5fe720:	e3a00020 	mov	r0, #32	; 0x20
  5fe724:	ebf636e0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fe728:	e1a01004 	mov	r1, r4
  5fe72c:	e1a05000 	mov	r5, r0
  5fe730:	eb000020 	bl	5fe7b8 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script>
  5fe734:	e1a00005 	mov	r0, r5
  5fe738:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fe73c:	00754cc8 	.word	0x00754cc8
