/* _ZN13ScriptCommandIN4Data24PlayerRecordFakePositionEE8readDataEP11IStreamBase
 * ScriptCommand<Data::PlayerRecordFakePosition>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21445
 * Address: 0x00616e68  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21445
 * Status: analysis listing
 */

00616e68 <_ZN13ScriptCommandIN4Data24PlayerRecordFakePositionEE8readDataEP11IStreamBase>:
  616e68:	e1a03001 	mov	r3, r1
  616e6c:	e3a02004 	mov	r2, #4	; 0x4
  616e70:	e92d4010 	push	{r4, lr}
  616e74:	e1a04000 	mov	r4, r0
  616e78:	e24dd008 	sub	sp, sp, #8	; 0x8
  616e7c:	e1a00001 	mov	r0, r1
  616e80:	e593c000 	ldr	ip, [r3]
  616e84:	e284100c 	add	r1, r4, #12	; 0xc
  616e88:	e3a03000 	mov	r3, #0	; 0x0
  616e8c:	e1a0e00f 	mov	lr, pc
  616e90:	e59cf014 	ldr	pc, [ip, #20]
  616e94:	e3a03001 	mov	r3, #1	; 0x1
  616e98:	e3530000 	cmp	r3, #0	; 0x0
  616e9c:	e58d3004 	str	r3, [sp, #4]
  616ea0:	1a00000f 	bne	616ee4 <_ZN13ScriptCommandIN4Data24PlayerRecordFakePositionEE8readDataEP11IStreamBase+0x7c>
  616ea4:	e284300e 	add	r3, r4, #14	; 0xe
  616ea8:	e284400d 	add	r4, r4, #13	; 0xd
  616eac:	e5d31001 	ldrb	r1, [r3, #1]
  616eb0:	e1540003 	cmp	r4, r3
  616eb4:	e5542001 	ldrb	r2, [r4, #-1]
  616eb8:	e0212002 	eor	r2, r1, r2
  616ebc:	e5442001 	strb	r2, [r4, #-1]
  616ec0:	e5d31001 	ldrb	r1, [r3, #1]
  616ec4:	e0222001 	eor	r2, r2, r1
  616ec8:	e5c32001 	strb	r2, [r3, #1]
  616ecc:	e5541001 	ldrb	r1, [r4, #-1]
  616ed0:	e2433001 	sub	r3, r3, #1	; 0x1
  616ed4:	e0222001 	eor	r2, r2, r1
  616ed8:	e5442001 	strb	r2, [r4, #-1]
  616edc:	e2844001 	add	r4, r4, #1	; 0x1
  616ee0:	3afffff1 	bcc	616eac <_ZN13ScriptCommandIN4Data24PlayerRecordFakePositionEE8readDataEP11IStreamBase+0x44>
  616ee4:	e28dd008 	add	sp, sp, #8	; 0x8
  616ee8:	e8bd8010 	pop	{r4, pc}
