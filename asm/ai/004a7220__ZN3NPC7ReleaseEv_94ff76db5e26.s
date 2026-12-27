/* _ZN3NPC7ReleaseEv
 * NPC::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20239
 * Address: 0x004a7220  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20239
 * Status: analysis listing
 */

004a7220 <_ZN3NPC7ReleaseEv>:
  4a7220:	e92d4010 	push	{r4, lr}
  4a7224:	e5903000 	ldr	r3, [r0]
  4a7228:	e1a04000 	mov	r4, r0
  4a722c:	e1a0e00f 	mov	lr, pc
  4a7230:	e593f0cc 	ldr	pc, [r3, #204]
  4a7234:	e1a00004 	mov	r0, r4
  4a7238:	e8bd4010 	pop	{r4, lr}
  4a723c:	ea02fce9 	b	5665e8 <_ZN9Character7ReleaseEv>
