/* _ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_
 * AnimationManager::switchAnimations(Character const&, Data::AnimationSet&, Data::AnimationSet const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18161
 * Address: 0x005e5a60  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18161
 * Status: analysis listing
 */

005e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>:
  5e5a60:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5e5a64:	e1a09001 	mov	r9, r1
  5e5a68:	e1a01003 	mov	r1, r3
  5e5a6c:	e1a06003 	mov	r6, r3
  5e5a70:	e1a07002 	mov	r7, r2
  5e5a74:	e1a05000 	mov	r5, r0
  5e5a78:	eb00050a 	bl	5e6ea8 <_ZNK16AnimationManager20getAnimationsSetSizeERKN4Data12AnimationSetE>
  5e5a7c:	e59fa084 	ldr	sl, [pc, #132]	; 5e5b08 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0xa8>
  5e5a80:	e08fa00a 	add	sl, pc, sl
  5e5a84:	e2508000 	subs	r8, r0, #0	; 0x0
  5e5a88:	d8bd8ff8 	pople	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5e5a8c:	e59fb078 	ldr	fp, [pc, #120]	; 5e5b0c <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0xac>
  5e5a90:	e3a04000 	mov	r4, #0	; 0x0
  5e5a94:	ea000009 	b	5e5ac0 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0x60>
  5e5a98:	e37c0003 	cmn	ip, #3	; 0x3
  5e5a9c:	e1a02004 	mov	r2, r4
  5e5aa0:	e1a0300c 	mov	r3, ip
  5e5aa4:	e1a00005 	mov	r0, r5
  5e5aa8:	e1a01007 	mov	r1, r7
  5e5aac:	e2844001 	add	r4, r4, #1	; 0x1
  5e5ab0:	0a000000 	beq	5e5ab8 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0x58>
  5e5ab4:	eb0004fd 	bl	5e6eb0 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii>
  5e5ab8:	e1540008 	cmp	r4, r8
  5e5abc:	0a000010 	beq	5e5b04 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0xa4>
  5e5ac0:	e1a02004 	mov	r2, r4
  5e5ac4:	e1a01006 	mov	r1, r6
  5e5ac8:	e1a00005 	mov	r0, r5
  5e5acc:	eb0004e0 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5e5ad0:	e3700004 	cmn	r0, #4	; 0x4
  5e5ad4:	e1a0c000 	mov	ip, r0
  5e5ad8:	1affffee 	bne	5e5a98 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0x38>
  5e5adc:	e79a300b 	ldr	r3, [sl, fp]
  5e5ae0:	e3a0cfed 	mov	ip, #948	; 0x3b4
  5e5ae4:	e5991424 	ldr	r1, [r9, #1060]
  5e5ae8:	e1a02004 	mov	r2, r4
  5e5aec:	e1a00005 	mov	r0, r5
  5e5af0:	e5933000 	ldr	r3, [r3]
  5e5af4:	e021319c 	mla	r1, ip, r1, r3
  5e5af8:	eb0004d5 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5e5afc:	e1a0c000 	mov	ip, r0
  5e5b00:	eaffffe4 	b	5e5a98 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_+0x38>
  5e5b04:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5e5b08:	0089fa24 	.word	0x0089fa24
  5e5b0c:	00004254 	.word	0x00004254
