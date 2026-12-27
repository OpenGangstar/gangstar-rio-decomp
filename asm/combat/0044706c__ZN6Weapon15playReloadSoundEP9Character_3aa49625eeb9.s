/* _ZN6Weapon15playReloadSoundEP9Character
 * Weapon::playReloadSound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28037
 * Address: 0x0044706c  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28037
 * Status: analysis listing
 */

0044706c <_ZN6Weapon15playReloadSoundEP9Character>:
  44706c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  447070:	eddf7a60 	flds	s15, [pc, #384]
  447074:	e2514000 	subs	r4, r1, #0	; 0x0
  447078:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  44707c:	e1a05000 	mov	r5, r0
  447080:	edcd7a21 	fsts	s15, [sp, #132]
  447084:	edcd7a1f 	fsts	s15, [sp, #124]
  447088:	edcd7a20 	fsts	s15, [sp, #128]
  44708c:	0a00000a 	beq	4470bc <_ZN6Weapon15playReloadSoundEP9Character+0x50>
  447090:	e5943884 	ldr	r3, [r4, #2180]
  447094:	e3530000 	cmp	r3, #0	; 0x0
  447098:	0a000007 	beq	4470bc <_ZN6Weapon15playReloadSoundEP9Character+0x50>
  44709c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4470a0:	e3a00c01 	mov	r0, #256	; 0x100
  4470a4:	e3a01000 	mov	r1, #0	; 0x0
  4470a8:	e18460d3 	ldrd	r6, [r4, r3]
  4470ac:	e0062000 	and	r2, r6, r0
  4470b0:	e0073001 	and	r3, r7, r1
  4470b4:	e3520c01 	cmp	r2, #256	; 0x100
  4470b8:	0a00002f 	beq	44717c <_ZN6Weapon15playReloadSoundEP9Character+0x110>
  4470bc:	e5953000 	ldr	r3, [r5]
  4470c0:	e28d0064 	add	r0, sp, #100	; 0x64
  4470c4:	e1a01005 	mov	r1, r5
  4470c8:	e1a0e00f 	mov	lr, pc
  4470cc:	e593f06c 	ldr	pc, [r3, #108]
  4470d0:	eddd6a19 	flds	s13, [sp, #100]
  4470d4:	ed9d7a1a 	flds	s14, [sp, #104]
  4470d8:	eddd7a1b 	flds	s15, [sp, #108]
  4470dc:	edcd6a1f 	fsts	s13, [sp, #124]
  4470e0:	ed8d7a20 	fsts	s14, [sp, #128]
  4470e4:	edcd7a21 	fsts	s15, [sp, #132]
  4470e8:	e5d5314c 	ldrb	r3, [r5, #332]
  4470ec:	e3530000 	cmp	r3, #0	; 0x0
  4470f0:	0a000006 	beq	447110 <_ZN6Weapon15playReloadSoundEP9Character+0xa4>
  4470f4:	e1a00005 	mov	r0, r5
  4470f8:	e28d1058 	add	r1, sp, #88	; 0x58
  4470fc:	e1a02004 	mov	r2, r4
  447100:	edcd6a16 	fsts	s13, [sp, #88]
  447104:	ed8d7a17 	fsts	s14, [sp, #92]
  447108:	edcd7a18 	fsts	s15, [sp, #96]
  44710c:	ebffff00 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  447110:	e3540000 	cmp	r4, #0	; 0x0
  447114:	0a000007 	beq	447138 <_ZN6Weapon15playReloadSoundEP9Character+0xcc>
  447118:	e1a00004 	mov	r0, r4
  44711c:	eb048ef8 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  447120:	e2504000 	subs	r4, r0, #0	; 0x0
  447124:	0a000005 	beq	447140 <_ZN6Weapon15playReloadSoundEP9Character+0xd4>
  447128:	e5953110 	ldr	r3, [r5, #272]
  44712c:	e513300c 	ldr	r3, [r3, #-12]
  447130:	e3530000 	cmp	r3, #0	; 0x0
  447134:	1a000023 	bne	4471c8 <_ZN6Weapon15playReloadSoundEP9Character+0x15c>
  447138:	e28dd08c 	add	sp, sp, #140	; 0x8c
  44713c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  447140:	e5953114 	ldr	r3, [r5, #276]
  447144:	e513300c 	ldr	r3, [r3, #-12]
  447148:	e3530000 	cmp	r3, #0	; 0x0
  44714c:	0afffff9 	beq	447138 <_ZN6Weapon15playReloadSoundEP9Character+0xcc>
  447150:	ebfd26f6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  447154:	e5952114 	ldr	r2, [r5, #276]
  447158:	e28d5008 	add	r5, sp, #8	; 0x8
  44715c:	e28d307c 	add	r3, sp, #124	; 0x7c
  447160:	e58d4000 	str	r4, [sp]
  447164:	e1a01000 	mov	r1, r0
  447168:	e1a00005 	mov	r0, r5
  44716c:	eb00359a 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  447170:	e1a00005 	mov	r0, r5
  447174:	eb13459f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  447178:	eaffffee 	b	447138 <_ZN6Weapon15playReloadSoundEP9Character+0xcc>
  44717c:	e3530000 	cmp	r3, #0	; 0x0
  447180:	1affffcd 	bne	4470bc <_ZN6Weapon15playReloadSoundEP9Character+0x50>
  447184:	e5943000 	ldr	r3, [r4]
  447188:	e1a00004 	mov	r0, r4
  44718c:	e1a0e00f 	mov	lr, pc
  447190:	e593f140 	ldr	pc, [r3, #320]
  447194:	e1a03000 	mov	r3, r0
  447198:	e1a01000 	mov	r1, r0
  44719c:	e28d0070 	add	r0, sp, #112	; 0x70
  4471a0:	e5933000 	ldr	r3, [r3]
  4471a4:	e1a0e00f 	mov	lr, pc
  4471a8:	e593f06c 	ldr	pc, [r3, #108]
  4471ac:	eddd6a1c 	flds	s13, [sp, #112]
  4471b0:	ed9d7a1d 	flds	s14, [sp, #116]
  4471b4:	eddd7a1e 	flds	s15, [sp, #120]
  4471b8:	edcd6a1f 	fsts	s13, [sp, #124]
  4471bc:	ed8d7a20 	fsts	s14, [sp, #128]
  4471c0:	edcd7a21 	fsts	s15, [sp, #132]
  4471c4:	eaffffc7 	b	4470e8 <_ZN6Weapon15playReloadSoundEP9Character+0x7c>
  4471c8:	ebfd26d8 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4471cc:	e28d4030 	add	r4, sp, #48	; 0x30
  4471d0:	e5952110 	ldr	r2, [r5, #272]
  4471d4:	e28d307c 	add	r3, sp, #124	; 0x7c
  4471d8:	e3a0c000 	mov	ip, #0	; 0x0
  4471dc:	e58dc000 	str	ip, [sp]
  4471e0:	e1a01000 	mov	r1, r0
  4471e4:	e1a00004 	mov	r0, r4
  4471e8:	eb00357b 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  4471ec:	e1a00004 	mov	r0, r4
  4471f0:	eb134580 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4471f4:	eaffffcf 	b	447138 <_ZN6Weapon15playReloadSoundEP9Character+0xcc>
  4471f8:	00000000 	.word	0x00000000
