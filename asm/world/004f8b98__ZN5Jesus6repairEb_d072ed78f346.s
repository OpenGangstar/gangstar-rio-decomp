/* _ZN5Jesus6repairEb
 * Jesus::repair(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8236
 * Address: 0x004f8b98  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8236
 * Status: analysis listing
 */

004f8b98 <_ZN5Jesus6repairEb>:
  4f8b98:	e92d4070 	push	{r4, r5, r6, lr}
  4f8b9c:	e1a04000 	mov	r4, r0
  4f8ba0:	e1a05001 	mov	r5, r1
  4f8ba4:	ebfffb05 	bl	4f77c0 <_ZN10GameObject6repairEb>
  4f8ba8:	e1a00004 	mov	r0, r4
  4f8bac:	e5943000 	ldr	r3, [r4]
  4f8bb0:	e1a0e00f 	mov	lr, pc
  4f8bb4:	e593f11c 	ldr	pc, [r3, #284]
  4f8bb8:	ee070a90 	fmsr	s15, r0
  4f8bbc:	eef57a40 	fcmpzs	s15
  4f8bc0:	eef1fa10 	fmstat
  4f8bc4:	1a00000c 	bne	4f8bfc <_ZN5Jesus6repairEb+0x64>
  4f8bc8:	e5943100 	ldr	r3, [r4, #256]
  4f8bcc:	e59f1034 	ldr	r1, [pc, #52]	; 4f8c08 <_ZN5Jesus6repairEb+0x70>
  4f8bd0:	e1a00003 	mov	r0, r3
  4f8bd4:	e08f1001 	add	r1, pc, r1
  4f8bd8:	e5933000 	ldr	r3, [r3]
  4f8bdc:	e1a0e00f 	mov	lr, pc
  4f8be0:	e593f018 	ldr	pc, [r3, #24]
  4f8be4:	e1a00004 	mov	r0, r4
  4f8be8:	e5943000 	ldr	r3, [r4]
  4f8bec:	e3a01000 	mov	r1, #0	; 0x0
  4f8bf0:	e1a0e00f 	mov	lr, pc
  4f8bf4:	e593f140 	ldr	pc, [r3, #320]
  4f8bf8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f8bfc:	e3550000 	cmp	r5, #0	; 0x0
  4f8c00:	08bd8070 	popeq	{r4, r5, r6, pc}
  4f8c04:	eaffffef 	b	4f8bc8 <_ZN5Jesus6repairEb+0x30>
  4f8c08:	00849d48 	.word	0x00849d48
