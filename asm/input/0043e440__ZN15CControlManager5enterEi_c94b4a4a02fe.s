/* _ZN15CControlManager5enterEi
 * CControlManager::enter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28893
 * Address: 0x0043e440  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 28893
 * Status: analysis listing
 */

0043e440 <_ZN15CControlManager5enterEi>:
  43e440:	e92d4070 	push	{r4, r5, r6, lr}
  43e444:	e5903024 	ldr	r3, [r0, #36]
  43e448:	e1a04000 	mov	r4, r0
  43e44c:	e1a05001 	mov	r5, r1
  43e450:	e3530003 	cmp	r3, #3	; 0x3
  43e454:	0a000003 	beq	43e468 <_ZN15CControlManager5enterEi+0x28>
  43e458:	ebfd49f0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43e45c:	eb04612a 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43e460:	e3500000 	cmp	r0, #0	; 0x0
  43e464:	08bd8070 	popeq	{r4, r5, r6, pc}
  43e468:	e3a03001 	mov	r3, #1	; 0x1
  43e46c:	e584502c 	str	r5, [r4, #44]
  43e470:	e5c43021 	strb	r3, [r4, #33]
  43e474:	e3a03004 	mov	r3, #4	; 0x4
  43e478:	e5843024 	str	r3, [r4, #36]
  43e47c:	e8bd8070 	pop	{r4, r5, r6, pc}
