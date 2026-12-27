/* _ZN15CControlManager9setTargetEP11LevelObject
 * CControlManager::setTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16051
 * Address: 0x0043e774  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 16051
 * Status: analysis listing
 */

0043e774 <_ZN15CControlManager9setTargetEP11LevelObject>:
  43e774:	e92d4010 	push	{r4, lr}
  43e778:	e5903000 	ldr	r3, [r0]
  43e77c:	e3530000 	cmp	r3, #0	; 0x0
  43e780:	08bd8010 	popeq	{r4, pc}
  43e784:	e1a00003 	mov	r0, r3
  43e788:	e5933000 	ldr	r3, [r3]
  43e78c:	e1a0e00f 	mov	lr, pc
  43e790:	e593f024 	ldr	pc, [r3, #36]
  43e794:	e8bd8010 	pop	{r4, pc}
