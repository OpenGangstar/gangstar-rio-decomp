/* _ZNK16AnimationManager19resetCombatAnimListER9Character
 * AnimationManager::resetCombatAnimList(Character&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6976
 * Address: 0x005e5c38  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6976
 * Status: analysis listing
 */

005e5c38 <_ZNK16AnimationManager19resetCombatAnimListER9Character>:
  5e5c38:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5e5c3c:	e59138d0 	ldr	r3, [r1, #2256]
  5e5c40:	e1a04001 	mov	r4, r1
  5e5c44:	e1a07000 	mov	r7, r0
  5e5c48:	e3530006 	cmp	r3, #6	; 0x6
  5e5c4c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5e5c50:	e59f203c 	ldr	r2, [pc, #60]	; 5e5c94 <_ZNK16AnimationManager19resetCombatAnimListER9Character+0x5c>
  5e5c54:	e3a0efed 	mov	lr, #948	; 0x3b4
  5e5c58:	e5913424 	ldr	r3, [r1, #1060]
  5e5c5c:	e2815070 	add	r5, r1, #112	; 0x70
  5e5c60:	e79f6002 	ldr	r6, [pc, r2]
  5e5c64:	e1a02005 	mov	r2, r5
  5e5c68:	e596c000 	ldr	ip, [r6]
  5e5c6c:	e023c39e 	mla	r3, lr, r3, ip
  5e5c70:	ebffff7a 	bl	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  5e5c74:	e5963000 	ldr	r3, [r6]
  5e5c78:	e1a00007 	mov	r0, r7
  5e5c7c:	e1a01004 	mov	r1, r4
  5e5c80:	e2833cd3 	add	r3, r3, #54016	; 0xd300
  5e5c84:	e1a02005 	mov	r2, r5
  5e5c88:	e2833014 	add	r3, r3, #20	; 0x14
  5e5c8c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5e5c90:	eaffff72 	b	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  5e5c94:	008a3a98 	.word	0x008a3a98
