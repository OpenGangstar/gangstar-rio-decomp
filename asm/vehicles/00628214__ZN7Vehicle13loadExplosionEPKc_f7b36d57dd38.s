/* _ZN7Vehicle13loadExplosionEPKc
 * Vehicle::loadExplosion(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3258
 * Address: 0x00628214  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 3258
 * Status: analysis listing
 */

00628214 <_ZN7Vehicle13loadExplosionEPKc>:
  628214:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  628218:	e24dd00c 	sub	sp, sp, #12	; 0xc
  62821c:	e1a04000 	mov	r4, r0
  628220:	e3a02000 	mov	r2, #0	; 0x0
  628224:	e28d0004 	add	r0, sp, #4	; 0x4
  628228:	eb0636f8 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  62822c:	e59d5004 	ldr	r5, [sp, #4]
  628230:	e3550000 	cmp	r5, #0	; 0x0
  628234:	0a000005 	beq	628250 <_ZN7Vehicle13loadExplosionEPKc+0x3c>
  628238:	e5953000 	ldr	r3, [r5]
  62823c:	e3a01001 	mov	r1, #1	; 0x1
  628240:	e513000c 	ldr	r0, [r3, #-12]
  628244:	e2800004 	add	r0, r0, #4	; 0x4
  628248:	e0850000 	add	r0, r5, r0
  62824c:	ebf57a7b 	bl	386c40 <__aeabi_uwrite8+0x610>
  628250:	e59466b0 	ldr	r6, [r4, #1712]
  628254:	e58456b0 	str	r5, [r4, #1712]
  628258:	e3560000 	cmp	r6, #0	; 0x0
  62825c:	0a000007 	beq	628280 <_ZN7Vehicle13loadExplosionEPKc+0x6c>
  628260:	e5963000 	ldr	r3, [r6]
  628264:	e3a01001 	mov	r1, #1	; 0x1
  628268:	e513700c 	ldr	r7, [r3, #-12]
  62826c:	e0865007 	add	r5, r6, r7
  628270:	e2850004 	add	r0, r5, #4	; 0x4
  628274:	ebf57a7f 	bl	386c78 <__aeabi_uwrite8+0x648>
  628278:	e3500000 	cmp	r0, #0	; 0x0
  62827c:	0a00001e 	beq	6282fc <_ZN7Vehicle13loadExplosionEPKc+0xe8>
  628280:	e59d5004 	ldr	r5, [sp, #4]
  628284:	e3550000 	cmp	r5, #0	; 0x0
  628288:	0a000007 	beq	6282ac <_ZN7Vehicle13loadExplosionEPKc+0x98>
  62828c:	e5953000 	ldr	r3, [r5]
  628290:	e3a01001 	mov	r1, #1	; 0x1
  628294:	e513700c 	ldr	r7, [r3, #-12]
  628298:	e0856007 	add	r6, r5, r7
  62829c:	e2860004 	add	r0, r6, #4	; 0x4
  6282a0:	ebf57a74 	bl	386c78 <__aeabi_uwrite8+0x648>
  6282a4:	e3500000 	cmp	r0, #0	; 0x0
  6282a8:	0a00000a 	beq	6282d8 <_ZN7Vehicle13loadExplosionEPKc+0xc4>
  6282ac:	e59436b0 	ldr	r3, [r4, #1712]
  6282b0:	e3530000 	cmp	r3, #0	; 0x0
  6282b4:	0a000005 	beq	6282d0 <_ZN7Vehicle13loadExplosionEPKc+0xbc>
  6282b8:	e1a00003 	mov	r0, r3
  6282bc:	e5933000 	ldr	r3, [r3]
  6282c0:	e1a0e00f 	mov	lr, pc
  6282c4:	e593f044 	ldr	pc, [r3, #68]
  6282c8:	e5903000 	ldr	r3, [r0]
  6282cc:	e58436b4 	str	r3, [r4, #1716]
  6282d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  6282d4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  6282d8:	e1a00006 	mov	r0, r6
  6282dc:	e7953007 	ldr	r3, [r5, r7]
  6282e0:	e1a0e00f 	mov	lr, pc
  6282e4:	e593f008 	ldr	pc, [r3, #8]
  6282e8:	e7953007 	ldr	r3, [r5, r7]
  6282ec:	e1a00006 	mov	r0, r6
  6282f0:	e1a0e00f 	mov	lr, pc
  6282f4:	e593f004 	ldr	pc, [r3, #4]
  6282f8:	eaffffeb 	b	6282ac <_ZN7Vehicle13loadExplosionEPKc+0x98>
  6282fc:	e1a00005 	mov	r0, r5
  628300:	e7963007 	ldr	r3, [r6, r7]
  628304:	e1a0e00f 	mov	lr, pc
  628308:	e593f008 	ldr	pc, [r3, #8]
  62830c:	e7963007 	ldr	r3, [r6, r7]
  628310:	e1a00005 	mov	r0, r5
  628314:	e1a0e00f 	mov	lr, pc
  628318:	e593f004 	ldr	pc, [r3, #4]
  62831c:	eaffffd7 	b	628280 <_ZN7Vehicle13loadExplosionEPKc+0x6c>
