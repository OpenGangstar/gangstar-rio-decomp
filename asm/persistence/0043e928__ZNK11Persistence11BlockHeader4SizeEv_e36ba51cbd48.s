/* _ZNK11Persistence11BlockHeader4SizeEv
 * Persistence::BlockHeader::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31314
 * Address: 0x0043e928  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 31314
 * Status: analysis listing
 */

0043e928 <_ZNK11Persistence11BlockHeader4SizeEv>:
  43e928:	e92d4010 	push	{r4, lr}
  43e92c:	eb004d67 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  43e930:	e2800010 	add	r0, r0, #16	; 0x10
  43e934:	e8bd8010 	pop	{r4, pc}
