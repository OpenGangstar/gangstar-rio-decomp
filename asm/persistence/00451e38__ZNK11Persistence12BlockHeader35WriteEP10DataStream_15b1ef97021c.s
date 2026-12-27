/* _ZNK11Persistence12BlockHeader35WriteEP10DataStream
 * Persistence::BlockHeader3::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22294
 * Address: 0x00451e38  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 22294
 * Status: analysis listing
 */

00451e38 <_ZNK11Persistence12BlockHeader35WriteEP10DataStream>:
  451e38:	e92d4070 	push	{r4, r5, r6, lr}
  451e3c:	e1a04001 	mov	r4, r1
  451e40:	e1a05000 	mov	r5, r0
  451e44:	ebffffd9 	bl	451db0 <_ZNK11Persistence11BlockHeader5WriteEP10DataStream>
  451e48:	e1a00004 	mov	r0, r4
  451e4c:	e2851020 	add	r1, r5, #32	; 0x20
  451e50:	e5943000 	ldr	r3, [r4]
  451e54:	e3a02010 	mov	r2, #16	; 0x10
  451e58:	e1a0e00f 	mov	lr, pc
  451e5c:	e593f010 	ldr	pc, [r3, #16]
  451e60:	e8bd8070 	pop	{r4, r5, r6, pc}
