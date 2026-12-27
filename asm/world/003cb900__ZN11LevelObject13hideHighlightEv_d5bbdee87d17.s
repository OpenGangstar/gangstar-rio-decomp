/* _ZN11LevelObject13hideHighlightEv
 * LevelObject::hideHighlight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31464
 * Address: 0x003cb900  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 31464
 * Status: analysis listing
 */

003cb900 <_ZN11LevelObject13hideHighlightEv>:
  3cb900:	e92d4010 	push	{r4, lr}
  3cb904:	e5903028 	ldr	r3, [r0, #40]
  3cb908:	e3530000 	cmp	r3, #0	; 0x0
  3cb90c:	08bd8010 	popeq	{r4, pc}
  3cb910:	e1a00003 	mov	r0, r3
  3cb914:	e3a01000 	mov	r1, #0	; 0x0
  3cb918:	e5933000 	ldr	r3, [r3]
  3cb91c:	e1a0e00f 	mov	lr, pc
  3cb920:	e593f054 	ldr	pc, [r3, #84]
  3cb924:	e8bd8010 	pop	{r4, pc}
