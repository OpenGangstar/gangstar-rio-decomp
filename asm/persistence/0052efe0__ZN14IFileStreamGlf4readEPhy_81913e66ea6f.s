/* _ZN14IFileStreamGlf4readEPhy
 * IFileStreamGlf::read(unsigned char*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29740
 * Address: 0x0052efe0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29740
 * Status: analysis listing
 */

0052efe0 <_ZN14IFileStreamGlf4readEPhy>:
  52efe0:	e92d4070 	push	{r4, r5, r6, lr}
  52efe4:	e5903004 	ldr	r3, [r0, #4]
  52efe8:	e1a04000 	mov	r4, r0
  52efec:	e1a06001 	mov	r6, r1
  52eff0:	e3530000 	cmp	r3, #0	; 0x0
  52eff4:	e1a05002 	mov	r5, r2
  52eff8:	0a00000a 	beq	52f028 <_ZN14IFileStreamGlf4readEPhy+0x48>
  52effc:	e1a01006 	mov	r1, r6
  52f000:	e1a02005 	mov	r2, r5
  52f004:	e1a00003 	mov	r0, r3
  52f008:	e5933000 	ldr	r3, [r3]
  52f00c:	e1a0e00f 	mov	lr, pc
  52f010:	e593f00c 	ldr	pc, [r3, #12]
  52f014:	e1a02000 	mov	r2, r0
  52f018:	e1a03fc2 	asr	r3, r2, #31
  52f01c:	e1a01003 	mov	r1, r3
  52f020:	e1a00002 	mov	r0, r2
  52f024:	e8bd8070 	pop	{r4, r5, r6, pc}
  52f028:	e59f0020 	ldr	r0, [pc, #32]	; 52f050 <_ZN14IFileStreamGlf4readEPhy+0x70>
  52f02c:	e3a010a6 	mov	r1, #166	; 0xa6
  52f030:	e59f201c 	ldr	r2, [pc, #28]	; 52f054 <_ZN14IFileStreamGlf4readEPhy+0x74>
  52f034:	e59f301c 	ldr	r3, [pc, #28]	; 52f058 <_ZN14IFileStreamGlf4readEPhy+0x78>
  52f038:	e08f0000 	add	r0, pc, r0
  52f03c:	e08f2002 	add	r2, pc, r2
  52f040:	e08f3003 	add	r3, pc, r3
  52f044:	ebf908cd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52f048:	e5943004 	ldr	r3, [r4, #4]
  52f04c:	eaffffea 	b	52effc <_ZN14IFileStreamGlf4readEPhy+0x1c>
  52f050:	007fad5c 	.word	0x007fad5c
  52f054:	008183bc 	.word	0x008183bc
  52f058:	007fad90 	.word	0x007fad90
