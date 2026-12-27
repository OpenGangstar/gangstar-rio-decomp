/* _ZN8Behavior5ChildD1Ev
 * Behavior::Child::~Child()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33682
 * Address: 0x0044f3c8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 33682
 * Status: analysis listing
 */

0044f3c8 <_ZN8Behavior5ChildD1Ev>:
  44f3c8:	e92d4010 	push	{r4, lr}
  44f3cc:	e1a04000 	mov	r4, r0
  44f3d0:	e590000c 	ldr	r0, [r0, #12]
  44f3d4:	e3500000 	cmp	r0, #0	; 0x0
  44f3d8:	0a000000 	beq	44f3e0 <_ZN8Behavior5ChildD1Ev+0x18>
  44f3dc:	ebfcf4a2 	bl	38c66c <_ZdaPv>
  44f3e0:	e3a03000 	mov	r3, #0	; 0x0
  44f3e4:	e1a00004 	mov	r0, r4
  44f3e8:	e584300c 	str	r3, [r4, #12]
  44f3ec:	e8bd8010 	pop	{r4, pc}
