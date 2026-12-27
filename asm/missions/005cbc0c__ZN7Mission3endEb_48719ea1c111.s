/* _ZN7Mission3endEb
 * Mission::end(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32751
 * Address: 0x005cbc0c  Size: 0x600
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 32751
 * Status: analysis listing
 */

005cbc0c <_ZN7Mission3endEb>:
  5cbc0c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5cbc10:	ed2d8b02 	vstmdb	sp!, {d8}
  5cbc14:	e5903014 	ldr	r3, [r0, #20]
  5cbc18:	e59f55ac 	ldr	r5, [pc, #1452]	; 5cc1cc <_ZN7Mission3endEb+0x5c0>
  5cbc1c:	e1a04000 	mov	r4, r0
  5cbc20:	e3530000 	cmp	r3, #0	; 0x0
  5cbc24:	e24dd044 	sub	sp, sp, #68	; 0x44
  5cbc28:	e08f5005 	add	r5, pc, r5
  5cbc2c:	e1a06001 	mov	r6, r1
  5cbc30:	b3a00000 	movlt	r0, #0	; 0x0
  5cbc34:	ba000069 	blt	5cbde0 <_ZN7Mission3endEb+0x1d4>
  5cbc38:	e3a00001 	mov	r0, #1	; 0x1
  5cbc3c:	e59f758c 	ldr	r7, [pc, #1420]	; 5cc1d0 <_ZN7Mission3endEb+0x5c4>
  5cbc40:	ebf7d18e 	bl	3c0280 <_ZN14GSFailSkipMenu23resetMissionFailedCountEb>
  5cbc44:	e1a00004 	mov	r0, r4
  5cbc48:	eb00023c 	bl	5cc540 <_ZN7Mission15clearConditionsEv>
  5cbc4c:	e3560000 	cmp	r6, #0	; 0x0
  5cbc50:	e3003bb8 	movw	r3, #3000	; 0xbb8
  5cbc54:	e5941014 	ldr	r1, [r4, #20]
  5cbc58:	e584301c 	str	r3, [r4, #28]
  5cbc5c:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5cbc60:	e5843018 	str	r3, [r4, #24]
  5cbc64:	13a03001 	movne	r3, #1	; 0x1
  5cbc68:	15c430c5 	strbne	r3, [r4, #197]
  5cbc6c:	e5943070 	ldr	r3, [r4, #112]
  5cbc70:	e7958007 	ldr	r8, [r5, r7]
  5cbc74:	e59f6558 	ldr	r6, [pc, #1368]	; 5cc1d4 <_ZN7Mission3endEb+0x5c8>
  5cbc78:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  5cbc7c:	e5980000 	ldr	r0, [r8]
  5cbc80:	e5931000 	ldr	r1, [r3]
  5cbc84:	ebfba4ff 	bl	4b5088 <_ZN6Player7addCashEii>
  5cbc88:	e5942014 	ldr	r2, [r4, #20]
  5cbc8c:	e5943070 	ldr	r3, [r4, #112]
  5cbc90:	e7950006 	ldr	r0, [r5, r6]
  5cbc94:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  5cbc98:	e5931000 	ldr	r1, [r3]
  5cbc9c:	ebfa50df 	bl	460020 <_ZN18AchievementManager17recordMissionCashEi>
  5cbca0:	e598a000 	ldr	sl, [r8]
  5cbca4:	e1a0000a 	mov	r0, sl
  5cbca8:	ebfbae87 	bl	4b76cc <_ZN6Player13getReputationEv>
  5cbcac:	e5942014 	ldr	r2, [r4, #20]
  5cbcb0:	e5943070 	ldr	r3, [r4, #112]
  5cbcb4:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  5cbcb8:	e593102c 	ldr	r1, [r3, #44]
  5cbcbc:	e0801001 	add	r1, r0, r1
  5cbcc0:	e1a0000a 	mov	r0, sl
  5cbcc4:	ebfbae85 	bl	4b76e0 <_ZN6Player13setReputationEi>
  5cbcc8:	e5980000 	ldr	r0, [r8]
  5cbccc:	ebfba7af 	bl	4b5b90 <_ZN6Player17clearPhotoTargetsEv>
  5cbcd0:	e5942014 	ldr	r2, [r4, #20]
  5cbcd4:	e5943070 	ldr	r3, [r4, #112]
  5cbcd8:	e3a01006 	mov	r1, #6	; 0x6
  5cbcdc:	e584103c 	str	r1, [r4, #60]
  5cbce0:	e3a01000 	mov	r1, #0	; 0x0
  5cbce4:	e5c41040 	strb	r1, [r4, #64]
  5cbce8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  5cbcec:	e593301c 	ldr	r3, [r3, #28]
  5cbcf0:	e1530001 	cmp	r3, r1
  5cbcf4:	0a000093 	beq	5cbf48 <_ZN7Mission3endEb+0x33c>
  5cbcf8:	e3530001 	cmp	r3, #1	; 0x1
  5cbcfc:	0a0000cb 	beq	5cc030 <_ZN7Mission3endEb+0x424>
  5cbd00:	e3530002 	cmp	r3, #2	; 0x2
  5cbd04:	0a000103 	beq	5cc118 <_ZN7Mission3endEb+0x50c>
  5cbd08:	e59f34c8 	ldr	r3, [pc, #1224]	; 5cc1d8 <_ZN7Mission3endEb+0x5cc>
  5cbd0c:	e7953003 	ldr	r3, [r5, r3]
  5cbd10:	e5933000 	ldr	r3, [r3]
  5cbd14:	e1530002 	cmp	r3, r2
  5cbd18:	e5943030 	ldr	r3, [r4, #48]
  5cbd1c:	12833001 	addne	r3, r3, #1	; 0x1
  5cbd20:	15843030 	strne	r3, [r4, #48]
  5cbd24:	e3530000 	cmp	r3, #0	; 0x0
  5cbd28:	da000084 	ble	5cbf40 <_ZN7Mission3endEb+0x334>
  5cbd2c:	e3022493 	movw	r2, #9363	; 0x2493
  5cbd30:	e1a01fc3 	asr	r1, r3, #31
  5cbd34:	e3492249 	movt	r2, #37449	; 0x9249
  5cbd38:	e0c2c392 	smull	ip, r2, r2, r3
  5cbd3c:	e0822003 	add	r2, r2, r3
  5cbd40:	e0612142 	rsb	r2, r1, r2, asr #2
  5cbd44:	e0622182 	rsb	r2, r2, r2, lsl #3
  5cbd48:	e1530002 	cmp	r3, r2
  5cbd4c:	1a00007b 	bne	5cbf40 <_ZN7Mission3endEb+0x334>
  5cbd50:	e59f3484 	ldr	r3, [pc, #1156]	; 5cc1dc <_ZN7Mission3endEb+0x5d0>
  5cbd54:	e7953003 	ldr	r3, [r5, r3]
  5cbd58:	e5d3a000 	ldrb	sl, [r3]
  5cbd5c:	e22aa001 	eor	sl, sl, #1	; 0x1
  5cbd60:	e59f3478 	ldr	r3, [pc, #1144]	; 5cc1e0 <_ZN7Mission3endEb+0x5d4>
  5cbd64:	e7959003 	ldr	r9, [r5, r3]
  5cbd68:	e5993000 	ldr	r3, [r9]
  5cbd6c:	e3130001 	tst	r3, #1	; 0x1
  5cbd70:	0a000061 	beq	5cbefc <_ZN7Mission3endEb+0x2f0>
  5cbd74:	e59f8468 	ldr	r8, [pc, #1128]	; 5cc1e4 <_ZN7Mission3endEb+0x5d8>
  5cbd78:	e7953008 	ldr	r3, [r5, r8]
  5cbd7c:	e7950006 	ldr	r0, [r5, r6]
  5cbd80:	e5c3a0de 	strb	sl, [r3, #222]
  5cbd84:	ebfa5264 	bl	46071c <_ZN18AchievementManager18recordMissionEndedEv>
  5cbd88:	e59f3458 	ldr	r3, [pc, #1112]	; 5cc1e8 <_ZN7Mission3endEb+0x5dc>
  5cbd8c:	e7956003 	ldr	r6, [r5, r3]
  5cbd90:	e5968000 	ldr	r8, [r6]
  5cbd94:	e3580000 	cmp	r8, #0	; 0x0
  5cbd98:	0a000101 	beq	5cc1a4 <_ZN7Mission3endEb+0x598>
  5cbd9c:	e1a00008 	mov	r0, r8
  5cbda0:	ebfa1606 	bl	4515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>
  5cbda4:	e5943070 	ldr	r3, [r4, #112]
  5cbda8:	e5942014 	ldr	r2, [r4, #20]
  5cbdac:	e3a01000 	mov	r1, #0	; 0x0
  5cbdb0:	e58410ac 	str	r1, [r4, #172]
  5cbdb4:	e1a00004 	mov	r0, r4
  5cbdb8:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  5cbdbc:	e5923018 	ldr	r3, [r2, #24]
  5cbdc0:	e5921004 	ldr	r1, [r2, #4]
  5cbdc4:	e5922024 	ldr	r2, [r2, #36]
  5cbdc8:	ebfffe9c 	bl	5cb840 <_ZN7Mission23setMissionInMissionMaskEiii>
  5cbdcc:	e1a00004 	mov	r0, r4
  5cbdd0:	eb000479 	bl	5ccfbc <_ZNK7Mission26getCurrentTrackMissionTypeEv>
  5cbdd4:	e2506000 	subs	r6, r0, #0	; 0x0
  5cbdd8:	1a000003 	bne	5cbdec <_ZN7Mission3endEb+0x1e0>
  5cbddc:	e3a00001 	mov	r0, #1	; 0x1
  5cbde0:	e28dd044 	add	sp, sp, #68	; 0x44
  5cbde4:	ecbd8b02 	vldmia	sp!, {d8}
  5cbde8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5cbdec:	e59f23f8 	ldr	r2, [pc, #1016]	; 5cc1ec <_ZN7Mission3endEb+0x5e0>
  5cbdf0:	e3073abc 	movw	r3, #31420	; 0x7abc
  5cbdf4:	e3403001 	movt	r3, #1	; 0x1
  5cbdf8:	e7952002 	ldr	r2, [r5, r2]
  5cbdfc:	e5922000 	ldr	r2, [r2]
  5cbe00:	e7923003 	ldr	r3, [r2, r3]
  5cbe04:	e593301c 	ldr	r3, [r3, #28]
  5cbe08:	e1a00003 	mov	r0, r3
  5cbe0c:	e5933000 	ldr	r3, [r3]
  5cbe10:	e1a0e00f 	mov	lr, pc
  5cbe14:	e593f010 	ldr	pc, [r3, #16]
  5cbe18:	e59f23d0 	ldr	r2, [pc, #976]	; 5cc1f0 <_ZN7Mission3endEb+0x5e4>
  5cbe1c:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  5cbe20:	e3413062 	movt	r3, #4194	; 0x1062
  5cbe24:	e7952002 	ldr	r2, [r5, r2]
  5cbe28:	e5928000 	ldr	r8, [r2]
  5cbe2c:	e0688000 	rsb	r8, r8, r0
  5cbe30:	e0880893 	umull	r0, r8, r3, r8
  5cbe34:	eb199379 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5cbe38:	e7955007 	ldr	r5, [r5, r7]
  5cbe3c:	e5941014 	ldr	r1, [r4, #20]
  5cbe40:	e5943070 	ldr	r3, [r4, #112]
  5cbe44:	e5952000 	ldr	r2, [r5]
  5cbe48:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  5cbe4c:	e1a08328 	lsr	r8, r8, #6
  5cbe50:	e592767c 	ldr	r7, [r2, #1660]
  5cbe54:	e593902c 	ldr	r9, [r3, #44]
  5cbe58:	e2877001 	add	r7, r7, #1	; 0x1
  5cbe5c:	e593a000 	ldr	sl, [r3]
  5cbe60:	e1a0b000 	mov	fp, r0
  5cbe64:	e1a00002 	mov	r0, r2
  5cbe68:	e5932034 	ldr	r2, [r3, #52]
  5cbe6c:	e58d201c 	str	r2, [sp, #28]
  5cbe70:	ebfba52f 	bl	4b5334 <_ZN6Player7getCashEv>
  5cbe74:	e59d201c 	ldr	r2, [sp, #28]
  5cbe78:	e1a01006 	mov	r1, r6
  5cbe7c:	e302332f 	movw	r3, #9007	; 0x232f
  5cbe80:	e98d0480 	stmib	sp, {r7, sl}
  5cbe84:	e58d900c 	str	r9, [sp, #12]
  5cbe88:	e58d8000 	str	r8, [sp]
  5cbe8c:	e58d0010 	str	r0, [sp, #16]
  5cbe90:	e1a0000b 	mov	r0, fp
  5cbe94:	eb000480 	bl	5cd09c <_ZNK7Mission17getMissionChapterEi+0x84>
  5cbe98:	eb199360 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5cbe9c:	e5941014 	ldr	r1, [r4, #20]
  5cbea0:	e5942070 	ldr	r2, [r4, #112]
  5cbea4:	edd48a30 	flds	s17, [r4, #192]
  5cbea8:	e5953000 	ldr	r3, [r5]
  5cbeac:	ed948a2f 	flds	s16, [r4, #188]
  5cbeb0:	e7922101 	ldr	r2, [r2, r1, lsl #2]
  5cbeb4:	e593467c 	ldr	r4, [r3, #1660]
  5cbeb8:	e5925034 	ldr	r5, [r2, #52]
  5cbebc:	e2844001 	add	r4, r4, #1	; 0x1
  5cbec0:	e1a07000 	mov	r7, r0
  5cbec4:	e1a00003 	mov	r0, r3
  5cbec8:	ebfba519 	bl	4b5334 <_ZN6Player7getCashEv>
  5cbecc:	e1a01006 	mov	r1, r6
  5cbed0:	e1a02005 	mov	r2, r5
  5cbed4:	e302332f 	movw	r3, #9007	; 0x232f
  5cbed8:	e58d8000 	str	r8, [sp]
  5cbedc:	ed8d8a02 	fsts	s16, [sp, #8]
  5cbee0:	e58d4004 	str	r4, [sp, #4]
  5cbee4:	edcd8a03 	fsts	s17, [sp, #12]
  5cbee8:	e58d0010 	str	r0, [sp, #16]
  5cbeec:	e1a00007 	mov	r0, r7
  5cbef0:	eb0008f0 	bl	5ce2b8 <_ZNK7Mission17getMissionChapterEi+0x12a0>
  5cbef4:	e3a00001 	mov	r0, #1	; 0x1
  5cbef8:	eaffffb8 	b	5cbde0 <_ZN7Mission3endEb+0x1d4>
  5cbefc:	e1a00009 	mov	r0, r9
  5cbf00:	ebf693ec 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cbf04:	e3500000 	cmp	r0, #0	; 0x0
  5cbf08:	0affff99 	beq	5cbd74 <_ZN7Mission3endEb+0x168>
  5cbf0c:	e59f82d0 	ldr	r8, [pc, #720]	; 5cc1e4 <_ZN7Mission3endEb+0x5d8>
  5cbf10:	e795b008 	ldr	fp, [r5, r8]
  5cbf14:	e1a0000b 	mov	r0, fp
  5cbf18:	ebffb84a 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  5cbf1c:	e1a00009 	mov	r0, r9
  5cbf20:	ebf69492 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cbf24:	e59f32c8 	ldr	r3, [pc, #712]	; 5cc1f4 <_ZN7Mission3endEb+0x5e8>
  5cbf28:	e1a0000b 	mov	r0, fp
  5cbf2c:	e7951003 	ldr	r1, [r5, r3]
  5cbf30:	e59f32c0 	ldr	r3, [pc, #704]	; 5cc1f8 <_ZN7Mission3endEb+0x5ec>
  5cbf34:	e7952003 	ldr	r2, [r5, r3]
  5cbf38:	ebf692b8 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cbf3c:	eaffff8d 	b	5cbd78 <_ZN7Mission3endEb+0x16c>
  5cbf40:	e3a0a000 	mov	sl, #0	; 0x0
  5cbf44:	eaffff85 	b	5cbd60 <_ZN7Mission3endEb+0x154>
  5cbf48:	e5948004 	ldr	r8, [r4, #4]
  5cbf4c:	e5940008 	ldr	r0, [r4, #8]
  5cbf50:	e1a01008 	mov	r1, r8
  5cbf54:	ebf6d575 	bl	381530 <__aeabi_idiv>
  5cbf58:	e1a01008 	mov	r1, r8
  5cbf5c:	e1a0a000 	mov	sl, r0
  5cbf60:	e594000c 	ldr	r0, [r4, #12]
  5cbf64:	ebf6d571 	bl	381530 <__aeabi_idiv>
  5cbf68:	e1a01008 	mov	r1, r8
  5cbf6c:	e1a09000 	mov	r9, r0
  5cbf70:	e5940010 	ldr	r0, [r4, #16]
  5cbf74:	ebf6d56d 	bl	381530 <__aeabi_idiv>
  5cbf78:	e594302c 	ldr	r3, [r4, #44]
  5cbf7c:	e5942034 	ldr	r2, [r4, #52]
  5cbf80:	e28dc024 	add	ip, sp, #36	; 0x24
  5cbf84:	e59fe270 	ldr	lr, [pc, #624]	; 5cc1fc <_ZN7Mission3endEb+0x5f0>
  5cbf88:	e15a0003 	cmp	sl, r3
  5cbf8c:	11a0300a 	movne	r3, sl
  5cbf90:	1584a02c 	strne	sl, [r4, #44]
  5cbf94:	e08fe00e 	add	lr, pc, lr
  5cbf98:	e1590002 	cmp	r9, r2
  5cbf9c:	e5942038 	ldr	r2, [r4, #56]
  5cbfa0:	e2833001 	add	r3, r3, #1	; 0x1
  5cbfa4:	15849034 	strne	r9, [r4, #52]
  5cbfa8:	e584302c 	str	r3, [r4, #44]
  5cbfac:	e1500002 	cmp	r0, r2
  5cbfb0:	15840038 	strne	r0, [r4, #56]
  5cbfb4:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5cbfb8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5cbfbc:	e89e0007 	ldm	lr, {r0, r1, r2}
  5cbfc0:	e88c0007 	stm	ip, {r0, r1, r2}
  5cbfc4:	ebf69547 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5cbfc8:	e3022493 	movw	r2, #9363	; 0x2493
  5cbfcc:	e3492249 	movt	r2, #37449	; 0x9249
  5cbfd0:	e594802c 	ldr	r8, [r4, #44]
  5cbfd4:	e594e034 	ldr	lr, [r4, #52]
  5cbfd8:	e594a038 	ldr	sl, [r4, #56]
  5cbfdc:	e0c1c092 	smull	ip, r1, r2, r0
  5cbfe0:	e1a03fc0 	asr	r3, r0, #31
  5cbfe4:	e5942014 	ldr	r2, [r4, #20]
  5cbfe8:	e0811000 	add	r1, r1, r0
  5cbfec:	e594c070 	ldr	ip, [r4, #112]
  5cbff0:	e0631141 	rsb	r1, r3, r1, asr #2
  5cbff4:	e28d3040 	add	r3, sp, #64	; 0x40
  5cbff8:	e0611181 	rsb	r1, r1, r1, lsl #3
  5cbffc:	e0610000 	rsb	r0, r1, r0
  5cc000:	e0830100 	add	r0, r3, r0, lsl #2
  5cc004:	e510301c 	ldr	r3, [r0, #-28]
  5cc008:	e5843004 	str	r3, [r4, #4]
  5cc00c:	e000039a 	mul	r0, sl, r3
  5cc010:	e0010398 	mul	r1, r8, r3
  5cc014:	e003039e 	mul	r3, lr, r3
  5cc018:	e5840010 	str	r0, [r4, #16]
  5cc01c:	e5841008 	str	r1, [r4, #8]
  5cc020:	e584300c 	str	r3, [r4, #12]
  5cc024:	e79c3102 	ldr	r3, [ip, r2, lsl #2]
  5cc028:	e593301c 	ldr	r3, [r3, #28]
  5cc02c:	eaffff31 	b	5cbcf8 <_ZN7Mission3endEb+0xec>
  5cc030:	e594a004 	ldr	sl, [r4, #4]
  5cc034:	e5940008 	ldr	r0, [r4, #8]
  5cc038:	e1a0100a 	mov	r1, sl
  5cc03c:	ebf6d53b 	bl	381530 <__aeabi_idiv>
  5cc040:	e1a0100a 	mov	r1, sl
  5cc044:	e1a09000 	mov	r9, r0
  5cc048:	e594000c 	ldr	r0, [r4, #12]
  5cc04c:	ebf6d537 	bl	381530 <__aeabi_idiv>
  5cc050:	e1a0100a 	mov	r1, sl
  5cc054:	e1a08000 	mov	r8, r0
  5cc058:	e5940010 	ldr	r0, [r4, #16]
  5cc05c:	ebf6d533 	bl	381530 <__aeabi_idiv>
  5cc060:	e594302c 	ldr	r3, [r4, #44]
  5cc064:	e59fe194 	ldr	lr, [pc, #404]	; 5cc200 <_ZN7Mission3endEb+0x5f4>
  5cc068:	e28dc024 	add	ip, sp, #36	; 0x24
  5cc06c:	e1590003 	cmp	r9, r3
  5cc070:	e5943034 	ldr	r3, [r4, #52]
  5cc074:	1584902c 	strne	r9, [r4, #44]
  5cc078:	e08fe00e 	add	lr, pc, lr
  5cc07c:	e1580003 	cmp	r8, r3
  5cc080:	e5943038 	ldr	r3, [r4, #56]
  5cc084:	15848034 	strne	r8, [r4, #52]
  5cc088:	e1500003 	cmp	r0, r3
  5cc08c:	15840038 	strne	r0, [r4, #56]
  5cc090:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5cc094:	15948034 	ldrne	r8, [r4, #52]
  5cc098:	e2888001 	add	r8, r8, #1	; 0x1
  5cc09c:	e5848034 	str	r8, [r4, #52]
  5cc0a0:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5cc0a4:	e89e0007 	ldm	lr, {r0, r1, r2}
  5cc0a8:	e88c0007 	stm	ip, {r0, r1, r2}
  5cc0ac:	ebf6950d 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5cc0b0:	e3022493 	movw	r2, #9363	; 0x2493
  5cc0b4:	e3492249 	movt	r2, #37449	; 0x9249
  5cc0b8:	e594802c 	ldr	r8, [r4, #44]
  5cc0bc:	e594e034 	ldr	lr, [r4, #52]
  5cc0c0:	e594a038 	ldr	sl, [r4, #56]
  5cc0c4:	e0c1c092 	smull	ip, r1, r2, r0
  5cc0c8:	e1a03fc0 	asr	r3, r0, #31
  5cc0cc:	e5942014 	ldr	r2, [r4, #20]
  5cc0d0:	e0811000 	add	r1, r1, r0
  5cc0d4:	e594c070 	ldr	ip, [r4, #112]
  5cc0d8:	e0631141 	rsb	r1, r3, r1, asr #2
  5cc0dc:	e28d3040 	add	r3, sp, #64	; 0x40
  5cc0e0:	e0611181 	rsb	r1, r1, r1, lsl #3
  5cc0e4:	e0610000 	rsb	r0, r1, r0
  5cc0e8:	e0830100 	add	r0, r3, r0, lsl #2
  5cc0ec:	e510301c 	ldr	r3, [r0, #-28]
  5cc0f0:	e5843004 	str	r3, [r4, #4]
  5cc0f4:	e000039a 	mul	r0, sl, r3
  5cc0f8:	e0010398 	mul	r1, r8, r3
  5cc0fc:	e003039e 	mul	r3, lr, r3
  5cc100:	e5840010 	str	r0, [r4, #16]
  5cc104:	e5841008 	str	r1, [r4, #8]
  5cc108:	e584300c 	str	r3, [r4, #12]
  5cc10c:	e79c3102 	ldr	r3, [ip, r2, lsl #2]
  5cc110:	e593301c 	ldr	r3, [r3, #28]
  5cc114:	eafffef9 	b	5cbd00 <_ZN7Mission3endEb+0xf4>
  5cc118:	ebfa535f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5cc11c:	e5908008 	ldr	r8, [r0, #8]
  5cc120:	e598102c 	ldr	r1, [r8, #44]
  5cc124:	e5980030 	ldr	r0, [r8, #48]
  5cc128:	ebf6d500 	bl	381530 <__aeabi_idiv>
  5cc12c:	e59fc0d0 	ldr	ip, [pc, #208]	; 5cc204 <_ZN7Mission3endEb+0x5f8>
  5cc130:	e5983028 	ldr	r3, [r8, #40]
  5cc134:	e28de024 	add	lr, sp, #36	; 0x24
  5cc138:	e08fc00c 	add	ip, pc, ip
  5cc13c:	e1500003 	cmp	r0, r3
  5cc140:	15880028 	strne	r0, [r8, #40]
  5cc144:	e2800001 	add	r0, r0, #1	; 0x1
  5cc148:	e5880028 	str	r0, [r8, #40]
  5cc14c:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  5cc150:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  5cc154:	e89c0007 	ldm	ip, {r0, r1, r2}
  5cc158:	e88e0007 	stm	lr, {r0, r1, r2}
  5cc15c:	ebf694e1 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5cc160:	e3023493 	movw	r3, #9363	; 0x2493
  5cc164:	e3493249 	movt	r3, #37449	; 0x9249
  5cc168:	e5982028 	ldr	r2, [r8, #40]
  5cc16c:	e0c3c093 	smull	ip, r3, r3, r0
  5cc170:	e1a01fc0 	asr	r1, r0, #31
  5cc174:	e0833000 	add	r3, r3, r0
  5cc178:	e0613143 	rsb	r3, r1, r3, asr #2
  5cc17c:	e0633183 	rsb	r3, r3, r3, lsl #3
  5cc180:	e0630000 	rsb	r0, r3, r0
  5cc184:	e28d3040 	add	r3, sp, #64	; 0x40
  5cc188:	e0830100 	add	r0, r3, r0, lsl #2
  5cc18c:	e510301c 	ldr	r3, [r0, #-28]
  5cc190:	e0020392 	mul	r2, r2, r3
  5cc194:	e588302c 	str	r3, [r8, #44]
  5cc198:	e5882030 	str	r2, [r8, #48]
  5cc19c:	e5942014 	ldr	r2, [r4, #20]
  5cc1a0:	eafffed8 	b	5cbd08 <_ZN7Mission3endEb+0xfc>
  5cc1a4:	e59f105c 	ldr	r1, [pc, #92]	; 5cc208 <_ZN7Mission3endEb+0x5fc>
  5cc1a8:	e3a02085 	mov	r2, #133	; 0x85
  5cc1ac:	e3a03001 	mov	r3, #1	; 0x1
  5cc1b0:	e3a00080 	mov	r0, #128	; 0x80
  5cc1b4:	e08f1001 	add	r1, pc, r1
  5cc1b8:	ebf7003b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cc1bc:	e1a08000 	mov	r8, r0
  5cc1c0:	ebfa1332 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  5cc1c4:	e5868000 	str	r8, [r6]
  5cc1c8:	eafffef3 	b	5cbd9c <_ZN7Mission3endEb+0x190>
  5cc1cc:	008b987c 	.word	0x008b987c
  5cc1d0:	00003748 	.word	0x00003748
  5cc1d4:	00001670 	.word	0x00001670
  5cc1d8:	00002858 	.word	0x00002858
  5cc1dc:	0000421c 	.word	0x0000421c
  5cc1e0:	00000fd4 	.word	0x00000fd4
  5cc1e4:	00002a7c 	.word	0x00002a7c
  5cc1e8:	00002c54 	.word	0x00002c54
  5cc1ec:	000047e0 	.word	0x000047e0
  5cc1f0:	000010a4 	.word	0x000010a4
  5cc1f4:	00003998 	.word	0x00003998
  5cc1f8:	00001838 	.word	0x00001838
  5cc1fc:	00786310 	.word	0x00786310
  5cc200:	0078622c 	.word	0x0078622c
  5cc204:	00786188 	.word	0x00786188
  5cc208:	0075ddb0 	.word	0x0075ddb0
