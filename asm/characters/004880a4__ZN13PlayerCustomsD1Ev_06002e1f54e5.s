/* _ZN13PlayerCustomsD1Ev
 * PlayerCustoms::~PlayerCustoms()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32216
 * Address: 0x004880a4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32216
 * Status: analysis listing
 */

004880a4 <_ZN13PlayerCustomsD1Ev>:
  4880a4:	e92d4010 	push	{r4, lr}
  4880a8:	e1a04000 	mov	r4, r0
  4880ac:	e5900004 	ldr	r0, [r0, #4]
  4880b0:	e3500000 	cmp	r0, #0	; 0x0
  4880b4:	0a000001 	beq	4880c0 <_ZN13PlayerCustomsD1Ev+0x1c>
  4880b8:	e3a01000 	mov	r1, #0	; 0x0
  4880bc:	ebfc10af 	bl	38c380 <_Z10CustomFreePvi>
  4880c0:	e1a00004 	mov	r0, r4
  4880c4:	e8bd8010 	pop	{r4, pc}
