/* _ZN17GameObjectManagerC2Ev
 * GameObjectManager::GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21048
 * Address: 0x005d9aa4  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 21048
 * Status: analysis listing
 */

005d9aa4 <_ZN17GameObjectManagerC2Ev>:
  5d9aa4:	e59f30ec 	ldr	r3, [pc, #236]	; 5d9b98 <_ZN17GameObjectManagerC2Ev+0xf4>
  5d9aa8:	e59f20ec 	ldr	r2, [pc, #236]	; 5d9b9c <_ZN17GameObjectManagerC2Ev+0xf8>
  5d9aac:	e08f3003 	add	r3, pc, r3
  5d9ab0:	e92d4070 	push	{r4, r5, r6, lr}
  5d9ab4:	e7932002 	ldr	r2, [r3, r2]
  5d9ab8:	e1a04000 	mov	r4, r0
  5d9abc:	e3a05000 	mov	r5, #0	; 0x0
  5d9ac0:	e2822008 	add	r2, r2, #8	; 0x8
  5d9ac4:	e5805004 	str	r5, [r0, #4]
  5d9ac8:	e5805008 	str	r5, [r0, #8]
  5d9acc:	e280004c 	add	r0, r0, #76	; 0x4c
  5d9ad0:	e5842000 	str	r2, [r4]
  5d9ad4:	e584500c 	str	r5, [r4, #12]
  5d9ad8:	e5845010 	str	r5, [r4, #16]
  5d9adc:	e5845014 	str	r5, [r4, #20]
  5d9ae0:	e5845018 	str	r5, [r4, #24]
  5d9ae4:	e584501c 	str	r5, [r4, #28]
  5d9ae8:	e5845020 	str	r5, [r4, #32]
  5d9aec:	e5845024 	str	r5, [r4, #36]
  5d9af0:	e5845028 	str	r5, [r4, #40]
  5d9af4:	e584502c 	str	r5, [r4, #44]
  5d9af8:	e5845030 	str	r5, [r4, #48]
  5d9afc:	e5845034 	str	r5, [r4, #52]
  5d9b00:	e5845038 	str	r5, [r4, #56]
  5d9b04:	e584503c 	str	r5, [r4, #60]
  5d9b08:	e5845040 	str	r5, [r4, #64]
  5d9b0c:	e5845044 	str	r5, [r4, #68]
  5d9b10:	e5845048 	str	r5, [r4, #72]
  5d9b14:	ebf7c0e7 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9b18:	e284005c 	add	r0, r4, #92	; 0x5c
  5d9b1c:	ebf7c0e5 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9b20:	e284006c 	add	r0, r4, #108	; 0x6c
  5d9b24:	ebf7c0e3 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9b28:	e284007c 	add	r0, r4, #124	; 0x7c
  5d9b2c:	ebf7c0e1 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9b30:	e284008c 	add	r0, r4, #140	; 0x8c
  5d9b34:	ebf7c0df 	bl	3c9eb8 <_ZN14GameObjectListC1Ev>
  5d9b38:	eddf7a15 	flds	s15, [pc, #84]
  5d9b3c:	e5c450f0 	strb	r5, [r4, #240]
  5d9b40:	e1a00004 	mov	r0, r4
  5d9b44:	e584509c 	str	r5, [r4, #156]
  5d9b48:	edc47a3a 	fsts	s15, [r4, #232]
  5d9b4c:	e58450a0 	str	r5, [r4, #160]
  5d9b50:	edc47a37 	fsts	s15, [r4, #220]
  5d9b54:	e58450a4 	str	r5, [r4, #164]
  5d9b58:	edc47a38 	fsts	s15, [r4, #224]
  5d9b5c:	e58450a8 	str	r5, [r4, #168]
  5d9b60:	edc47a39 	fsts	s15, [r4, #228]
  5d9b64:	e58450ac 	str	r5, [r4, #172]
  5d9b68:	e58450b0 	str	r5, [r4, #176]
  5d9b6c:	e58450b4 	str	r5, [r4, #180]
  5d9b70:	e58450b8 	str	r5, [r4, #184]
  5d9b74:	e58450bc 	str	r5, [r4, #188]
  5d9b78:	e58450c0 	str	r5, [r4, #192]
  5d9b7c:	e58450c4 	str	r5, [r4, #196]
  5d9b80:	e58450c8 	str	r5, [r4, #200]
  5d9b84:	e58450d0 	str	r5, [r4, #208]
  5d9b88:	e58450d4 	str	r5, [r4, #212]
  5d9b8c:	e58450d8 	str	r5, [r4, #216]
  5d9b90:	e8bd8070 	pop	{r4, r5, r6, pc}
  5d9b94:	00000000 	.word	0x00000000
  5d9b98:	008ab9f8 	.word	0x008ab9f8
  5d9b9c:	000022a0 	.word	0x000022a0
