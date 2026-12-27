/* _ZNK11Persistence11BlockHeader5WriteEP10DataStream
 * Persistence::BlockHeader::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21201
 * Address: 0x00451db0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 21201
 * Status: analysis listing
 */

00451db0 <_ZNK11Persistence11BlockHeader5WriteEP10DataStream>:
  451db0:	e92d4070 	push	{r4, r5, r6, lr}
  451db4:	e1a04001 	mov	r4, r1
  451db8:	e1a05000 	mov	r5, r0
  451dbc:	eb000032 	bl	451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>
  451dc0:	e285100c 	add	r1, r5, #12	; 0xc
  451dc4:	e5943000 	ldr	r3, [r4]
  451dc8:	e3a02004 	mov	r2, #4	; 0x4
  451dcc:	e1a00004 	mov	r0, r4
  451dd0:	e1a0e00f 	mov	lr, pc
  451dd4:	e593f010 	ldr	pc, [r3, #16]
  451dd8:	e2851010 	add	r1, r5, #16	; 0x10
  451ddc:	e5943000 	ldr	r3, [r4]
  451de0:	e3a02004 	mov	r2, #4	; 0x4
  451de4:	e1a00004 	mov	r0, r4
  451de8:	e1a0e00f 	mov	lr, pc
  451dec:	e593f010 	ldr	pc, [r3, #16]
  451df0:	e1a00004 	mov	r0, r4
  451df4:	e2851018 	add	r1, r5, #24	; 0x18
  451df8:	e5943000 	ldr	r3, [r4]
  451dfc:	e3a02008 	mov	r2, #8	; 0x8
  451e00:	e1a0e00f 	mov	lr, pc
  451e04:	e593f010 	ldr	pc, [r3, #16]
  451e08:	e8bd8070 	pop	{r4, r5, r6, pc}
