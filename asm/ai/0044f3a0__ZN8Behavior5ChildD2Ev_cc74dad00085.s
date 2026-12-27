/* _ZN8Behavior5ChildD2Ev
 * Behavior::Child::~Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29946
 * Address: 0x0044f3a0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 29946
 * Status: analysis listing
 */

0044f3a0 <_ZN8Behavior5ChildD2Ev>:
  44f3a0:	e92d4010 	push	{r4, lr}
  44f3a4:	e1a04000 	mov	r4, r0
  44f3a8:	e590000c 	ldr	r0, [r0, #12]
  44f3ac:	e3500000 	cmp	r0, #0	; 0x0
  44f3b0:	0a000000 	beq	44f3b8 <_ZN8Behavior5ChildD2Ev+0x18>
  44f3b4:	ebfcf4ac 	bl	38c66c <_ZdaPv>
  44f3b8:	e3a03000 	mov	r3, #0	; 0x0
  44f3bc:	e1a00004 	mov	r0, r4
  44f3c0:	e584300c 	str	r3, [r4, #12]
  44f3c4:	e8bd8010 	pop	{r4, pc}
