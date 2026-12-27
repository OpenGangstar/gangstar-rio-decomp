/* _ZN10CheckpointC1Eb
 * Checkpoint::Checkpoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14470
 * Address: 0x004868ac  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14470
 * Status: analysis listing
 */

004868ac <_ZN10CheckpointC1Eb>:
  4868ac:	e92d4070 	push	{r4, r5, r6, lr}
  4868b0:	e59f5048 	ldr	r5, [pc, #72]	; 486900 <_ZN10CheckpointC1Eb+0x54>
  4868b4:	e1a04000 	mov	r4, r0
  4868b8:	eb0107b3 	bl	4c878c <_ZN14TransformationC2Eb>
  4868bc:	e59f3040 	ldr	r3, [pc, #64]	; 486904 <_ZN10CheckpointC1Eb+0x58>
  4868c0:	e08f5005 	add	r5, pc, r5
  4868c4:	e3a02000 	mov	r2, #0	; 0x0
  4868c8:	e3e01000 	mvn	r1, #0	; 0x0
  4868cc:	e3a0c001 	mov	ip, #1	; 0x1
  4868d0:	e1a00004 	mov	r0, r4
  4868d4:	e7953003 	ldr	r3, [r5, r3]
  4868d8:	e5c4c096 	strb	ip, [r4, #150]
  4868dc:	e5c42095 	strb	r2, [r4, #149]
  4868e0:	e283cf47 	add	ip, r3, #284	; 0x11c
  4868e4:	e5841090 	str	r1, [r4, #144]
  4868e8:	e2833008 	add	r3, r3, #8	; 0x8
  4868ec:	e8841008 	stm	r4, {r3, ip}
  4868f0:	e5842088 	str	r2, [r4, #136]
  4868f4:	e584108c 	str	r1, [r4, #140]
  4868f8:	e5c42094 	strb	r2, [r4, #148]
  4868fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  486900:	009febe4 	.word	0x009febe4
  486904:	0000456c 	.word	0x0000456c
