/* _ZN11LevelObject19setHighlightVisibleEb
 * LevelObject::setHighlightVisible(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7858
 * Address: 0x003cb928  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 7858
 * Status: analysis listing
 */

003cb928 <_ZN11LevelObject19setHighlightVisibleEb>:
  3cb928:	e92d4010 	push	{r4, lr}
  3cb92c:	e5903028 	ldr	r3, [r0, #40]
  3cb930:	e3530000 	cmp	r3, #0	; 0x0
  3cb934:	08bd8010 	popeq	{r4, pc}
  3cb938:	e1a00003 	mov	r0, r3
  3cb93c:	e5933000 	ldr	r3, [r3]
  3cb940:	e1a0e00f 	mov	lr, pc
  3cb944:	e593f054 	ldr	pc, [r3, #84]
  3cb948:	e8bd8010 	pop	{r4, pc}
