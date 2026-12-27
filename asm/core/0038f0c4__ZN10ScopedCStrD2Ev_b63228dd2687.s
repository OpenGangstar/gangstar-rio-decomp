/* _ZN10ScopedCStrD2Ev
 * ScopedCStr::~ScopedCStr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23831
 * Address: 0x0038f0c4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ScopedCStr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23831
 * Status: analysis listing
 */

0038f0c4 <_ZN10ScopedCStrD2Ev>:
  38f0c4:	e92d4010 	push	{r4, lr}
  38f0c8:	e1a04000 	mov	r4, r0
  38f0cc:	e5900000 	ldr	r0, [r0]
  38f0d0:	e3500000 	cmp	r0, #0	; 0x0
  38f0d4:	0a000000 	beq	38f0dc <_ZN10ScopedCStrD2Ev+0x18>
  38f0d8:	ebfff563 	bl	38c66c <_ZdaPv>
  38f0dc:	e3a03000 	mov	r3, #0	; 0x0
  38f0e0:	e1a00004 	mov	r0, r4
  38f0e4:	e5843000 	str	r3, [r4]
  38f0e8:	e8bd8010 	pop	{r4, pc}
