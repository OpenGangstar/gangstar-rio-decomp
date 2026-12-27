/* _ZN10CheckpointC2Eb
 * Checkpoint::Checkpoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26592
 * Address: 0x00486850  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26592
 * Status: analysis listing
 */

00486850 <_ZN10CheckpointC2Eb>:
  486850:	e92d4070 	push	{r4, r5, r6, lr}
  486854:	e59f5048 	ldr	r5, [pc, #72]	; 4868a4 <_ZN10CheckpointC2Eb+0x54>
  486858:	e1a04000 	mov	r4, r0
  48685c:	eb0107ca 	bl	4c878c <_ZN14TransformationC2Eb>
  486860:	e59f3040 	ldr	r3, [pc, #64]	; 4868a8 <_ZN10CheckpointC2Eb+0x58>
  486864:	e08f5005 	add	r5, pc, r5
  486868:	e3a02000 	mov	r2, #0	; 0x0
  48686c:	e3e01000 	mvn	r1, #0	; 0x0
  486870:	e3a0c001 	mov	ip, #1	; 0x1
  486874:	e1a00004 	mov	r0, r4
  486878:	e7953003 	ldr	r3, [r5, r3]
  48687c:	e5c4c096 	strb	ip, [r4, #150]
  486880:	e5c42095 	strb	r2, [r4, #149]
  486884:	e283cf47 	add	ip, r3, #284	; 0x11c
  486888:	e5841090 	str	r1, [r4, #144]
  48688c:	e2833008 	add	r3, r3, #8	; 0x8
  486890:	e8841008 	stm	r4, {r3, ip}
  486894:	e5842088 	str	r2, [r4, #136]
  486898:	e584108c 	str	r1, [r4, #140]
  48689c:	e5c42094 	strb	r2, [r4, #148]
  4868a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4868a4:	009fec40 	.word	0x009fec40
  4868a8:	0000456c 	.word	0x0000456c
