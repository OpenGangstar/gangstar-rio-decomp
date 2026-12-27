/* _ZN11Persistence11BlockHeader4ReadEP10DataStream
 * Persistence::BlockHeader::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10353
 * Address: 0x00451d54  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 10353
 * Status: analysis listing
 */

00451d54 <_ZN11Persistence11BlockHeader4ReadEP10DataStream>:
  451d54:	e92d4070 	push	{r4, r5, r6, lr}
  451d58:	e1a04001 	mov	r4, r1
  451d5c:	e1a05000 	mov	r5, r0
  451d60:	eb00003f 	bl	451e64 <_ZN11Persistence5Block4ReadEP10DataStream>
  451d64:	e285100c 	add	r1, r5, #12	; 0xc
  451d68:	e5943000 	ldr	r3, [r4]
  451d6c:	e3a02004 	mov	r2, #4	; 0x4
  451d70:	e1a00004 	mov	r0, r4
  451d74:	e1a0e00f 	mov	lr, pc
  451d78:	e593f00c 	ldr	pc, [r3, #12]
  451d7c:	e2851010 	add	r1, r5, #16	; 0x10
  451d80:	e5943000 	ldr	r3, [r4]
  451d84:	e3a02004 	mov	r2, #4	; 0x4
  451d88:	e1a00004 	mov	r0, r4
  451d8c:	e1a0e00f 	mov	lr, pc
  451d90:	e593f00c 	ldr	pc, [r3, #12]
  451d94:	e1a00004 	mov	r0, r4
  451d98:	e2851018 	add	r1, r5, #24	; 0x18
  451d9c:	e5943000 	ldr	r3, [r4]
  451da0:	e3a02008 	mov	r2, #8	; 0x8
  451da4:	e1a0e00f 	mov	lr, pc
  451da8:	e593f00c 	ldr	pc, [r3, #12]
  451dac:	e8bd8070 	pop	{r4, r5, r6, pc}
