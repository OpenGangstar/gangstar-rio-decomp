/* _Z12closeWrapperPv
 * closeWrapper(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19989
 * Address: 0x0053fb9c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:closeWrapper
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19989
 * Status: analysis listing
 */

0053fb9c <_Z12closeWrapperPv>:
  53fb9c:	e92d4010 	push	{r4, lr}
  53fba0:	e2504000 	subs	r4, r0, #0	; 0x0
  53fba4:	0a000005 	beq	53fbc0 <_Z12closeWrapperPv+0x24>
  53fba8:	e5943004 	ldr	r3, [r4, #4]
  53fbac:	e1a00004 	mov	r0, r4
  53fbb0:	e2434001 	sub	r4, r3, #1	; 0x1
  53fbb4:	ebf92688 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  53fbb8:	e1a00004 	mov	r0, r4
  53fbbc:	e8bd8010 	pop	{r4, pc}
  53fbc0:	e59f0030 	ldr	r0, [pc, #48]	; 53fbf8 <_Z12closeWrapperPv+0x5c>
  53fbc4:	e3a010a6 	mov	r1, #166	; 0xa6
  53fbc8:	e59f202c 	ldr	r2, [pc, #44]	; 53fbfc <_Z12closeWrapperPv+0x60>
  53fbcc:	e59f302c 	ldr	r3, [pc, #44]	; 53fc00 <_Z12closeWrapperPv+0x64>
  53fbd0:	e08f0000 	add	r0, pc, r0
  53fbd4:	e08f2002 	add	r2, pc, r2
  53fbd8:	e08f3003 	add	r3, pc, r3
  53fbdc:	ebf8c5e7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  53fbe0:	e5943004 	ldr	r3, [r4, #4]
  53fbe4:	e1a00004 	mov	r0, r4
  53fbe8:	e2434001 	sub	r4, r3, #1	; 0x1
  53fbec:	ebf9267a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  53fbf0:	e1a00004 	mov	r0, r4
  53fbf4:	e8bd8010 	pop	{r4, pc}
  53fbf8:	007ea1c4 	.word	0x007ea1c4
  53fbfc:	00807824 	.word	0x00807824
  53fc00:	007ea1f8 	.word	0x007ea1f8
