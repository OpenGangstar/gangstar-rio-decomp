/* _ZN16DestructibleInfoC2Ev
 * DestructibleInfo::DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31343
 * Address: 0x003cfdf8  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31343
 * Status: analysis listing
 */

003cfdf8 <_ZN16DestructibleInfoC2Ev>:
  3cfdf8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3cfdfc:	ed9f7a5c 	flds	s14, [pc, #368]
  3cfe00:	e2807050 	add	r7, r0, #80	; 0x50
  3cfe04:	eddf7a5b 	flds	s15, [pc, #364]
  3cfe08:	e2806078 	add	r6, r0, #120	; 0x78
  3cfe0c:	e28050a0 	add	r5, r0, #160	; 0xa0
  3cfe10:	e280e0c8 	add	lr, r0, #200	; 0xc8
  3cfe14:	e280c0f0 	add	ip, r0, #240	; 0xf0
  3cfe18:	e2801f46 	add	r1, r0, #280	; 0x118
  3cfe1c:	e2802d05 	add	r2, r0, #320	; 0x140
  3cfe20:	e3a03000 	mov	r3, #0	; 0x0
  3cfe24:	ed807a0b 	fsts	s14, [r0, #44]
  3cfe28:	e5803000 	str	r3, [r0]
  3cfe2c:	ed807a0c 	fsts	s14, [r0, #48]
  3cfe30:	e5803004 	str	r3, [r0, #4]
  3cfe34:	ed807a0d 	fsts	s14, [r0, #52]
  3cfe38:	e580301c 	str	r3, [r0, #28]
  3cfe3c:	edc07a0e 	fsts	s15, [r0, #56]
  3cfe40:	e5803044 	str	r3, [r0, #68]
  3cfe44:	edc07a0f 	fsts	s15, [r0, #60]
  3cfe48:	e5803048 	str	r3, [r0, #72]
  3cfe4c:	edc07a10 	fsts	s15, [r0, #64]
  3cfe50:	e580304c 	str	r3, [r0, #76]
  3cfe54:	eddf6a48 	flds	s13, [pc, #288]
  3cfe58:	e1a04000 	mov	r4, r0
  3cfe5c:	edc06a06 	fsts	s13, [r0, #24]
  3cfe60:	edc06a04 	fsts	s13, [r0, #16]
  3cfe64:	edc06a05 	fsts	s13, [r0, #20]
  3cfe68:	e5873024 	str	r3, [r7, #36]
  3cfe6c:	ed877a01 	fsts	s14, [r7, #4]
  3cfe70:	ed877a02 	fsts	s14, [r7, #8]
  3cfe74:	ed877a03 	fsts	s14, [r7, #12]
  3cfe78:	edc77a04 	fsts	s15, [r7, #16]
  3cfe7c:	edc77a05 	fsts	s15, [r7, #20]
  3cfe80:	edc77a06 	fsts	s15, [r7, #24]
  3cfe84:	e587301c 	str	r3, [r7, #28]
  3cfe88:	e5873020 	str	r3, [r7, #32]
  3cfe8c:	ed867a01 	fsts	s14, [r6, #4]
  3cfe90:	e5863024 	str	r3, [r6, #36]
  3cfe94:	ed867a02 	fsts	s14, [r6, #8]
  3cfe98:	ed867a03 	fsts	s14, [r6, #12]
  3cfe9c:	edc67a04 	fsts	s15, [r6, #16]
  3cfea0:	edc67a05 	fsts	s15, [r6, #20]
  3cfea4:	edc67a06 	fsts	s15, [r6, #24]
  3cfea8:	e586301c 	str	r3, [r6, #28]
  3cfeac:	e5863020 	str	r3, [r6, #32]
  3cfeb0:	ed857a01 	fsts	s14, [r5, #4]
  3cfeb4:	e5853024 	str	r3, [r5, #36]
  3cfeb8:	ed857a02 	fsts	s14, [r5, #8]
  3cfebc:	ed857a03 	fsts	s14, [r5, #12]
  3cfec0:	edc57a04 	fsts	s15, [r5, #16]
  3cfec4:	edc57a05 	fsts	s15, [r5, #20]
  3cfec8:	edc57a06 	fsts	s15, [r5, #24]
  3cfecc:	e585301c 	str	r3, [r5, #28]
  3cfed0:	e5853020 	str	r3, [r5, #32]
  3cfed4:	ed8e7a01 	fsts	s14, [lr, #4]
  3cfed8:	e58e3024 	str	r3, [lr, #36]
  3cfedc:	ed8e7a02 	fsts	s14, [lr, #8]
  3cfee0:	ed8e7a03 	fsts	s14, [lr, #12]
  3cfee4:	edce7a04 	fsts	s15, [lr, #16]
  3cfee8:	edce7a05 	fsts	s15, [lr, #20]
  3cfeec:	edce7a06 	fsts	s15, [lr, #24]
  3cfef0:	e58e301c 	str	r3, [lr, #28]
  3cfef4:	e58e3020 	str	r3, [lr, #32]
  3cfef8:	ed8c7a01 	fsts	s14, [ip, #4]
  3cfefc:	e58c3024 	str	r3, [ip, #36]
  3cff00:	ed8c7a02 	fsts	s14, [ip, #8]
  3cff04:	ed8c7a03 	fsts	s14, [ip, #12]
  3cff08:	edcc7a04 	fsts	s15, [ip, #16]
  3cff0c:	edcc7a05 	fsts	s15, [ip, #20]
  3cff10:	edcc7a06 	fsts	s15, [ip, #24]
  3cff14:	e58c301c 	str	r3, [ip, #28]
  3cff18:	e58c3020 	str	r3, [ip, #32]
  3cff1c:	ed817a01 	fsts	s14, [r1, #4]
  3cff20:	ed817a02 	fsts	s14, [r1, #8]
  3cff24:	ed817a03 	fsts	s14, [r1, #12]
  3cff28:	edc17a04 	fsts	s15, [r1, #16]
  3cff2c:	edc17a05 	fsts	s15, [r1, #20]
  3cff30:	edc17a06 	fsts	s15, [r1, #24]
  3cff34:	e581301c 	str	r3, [r1, #28]
  3cff38:	e5813020 	str	r3, [r1, #32]
  3cff3c:	e5813024 	str	r3, [r1, #36]
  3cff40:	ed827a03 	fsts	s14, [r2, #12]
  3cff44:	edc27a06 	fsts	s15, [r2, #24]
  3cff48:	e5823024 	str	r3, [r2, #36]
  3cff4c:	ed827a01 	fsts	s14, [r2, #4]
  3cff50:	ed827a02 	fsts	s14, [r2, #8]
  3cff54:	edc27a04 	fsts	s15, [r2, #16]
  3cff58:	edc27a05 	fsts	s15, [r2, #20]
  3cff5c:	e582301c 	str	r3, [r2, #28]
  3cff60:	e5823020 	str	r3, [r2, #32]
  3cff64:	e5803168 	str	r3, [r0, #360]
  3cff68:	eb0000d2 	bl	3d02b8 <_ZN16DestructibleInfo4InitEv>
  3cff6c:	e1a00004 	mov	r0, r4
  3cff70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3cff74:	7f7fffff 	.word	0x7f7fffff
  3cff78:	ff7fffff 	.word	0xff7fffff
  3cff7c:	00000000 	.word	0x00000000
