/* _ZNK11Application19isLandscapeReversedEv
 * Application::isLandscapeReversed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15614
 * Address: 0x0039fc48  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 15614
 * Status: analysis listing
 */

0039fc48 <_ZNK11Application19isLandscapeReversedEv>:
  39fc48:	e3073b49 	movw	r3, #31561	; 0x7b49
  39fc4c:	e3403001 	movt	r3, #1	; 0x1
  39fc50:	e92d4010 	push	{r4, lr}
  39fc54:	e7d03003 	ldrb	r3, [r0, r3]
  39fc58:	e3530000 	cmp	r3, #0	; 0x0
  39fc5c:	13a00001 	movne	r0, #1	; 0x1
  39fc60:	18bd8010 	popne	{r4, pc}
  39fc64:	eb006671 	bl	3b9630 <_ZN9GS3DStuff21GetCurrentOrientationEv>
  39fc68:	e3500002 	cmp	r0, #2	; 0x2
  39fc6c:	13a00000 	movne	r0, #0	; 0x0
  39fc70:	03a00001 	moveq	r0, #1	; 0x1
  39fc74:	e8bd8010 	pop	{r4, pc}
