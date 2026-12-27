/* _ZNK17CharacterAnimator15getDescriptorIDEi
 * CharacterAnimator::getDescriptorID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3721
 * Address: 0x004cec54  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3721
 * Status: analysis listing
 */

004cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>:
  4cec54:	e59f305c 	ldr	r3, [pc, #92]	; 4cecb8 <_ZNK17CharacterAnimator15getDescriptorIDEi+0x64>
  4cec58:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cec5c:	e79f4003 	ldr	r4, [pc, r3]
  4cec60:	e1a06000 	mov	r6, r0
  4cec64:	e1a05001 	mov	r5, r1
  4cec68:	e5940000 	ldr	r0, [r4]
  4cec6c:	e3500000 	cmp	r0, #0	; 0x0
  4cec70:	0a000003 	beq	4cec84 <_ZNK17CharacterAnimator15getDescriptorIDEi+0x30>
  4cec74:	e2861004 	add	r1, r6, #4	; 0x4
  4cec78:	e1a02005 	mov	r2, r5
  4cec7c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4cec80:	ea046073 	b	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  4cec84:	e59f1030 	ldr	r1, [pc, #48]	; 4cecbc <_ZNK17CharacterAnimator15getDescriptorIDEi+0x68>
  4cec88:	e3a020c0 	mov	r2, #192	; 0xc0
  4cec8c:	e3a03001 	mov	r3, #1	; 0x1
  4cec90:	e3a0004c 	mov	r0, #76	; 0x4c
  4cec94:	e08f1001 	add	r1, pc, r1
  4cec98:	ebfaf583 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4cec9c:	e1a07000 	mov	r7, r0
  4ceca0:	eb045b04 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4ceca4:	e1a00007 	mov	r0, r7
  4ceca8:	e5847000 	str	r7, [r4]
  4cecac:	eb045b52 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4cecb0:	e5940000 	ldr	r0, [r4]
  4cecb4:	eaffffee 	b	4cec74 <_ZNK17CharacterAnimator15getDescriptorIDEi+0x20>
  4cecb8:	009bae80 	.word	0x009bae80
  4cecbc:	00867d64 	.word	0x00867d64
