/* _ZN14IFileStreamGlf4seekEy
 * IFileStreamGlf::seek(unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29253
 * Address: 0x0052f068  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29253
 * Status: analysis listing
 */

0052f068 <_ZN14IFileStreamGlf4seekEy>:
  52f068:	e92d4070 	push	{r4, r5, r6, lr}
  52f06c:	e5903004 	ldr	r3, [r0, #4]
  52f070:	e1a04000 	mov	r4, r0
  52f074:	e1a05002 	mov	r5, r2
  52f078:	e3530000 	cmp	r3, #0	; 0x0
  52f07c:	0a000006 	beq	52f09c <_ZN14IFileStreamGlf4seekEy+0x34>
  52f080:	e1a00003 	mov	r0, r3
  52f084:	e1a01005 	mov	r1, r5
  52f088:	e5933000 	ldr	r3, [r3]
  52f08c:	e3a02000 	mov	r2, #0	; 0x0
  52f090:	e1a0e00f 	mov	lr, pc
  52f094:	e593f018 	ldr	pc, [r3, #24]
  52f098:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f09c:	e59f0020 	ldr	r0, [pc, #32]	; 52f0c4 <_ZN14IFileStreamGlf4seekEy+0x5c>
  52f0a0:	e3a010a6 	mov	r1, #166	; 0xa6
  52f0a4:	e59f201c 	ldr	r2, [pc, #28]	; 52f0c8 <_ZN14IFileStreamGlf4seekEy+0x60>
  52f0a8:	e59f301c 	ldr	r3, [pc, #28]	; 52f0cc <_ZN14IFileStreamGlf4seekEy+0x64>
  52f0ac:	e08f0000 	add	r0, pc, r0
  52f0b0:	e08f2002 	add	r2, pc, r2
  52f0b4:	e08f3003 	add	r3, pc, r3
  52f0b8:	ebf908b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52f0bc:	e5943004 	ldr	r3, [r4, #4]
  52f0c0:	eaffffee 	b	52f080 <_ZN14IFileStreamGlf4seekEy+0x18>
  52f0c4:	007face8 	.word	0x007face8
  52f0c8:	00818348 	.word	0x00818348
  52f0cc:	007fad1c 	.word	0x007fad1c
