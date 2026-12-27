/* _ZN5World12LoadGameplayEv
 * World::LoadGameplay()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34828
 * Address: 0x003efc6c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 34828
 * Status: analysis listing
 */

003efc6c <_ZN5World12LoadGameplayEv>:
  3efc6c:	e92d4070 	push	{r4, r5, r6, lr}
  3efc70:	e5902018 	ldr	r2, [r0, #24]
  3efc74:	e1a05000 	mov	r5, r0
  3efc78:	e3520000 	cmp	r2, #0	; 0x0
  3efc7c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3efc80:	e3a03000 	mov	r3, #0	; 0x0
  3efc84:	e3a06f4f 	mov	r6, #316	; 0x13c
  3efc88:	e1a04003 	mov	r4, r3
  3efc8c:	ea000002 	b	3efc9c <_ZN5World12LoadGameplayEv+0x30>
  3efc90:	e1540002 	cmp	r4, r2
  3efc94:	e1a03004 	mov	r3, r4
  3efc98:	2a00000e 	bcs	3efcd8 <_ZN5World12LoadGameplayEv+0x6c>
  3efc9c:	e595101c 	ldr	r1, [r5, #28]
  3efca0:	e2844001 	add	r4, r4, #1	; 0x1
  3efca4:	e0211396 	mla	r1, r6, r3, r1
  3efca8:	e5913008 	ldr	r3, [r1, #8]
  3efcac:	e513300c 	ldr	r3, [r3, #-12]
  3efcb0:	e3530000 	cmp	r3, #0	; 0x0
  3efcb4:	0afffff5 	beq	3efc90 <_ZN5World12LoadGameplayEv+0x24>
  3efcb8:	e3a02000 	mov	r2, #0	; 0x0
  3efcbc:	e2811004 	add	r1, r1, #4	; 0x4
  3efcc0:	e1a00005 	mov	r0, r5
  3efcc4:	eb000035 	bl	3efda0 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb>
  3efcc8:	e5952018 	ldr	r2, [r5, #24]
  3efccc:	e1a03004 	mov	r3, r4
  3efcd0:	e1540002 	cmp	r4, r2
  3efcd4:	3afffff0 	bcc	3efc9c <_ZN5World12LoadGameplayEv+0x30>
  3efcd8:	e8bd8070 	pop	{r4, r5, r6, pc}
