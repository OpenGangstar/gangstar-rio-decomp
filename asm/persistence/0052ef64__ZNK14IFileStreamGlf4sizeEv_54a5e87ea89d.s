/* _ZNK14IFileStreamGlf4sizeEv
 * IFileStreamGlf::size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4791
 * Address: 0x0052ef64  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4791
 * Status: analysis listing
 */

0052ef64 <_ZNK14IFileStreamGlf4sizeEv>:
  52ef64:	e92d4010 	push	{r4, lr}
  52ef68:	e5903004 	ldr	r3, [r0, #4]
  52ef6c:	e1a04000 	mov	r4, r0
  52ef70:	e3530000 	cmp	r3, #0	; 0x0
  52ef74:	0a000008 	beq	52ef9c <_ZNK14IFileStreamGlf4sizeEv+0x38>
  52ef78:	e1a00003 	mov	r0, r3
  52ef7c:	e5933000 	ldr	r3, [r3]
  52ef80:	e1a0e00f 	mov	lr, pc
  52ef84:	e593f020 	ldr	pc, [r3, #32]
  52ef88:	e1a02000 	mov	r2, r0
  52ef8c:	e1a03fc2 	asr	r3, r2, #31
  52ef90:	e1a01003 	mov	r1, r3
  52ef94:	e1a00002 	mov	r0, r2
  52ef98:	e8bd8010 	pop	{r4, pc}
  52ef9c:	e59f0020 	ldr	r0, [pc, #32]	; 52efc4 <_ZNK14IFileStreamGlf4sizeEv+0x60>
  52efa0:	e3a010a6 	mov	r1, #166	; 0xa6
  52efa4:	e59f201c 	ldr	r2, [pc, #28]	; 52efc8 <_ZNK14IFileStreamGlf4sizeEv+0x64>
  52efa8:	e59f301c 	ldr	r3, [pc, #28]	; 52efcc <_ZNK14IFileStreamGlf4sizeEv+0x68>
  52efac:	e08f0000 	add	r0, pc, r0
  52efb0:	e08f2002 	add	r2, pc, r2
  52efb4:	e08f3003 	add	r3, pc, r3
  52efb8:	ebf908f0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52efbc:	e5943004 	ldr	r3, [r4, #4]
  52efc0:	eaffffec 	b	52ef78 <_ZNK14IFileStreamGlf4sizeEv+0x14>
  52efc4:	007fade8 	.word	0x007fade8
  52efc8:	00818448 	.word	0x00818448
  52efcc:	007fae1c 	.word	0x007fae1c
