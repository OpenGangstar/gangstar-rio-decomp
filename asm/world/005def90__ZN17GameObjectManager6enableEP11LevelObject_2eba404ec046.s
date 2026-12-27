/* _ZN17GameObjectManager6enableEP11LevelObject
 * GameObjectManager::enable(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18215
 * Address: 0x005def90  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 18215
 * Status: analysis listing
 */

005def90 <_ZN17GameObjectManager6enableEP11LevelObject>:
  5def90:	e92d4030 	push	{r4, r5, lr}
  5def94:	e1a04001 	mov	r4, r1
  5def98:	e5913000 	ldr	r3, [r1]
  5def9c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5defa0:	e1a05000 	mov	r5, r0
  5defa4:	e1a00001 	mov	r0, r1
  5defa8:	e1a0e00f 	mov	lr, pc
  5defac:	e593f010 	ldr	pc, [r3, #16]
  5defb0:	e5942008 	ldr	r2, [r4, #8]
  5defb4:	e5943000 	ldr	r3, [r4]
  5defb8:	e1a00004 	mov	r0, r4
  5defbc:	e3c22b02 	bic	r2, r2, #2048	; 0x800
  5defc0:	e3a01000 	mov	r1, #0	; 0x0
  5defc4:	e5842008 	str	r2, [r4, #8]
  5defc8:	e1a0e00f 	mov	lr, pc
  5defcc:	e593f0f0 	ldr	pc, [r3, #240]
  5defd0:	e59f3054 	ldr	r3, [pc, #84]	; 5df02c <_ZN17GameObjectManager6enableEP11LevelObject+0x9c>
  5defd4:	e79f3003 	ldr	r3, [pc, r3]
  5defd8:	e5d33000 	ldrb	r3, [r3]
  5defdc:	e3530000 	cmp	r3, #0	; 0x0
  5defe0:	0a00000f 	beq	5df024 <_ZN17GameObjectManager6enableEP11LevelObject+0x94>
  5defe4:	e5943050 	ldr	r3, [r4, #80]
  5defe8:	e1a01004 	mov	r1, r4
  5defec:	e5952010 	ldr	r2, [r5, #16]
  5deff0:	e1a00005 	mov	r0, r5
  5deff4:	e5945030 	ldr	r5, [r4, #48]
  5deff8:	e1a0c303 	lsl	ip, r3, #6
  5deffc:	e04c3183 	sub	r3, ip, r3, lsl #3
  5df000:	e7924003 	ldr	r4, [r2, r3]
  5df004:	ebfffeee 	bl	5debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>
  5df008:	e1a03005 	mov	r3, r5
  5df00c:	e3a01000 	mov	r1, #0	; 0x0
  5df010:	e1a02004 	mov	r2, r4
  5df014:	e58d0000 	str	r0, [sp]
  5df018:	e59f0010 	ldr	r0, [pc, #16]	; 5df030 <_ZN17GameObjectManager6enableEP11LevelObject+0xa0>
  5df01c:	e08f0000 	add	r0, pc, r0
  5df020:	eb0c97b8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5df024:	e28dd00c 	add	sp, sp, #12	; 0xc
  5df028:	e8bd8030 	pop	{r4, r5, pc}
  5df02c:	008a9610 	.word	0x008a9610
  5df030:	00773d24 	.word	0x00773d24
