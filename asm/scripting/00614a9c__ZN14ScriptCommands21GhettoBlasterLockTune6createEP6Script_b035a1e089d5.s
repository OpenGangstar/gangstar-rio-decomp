/* _ZN14ScriptCommands21GhettoBlasterLockTune6createEP6Script
 * ScriptCommands::GhettoBlasterLockTune::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2366
 * Address: 0x00614a9c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2366
 * Status: analysis listing
 */

00614a9c <_ZN14ScriptCommands21GhettoBlasterLockTune6createEP6Script>:
  614a9c:	e59f102c 	ldr	r1, [pc, #44]	; 614ad0 <_ZN14ScriptCommands21GhettoBlasterLockTune6createEP6Script+0x34>
  614aa0:	e3012f2d 	movw	r2, #7981	; 0x1f2d
  614aa4:	e92d4070 	push	{r4, r5, r6, lr}
  614aa8:	e3a03001 	mov	r3, #1	; 0x1
  614aac:	e1a04000 	mov	r4, r0
  614ab0:	e08f1001 	add	r1, pc, r1
  614ab4:	e3a00018 	mov	r0, #24	; 0x18
  614ab8:	ebf5ddfb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  614abc:	e1a01004 	mov	r1, r4
  614ac0:	e1a05000 	mov	r5, r0
  614ac4:	eb00001c 	bl	614b3c <_ZN14ScriptCommands21GhettoBlasterLockTuneC1EP6Script>
  614ac8:	e1a00005 	mov	r0, r5
  614acc:	e8bd8070 	pop	{r4, r5, r6, pc}
  614ad0:	0073e934 	.word	0x0073e934
