/* _ZN9Character4hideEb
 * Character::hide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2356
 * Address: 0x00573af4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2356
 * Status: analysis listing
 */

00573af4 <_ZN9Character4hideEb>:
  573af4:	e30028b8 	movw	r2, #2232	; 0x8b8
  573af8:	e3510000 	cmp	r1, #0	; 0x0
  573afc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  573b00:	e18080d2 	ldrd	r8, [r0, r2]
  573b04:	e3a06b01 	mov	r6, #1024	; 0x400
  573b08:	e3a07000 	mov	r7, #0	; 0x0
  573b0c:	e1884006 	orr	r4, r8, r6
  573b10:	e1895007 	orr	r5, r9, r7
  573b14:	e18040f2 	strd	r4, [r0, r2]
  573b18:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  573b1c:	e5903000 	ldr	r3, [r0]
  573b20:	e1a0e00f 	mov	lr, pc
  573b24:	e593f130 	ldr	pc, [r3, #304]
  573b28:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
