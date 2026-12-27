/* _Z15GetRendererNamev
 * GetRendererName()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32504
 * Address: 0x0039e7fc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetRendererName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32504
 * Status: analysis listing
 */

0039e7fc <_Z15GetRendererNamev>:
  39e7fc:	e92d4010 	push	{r4, lr}
  39e800:	e3010f02 	movw	r0, #7938	; 0x1f02
  39e804:	ebff486d 	bl	3709c0 <_ZN3glf11GlobalsBaseD1Ev-0xb88>
  39e808:	e3010f01 	movw	r0, #7937	; 0x1f01
  39e80c:	ebff486b 	bl	3709c0 <_ZN3glf11GlobalsBaseD1Ev-0xb88>
  39e810:	e59f402c 	ldr	r4, [pc, #44]	; 39e844 <_Z15GetRendererNamev+0x48>
  39e814:	e3a0200b 	mov	r2, #11	; 0xb
  39e818:	e08f4004 	add	r4, pc, r4
  39e81c:	e1a01000 	mov	r1, r0
  39e820:	e1a00004 	mov	r0, r4
  39e824:	ebff4ae1 	bl	3713b0 <_ZN3glf11GlobalsBaseD1Ev-0x198>
  39e828:	e3500000 	cmp	r0, #0	; 0x0
  39e82c:	0a000002 	beq	39e83c <_Z15GetRendererNamev+0x40>
  39e830:	e59f0010 	ldr	r0, [pc, #16]	; 39e848 <_Z15GetRendererNamev+0x4c>
  39e834:	e08f0000 	add	r0, pc, r0
  39e838:	e8bd8010 	pop	{r4, pc}
  39e83c:	e1a00004 	mov	r0, r4
  39e840:	e8bd8010 	pop	{r4, pc}
  39e844:	0098c0e0 	.word	0x0098c0e0
  39e848:	0098c0d0 	.word	0x0098c0d0
