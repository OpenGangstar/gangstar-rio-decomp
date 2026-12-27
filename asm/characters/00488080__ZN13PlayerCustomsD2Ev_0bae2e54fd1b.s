/* _ZN13PlayerCustomsD2Ev
 * PlayerCustoms::~PlayerCustoms()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22550
 * Address: 0x00488080  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22550
 * Status: analysis listing
 */

00488080 <_ZN13PlayerCustomsD2Ev>:
  488080:	e92d4010 	push	{r4, lr}
  488084:	e1a04000 	mov	r4, r0
  488088:	e5900004 	ldr	r0, [r0, #4]
  48808c:	e3500000 	cmp	r0, #0	; 0x0
  488090:	0a000001 	beq	48809c <_ZN13PlayerCustomsD2Ev+0x1c>
  488094:	e3a01000 	mov	r1, #0	; 0x0
  488098:	ebfc10b8 	bl	38c380 <_Z10CustomFreePvi>
  48809c:	e1a00004 	mov	r0, r4
  4880a0:	e8bd8010 	pop	{r4, pc}
