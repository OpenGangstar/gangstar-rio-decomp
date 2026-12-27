/* _ZN12GSInGameMenu6draw2dEPK12StateMachine
 * GSInGameMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10864
 * Address: 0x003c268c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10864
 * Status: analysis listing
 */

003c268c <_ZN12GSInGameMenu6draw2dEPK12StateMachine>:
  3c268c:	e92d4010 	push	{r4, lr}
  3c2690:	e1a04000 	mov	r4, r0
  3c2694:	ebff38dc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c2698:	e5903004 	ldr	r3, [r0, #4]
  3c269c:	e3530000 	cmp	r3, #0	; 0x0
  3c26a0:	0a000005 	beq	3c26bc <_ZN12GSInGameMenu6draw2dEPK12StateMachine+0x30>
  3c26a4:	ebff38d8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c26a8:	e5903004 	ldr	r3, [r0, #4]
  3c26ac:	e1a00003 	mov	r0, r3
  3c26b0:	e5933000 	ldr	r3, [r3]
  3c26b4:	e1a0e00f 	mov	lr, pc
  3c26b8:	e593f00c 	ldr	pc, [r3, #12]
  3c26bc:	e5943030 	ldr	r3, [r4, #48]
  3c26c0:	e3530001 	cmp	r3, #1	; 0x1
  3c26c4:	18bd8010 	popne	{r4, pc}
  3c26c8:	ebff38cf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c26cc:	e59030e4 	ldr	r3, [r0, #228]
  3c26d0:	e3730001 	cmn	r3, #1	; 0x1
  3c26d4:	18bd8010 	popne	{r4, pc}
  3c26d8:	ebff38cb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c26dc:	e5903018 	ldr	r3, [r0, #24]
  3c26e0:	e3530000 	cmp	r3, #0	; 0x0
  3c26e4:	08bd8010 	popeq	{r4, pc}
  3c26e8:	ebff38c7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c26ec:	e5903018 	ldr	r3, [r0, #24]
  3c26f0:	e1a00003 	mov	r0, r3
  3c26f4:	e5933000 	ldr	r3, [r3]
  3c26f8:	e1a0e00f 	mov	lr, pc
  3c26fc:	e593f00c 	ldr	pc, [r3, #12]
  3c2700:	e8bd8010 	pop	{r4, pc}
