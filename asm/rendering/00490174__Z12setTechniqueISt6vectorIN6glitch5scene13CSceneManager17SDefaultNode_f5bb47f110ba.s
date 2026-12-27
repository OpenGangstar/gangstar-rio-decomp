/* _Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h
 * void setTechnique<std::vector<glitch::scene::CSceneManager::SDefaultNodeEntry, glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry, (glitch::memory::E_MEMORY_HINT)0> > >(std::vector<glitch::scene::CSceneManager::SDefaultNodeEntry, glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry, (glitch::memory::E_MEMORY_HINT)0> >&, unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35503
 * Address: 0x00490174  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:setTechnique
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35503
 * Status: analysis listing
 */

00490174 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h>:
  490174:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  490178:	e8900030 	ldm	r0, {r4, r5}
  49017c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  490180:	e1a07001 	mov	r7, r1
  490184:	e1540005 	cmp	r4, r5
  490188:	0a000025 	beq	490224 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xb0>
  49018c:	e59f80c0 	ldr	r8, [pc, #192]	; 490254 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xe0>
  490190:	e28d6004 	add	r6, sp, #4	; 0x4
  490194:	e59fa0bc 	ldr	sl, [pc, #188]	; 490258 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xe4>
  490198:	e59f90bc 	ldr	r9, [pc, #188]	; 49025c <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xe8>
  49019c:	e08f8008 	add	r8, pc, r8
  4901a0:	e08fa00a 	add	sl, pc, sl
  4901a4:	e08f9009 	add	r9, pc, r9
  4901a8:	e5943000 	ldr	r3, [r4]
  4901ac:	e3a02000 	mov	r2, #0	; 0x0
  4901b0:	e1a00006 	mov	r0, r6
  4901b4:	e2844010 	add	r4, r4, #16	; 0x10
  4901b8:	e1530002 	cmp	r3, r2
  4901bc:	e1a01003 	mov	r1, r3
  4901c0:	0a000015 	beq	49021c <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xa8>
  4901c4:	e5933000 	ldr	r3, [r3]
  4901c8:	e1a0e00f 	mov	lr, pc
  4901cc:	e593f08c 	ldr	pc, [r3, #140]
  4901d0:	e59d3004 	ldr	r3, [sp, #4]
  4901d4:	e3530000 	cmp	r3, #0	; 0x0
  4901d8:	0a000013 	beq	49022c <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xb8>
  4901dc:	e5c37008 	strb	r7, [r3, #8]
  4901e0:	e59db004 	ldr	fp, [sp, #4]
  4901e4:	e35b0000 	cmp	fp, #0	; 0x0
  4901e8:	0a00000b 	beq	49021c <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xa8>
  4901ec:	e59b3000 	ldr	r3, [fp]
  4901f0:	e3530002 	cmp	r3, #2	; 0x2
  4901f4:	0a000013 	beq	490248 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xd4>
  4901f8:	e3a01001 	mov	r1, #1	; 0x1
  4901fc:	e1a0000b 	mov	r0, fp
  490200:	ebfbda9c 	bl	386c78 <__aeabi_uwrite8+0x648>
  490204:	e3500000 	cmp	r0, #0	; 0x0
  490208:	1a000003 	bne	49021c <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0xa8>
  49020c:	e1a0000b 	mov	r0, fp
  490210:	eb0aec6b 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  490214:	e1a0000b 	mov	r0, fp
  490218:	ebfbf111 	bl	38c664 <_ZdlPv>
  49021c:	e1550004 	cmp	r5, r4
  490220:	1affffe0 	bne	4901a8 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0x34>
  490224:	e28dd00c 	add	sp, sp, #12	; 0xc
  490228:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  49022c:	e1a03009 	mov	r3, r9
  490230:	e1a0200a 	mov	r2, sl
  490234:	e1a00008 	mov	r0, r8
  490238:	e3a010a6 	mov	r1, #166	; 0xa6
  49023c:	ebfb844f 	bl	371380 <__assert2@plt>
  490240:	e59d3004 	ldr	r3, [sp, #4]
  490244:	eaffffe4 	b	4901dc <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0x68>
  490248:	e1a0000b 	mov	r0, fp
  49024c:	eb0af2e7 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  490250:	eaffffe8 	b	4901f8 <_Z12setTechniqueISt6vectorIN6glitch5scene13CSceneManager17SDefaultNodeEntryENS1_4core10SAllocatorIS4_LNS1_6memory13E_MEMORY_HINTE0EEEEEvRT_h+0x84>
  490254:	00899bf8 	.word	0x00899bf8
  490258:	008a9594 	.word	0x008a9594
  49025c:	00899c2c 	.word	0x00899c2c
