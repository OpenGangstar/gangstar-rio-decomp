/* _ZN12ExplosiveCar8onSetLodEh
 * ExplosiveCar::onSetLod(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7378
 * Address: 0x004fe940  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7378
 * Status: analysis listing
 */

004fe940 <_ZN12ExplosiveCar8onSetLodEh>:
  4fe940:	e92d4010 	push	{r4, lr}
  4fe944:	e5903158 	ldr	r3, [r0, #344]
  4fe948:	e1a04000 	mov	r4, r0
  4fe94c:	e3530000 	cmp	r3, #0	; 0x0
  4fe950:	0a000006 	beq	4fe970 <_ZN12ExplosiveCar8onSetLodEh+0x30>
  4fe954:	e1a00003 	mov	r0, r3
  4fe958:	e3a01000 	mov	r1, #0	; 0x0
  4fe95c:	e5933000 	ldr	r3, [r3]
  4fe960:	e1a0e00f 	mov	lr, pc
  4fe964:	e593f054 	ldr	pc, [r3, #84]
  4fe968:	e3a00000 	mov	r0, #0	; 0x0
  4fe96c:	e8bd8010 	pop	{r4, pc}
  4fe970:	e59f0020 	ldr	r0, [pc, #32]	; 4fe998 <_ZN12ExplosiveCar8onSetLodEh+0x58>
  4fe974:	e3a010a6 	mov	r1, #166	; 0xa6
  4fe978:	e59f201c 	ldr	r2, [pc, #28]	; 4fe99c <_ZN12ExplosiveCar8onSetLodEh+0x5c>
  4fe97c:	e59f301c 	ldr	r3, [pc, #28]	; 4fe9a0 <_ZN12ExplosiveCar8onSetLodEh+0x60>
  4fe980:	e08f0000 	add	r0, pc, r0
  4fe984:	e08f2002 	add	r2, pc, r2
  4fe988:	e08f3003 	add	r3, pc, r3
  4fe98c:	ebf9ca7b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fe990:	e5943158 	ldr	r3, [r4, #344]
  4fe994:	eaffffee 	b	4fe954 <_ZN12ExplosiveCar8onSetLodEh+0x14>
  4fe998:	0082b414 	.word	0x0082b414
  4fe99c:	008460fc 	.word	0x008460fc
  4fe9a0:	0082b448 	.word	0x0082b448
