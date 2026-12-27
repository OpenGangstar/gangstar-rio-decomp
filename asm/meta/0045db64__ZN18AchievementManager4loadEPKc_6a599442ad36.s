/* _ZN18AchievementManager4loadEPKc
 * AchievementManager::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16554
 * Address: 0x0045db64  Size: 0x40c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16554
 * Status: analysis listing
 */

0045db64 <_ZN18AchievementManager4loadEPKc>:
  45db64:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45db68:	e59f23d0 	ldr	r2, [pc, #976]	; 45df40 <_ZN18AchievementManager4loadEPKc+0x3dc>
  45db6c:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  45db70:	e59f53cc 	ldr	r5, [pc, #972]	; 45df44 <_ZN18AchievementManager4loadEPKc+0x3e0>
  45db74:	e24dd00c 	sub	sp, sp, #12	; 0xc
  45db78:	e59f73c8 	ldr	r7, [pc, #968]	; 45df48 <_ZN18AchievementManager4loadEPKc+0x3e4>
  45db7c:	e08f5005 	add	r5, pc, r5
  45db80:	e28d3028 	add	r3, sp, #40	; 0x28
  45db84:	e58d200c 	str	r2, [sp, #12]
  45db88:	e2433004 	sub	r3, r3, #4	; 0x4
  45db8c:	e59dc00c 	ldr	ip, [sp, #12]
  45db90:	e1a00003 	mov	r0, r3
  45db94:	e58d3008 	str	r3, [sp, #8]
  45db98:	e28d4018 	add	r4, sp, #24	; 0x18
  45db9c:	e3a02001 	mov	r2, #1	; 0x1
  45dba0:	e2444004 	sub	r4, r4, #4	; 0x4
  45dba4:	e795300c 	ldr	r3, [r5, ip]
  45dba8:	e5933000 	ldr	r3, [r3]
  45dbac:	e58d3444 	str	r3, [sp, #1092]
  45dbb0:	eb0361a0 	bl	536238 <_ZN9ResStreamC1EPKci>
  45dbb4:	e59d1008 	ldr	r1, [sp, #8]
  45dbb8:	e3a02000 	mov	r2, #0	; 0x0
  45dbbc:	e1a00004 	mov	r0, r4
  45dbc0:	eb035da9 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45dbc4:	e1a00004 	mov	r0, r4
  45dbc8:	eb035e06 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dbcc:	e795c007 	ldr	ip, [r5, r7]
  45dbd0:	e59f1374 	ldr	r1, [pc, #884]	; 45df4c <_ZN18AchievementManager4loadEPKc+0x3e8>
  45dbd4:	e3a03002 	mov	r3, #2	; 0x2
  45dbd8:	e3a020af 	mov	r2, #175	; 0xaf
  45dbdc:	e08f1001 	add	r1, pc, r1
  45dbe0:	e1a06000 	mov	r6, r0
  45dbe4:	e1a00280 	lsl	r0, r0, #5
  45dbe8:	e58c6000 	str	r6, [ip]
  45dbec:	e0400106 	sub	r0, r0, r6, lsl #2
  45dbf0:	e2800008 	add	r0, r0, #8	; 0x8
  45dbf4:	ebfcb9ac 	bl	38c2ac <_Z11CustomAllocjPKcii>
  45dbf8:	e3560000 	cmp	r6, #0	; 0x0
  45dbfc:	e3a0301c 	mov	r3, #28	; 0x1c
  45dc00:	e280a008 	add	sl, r0, #8	; 0x8
  45dc04:	e8800048 	stm	r0, {r3, r6}
  45dc08:	0a000009 	beq	45dc34 <_ZN18AchievementManager4loadEPKc+0xd0>
  45dc0c:	e3a02000 	mov	r2, #0	; 0x0
  45dc10:	e1a03002 	mov	r3, r2
  45dc14:	e2822001 	add	r2, r2, #1	; 0x1
  45dc18:	e5803014 	str	r3, [r0, #20]
  45dc1c:	e1560002 	cmp	r6, r2
  45dc20:	e5803018 	str	r3, [r0, #24]
  45dc24:	e580301c 	str	r3, [r0, #28]
  45dc28:	e5803020 	str	r3, [r0, #32]
  45dc2c:	e280001c 	add	r0, r0, #28	; 0x1c
  45dc30:	1afffff7 	bne	45dc14 <_ZN18AchievementManager4loadEPKc+0xb0>
  45dc34:	e7953007 	ldr	r3, [r5, r7]
  45dc38:	e59fb310 	ldr	fp, [pc, #784]	; 45df50 <_ZN18AchievementManager4loadEPKc+0x3ec>
  45dc3c:	e5932000 	ldr	r2, [r3]
  45dc40:	e795300b 	ldr	r3, [r5, fp]
  45dc44:	e3520000 	cmp	r2, #0	; 0x0
  45dc48:	e583a000 	str	sl, [r3]
  45dc4c:	da000014 	ble	45dca4 <_ZN18AchievementManager4loadEPKc+0x140>
  45dc50:	e3a06000 	mov	r6, #0	; 0x0
  45dc54:	e1a08006 	mov	r8, r6
  45dc58:	ea000001 	b	45dc64 <_ZN18AchievementManager4loadEPKc+0x100>
  45dc5c:	e795300b 	ldr	r3, [r5, fp]
  45dc60:	e593a000 	ldr	sl, [r3]
  45dc64:	e1a00004 	mov	r0, r4
  45dc68:	e08a9006 	add	r9, sl, r6
  45dc6c:	eb035ddd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dc70:	e2888001 	add	r8, r8, #1	; 0x1
  45dc74:	e78a0006 	str	r0, [sl, r6]
  45dc78:	e1a00004 	mov	r0, r4
  45dc7c:	eb035dd9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dc80:	e286601c 	add	r6, r6, #28	; 0x1c
  45dc84:	e5890004 	str	r0, [r9, #4]
  45dc88:	e1a00004 	mov	r0, r4
  45dc8c:	eb035dd5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dc90:	e7953007 	ldr	r3, [r5, r7]
  45dc94:	e5890008 	str	r0, [r9, #8]
  45dc98:	e5933000 	ldr	r3, [r3]
  45dc9c:	e1530008 	cmp	r3, r8
  45dca0:	caffffed 	bgt	45dc5c <_ZN18AchievementManager4loadEPKc+0xf8>
  45dca4:	e1a00004 	mov	r0, r4
  45dca8:	e59f72a4 	ldr	r7, [pc, #676]	; 45df54 <_ZN18AchievementManager4loadEPKc+0x3f0>
  45dcac:	eb035dcd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dcb0:	e59f12a0 	ldr	r1, [pc, #672]	; 45df58 <_ZN18AchievementManager4loadEPKc+0x3f4>
  45dcb4:	e3a03002 	mov	r3, #2	; 0x2
  45dcb8:	e3a020b7 	mov	r2, #183	; 0xb7
  45dcbc:	e795c007 	ldr	ip, [r5, r7]
  45dcc0:	e08f1001 	add	r1, pc, r1
  45dcc4:	e1a06000 	mov	r6, r0
  45dcc8:	e0800100 	add	r0, r0, r0, lsl #2
  45dccc:	e2800001 	add	r0, r0, #1	; 0x1
  45dcd0:	e58c6000 	str	r6, [ip]
  45dcd4:	e1a00180 	lsl	r0, r0, #3
  45dcd8:	ebfcb973 	bl	38c2ac <_Z11CustomAllocjPKcii>
  45dcdc:	e3560000 	cmp	r6, #0	; 0x0
  45dce0:	e3a03028 	mov	r3, #40	; 0x28
  45dce4:	e280b008 	add	fp, r0, #8	; 0x8
  45dce8:	e8800048 	stm	r0, {r3, r6}
  45dcec:	0a00000f 	beq	45dd30 <_ZN18AchievementManager4loadEPKc+0x1cc>
  45dcf0:	e3a02000 	mov	r2, #0	; 0x0
  45dcf4:	e1a03002 	mov	r3, r2
  45dcf8:	e2822001 	add	r2, r2, #1	; 0x1
  45dcfc:	e5803008 	str	r3, [r0, #8]
  45dd00:	e1560002 	cmp	r6, r2
  45dd04:	e580300c 	str	r3, [r0, #12]
  45dd08:	e5803010 	str	r3, [r0, #16]
  45dd0c:	e5803014 	str	r3, [r0, #20]
  45dd10:	e5803018 	str	r3, [r0, #24]
  45dd14:	e580301c 	str	r3, [r0, #28]
  45dd18:	e5803020 	str	r3, [r0, #32]
  45dd1c:	e5803024 	str	r3, [r0, #36]
  45dd20:	e5803028 	str	r3, [r0, #40]
  45dd24:	e580302c 	str	r3, [r0, #44]
  45dd28:	e2800028 	add	r0, r0, #40	; 0x28
  45dd2c:	1afffff1 	bne	45dcf8 <_ZN18AchievementManager4loadEPKc+0x194>
  45dd30:	e7953007 	ldr	r3, [r5, r7]
  45dd34:	e59f9220 	ldr	r9, [pc, #544]	; 45df5c <_ZN18AchievementManager4loadEPKc+0x3f8>
  45dd38:	e5932000 	ldr	r2, [r3]
  45dd3c:	e7953009 	ldr	r3, [r5, r9]
  45dd40:	e3520000 	cmp	r2, #0	; 0x0
  45dd44:	e583b000 	str	fp, [r3]
  45dd48:	da000035 	ble	45de24 <_ZN18AchievementManager4loadEPKc+0x2c0>
  45dd4c:	e3a08000 	mov	r8, #0	; 0x0
  45dd50:	e1a0a008 	mov	sl, r8
  45dd54:	e1a00004 	mov	r0, r4
  45dd58:	e08b6008 	add	r6, fp, r8
  45dd5c:	eb035da1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dd60:	e78b0008 	str	r0, [fp, r8]
  45dd64:	e1a00004 	mov	r0, r4
  45dd68:	eb035d9e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dd6c:	e5860004 	str	r0, [r6, #4]
  45dd70:	e1a00004 	mov	r0, r4
  45dd74:	eb035d9b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dd78:	e1a01000 	mov	r1, r0
  45dd7c:	e2860008 	add	r0, r6, #8	; 0x8
  45dd80:	eb0103c0 	bl	49ec88 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11e8>
  45dd84:	e5963008 	ldr	r3, [r6, #8]
  45dd88:	e596200c 	ldr	r2, [r6, #12]
  45dd8c:	e0632002 	rsb	r2, r3, r2
  45dd90:	e1b02122 	lsrs	r2, r2, #2
  45dd94:	0a00000e 	beq	45ddd4 <_ZN18AchievementManager4loadEPKc+0x270>
  45dd98:	e3a02000 	mov	r2, #0	; 0x0
  45dd9c:	e1a0b002 	mov	fp, r2
  45dda0:	e1a00004 	mov	r0, r4
  45dda4:	e88d000c 	stm	sp, {r2, r3}
  45dda8:	eb035d8e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45ddac:	e59d2000 	ldr	r2, [sp]
  45ddb0:	e28bb001 	add	fp, fp, #1	; 0x1
  45ddb4:	e59d3004 	ldr	r3, [sp, #4]
  45ddb8:	e7830102 	str	r0, [r3, r2, lsl #2]
  45ddbc:	e1a0200b 	mov	r2, fp
  45ddc0:	e5963008 	ldr	r3, [r6, #8]
  45ddc4:	e596100c 	ldr	r1, [r6, #12]
  45ddc8:	e0631001 	rsb	r1, r3, r1
  45ddcc:	e15b0141 	cmp	fp, r1, asr #2
  45ddd0:	3afffff2 	bcc	45dda0 <_ZN18AchievementManager4loadEPKc+0x23c>
  45ddd4:	e1a00004 	mov	r0, r4
  45ddd8:	e28aa001 	add	sl, sl, #1	; 0x1
  45dddc:	eb035d81 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dde0:	e2888028 	add	r8, r8, #40	; 0x28
  45dde4:	e5860014 	str	r0, [r6, #20]
  45dde8:	e1a00004 	mov	r0, r4
  45ddec:	eb035d7d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45ddf0:	e5860018 	str	r0, [r6, #24]
  45ddf4:	e1a00004 	mov	r0, r4
  45ddf8:	eb035d7a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45ddfc:	e586001c 	str	r0, [r6, #28]
  45de00:	e1a00004 	mov	r0, r4
  45de04:	eb035d77 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45de08:	e7953007 	ldr	r3, [r5, r7]
  45de0c:	e5860020 	str	r0, [r6, #32]
  45de10:	e5933000 	ldr	r3, [r3]
  45de14:	e153000a 	cmp	r3, sl
  45de18:	c7953009 	ldrgt	r3, [r5, r9]
  45de1c:	c593b000 	ldrgt	fp, [r3]
  45de20:	caffffcb 	bgt	45dd54 <_ZN18AchievementManager4loadEPKc+0x1f0>
  45de24:	e1a00004 	mov	r0, r4
  45de28:	e59f7130 	ldr	r7, [pc, #304]	; 45df60 <_ZN18AchievementManager4loadEPKc+0x3fc>
  45de2c:	eb035d6d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45de30:	e3a03002 	mov	r3, #2	; 0x2
  45de34:	e59f1128 	ldr	r1, [pc, #296]	; 45df64 <_ZN18AchievementManager4loadEPKc+0x400>
  45de38:	e3a020bf 	mov	r2, #191	; 0xbf
  45de3c:	e795c007 	ldr	ip, [r5, r7]
  45de40:	e08f1001 	add	r1, pc, r1
  45de44:	e1a06000 	mov	r6, r0
  45de48:	e0800180 	add	r0, r0, r0, lsl #3
  45de4c:	e58c6000 	str	r6, [ip]
  45de50:	e1a00310 	lsl	r0, r0, r3
  45de54:	e2800008 	add	r0, r0, #8	; 0x8
  45de58:	ebfcb913 	bl	38c2ac <_Z11CustomAllocjPKcii>
  45de5c:	e3560000 	cmp	r6, #0	; 0x0
  45de60:	e3a03024 	mov	r3, #36	; 0x24
  45de64:	e2808008 	add	r8, r0, #8	; 0x8
  45de68:	e8800048 	stm	r0, {r3, r6}
  45de6c:	0a000007 	beq	45de90 <_ZN18AchievementManager4loadEPKc+0x32c>
  45de70:	e1a09008 	mov	r9, r8
  45de74:	e3a0a000 	mov	sl, #0	; 0x0
  45de78:	e1a00009 	mov	r0, r9
  45de7c:	e28aa001 	add	sl, sl, #1	; 0x1
  45de80:	ebfffea4 	bl	45d918 <_ZN18AchievementManager4StatC1Ev>
  45de84:	e156000a 	cmp	r6, sl
  45de88:	e2899024 	add	r9, r9, #36	; 0x24
  45de8c:	1afffff9 	bne	45de78 <_ZN18AchievementManager4loadEPKc+0x314>
  45de90:	e7953007 	ldr	r3, [r5, r7]
  45de94:	e59fb0cc 	ldr	fp, [pc, #204]	; 45df68 <_ZN18AchievementManager4loadEPKc+0x404>
  45de98:	e5932000 	ldr	r2, [r3]
  45de9c:	e795300b 	ldr	r3, [r5, fp]
  45dea0:	e3520000 	cmp	r2, #0	; 0x0
  45dea4:	e5838000 	str	r8, [r3]
  45dea8:	da000014 	ble	45df00 <_ZN18AchievementManager4loadEPKc+0x39c>
  45deac:	e3a06000 	mov	r6, #0	; 0x0
  45deb0:	e1a0a006 	mov	sl, r6
  45deb4:	ea000001 	b	45dec0 <_ZN18AchievementManager4loadEPKc+0x35c>
  45deb8:	e795300b 	ldr	r3, [r5, fp]
  45debc:	e5938000 	ldr	r8, [r3]
  45dec0:	e1a00004 	mov	r0, r4
  45dec4:	e0889006 	add	r9, r8, r6
  45dec8:	eb035d46 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45decc:	e28aa001 	add	sl, sl, #1	; 0x1
  45ded0:	e7880006 	str	r0, [r8, r6]
  45ded4:	e1a00004 	mov	r0, r4
  45ded8:	eb035d42 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45dedc:	e2866024 	add	r6, r6, #36	; 0x24
  45dee0:	e5890004 	str	r0, [r9, #4]
  45dee4:	e1a00004 	mov	r0, r4
  45dee8:	eb035d3e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  45deec:	e7953007 	ldr	r3, [r5, r7]
  45def0:	e5890008 	str	r0, [r9, #8]
  45def4:	e5933000 	ldr	r3, [r3]
  45def8:	e153000a 	cmp	r3, sl
  45defc:	caffffed 	bgt	45deb8 <_ZN18AchievementManager4loadEPKc+0x354>
  45df00:	e59f3064 	ldr	r3, [pc, #100]	; 45df6c <_ZN18AchievementManager4loadEPKc+0x408>
  45df04:	e59d0008 	ldr	r0, [sp, #8]
  45df08:	e7953003 	ldr	r3, [r5, r3]
  45df0c:	e2833008 	add	r3, r3, #8	; 0x8
  45df10:	e58d3014 	str	r3, [sp, #20]
  45df14:	eb0360fa 	bl	536304 <_ZN9ResStreamD1Ev>
  45df18:	e59d200c 	ldr	r2, [sp, #12]
  45df1c:	e7953002 	ldr	r3, [r5, r2]
  45df20:	e59d2444 	ldr	r2, [sp, #1092]
  45df24:	e5933000 	ldr	r3, [r3]
  45df28:	e1520003 	cmp	r2, r3
  45df2c:	1a000002 	bne	45df3c <_ZN18AchievementManager4loadEPKc+0x3d8>
  45df30:	e28dd04c 	add	sp, sp, #76	; 0x4c
  45df34:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45df38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45df3c:	ebfc4aba 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45df40:	00004038 	.word	0x00004038
  45df44:	00a27928 	.word	0x00a27928
  45df48:	00001a60 	.word	0x00001a60
  45df4c:	008d9d98 	.word	0x008d9d98
  45df50:	00002620 	.word	0x00002620
  45df54:	000024b8 	.word	0x000024b8
  45df58:	008d9cb4 	.word	0x008d9cb4
  45df5c:	00003c14 	.word	0x00003c14
  45df60:	000048f4 	.word	0x000048f4
  45df64:	008d9b34 	.word	0x008d9b34
  45df68:	00002504 	.word	0x00002504
  45df6c:	00003058 	.word	0x00003058
