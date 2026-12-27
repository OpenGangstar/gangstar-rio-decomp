/* _Z28getShopModelOffsetForUpdate3i
 * getShopModelOffsetForUpdate3(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 309
 * Address: 0x004bb9e0  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:getShopModelOffsetForUpdate3
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 309
 * Status: analysis listing
 */

004bb9e0 <_Z28getShopModelOffsetForUpdate3i>:
  4bb9e0:	e3003137 	movw	r3, #311	; 0x137
  4bb9e4:	eddf7a3a 	flds	s15, [pc, #232]
  4bb9e8:	e1510003 	cmp	r1, r3
  4bb9ec:	edc07a00 	fsts	s15, [r0]
  4bb9f0:	edc07a01 	fsts	s15, [r0, #4]
  4bb9f4:	edc07a02 	fsts	s15, [r0, #8]
  4bb9f8:	0a000018 	beq	4bba60 <_Z28getShopModelOffsetForUpdate3i+0x80>
  4bb9fc:	e3510f82 	cmp	r1, #520	; 0x208
  4bba00:	0a000011 	beq	4bba4c <_Z28getShopModelOffsetForUpdate3i+0x6c>
  4bba04:	e3510e15 	cmp	r1, #336	; 0x150
  4bba08:	0efb7a0e 	fconstseq	s15, #190
  4bba0c:	0dc07a02 	fstseq	s15, [r0, #8]
  4bba10:	012fff1e 	bxeq	lr
  4bba14:	e300320a 	movw	r3, #522	; 0x20a
  4bba18:	e1510003 	cmp	r1, r3
  4bba1c:	1a00001e 	bne	4bba9c <_Z28getShopModelOffsetForUpdate3i+0xbc>
  4bba20:	eebb7a02 	fconsts	s14, #178
  4bba24:	edc07a00 	fsts	s15, [r0]
  4bba28:	edc07a01 	fsts	s15, [r0, #4]
  4bba2c:	ed807a02 	fsts	s14, [r0, #8]
  4bba30:	eeba7a00 	fconsts	s14, #160
  4bba34:	e3510f4b 	cmp	r1, #300	; 0x12c
  4bba38:	0dc07a00 	fstseq	s15, [r0]
  4bba3c:	0d807a02 	fstseq	s14, [r0, #8]
  4bba40:	0ddf7a23 	fldseq	s15, [pc, #140]
  4bba44:	0dc07a01 	fstseq	s15, [r0, #4]
  4bba48:	e12fff1e 	bx	lr
  4bba4c:	eefb7a0e 	fconsts	s15, #190
  4bba50:	edc07a00 	fsts	s15, [r0]
  4bba54:	eefa7a0e 	fconsts	s15, #174
  4bba58:	edc07a02 	fsts	s15, [r0, #8]
  4bba5c:	e12fff1e 	bx	lr
  4bba60:	eeb17a08 	fconsts	s14, #24
  4bba64:	eef36a0a 	fconsts	s13, #58
  4bba68:	ed807a02 	fsts	s14, [r0, #8]
  4bba6c:	eeb37a00 	fconsts	s14, #48
  4bba70:	e3510f51 	cmp	r1, #324	; 0x144
  4bba74:	0dc07a01 	fstseq	s15, [r0, #4]
  4bba78:	0dc06a02 	fstseq	s13, [r0, #8]
  4bba7c:	0dc07a00 	fstseq	s15, [r0]
  4bba80:	012fff1e 	bxeq	lr
  4bba84:	e3510014 	cmp	r1, #20	; 0x14
  4bba88:	1a00000b 	bne	4bbabc <_Z28getShopModelOffsetForUpdate3i+0xdc>
  4bba8c:	edc07a01 	fsts	s15, [r0, #4]
  4bba90:	ed807a02 	fsts	s14, [r0, #8]
  4bba94:	edc07a00 	fsts	s15, [r0]
  4bba98:	e12fff1e 	bx	lr
  4bba9c:	e3003111 	movw	r3, #273	; 0x111
  4bbaa0:	e1510003 	cmp	r1, r3
  4bbaa4:	1a000007 	bne	4bbac8 <_Z28getShopModelOffsetForUpdate3i+0xe8>
  4bbaa8:	edc07a01 	fsts	s15, [r0, #4]
  4bbaac:	edc07a00 	fsts	s15, [r0]
  4bbab0:	eef27a04 	fconsts	s15, #36
  4bbab4:	edc07a02 	fsts	s15, [r0, #8]
  4bbab8:	e12fff1e 	bx	lr
  4bbabc:	e35100a0 	cmp	r1, #160	; 0xa0
  4bbac0:	0afffff1 	beq	4bba8c <_Z28getShopModelOffsetForUpdate3i+0xac>
  4bbac4:	eaffffda 	b	4bba34 <_Z28getShopModelOffsetForUpdate3i+0x54>
  4bbac8:	eeb27a04 	fconsts	s14, #36
  4bbacc:	eef36a04 	fconsts	s13, #52
  4bbad0:	eaffffe6 	b	4bba70 <_Z28getShopModelOffsetForUpdate3i+0x90>
  4bbad4:	00000000 	.word	0x00000000
