/* _ZN6Script4lockEv
 * Script::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23943
 * Address: 0x00483640  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 23943
 * Status: analysis listing
 */

00483640 <_ZN6Script4lockEv>:
  483640:	e92d4010 	push	{r4, lr}
  483644:	e3e01000 	mvn	r1, #0	; 0x0
  483648:	e3a02000 	mov	r2, #0	; 0x0
  48364c:	e1a04000 	mov	r4, r0
  483650:	ebfffea2 	bl	4830e0 <_ZN6Script6rewindEib>
  483654:	e1a00004 	mov	r0, r4
  483658:	e3a01000 	mov	r1, #0	; 0x0
  48365c:	e3e02000 	mvn	r2, #0	; 0x0
  483660:	e8bd4010 	pop	{r4, lr}
  483664:	eaffffa1 	b	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
