/* _ZN6Script6freezeEi
 * Script::freeze(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34412
 * Address: 0x00483668  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 34412
 * Status: analysis listing
 */

00483668 <_ZN6Script6freezeEi>:
  483668:	e92d4010 	push	{r4, lr}
  48366c:	e3a02000 	mov	r2, #0	; 0x0
  483670:	e1a04000 	mov	r4, r0
  483674:	ebfffe99 	bl	4830e0 <_ZN6Script6rewindEib>
  483678:	e1a00004 	mov	r0, r4
  48367c:	e3a01001 	mov	r1, #1	; 0x1
  483680:	e3e02000 	mvn	r2, #0	; 0x0
  483684:	e8bd4010 	pop	{r4, lr}
  483688:	eaffff98 	b	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
