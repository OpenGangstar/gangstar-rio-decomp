/* _ZN3NPC5cleanEv
 * NPC::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9003
 * Address: 0x004a813c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9003
 * Status: analysis listing
 */

004a813c <_ZN3NPC5cleanEv>:
  4a813c:	e92d4010 	push	{r4, lr}
  4a8140:	e1a04000 	mov	r4, r0
  4a8144:	eb033017 	bl	5741a8 <_ZN9Character5cleanEv>
  4a8148:	e3a03000 	mov	r3, #0	; 0x0
  4a814c:	e5843b0c 	str	r3, [r4, #2828]
  4a8150:	e8bd8010 	pop	{r4, pc}
