/* _ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon
 * AnimationManager::getCombatAnimList(Character&, Weapon const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7823
 * Address: 0x005e5b44  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7823
 * Status: analysis listing
 */

005e5b44 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>:
  5e5b44:	e92d01f0 	push	{r4, r5, r6, r7, r8}
  5e5b48:	e59138d0 	ldr	r3, [r1, #2256]
  5e5b4c:	e59fc0d8 	ldr	ip, [pc, #216]	; 5e5c2c <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xe8>
  5e5b50:	e1a04001 	mov	r4, r1
  5e5b54:	e3530006 	cmp	r3, #6	; 0x6
  5e5b58:	e1a07000 	mov	r7, r0
  5e5b5c:	e08fc00c 	add	ip, pc, ip
  5e5b60:	0a00002b 	beq	5e5c14 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xd0>
  5e5b64:	e5d13554 	ldrb	r3, [r1, #1364]
  5e5b68:	e2816070 	add	r6, r1, #112	; 0x70
  5e5b6c:	e3530000 	cmp	r3, #0	; 0x0
  5e5b70:	15923078 	ldrne	r3, [r2, #120]
  5e5b74:	1a00001e 	bne	5e5bf4 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xb0>
  5e5b78:	e59f30b0 	ldr	r3, [pc, #176]	; 5e5c30 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xec>
  5e5b7c:	e5915050 	ldr	r5, [r1, #80]
  5e5b80:	e79c3003 	ldr	r3, [ip, r3]
  5e5b84:	e1a08305 	lsl	r8, r5, #6
  5e5b88:	e5933010 	ldr	r3, [r3, #16]
  5e5b8c:	e0485185 	sub	r5, r8, r5, lsl #3
  5e5b90:	e0833005 	add	r3, r3, r5
  5e5b94:	e5935028 	ldr	r5, [r3, #40]
  5e5b98:	e5933024 	ldr	r3, [r3, #36]
  5e5b9c:	e1530005 	cmp	r3, r5
  5e5ba0:	0a00000d 	beq	5e5bdc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x98>
  5e5ba4:	e5933000 	ldr	r3, [r3]
  5e5ba8:	e3530000 	cmp	r3, #0	; 0x0
  5e5bac:	ba00000a 	blt	5e5bdc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x98>
  5e5bb0:	e5925074 	ldr	r5, [r2, #116]
  5e5bb4:	e3750001 	cmn	r5, #1	; 0x1
  5e5bb8:	0a000007 	beq	5e5bdc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0x98>
  5e5bbc:	e59f3070 	ldr	r3, [pc, #112]	; 5e5c34 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xf0>
  5e5bc0:	e1a02006 	mov	r2, r6
  5e5bc4:	e79c3003 	ldr	r3, [ip, r3]
  5e5bc8:	e3a0cfed 	mov	ip, #948	; 0x3b4
  5e5bcc:	e5933000 	ldr	r3, [r3]
  5e5bd0:	e023359c 	mla	r3, ip, r5, r3
  5e5bd4:	e8bd01f0 	pop	{r4, r5, r6, r7, r8}
  5e5bd8:	eaffffa0 	b	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  5e5bdc:	e59438c0 	ldr	r3, [r4, #2240]
  5e5be0:	e3530001 	cmp	r3, #1	; 0x1
  5e5be4:	0a00000c 	beq	5e5c1c <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xd8>
  5e5be8:	e5923070 	ldr	r3, [r2, #112]
  5e5bec:	e1a00007 	mov	r0, r7
  5e5bf0:	e1a01004 	mov	r1, r4
  5e5bf4:	e59f4038 	ldr	r4, [pc, #56]	; 5e5c34 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xf0>
  5e5bf8:	e1a02006 	mov	r2, r6
  5e5bfc:	e79cc004 	ldr	ip, [ip, r4]
  5e5c00:	e3a04fed 	mov	r4, #948	; 0x3b4
  5e5c04:	e59cc000 	ldr	ip, [ip]
  5e5c08:	e023c394 	mla	r3, r4, r3, ip
  5e5c0c:	e8bd01f0 	pop	{r4, r5, r6, r7, r8}
  5e5c10:	eaffff92 	b	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  5e5c14:	e8bd01f0 	pop	{r4, r5, r6, r7, r8}
  5e5c18:	e12fff1e 	bx	lr
  5e5c1c:	e592306c 	ldr	r3, [r2, #108]
  5e5c20:	e1a00007 	mov	r0, r7
  5e5c24:	e1a01004 	mov	r1, r4
  5e5c28:	eafffff1 	b	5e5bf4 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon+0xb0>
  5e5c2c:	0089f948 	.word	0x0089f948
  5e5c30:	00003600 	.word	0x00003600
  5e5c34:	00004254 	.word	0x00004254
