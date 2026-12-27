/* _ZNK17GameObjectManager10printAliasEv
 * GameObjectManager::printAlias() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21426
 * Address: 0x005deb48  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 21426
 * Status: analysis listing
 */

005deb48 <_ZNK17GameObjectManager10printAliasEv>:
  5deb48:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5deb4c:	e1a05000 	mov	r5, r0
  5deb50:	e59f0064 	ldr	r0, [pc, #100]	; 5debbc <_ZNK17GameObjectManager10printAliasEv+0x74>
  5deb54:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5deb58:	e59f6060 	ldr	r6, [pc, #96]	; 5debc0 <_ZNK17GameObjectManager10printAliasEv+0x78>
  5deb5c:	e08f0000 	add	r0, pc, r0
  5deb60:	eb0c98e8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5deb64:	e08f6006 	add	r6, pc, r6
  5deb68:	e595409c 	ldr	r4, [r5, #156]
  5deb6c:	ea000009 	b	5deb98 <_ZNK17GameObjectManager10printAliasEv+0x50>
  5deb70:	e514c004 	ldr	ip, [r4, #-4]
  5deb74:	e595e010 	ldr	lr, [r5, #16]
  5deb78:	e5141008 	ldr	r1, [r4, #-8]
  5deb7c:	e59c3050 	ldr	r3, [ip, #80]
  5deb80:	e59cc030 	ldr	ip, [ip, #48]
  5deb84:	e1a07303 	lsl	r7, r3, #6
  5deb88:	e0473183 	sub	r3, r7, r3, lsl #3
  5deb8c:	e79e3003 	ldr	r3, [lr, r3]
  5deb90:	e58dc000 	str	ip, [sp]
  5deb94:	eb0c98db 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5deb98:	e59510a0 	ldr	r1, [r5, #160]
  5deb9c:	e1a03004 	mov	r3, r4
  5deba0:	e1a00006 	mov	r0, r6
  5deba4:	e3a02000 	mov	r2, #0	; 0x0
  5deba8:	e1510003 	cmp	r1, r3
  5debac:	e2844008 	add	r4, r4, #8	; 0x8
  5debb0:	1affffee 	bne	5deb70 <_ZNK17GameObjectManager10printAliasEv+0x28>
  5debb4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5debb8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5debbc:	007741a4 	.word	0x007741a4
  5debc0:	007741a4 	.word	0x007741a4
