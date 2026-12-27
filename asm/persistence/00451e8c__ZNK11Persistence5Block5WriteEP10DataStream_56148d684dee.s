/* _ZNK11Persistence5Block5WriteEP10DataStream
 * Persistence::Block::Write(DataStream*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6915
 * Address: 0x00451e8c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 6915
 * Status: analysis listing
 */

00451e8c <_ZNK11Persistence5Block5WriteEP10DataStream>:
  451e8c:	e92d4070 	push	{r4, r5, r6, lr}
  451e90:	e1a04000 	mov	r4, r0
  451e94:	e1a05001 	mov	r5, r1
  451e98:	e1a00001 	mov	r0, r1
  451e9c:	e5941004 	ldr	r1, [r4, #4]
  451ea0:	eb038e42 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  451ea4:	e5943000 	ldr	r3, [r4]
  451ea8:	e1a00004 	mov	r0, r4
  451eac:	e1a0e00f 	mov	lr, pc
  451eb0:	e593f010 	ldr	pc, [r3, #16]
  451eb4:	e1a06000 	mov	r6, r0
  451eb8:	e1a00004 	mov	r0, r4
  451ebc:	eb000003 	bl	451ed0 <_ZNK11Persistence5Block4SizeEv>
  451ec0:	e0601006 	rsb	r1, r0, r6
  451ec4:	e1a00005 	mov	r0, r5
  451ec8:	e8bd4070 	pop	{r4, r5, r6, lr}
  451ecc:	ea038e37 	b	5357b0 <_ZN10DataStream8WriteIntEi>
