/* _ZN14Transformation3NewEb
 * Transformation::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13366
 * Address: 0x004c848c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13366
 * Status: analysis listing
 */

004c848c <_ZN14Transformation3NewEb>:
  4c848c:	e59f102c 	ldr	r1, [pc, #44]	; 4c84c0 <_ZN14Transformation3NewEb+0x34>
  4c8490:	e3a020e3 	mov	r2, #227	; 0xe3
  4c8494:	e92d4070 	push	{r4, r5, r6, lr}
  4c8498:	e3a03001 	mov	r3, #1	; 0x1
  4c849c:	e1a04000 	mov	r4, r0
  4c84a0:	e08f1001 	add	r1, pc, r1
  4c84a4:	e3a00088 	mov	r0, #136	; 0x88
  4c84a8:	ebfb0f7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c84ac:	e1a01004 	mov	r1, r4
  4c84b0:	e1a05000 	mov	r5, r0
  4c84b4:	eb0000cd 	bl	4c87f0 <_ZN14TransformationC1Eb>
  4c84b8:	e1a00005 	mov	r0, r5
  4c84bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c84c0:	0086540c 	.word	0x0086540c
