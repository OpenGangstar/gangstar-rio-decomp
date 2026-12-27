/* _ZN17GameObjectManagerC1Ev
 * GameObjectManager::GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30935
 * Address: 0x005d9ba0  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 30935
 * Status: analysis listing
 */

005d9ba0 <_ZN17GameObjectManagerC1Ev>:
  5d9ba0:	e59f30ec 	ldr	r3, [pc, #236]	; 5d9c94 <_ZN17GameObjectManagerC1Ev+0xf4>
  5d9ba4:	e59f20ec 	ldr	r2, [pc, #236]	; 5d9c98 <_ZN17GameObjectManagerC1Ev+0xf8>
  5d9ba8:	e08f3003 	add	r3, pc, r3
  5d9bac:	e92d4070 	push	{r4, r5, r6, lr}
  5d9bb0:	e7932002 	ldr	r2, [r3, r2]
  5d9bb4:	e1a04000 	mov	r4, r0
  5d9bb8:	e3a05000 	mov	r5, #0	; 0x0
  5d9bbc:	e2822008 	add	r2, r2, #8	; 0x8
  5d9bc0:	e5805004 	str	r5, [r0, #4]
  5d9bc4:	e5805008 	str	r5, [r0, #8]
  5d9bc8:	e280004c 	add	r0, r0, #76	; 0x4c
  5d9bcc:	e5842000 	str	r2, [r4]
  5d9bd0:	e584500c 	str	r5, [r4, #12]
  5d9bd4:	e5845010 	str	r5, [r4, #16]
  5d9bd8:	e5845014 	str	r5, [r4, #20]
  5d9bdc:	e5845018 	str	r5, [r4, #24]
  5d9be0:	e584501c 	str	r5, [r4, #28]
  5d9be4:	e5845020 	str	r5, [r4, #32]
  5d9be8:	e5845024 	str	r5, [r4, #36]
  5d9bec:	e5845028 	str	r5, [r4, #40]
  5d9bf0:	e584502c 	str	r5, [r4, #44]
  5d9bf4:	e5845030 	str	r5, [r4, #48]
  5d9bf8:	e5845034 	str	r5, [r4, #52]
  5d9bfc:	e5845038 	str	r5, [r4, #56]
  5d9c00:	e584503c 	str	r5, [r4, #60]
  5d9c04:	e5845040 	str	r5, [r4, #64]
  5d9c08:	e5845044 	str	r5, [r4, #68]
  5d9c0c:	e5845048 	str	r5, [r4, #72]
  5d9c10:	ebf7c0a8 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9c14:	e284005c 	add	r0, r4, #92	; 0x5c
  5d9c18:	ebf7c0a6 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9c1c:	e284006c 	add	r0, r4, #108	; 0x6c
  5d9c20:	ebf7c0a4 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9c24:	e284007c 	add	r0, r4, #124	; 0x7c
  5d9c28:	ebf7c0a2 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9c2c:	e284008c 	add	r0, r4, #140	; 0x8c
  5d9c30:	ebf7c0a0 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9c34:	eddf7a15 	flds	s15, [pc, #84]
  5d9c38:	e5c450f0 	strb	r5, [r4, #240]
  5d9c3c:	e1a00004 	mov	r0, r4
  5d9c40:	e584509c 	str	r5, [r4, #156]
  5d9c44:	edc47a3a 	fsts	s15, [r4, #232]
  5d9c48:	e58450a0 	str	r5, [r4, #160]
  5d9c4c:	edc47a37 	fsts	s15, [r4, #220]
  5d9c50:	e58450a4 	str	r5, [r4, #164]
  5d9c54:	edc47a38 	fsts	s15, [r4, #224]
  5d9c58:	e58450a8 	str	r5, [r4, #168]
  5d9c5c:	edc47a39 	fsts	s15, [r4, #228]
  5d9c60:	e58450ac 	str	r5, [r4, #172]
  5d9c64:	e58450b0 	str	r5, [r4, #176]
  5d9c68:	e58450b4 	str	r5, [r4, #180]
  5d9c6c:	e58450b8 	str	r5, [r4, #184]
  5d9c70:	e58450bc 	str	r5, [r4, #188]
  5d9c74:	e58450c0 	str	r5, [r4, #192]
  5d9c78:	e58450c4 	str	r5, [r4, #196]
  5d9c7c:	e58450c8 	str	r5, [r4, #200]
  5d9c80:	e58450d0 	str	r5, [r4, #208]
  5d9c84:	e58450d4 	str	r5, [r4, #212]
  5d9c88:	e58450d8 	str	r5, [r4, #216]
  5d9c8c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5d9c90:	00000000 	.word	0x00000000
  5d9c94:	008ab8fc 	.word	0x008ab8fc
  5d9c98:	000022a0 	.word	0x000022a0
