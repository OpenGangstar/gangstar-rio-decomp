/* _ZNK11Persistence11BlockString4SizeEv
 * Persistence::BlockString::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25365
 * Address: 0x004524a0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 25365
 * Status: analysis listing
 */

004524a0 <_ZNK11Persistence11BlockString4SizeEv>:
  4524a0:	e92d4010 	push	{r4, lr}
  4524a4:	e1a04000 	mov	r4, r0
  4524a8:	ebfffe88 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  4524ac:	e594300c 	ldr	r3, [r4, #12]
  4524b0:	e513300c 	ldr	r3, [r3, #-12]
  4524b4:	e2833004 	add	r3, r3, #4	; 0x4
  4524b8:	e0830000 	add	r0, r3, r0
  4524bc:	e8bd8010 	pop	{r4, pc}
