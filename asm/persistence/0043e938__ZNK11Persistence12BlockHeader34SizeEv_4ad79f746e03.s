/* _ZNK11Persistence12BlockHeader34SizeEv
 * Persistence::BlockHeader3::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11386
 * Address: 0x0043e938  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 11386
 * Status: analysis listing
 */

0043e938 <_ZNK11Persistence12BlockHeader34SizeEv>:
  43e938:	e92d4010 	push	{r4, lr}
  43e93c:	eb004d63 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  43e940:	e2800020 	add	r0, r0, #32	; 0x20
  43e944:	e8bd8010 	pop	{r4, pc}
