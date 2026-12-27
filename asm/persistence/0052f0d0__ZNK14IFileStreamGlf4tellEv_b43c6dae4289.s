/* _ZNK14IFileStreamGlf4tellEv
 * IFileStreamGlf::tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11801
 * Address: 0x0052f0d0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11801
 * Status: analysis listing
 */

0052f0d0 <_ZNK14IFileStreamGlf4tellEv>:
  52f0d0:	e92d4010 	push	{r4, lr}
  52f0d4:	e5903004 	ldr	r3, [r0, #4]
  52f0d8:	e1a04000 	mov	r4, r0
  52f0dc:	e3530000 	cmp	r3, #0	; 0x0
  52f0e0:	0a000008 	beq	52f108 <_ZNK14IFileStreamGlf4tellEv+0x38>
  52f0e4:	e1a00003 	mov	r0, r3
  52f0e8:	e5933000 	ldr	r3, [r3]
  52f0ec:	e1a0e00f 	mov	lr, pc
  52f0f0:	e593f024 	ldr	pc, [r3, #36]
  52f0f4:	e1a02000 	mov	r2, r0
  52f0f8:	e1a03fc2 	asr	r3, r2, #31
  52f0fc:	e1a01003 	mov	r1, r3
  52f100:	e1a00002 	mov	r0, r2
  52f104:	e8bd8010 	pop	{r4, pc}
  52f108:	e59f0020 	ldr	r0, [pc, #32]	; 52f130 <_ZNK14IFileStreamGlf4tellEv+0x60>
  52f10c:	e3a010a6 	mov	r1, #166	; 0xa6
  52f110:	e59f201c 	ldr	r2, [pc, #28]	; 52f134 <_ZNK14IFileStreamGlf4tellEv+0x64>
  52f114:	e59f301c 	ldr	r3, [pc, #28]	; 52f138 <_ZNK14IFileStreamGlf4tellEv+0x68>
  52f118:	e08f0000 	add	r0, pc, r0
  52f11c:	e08f2002 	add	r2, pc, r2
  52f120:	e08f3003 	add	r3, pc, r3
  52f124:	ebf90895 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52f128:	e5943004 	ldr	r3, [r4, #4]
  52f12c:	eaffffec 	b	52f0e4 <_ZNK14IFileStreamGlf4tellEv+0x14>
  52f130:	007fac7c 	.word	0x007fac7c
  52f134:	008182dc 	.word	0x008182dc
  52f138:	007facb0 	.word	0x007facb0
