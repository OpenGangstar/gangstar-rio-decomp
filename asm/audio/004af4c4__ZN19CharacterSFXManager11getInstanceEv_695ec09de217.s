/* _ZN19CharacterSFXManager11getInstanceEv
 * CharacterSFXManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23327
 * Address: 0x004af4c4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 23327
 * Status: analysis listing
 */

004af4c4 <_ZN19CharacterSFXManager11getInstanceEv>:
  4af4c4:	e59f3044 	ldr	r3, [pc, #68]	; 4af510 <_ZN19CharacterSFXManager11getInstanceEv+0x4c>
  4af4c8:	e92d4070 	push	{r4, r5, r6, lr}
  4af4cc:	e79f4003 	ldr	r4, [pc, r3]
  4af4d0:	e5945000 	ldr	r5, [r4]
  4af4d4:	e3550000 	cmp	r5, #0	; 0x0
  4af4d8:	0a000001 	beq	4af4e4 <_ZN19CharacterSFXManager11getInstanceEv+0x20>
  4af4dc:	e1a00005 	mov	r0, r5
  4af4e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4af4e4:	e59f1028 	ldr	r1, [pc, #40]	; 4af514 <_ZN19CharacterSFXManager11getInstanceEv+0x50>
  4af4e8:	e3a02031 	mov	r2, #49	; 0x31
  4af4ec:	e3a03001 	mov	r3, #1	; 0x1
  4af4f0:	e3a00014 	mov	r0, #20	; 0x14
  4af4f4:	e08f1001 	add	r1, pc, r1
  4af4f8:	ebfb736b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4af4fc:	e1a05000 	mov	r5, r0
  4af500:	eb023012 	bl	53b550 <_ZN19CharacterSFXManagerC1Ev>
  4af504:	e5845000 	str	r5, [r4]
  4af508:	e1a00005 	mov	r0, r5
  4af50c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4af510:	009d7408 	.word	0x009d7408
  4af514:	0088b8e8 	.word	0x0088b8e8
