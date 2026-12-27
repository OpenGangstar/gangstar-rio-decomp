/* _ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE
 * SoundManager::getEmitter(char const*, glitch::core::vector3d<float> const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8197
 * Address: 0x005411ac  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 8197
 * Status: analysis listing
 */

005411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>:
  5411ac:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  5411b0:	e59f508c 	ldr	r5, [pc, #140]	; 541244 <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE+0x98>
  5411b4:	e1a04000 	mov	r4, r0
  5411b8:	e3a0c000 	mov	ip, #0	; 0x0
  5411bc:	e580c010 	str	ip, [r0, #16]
  5411c0:	e08f5005 	add	r5, pc, r5
  5411c4:	e59f007c 	ldr	r0, [pc, #124]	; 541248 <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE+0x9c>
  5411c8:	e3e08000 	mvn	r8, #0	; 0x0
  5411cc:	e59f6078 	ldr	r6, [pc, #120]	; 54124c <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE+0xa0>
  5411d0:	e3e09000 	mvn	r9, #0	; 0x0
  5411d4:	e584c014 	str	ip, [r4, #20]
  5411d8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5411dc:	e7957000 	ldr	r7, [r5, r0]
  5411e0:	e7956006 	ldr	r6, [r5, r6]
  5411e4:	e1a05003 	mov	r5, r3
  5411e8:	e1c480f8 	strd	r8, [r4, #8]
  5411ec:	e2866008 	add	r6, r6, #8	; 0x8
  5411f0:	e584c018 	str	ip, [r4, #24]
  5411f4:	e5846000 	str	r6, [r4]
  5411f8:	e584c01c 	str	ip, [r4, #28]
  5411fc:	e584c020 	str	ip, [r4, #32]
  541200:	e5d73000 	ldrb	r3, [r7]
  541204:	e153000c 	cmp	r3, ip
  541208:	0a00000a 	beq	541238 <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE+0x8c>
  54120c:	e1a00001 	mov	r0, r1
  541210:	e28d3017 	add	r3, sp, #23	; 0x17
  541214:	e1a01004 	mov	r1, r4
  541218:	e3e0e000 	mvn	lr, #0	; 0x0
  54121c:	e58d5004 	str	r5, [sp, #4]
  541220:	e58de010 	str	lr, [sp, #16]
  541224:	e28de010 	add	lr, sp, #16	; 0x10
  541228:	e58dc008 	str	ip, [sp, #8]
  54122c:	e58de000 	str	lr, [sp]
  541230:	e5cdc017 	strb	ip, [sp, #23]
  541234:	eb000331 	bl	541f00 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb>
  541238:	e1a00004 	mov	r0, r4
  54123c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  541240:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  541244:	009442e4 	.word	0x009442e4
  541248:	00000da8 	.word	0x00000da8
  54124c:	00002e28 	.word	0x00002e28
