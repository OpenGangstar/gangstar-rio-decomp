/* _ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeKickedAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33256
 * Address: 0x0057cb5c  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33256
 * Status: analysis listing
 */

0057cb5c <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE>:
  57cb5c:	e24dd010 	sub	sp, sp, #16	; 0x10
  57cb60:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57cb64:	e24dd008 	sub	sp, sp, #8	; 0x8
  57cb68:	e28dc024 	add	ip, sp, #36	; 0x24
  57cb6c:	e59f4150 	ldr	r4, [pc, #336]	; 57ccc4 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x168>
  57cb70:	e1a05000 	mov	r5, r0
  57cb74:	e59f714c 	ldr	r7, [pc, #332]	; 57ccc8 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x16c>
  57cb78:	e88c000e 	stm	ip, {r1, r2, r3}
  57cb7c:	e3a01014 	mov	r1, #20	; 0x14
  57cb80:	e5903000 	ldr	r3, [r0]
  57cb84:	e08f4004 	add	r4, pc, r4
  57cb88:	e1a0e00f 	mov	lr, pc
  57cb8c:	e593f0d8 	ldr	pc, [r3, #216]
  57cb90:	e3a01000 	mov	r1, #0	; 0x0
  57cb94:	e595c000 	ldr	ip, [r5]
  57cb98:	e3e03000 	mvn	r3, #0	; 0x0
  57cb9c:	e1a00005 	mov	r0, r5
  57cba0:	e58d3000 	str	r3, [sp]
  57cba4:	e3a0200e 	mov	r2, #14	; 0xe
  57cba8:	e1a03001 	mov	r3, r1
  57cbac:	e1a0e00f 	mov	lr, pc
  57cbb0:	e59cf0d0 	ldr	pc, [ip, #208]
  57cbb4:	e7946007 	ldr	r6, [r4, r7]
  57cbb8:	e5960000 	ldr	r0, [r6]
  57cbbc:	e3500000 	cmp	r0, #0	; 0x0
  57cbc0:	0a000032 	beq	57cc90 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x134>
  57cbc4:	e2856070 	add	r6, r5, #112	; 0x70
  57cbc8:	e3a02077 	mov	r2, #119	; 0x77
  57cbcc:	e1a01006 	mov	r1, r6
  57cbd0:	e1a03006 	mov	r3, r6
  57cbd4:	e3a0c041 	mov	ip, #65	; 0x41
  57cbd8:	e58dc000 	str	ip, [sp]
  57cbdc:	eb01a3cb 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57cbe0:	e7947007 	ldr	r7, [r4, r7]
  57cbe4:	e5970000 	ldr	r0, [r7]
  57cbe8:	e3500000 	cmp	r0, #0	; 0x0
  57cbec:	0a00001a 	beq	57cc5c <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x100>
  57cbf0:	e1a01006 	mov	r1, r6
  57cbf4:	e3a02077 	mov	r2, #119	; 0x77
  57cbf8:	eb01a895 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57cbfc:	e3500000 	cmp	r0, #0	; 0x0
  57cc00:	da000010 	ble	57cc48 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0xec>
  57cc04:	e1a00005 	mov	r0, r5
  57cc08:	e3a01077 	mov	r1, #119	; 0x77
  57cc0c:	e3a02000 	mov	r2, #0	; 0x0
  57cc10:	ebffa6aa 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  57cc14:	e59fc0b0 	ldr	ip, [pc, #176]	; 57cccc <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x170>
  57cc18:	e1a00005 	mov	r0, r5
  57cc1c:	e3a01077 	mov	r1, #119	; 0x77
  57cc20:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57cc24:	e3a03001 	mov	r3, #1	; 0x1
  57cc28:	e794c00c 	ldr	ip, [r4, ip]
  57cc2c:	e3a04000 	mov	r4, #0	; 0x0
  57cc30:	e58d4034 	str	r4, [sp, #52]
  57cc34:	e58dc030 	str	ip, [sp, #48]
  57cc38:	e28dd008 	add	sp, sp, #8	; 0x8
  57cc3c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  57cc40:	e28dd010 	add	sp, sp, #16	; 0x10
  57cc44:	eaffe98d 	b	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57cc48:	e3a00000 	mov	r0, #0	; 0x0
  57cc4c:	e28dd008 	add	sp, sp, #8	; 0x8
  57cc50:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  57cc54:	e28dd010 	add	sp, sp, #16	; 0x10
  57cc58:	e12fff1e 	bx	lr
  57cc5c:	e59f106c 	ldr	r1, [pc, #108]	; 57ccd0 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x174>
  57cc60:	e3a020c0 	mov	r2, #192	; 0xc0
  57cc64:	e3a03001 	mov	r3, #1	; 0x1
  57cc68:	e3a0004c 	mov	r0, #76	; 0x4c
  57cc6c:	e08f1001 	add	r1, pc, r1
  57cc70:	ebf83d8d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57cc74:	e1a08000 	mov	r8, r0
  57cc78:	eb01a30e 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57cc7c:	e1a00008 	mov	r0, r8
  57cc80:	e5878000 	str	r8, [r7]
  57cc84:	eb01a35c 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57cc88:	e5970000 	ldr	r0, [r7]
  57cc8c:	eaffffd7 	b	57cbf0 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x94>
  57cc90:	e59f103c 	ldr	r1, [pc, #60]	; 57ccd4 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x178>
  57cc94:	e3a020c0 	mov	r2, #192	; 0xc0
  57cc98:	e3a03001 	mov	r3, #1	; 0x1
  57cc9c:	e3a0004c 	mov	r0, #76	; 0x4c
  57cca0:	e08f1001 	add	r1, pc, r1
  57cca4:	ebf83d80 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57cca8:	e1a08000 	mov	r8, r0
  57ccac:	eb01a301 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57ccb0:	e1a00008 	mov	r0, r8
  57ccb4:	e5868000 	str	r8, [r6]
  57ccb8:	eb01a34f 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57ccbc:	e5960000 	ldr	r0, [r6]
  57ccc0:	eaffffbf 	b	57cbc4 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x68>
  57ccc4:	00908920 	.word	0x00908920
  57ccc8:	00004638 	.word	0x00004638
  57cccc:	00002340 	.word	0x00002340
  57ccd0:	007b9d8c 	.word	0x007b9d8c
  57ccd4:	007b9d58 	.word	0x007b9d58
