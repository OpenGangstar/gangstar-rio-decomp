/* _ZN10ScopedCStrD1Ev
 * ScopedCStr::~ScopedCStr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31070
 * Address: 0x0038f0ec  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ScopedCStr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31070
 * Status: analysis listing
 */

0038f0ec <_ZN10ScopedCStrD1Ev>:
  38f0ec:	e92d4010 	push	{r4, lr}
  38f0f0:	e1a04000 	mov	r4, r0
  38f0f4:	e5900000 	ldr	r0, [r0]
  38f0f8:	e3500000 	cmp	r0, #0	; 0x0
  38f0fc:	0a000000 	beq	38f104 <_ZN10ScopedCStrD1Ev+0x18>
  38f100:	ebfff559 	bl	38c66c <_ZdaPv>
  38f104:	e3a03000 	mov	r3, #0	; 0x0
  38f108:	e1a00004 	mov	r0, r4
  38f10c:	e5843000 	str	r3, [r4]
  38f110:	e8bd8010 	pop	{r4, pc}
