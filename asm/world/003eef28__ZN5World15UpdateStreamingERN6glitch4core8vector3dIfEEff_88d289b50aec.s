/* _ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff
 * World::UpdateStreaming(glitch::core::vector3d<float>&, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2376
 * Address: 0x003eef28  Size: 0xac4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 2376
 * Status: analysis listing
 */

003eef28 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff>:
  3eef28:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3eef2c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3eef30:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  3eef34:	e59f4540 	ldr	r4, [pc, #1344]	; 3ef47c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x554>
  3eef38:	e1a06000 	mov	r6, r0
  3eef3c:	e58d2014 	str	r2, [sp, #20]
  3eef40:	e1a05001 	mov	r5, r1
  3eef44:	e5d020c1 	ldrb	r2, [r0, #193]
  3eef48:	e08f4004 	add	r4, pc, r4
  3eef4c:	e58d301c 	str	r3, [sp, #28]
  3eef50:	e3520000 	cmp	r2, #0	; 0x0
  3eef54:	1a00016d 	bne	3ef510 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5e8>
  3eef58:	e59f0544 	ldr	r0, [pc, #1348]	; 3ef4a4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x57c>
  3eef5c:	e58d0018 	str	r0, [sp, #24]
  3eef60:	e59fa518 	ldr	sl, [pc, #1304]	; 3ef480 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x558>
  3eef64:	ed958a00 	flds	s16, [r5]
  3eef68:	edd58a01 	flds	s17, [r5, #4]
  3eef6c:	ed959a02 	flds	s18, [r5, #8]
  3eef70:	e794300a 	ldr	r3, [r4, sl]
  3eef74:	e5933000 	ldr	r3, [r3]
  3eef78:	e1a00003 	mov	r0, r3
  3eef7c:	e5933000 	ldr	r3, [r3]
  3eef80:	e1a0e00f 	mov	lr, pc
  3eef84:	e593f184 	ldr	pc, [r3, #388]
  3eef88:	e3500000 	cmp	r0, #0	; 0x0
  3eef8c:	1a000102 	bne	3ef39c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x474>
  3eef90:	e2868030 	add	r8, r6, #48	; 0x30
  3eef94:	e1a00008 	mov	r0, r8
  3eef98:	eb1430a9 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3eef9c:	e5963068 	ldr	r3, [r6, #104]
  3eefa0:	e5962078 	ldr	r2, [r6, #120]
  3eefa4:	e1520003 	cmp	r2, r3
  3eefa8:	0a00001e 	beq	3ef028 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x100>
  3eefac:	e28d7098 	add	r7, sp, #152	; 0x98
  3eefb0:	ea000009 	b	3eefdc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0xb4>
  3eefb4:	e5953010 	ldr	r3, [r5, #16]
  3eefb8:	e1a01007 	mov	r1, r7
  3eefbc:	e593000c 	ldr	r0, [r3, #12]
  3eefc0:	e58d5098 	str	r5, [sp, #152]
  3eefc4:	e28000c4 	add	r0, r0, #196	; 0xc4
  3eefc8:	eb00515f 	bl	40354c <_ZNSt5dequeIP11SSegmentExtSaIS1_EE9push_backERKS1_>
  3eefcc:	e5963068 	ldr	r3, [r6, #104]
  3eefd0:	e5962078 	ldr	r2, [r6, #120]
  3eefd4:	e1520003 	cmp	r2, r3
  3eefd8:	0a000012 	beq	3ef028 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x100>
  3eefdc:	e5962070 	ldr	r2, [r6, #112]
  3eefe0:	e2831004 	add	r1, r3, #4	; 0x4
  3eefe4:	e5935000 	ldr	r5, [r3]
  3eefe8:	e2422004 	sub	r2, r2, #4	; 0x4
  3eefec:	e1530002 	cmp	r3, r2
  3eeff0:	15861068 	strne	r1, [r6, #104]
  3eeff4:	1affffee 	bne	3eefb4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x8c>
  3eeff8:	e596006c 	ldr	r0, [r6, #108]
  3eeffc:	e3a01000 	mov	r1, #0	; 0x0
  3ef000:	ebfe74de 	bl	38c380 <_Z10CustomFreePvi>
  3ef004:	e5963074 	ldr	r3, [r6, #116]
  3ef008:	e2832004 	add	r2, r3, #4	; 0x4
  3ef00c:	e5862074 	str	r2, [r6, #116]
  3ef010:	e5933004 	ldr	r3, [r3, #4]
  3ef014:	e2832c02 	add	r2, r3, #512	; 0x200
  3ef018:	e5862070 	str	r2, [r6, #112]
  3ef01c:	e5863068 	str	r3, [r6, #104]
  3ef020:	e586306c 	str	r3, [r6, #108]
  3ef024:	eaffffe2 	b	3eefb4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x8c>
  3ef028:	e5963090 	ldr	r3, [r6, #144]
  3ef02c:	e59620a0 	ldr	r2, [r6, #160]
  3ef030:	e1520003 	cmp	r2, r3
  3ef034:	0a000020 	beq	3ef0bc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x194>
  3ef038:	e2869090 	add	r9, r6, #144	; 0x90
  3ef03c:	e28d7094 	add	r7, sp, #148	; 0x94
  3ef040:	ea000009 	b	3ef06c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x144>
  3ef044:	e5953010 	ldr	r3, [r5, #16]
  3ef048:	e1a01007 	mov	r1, r7
  3ef04c:	e593000c 	ldr	r0, [r3, #12]
  3ef050:	e58d5094 	str	r5, [sp, #148]
  3ef054:	e28000ec 	add	r0, r0, #236	; 0xec
  3ef058:	eb00513b 	bl	40354c <_ZNSt5dequeIP11SSegmentExtSaIS1_EE9push_backERKS1_>
  3ef05c:	e5963090 	ldr	r3, [r6, #144]
  3ef060:	e59620a0 	ldr	r2, [r6, #160]
  3ef064:	e1520003 	cmp	r2, r3
  3ef068:	0a000013 	beq	3ef0bc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x194>
  3ef06c:	e5962098 	ldr	r2, [r6, #152]
  3ef070:	e2831004 	add	r1, r3, #4	; 0x4
  3ef074:	e5935000 	ldr	r5, [r3]
  3ef078:	e2422004 	sub	r2, r2, #4	; 0x4
  3ef07c:	e1530002 	cmp	r3, r2
  3ef080:	15861090 	strne	r1, [r6, #144]
  3ef084:	1affffee 	bne	3ef044 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x11c>
  3ef088:	e596b094 	ldr	fp, [r6, #148]
  3ef08c:	e3a00004 	mov	r0, #4	; 0x4
  3ef090:	ebfe69ac 	bl	389748 <_ZSt16__deque_buf_sizej>
  3ef094:	e3a01000 	mov	r1, #0	; 0x0
  3ef098:	e1a0000b 	mov	r0, fp
  3ef09c:	ebfe74b7 	bl	38c380 <_Z10CustomFreePvi>
  3ef0a0:	e596109c 	ldr	r1, [r6, #156]
  3ef0a4:	e1a00009 	mov	r0, r9
  3ef0a8:	e2811004 	add	r1, r1, #4	; 0x4
  3ef0ac:	eb008153 	bl	40f600 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_E11_M_set_nodeEPS3_>
  3ef0b0:	e5963094 	ldr	r3, [r6, #148]
  3ef0b4:	e5863090 	str	r3, [r6, #144]
  3ef0b8:	eaffffe1 	b	3ef044 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x11c>
  3ef0bc:	e1a00008 	mov	r0, r8
  3ef0c0:	eb143067 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3ef0c4:	eddf7ae6 	flds	s15, [pc, #920]
  3ef0c8:	eeb48ae7 	fcmpes	s16, s15
  3ef0cc:	e596801c 	ldr	r8, [r6, #28]
  3ef0d0:	e2883f4f 	add	r3, r8, #316	; 0x13c
  3ef0d4:	eef1fa10 	fmstat
  3ef0d8:	ba000003 	blt	3ef0ec <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x1c4>
  3ef0dc:	eddf7ae1 	flds	s15, [pc, #900]
  3ef0e0:	eeb48ae7 	fcmpes	s16, s15
  3ef0e4:	eef1fa10 	fmstat
  3ef0e8:	9a000099 	bls	3ef354 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x42c>
  3ef0ec:	e3a02001 	mov	r2, #1	; 0x1
  3ef0f0:	e3520000 	cmp	r2, #0	; 0x0
  3ef0f4:	e596b020 	ldr	fp, [r6, #32]
  3ef0f8:	0a00008e 	beq	3ef338 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x410>
  3ef0fc:	e053b00b 	subs	fp, r3, fp
  3ef100:	13a0b001 	movne	fp, #1	; 0x1
  3ef104:	e1a05008 	mov	r5, r8
  3ef108:	e5863020 	str	r3, [r6, #32]
  3ef10c:	e1a08003 	mov	r8, r3
  3ef110:	e3a03000 	mov	r3, #0	; 0x0
  3ef114:	e5c630c0 	strb	r3, [r6, #192]
  3ef118:	e1a00005 	mov	r0, r5
  3ef11c:	ebfff78e 	bl	3ecf5c <_ZN9WorldPart6RemoveEv>
  3ef120:	e5953024 	ldr	r3, [r5, #36]
  3ef124:	e3530000 	cmp	r3, #0	; 0x0
  3ef128:	0a00003d 	beq	3ef224 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x2fc>
  3ef12c:	e35b0000 	cmp	fp, #0	; 0x0
  3ef130:	0a00003b 	beq	3ef224 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x2fc>
  3ef134:	e59f3348 	ldr	r3, [pc, #840]	; 3ef484 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x55c>
  3ef138:	e3076abc 	movw	r6, #31420	; 0x7abc
  3ef13c:	e3406001 	movt	r6, #1	; 0x1
  3ef140:	e59f7360 	ldr	r7, [pc, #864]	; 3ef4a8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x580>
  3ef144:	e08f3003 	add	r3, pc, r3
  3ef148:	e58d3008 	str	r3, [sp, #8]
  3ef14c:	e59f3334 	ldr	r3, [pc, #820]	; 3ef488 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x560>
  3ef150:	e1a09008 	mov	r9, r8
  3ef154:	e08f3003 	add	r3, pc, r3
  3ef158:	e58d3020 	str	r3, [sp, #32]
  3ef15c:	e59f3328 	ldr	r3, [pc, #808]	; 3ef48c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x564>
  3ef160:	e08f3003 	add	r3, pc, r3
  3ef164:	e58d3024 	str	r3, [sp, #36]
  3ef168:	ea000010 	b	3ef1b0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x288>
  3ef16c:	e5d3825d 	ldrb	r8, [r3, #605]
  3ef170:	ebfe609f 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3ef174:	e3580000 	cmp	r8, #0	; 0x0
  3ef178:	1a000019 	bne	3ef1e4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x2bc>
  3ef17c:	e7943007 	ldr	r3, [r4, r7]
  3ef180:	e5933000 	ldr	r3, [r3]
  3ef184:	e7933006 	ldr	r3, [r3, r6]
  3ef188:	e1a00003 	mov	r0, r3
  3ef18c:	e5933000 	ldr	r3, [r3]
  3ef190:	e1a0e00f 	mov	lr, pc
  3ef194:	e593f038 	ldr	pc, [r3, #56]
  3ef198:	e1a01008 	mov	r1, r8
  3ef19c:	e5903000 	ldr	r3, [r0]
  3ef1a0:	e1a0e00f 	mov	lr, pc
  3ef1a4:	e593f00c 	ldr	pc, [r3, #12]
  3ef1a8:	e1a00008 	mov	r0, r8
  3ef1ac:	eb142fb2 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  3ef1b0:	e5953020 	ldr	r3, [r5, #32]
  3ef1b4:	e3530000 	cmp	r3, #0	; 0x0
  3ef1b8:	1affffeb 	bne	3ef16c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x244>
  3ef1bc:	e59d2020 	ldr	r2, [sp, #32]
  3ef1c0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef1c4:	e59d3024 	ldr	r3, [sp, #36]
  3ef1c8:	e59d0008 	ldr	r0, [sp, #8]
  3ef1cc:	ebfe086b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef1d0:	e5953020 	ldr	r3, [r5, #32]
  3ef1d4:	e5d3825d 	ldrb	r8, [r3, #605]
  3ef1d8:	ebfe6085 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3ef1dc:	e3580000 	cmp	r8, #0	; 0x0
  3ef1e0:	0affffe5 	beq	3ef17c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x254>
  3ef1e4:	e5953024 	ldr	r3, [r5, #36]
  3ef1e8:	e1a08009 	mov	r8, r9
  3ef1ec:	e3530000 	cmp	r3, #0	; 0x0
  3ef1f0:	0a00015b 	beq	3ef764 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x83c>
  3ef1f4:	e1a00003 	mov	r0, r3
  3ef1f8:	e5933000 	ldr	r3, [r3]
  3ef1fc:	e1a0e00f 	mov	lr, pc
  3ef200:	e593f07c 	ldr	pc, [r3, #124]
  3ef204:	e5953020 	ldr	r3, [r5, #32]
  3ef208:	e3530000 	cmp	r3, #0	; 0x0
  3ef20c:	0a00014a 	beq	3ef73c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x814>
  3ef210:	e1a00003 	mov	r0, r3
  3ef214:	e3a01000 	mov	r1, #0	; 0x0
  3ef218:	e5933000 	ldr	r3, [r3]
  3ef21c:	e1a0e00f 	mov	lr, pc
  3ef220:	e593f098 	ldr	pc, [r3, #152]
  3ef224:	e5983024 	ldr	r3, [r8, #36]
  3ef228:	e3530000 	cmp	r3, #0	; 0x0
  3ef22c:	0a000038 	beq	3ef314 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x3ec>
  3ef230:	e794700a 	ldr	r7, [r4, sl]
  3ef234:	e28d6088 	add	r6, sp, #136	; 0x88
  3ef238:	e1a00006 	mov	r0, r6
  3ef23c:	e28d507c 	add	r5, sp, #124	; 0x7c
  3ef240:	e5973000 	ldr	r3, [r7]
  3ef244:	e1a01003 	mov	r1, r3
  3ef248:	e5933000 	ldr	r3, [r3]
  3ef24c:	e1a0e00f 	mov	lr, pc
  3ef250:	e593f0a4 	ldr	pc, [r3, #164]
  3ef254:	e1a00005 	mov	r0, r5
  3ef258:	eddd7a22 	flds	s15, [sp, #136]
  3ef25c:	edcd7a1f 	fsts	s15, [sp, #124]
  3ef260:	eddd7a23 	flds	s15, [sp, #140]
  3ef264:	edcd7a20 	fsts	s15, [sp, #128]
  3ef268:	eddd7a24 	flds	s15, [sp, #144]
  3ef26c:	edcd7a21 	fsts	s15, [sp, #132]
  3ef270:	eb001558 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3ef274:	e5973000 	ldr	r3, [r7]
  3ef278:	ed8d8a1c 	fsts	s16, [sp, #112]
  3ef27c:	edcd8a1d 	fsts	s17, [sp, #116]
  3ef280:	ed8d9a1e 	fsts	s18, [sp, #120]
  3ef284:	e5932884 	ldr	r2, [r3, #2180]
  3ef288:	e3520000 	cmp	r2, #0	; 0x0
  3ef28c:	0a000009 	beq	3ef2b8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x390>
  3ef290:	e30028b8 	movw	r2, #2232	; 0x8b8
  3ef294:	e18300d2 	ldrd	r0, [r3, r2]
  3ef298:	e1cd00f8 	strd	r0, [sp, #8]
  3ef29c:	e3a00c01 	mov	r0, #256	; 0x100
  3ef2a0:	e1cd20d8 	ldrd	r2, [sp, #8]
  3ef2a4:	e3a01000 	mov	r1, #0	; 0x0
  3ef2a8:	e0022000 	and	r2, r2, r0
  3ef2ac:	e0033001 	and	r3, r3, r1
  3ef2b0:	e3520c01 	cmp	r2, #256	; 0x100
  3ef2b4:	0a0000c0 	beq	3ef5bc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x694>
  3ef2b8:	ed9d8a05 	flds	s16, [sp, #20]
  3ef2bc:	e5983024 	ldr	r3, [r8, #36]
  3ef2c0:	e3530000 	cmp	r3, #0	; 0x0
  3ef2c4:	0a000152 	beq	3ef814 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x8ec>
  3ef2c8:	e59330d8 	ldr	r3, [r3, #216]
  3ef2cc:	e3530000 	cmp	r3, #0	; 0x0
  3ef2d0:	0a00016e 	beq	3ef890 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x968>
  3ef2d4:	e35b0000 	cmp	fp, #0	; 0x0
  3ef2d8:	1a00012b 	bne	3ef78c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x864>
  3ef2dc:	eeb77a00 	fconsts	s14, #112
  3ef2e0:	e59fc1a8 	ldr	ip, [pc, #424]	; 3ef490 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x568>
  3ef2e4:	e1a00008 	mov	r0, r8
  3ef2e8:	ee182a10 	fmrs	r2, s16
  3ef2ec:	e59d301c 	ldr	r3, [sp, #28]
  3ef2f0:	e28d1070 	add	r1, sp, #112	; 0x70
  3ef2f4:	e794c00c 	ldr	ip, [r4, ip]
  3ef2f8:	eddc7a00 	flds	s15, [ip]
  3ef2fc:	eef47ac7 	fcmpes	s15, s14
  3ef300:	eef1fa10 	fmstat
  3ef304:	5ef07a47 	fcpyspl	s15, s14
  3ef308:	ee677a88 	fmuls	s15, s15, s16
  3ef30c:	edcd7a00 	fsts	s15, [sp]
  3ef310:	ebfff971 	bl	3ed8dc <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff>
  3ef314:	e59d0018 	ldr	r0, [sp, #24]
  3ef318:	e3a02000 	mov	r2, #0	; 0x0
  3ef31c:	e7943000 	ldr	r3, [r4, r0]
  3ef320:	e5c32000 	strb	r2, [r3]
  3ef324:	eb022582 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  3ef328:	eb022aa3 	bl	479dbc <_ZN21CStreamTextureManager6UpdateEv>
  3ef32c:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  3ef330:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3ef334:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ef338:	e1a05003 	mov	r5, r3
  3ef33c:	e058b00b 	subs	fp, r8, fp
  3ef340:	13a0b001 	movne	fp, #1	; 0x1
  3ef344:	e3a03001 	mov	r3, #1	; 0x1
  3ef348:	e5868020 	str	r8, [r6, #32]
  3ef34c:	e5c630c0 	strb	r3, [r6, #192]
  3ef350:	eaffff70 	b	3ef118 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x1f0>
  3ef354:	eddf7a44 	flds	s15, [pc, #272]
  3ef358:	eef48ae7 	fcmpes	s17, s15
  3ef35c:	eef1fa10 	fmstat
  3ef360:	baffff61 	blt	3ef0ec <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x1c4>
  3ef364:	eddf7a41 	flds	s15, [pc, #260]
  3ef368:	eef48ae7 	fcmpes	s17, s15
  3ef36c:	eef1fa10 	fmstat
  3ef370:	8affff5d 	bhi	3ef0ec <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x1c4>
  3ef374:	eddf7a3e 	flds	s15, [pc, #248]
  3ef378:	eeb49ae7 	fcmpes	s18, s15
  3ef37c:	eef1fa10 	fmstat
  3ef380:	baffff59 	blt	3ef0ec <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x1c4>
  3ef384:	eddf7a3b 	flds	s15, [pc, #236]
  3ef388:	eeb49ae7 	fcmpes	s18, s15
  3ef38c:	eef1fa10 	fmstat
  3ef390:	93a02000 	movls	r2, #0	; 0x0
  3ef394:	83a02001 	movhi	r2, #1	; 0x1
  3ef398:	eaffff54 	b	3ef0f0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x1c8>
  3ef39c:	e59f2104 	ldr	r2, [pc, #260]	; 3ef4a8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x580>
  3ef3a0:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ef3a4:	e3403001 	movt	r3, #1	; 0x1
  3ef3a8:	e7942002 	ldr	r2, [r4, r2]
  3ef3ac:	e5922000 	ldr	r2, [r2]
  3ef3b0:	e7923003 	ldr	r3, [r2, r3]
  3ef3b4:	e5933018 	ldr	r3, [r3, #24]
  3ef3b8:	e59370d8 	ldr	r7, [r3, #216]
  3ef3bc:	e3570000 	cmp	r7, #0	; 0x0
  3ef3c0:	0a000153 	beq	3ef914 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x9ec>
  3ef3c4:	e5973000 	ldr	r3, [r7]
  3ef3c8:	e3a01001 	mov	r1, #1	; 0x1
  3ef3cc:	e513000c 	ldr	r0, [r3, #-12]
  3ef3d0:	e2800004 	add	r0, r0, #4	; 0x4
  3ef3d4:	e0870000 	add	r0, r7, r0
  3ef3d8:	ebfe5e18 	bl	386c40 <__aeabi_uwrite8+0x610>
  3ef3dc:	e5973000 	ldr	r3, [r7]
  3ef3e0:	e1a00007 	mov	r0, r7
  3ef3e4:	e1a0e00f 	mov	lr, pc
  3ef3e8:	e593f104 	ldr	pc, [r3, #260]
  3ef3ec:	edd57a02 	flds	s15, [r5, #8]
  3ef3f0:	ed957a00 	flds	s14, [r5]
  3ef3f4:	edd05a00 	flds	s11, [r0]
  3ef3f8:	edd06a01 	flds	s13, [r0, #4]
  3ef3fc:	ed906a02 	flds	s12, [r0, #8]
  3ef400:	ee357ac7 	fsubs	s14, s11, s14
  3ef404:	e28d0088 	add	r0, sp, #136	; 0x88
  3ef408:	ee366a67 	fsubs	s12, s12, s15
  3ef40c:	edd57a01 	flds	s15, [r5, #4]
  3ef410:	ed8d7a22 	fsts	s14, [sp, #136]
  3ef414:	ee767ae7 	fsubs	s15, s13, s15
  3ef418:	ed8d6a24 	fsts	s12, [sp, #144]
  3ef41c:	edcd7a23 	fsts	s15, [sp, #140]
  3ef420:	eb0014ec 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3ef424:	e59f30d4 	ldr	r3, [pc, #212]	; 3ef500 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5d8>
  3ef428:	ed9d7a24 	flds	s14, [sp, #144]
  3ef42c:	e5972000 	ldr	r2, [r7]
  3ef430:	e7943003 	ldr	r3, [r4, r3]
  3ef434:	e512000c 	ldr	r0, [r2, #-12]
  3ef438:	e5933000 	ldr	r3, [r3]
  3ef43c:	edd37a33 	flds	s15, [r3, #204]
  3ef440:	eef87ae7 	fsitos	s15, s15
  3ef444:	e0870000 	add	r0, r7, r0
  3ef448:	ee079a87 	fmacs	s18, s15, s14
  3ef44c:	ed9d7a22 	flds	s14, [sp, #136]
  3ef450:	ee078a87 	fmacs	s16, s15, s14
  3ef454:	ed9d7a23 	flds	s14, [sp, #140]
  3ef458:	ee478a87 	fmacs	s17, s15, s14
  3ef45c:	ebfe685e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ef460:	eafffeca 	b	3eef90 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x68>
  3ef464:	c7c3b70a 	.word	0xc7c3b70a
  3ef468:	47c3b70a 	.word	0x47c3b70a
  3ef46c:	c7d0efdc 	.word	0xc7d0efdc
  3ef470:	47c5318a 	.word	0x47c5318a
  3ef474:	c7c35000 	.word	0xc7c35000
  3ef478:	47c35000 	.word	0x47c35000
  3ef47c:	00a9655c 	.word	0x00a9655c
  3ef480:	00003748 	.word	0x00003748
  3ef484:	0093ac50 	.word	0x0093ac50
  3ef488:	00943a60 	.word	0x00943a60
  3ef48c:	0093ac70 	.word	0x0093ac70
  3ef490:	00003104 	.word	0x00003104
  3ef494:	000027cc 	.word	0x000027cc
  3ef498:	0093a818 	.word	0x0093a818
  3ef49c:	00943634 	.word	0x00943634
  3ef4a0:	0093a84c 	.word	0x0093a84c
  3ef4a4:	000013e4 	.word	0x000013e4
  3ef4a8:	000047e0 	.word	0x000047e0
  3ef4ac:	0093a648 	.word	0x0093a648
  3ef4b0:	00943464 	.word	0x00943464
  3ef4b4:	0093a67c 	.word	0x0093a67c
  3ef4b8:	0093a620 	.word	0x0093a620
  3ef4bc:	0094358c 	.word	0x0094358c
  3ef4c0:	0093a654 	.word	0x0093a654
  3ef4c4:	0093a570 	.word	0x0093a570
  3ef4c8:	009434dc 	.word	0x009434dc
  3ef4cc:	0093a5a4 	.word	0x0093a5a4
  3ef4d0:	0093a548 	.word	0x0093a548
  3ef4d4:	00943364 	.word	0x00943364
  3ef4d8:	0093a57c 	.word	0x0093a57c
  3ef4dc:	0093a51c 	.word	0x0093a51c
  3ef4e0:	00943428 	.word	0x00943428
  3ef4e4:	0093a550 	.word	0x0093a550
  3ef4e8:	0093a498 	.word	0x0093a498
  3ef4ec:	0093f718 	.word	0x0093f718
  3ef4f0:	0093a4cc 	.word	0x0093a4cc
  3ef4f4:	0093a470 	.word	0x0093a470
  3ef4f8:	0094337c 	.word	0x0094337c
  3ef4fc:	0093a4a4 	.word	0x0093a4a4
  3ef500:	000019f8 	.word	0x000019f8
  3ef504:	0093a3c0 	.word	0x0093a3c0
  3ef508:	009431dc 	.word	0x009431dc
  3ef50c:	0093a3f4 	.word	0x0093a3f4
  3ef510:	e51fa084 	ldr	sl, [pc, #-132]	; 3ef494 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x56c>
  3ef514:	ebfe85c1 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ef518:	e3a01001 	mov	r1, #1	; 0x1
  3ef51c:	eb05a4b3 	bl	5587f0 <_ZN13ScriptManager16WaitForStreamingEb>
  3ef520:	e794700a 	ldr	r7, [r4, sl]
  3ef524:	e5973000 	ldr	r3, [r7]
  3ef528:	e3530000 	cmp	r3, #0	; 0x0
  3ef52c:	0a0000ee 	beq	3ef8ec <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x9c4>
  3ef530:	e5931008 	ldr	r1, [r3, #8]
  3ef534:	e3510000 	cmp	r1, #0	; 0x0
  3ef538:	0a0000fe 	beq	3ef938 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0xa10>
  3ef53c:	e596701c 	ldr	r7, [r6, #28]
  3ef540:	e2878f4f 	add	r8, r7, #316	; 0x13c
  3ef544:	e58d808c 	str	r8, [sp, #140]
  3ef548:	e58d7088 	str	r7, [sp, #136]
  3ef54c:	e5970020 	ldr	r0, [r7, #32]
  3ef550:	e3500000 	cmp	r0, #0	; 0x0
  3ef554:	0a00011a 	beq	3ef9c4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0xa9c>
  3ef558:	e794100a 	ldr	r1, [r4, sl]
  3ef55c:	eb003a31 	bl	3fde28 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE18reinitVertexBufferERKN5boost13intrusive_ptrINS_5video7IBufferEEE>
  3ef560:	e5980020 	ldr	r0, [r8, #32]
  3ef564:	e3500000 	cmp	r0, #0	; 0x0
  3ef568:	1a000008 	bne	3ef590 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x668>
  3ef56c:	e51f00dc 	ldr	r0, [pc, #-220]	; 3ef498 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x570>
  3ef570:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef574:	e51f20e0 	ldr	r2, [pc, #-224]	; 3ef49c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x574>
  3ef578:	e51f30e0 	ldr	r3, [pc, #-224]	; 3ef4a0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x578>
  3ef57c:	e08f0000 	add	r0, pc, r0
  3ef580:	e08f2002 	add	r2, pc, r2
  3ef584:	e08f3003 	add	r3, pc, r3
  3ef588:	ebfe077c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef58c:	e5980020 	ldr	r0, [r8, #32]
  3ef590:	e51f10f4 	ldr	r1, [pc, #-244]	; 3ef4a4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x57c>
  3ef594:	e58d1018 	str	r1, [sp, #24]
  3ef598:	e794100a 	ldr	r1, [r4, sl]
  3ef59c:	eb003a21 	bl	3fde28 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE18reinitVertexBufferERKN5boost13intrusive_ptrINS_5video7IBufferEEE>
  3ef5a0:	e59d2018 	ldr	r2, [sp, #24]
  3ef5a4:	e7943002 	ldr	r3, [r4, r2]
  3ef5a8:	e3a02000 	mov	r2, #0	; 0x0
  3ef5ac:	e5c620c1 	strb	r2, [r6, #193]
  3ef5b0:	e2822001 	add	r2, r2, #1	; 0x1
  3ef5b4:	e5c32000 	strb	r2, [r3]
  3ef5b8:	eafffe68 	b	3eef60 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x38>
  3ef5bc:	e3530000 	cmp	r3, #0	; 0x0
  3ef5c0:	1affff3c 	bne	3ef2b8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x390>
  3ef5c4:	e51f30cc 	ldr	r3, [pc, #-204]	; 3ef500 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5d8>
  3ef5c8:	e7947003 	ldr	r7, [r4, r3]
  3ef5cc:	e5973000 	ldr	r3, [r7]
  3ef5d0:	edd37a34 	flds	s15, [r3, #208]
  3ef5d4:	eef57ac0 	fcmpezs	s15
  3ef5d8:	eef1fa10 	fmstat
  3ef5dc:	da000010 	ble	3ef624 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x6fc>
  3ef5e0:	ee172a90 	fmrs	r2, s15
  3ef5e4:	e28d0064 	add	r0, sp, #100	; 0x64
  3ef5e8:	e1a01006 	mov	r1, r6
  3ef5ec:	eb001492 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3ef5f0:	ed9d7a1c 	flds	s14, [sp, #112]
  3ef5f4:	eddd7a19 	flds	s15, [sp, #100]
  3ef5f8:	ee777a27 	fadds	s15, s14, s15
  3ef5fc:	eddd6a1d 	flds	s13, [sp, #116]
  3ef600:	ed9d7a1a 	flds	s14, [sp, #104]
  3ef604:	e5973000 	ldr	r3, [r7]
  3ef608:	ee367a87 	fadds	s14, s13, s14
  3ef60c:	edcd7a1c 	fsts	s15, [sp, #112]
  3ef610:	eddd6a1e 	flds	s13, [sp, #120]
  3ef614:	eddd7a1b 	flds	s15, [sp, #108]
  3ef618:	ee767aa7 	fadds	s15, s13, s15
  3ef61c:	ed8d7a1d 	fsts	s14, [sp, #116]
  3ef620:	edcd7a1e 	fsts	s15, [sp, #120]
  3ef624:	e1a00006 	mov	r0, r6
  3ef628:	edd38a37 	flds	s17, [r3, #220]
  3ef62c:	ed939a36 	flds	s18, [r3, #216]
  3ef630:	e59360e0 	ldr	r6, [r3, #224]
  3ef634:	eb001cea 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3ef638:	eef88ae8 	fsitos	s17, s17
  3ef63c:	ee080a10 	fmsr	s16, r0
  3ef640:	eef48ac8 	fcmpes	s17, s16
  3ef644:	eef1fa10 	fmstat
  3ef648:	5a000056 	bpl	3ef7a8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x880>
  3ef64c:	e51f21ac 	ldr	r2, [pc, #-428]	; 3ef4a8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x580>
  3ef650:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ef654:	e3403001 	movt	r3, #1	; 0x1
  3ef658:	e7942002 	ldr	r2, [r4, r2]
  3ef65c:	e5922000 	ldr	r2, [r2]
  3ef660:	e7923003 	ldr	r3, [r2, r3]
  3ef664:	e5937018 	ldr	r7, [r3, #24]
  3ef668:	e59710d8 	ldr	r1, [r7, #216]
  3ef66c:	e3510000 	cmp	r1, #0	; 0x0
  3ef670:	0a00004c 	beq	3ef7a8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x880>
  3ef674:	e28da058 	add	sl, sp, #88	; 0x58
  3ef678:	e1a0000a 	mov	r0, sl
  3ef67c:	eb0aa497 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3ef680:	e59730d8 	ldr	r3, [r7, #216]
  3ef684:	e3530000 	cmp	r3, #0	; 0x0
  3ef688:	0a000076 	beq	3ef868 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x940>
  3ef68c:	e1a00003 	mov	r0, r3
  3ef690:	e5933000 	ldr	r3, [r3]
  3ef694:	e1a0e00f 	mov	lr, pc
  3ef698:	e593f104 	ldr	pc, [r3, #260]
  3ef69c:	e28d7040 	add	r7, sp, #64	; 0x40
  3ef6a0:	e1a0200a 	mov	r2, sl
  3ef6a4:	e28d104c 	add	r1, sp, #76	; 0x4c
  3ef6a8:	e1a03000 	mov	r3, r0
  3ef6ac:	e1a00007 	mov	r0, r7
  3ef6b0:	edd37a00 	flds	s15, [r3]
  3ef6b4:	edcd7a13 	fsts	s15, [sp, #76]
  3ef6b8:	edd37a01 	flds	s15, [r3, #4]
  3ef6bc:	edcd7a14 	fsts	s15, [sp, #80]
  3ef6c0:	edd37a02 	flds	s15, [r3, #8]
  3ef6c4:	edcd7a15 	fsts	s15, [sp, #84]
  3ef6c8:	eb001468 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3ef6cc:	e1a00007 	mov	r0, r7
  3ef6d0:	eb001440 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3ef6d4:	ed9d7a20 	flds	s14, [sp, #128]
  3ef6d8:	eddd7a11 	flds	s15, [sp, #68]
  3ef6dc:	ee677a27 	fmuls	s15, s14, s15
  3ef6e0:	eddd6a1f 	flds	s13, [sp, #124]
  3ef6e4:	ed9d7a10 	flds	s14, [sp, #64]
  3ef6e8:	ee467a87 	fmacs	s15, s13, s14
  3ef6ec:	ed9d7a12 	flds	s14, [sp, #72]
  3ef6f0:	eddd6a21 	flds	s13, [sp, #132]
  3ef6f4:	ee467a87 	fmacs	s15, s13, s14
  3ef6f8:	eebe7a08 	fconsts	s14, #232
  3ef6fc:	eef47ac7 	fcmpes	s15, s14
  3ef700:	eef1fa10 	fmstat
  3ef704:	da000027 	ble	3ef7a8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x880>
  3ef708:	ee076a10 	fmsr	s14, r6
  3ef70c:	eef87ac7 	fsitos	s15, s14
  3ef710:	eef47ac8 	fcmpes	s15, s16
  3ef714:	eef1fa10 	fmstat
  3ef718:	4a000023 	bmi	3ef7ac <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x884>
  3ef71c:	eeb77a00 	fconsts	s14, #112
  3ef720:	ee777ae8 	fsubs	s15, s15, s17
  3ef724:	ee379a49 	fsubs	s18, s14, s18
  3ef728:	eec97a27 	fdivs	s15, s18, s15
  3ef72c:	ee388a68 	fsubs	s16, s16, s17
  3ef730:	eeb09a47 	fcpys	s18, s14
  3ef734:	ee089a67 	fnmacs	s18, s16, s15
  3ef738:	ea00001b 	b	3ef7ac <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x884>
  3ef73c:	e51f0298 	ldr	r0, [pc, #-664]	; 3ef4ac <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x584>
  3ef740:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef744:	e51f229c 	ldr	r2, [pc, #-668]	; 3ef4b0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x588>
  3ef748:	e51f329c 	ldr	r3, [pc, #-668]	; 3ef4b4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x58c>
  3ef74c:	e08f0000 	add	r0, pc, r0
  3ef750:	e08f2002 	add	r2, pc, r2
  3ef754:	e08f3003 	add	r3, pc, r3
  3ef758:	ebfe0708 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef75c:	e5953020 	ldr	r3, [r5, #32]
  3ef760:	eafffeaa 	b	3ef210 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x2e8>
  3ef764:	e51f02b4 	ldr	r0, [pc, #-692]	; 3ef4b8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x590>
  3ef768:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef76c:	e51f22b8 	ldr	r2, [pc, #-696]	; 3ef4bc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x594>
  3ef770:	e51f32b8 	ldr	r3, [pc, #-696]	; 3ef4c0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x598>
  3ef774:	e08f0000 	add	r0, pc, r0
  3ef778:	e08f2002 	add	r2, pc, r2
  3ef77c:	e08f3003 	add	r3, pc, r3
  3ef780:	ebfe06fe 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef784:	e5953024 	ldr	r3, [r5, #36]
  3ef788:	eafffe99 	b	3ef1f4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x2cc>
  3ef78c:	e5980020 	ldr	r0, [r8, #32]
  3ef790:	e3a03001 	mov	r3, #1	; 0x1
  3ef794:	e5c83138 	strb	r3, [r8, #312]
  3ef798:	e3500000 	cmp	r0, #0	; 0x0
  3ef79c:	0a000026 	beq	3ef83c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x914>
  3ef7a0:	eb00398c 	bl	3fddd8 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE18reinitVertexBufferEv>
  3ef7a4:	eafffecc 	b	3ef2dc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x3b4>
  3ef7a8:	eeb79a00 	fconsts	s18, #112
  3ef7ac:	eef77a00 	fconsts	s15, #112
  3ef7b0:	e28d6034 	add	r6, sp, #52	; 0x34
  3ef7b4:	e1a01005 	mov	r1, r5
  3ef7b8:	e1a00006 	mov	r0, r6
  3ef7bc:	ee777ac9 	fsubs	s15, s15, s18
  3ef7c0:	ee172a90 	fmrs	r2, s15
  3ef7c4:	eddd7a05 	flds	s15, [sp, #20]
  3ef7c8:	ee298a27 	fmuls	s16, s18, s15
  3ef7cc:	eb00141a 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3ef7d0:	e1a01006 	mov	r1, r6
  3ef7d4:	e59d2014 	ldr	r2, [sp, #20]
  3ef7d8:	e28d0028 	add	r0, sp, #40	; 0x28
  3ef7dc:	eb001416 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3ef7e0:	ed9d7a1c 	flds	s14, [sp, #112]
  3ef7e4:	eddd7a0a 	flds	s15, [sp, #40]
  3ef7e8:	eddd6a1d 	flds	s13, [sp, #116]
  3ef7ec:	ee777a27 	fadds	s15, s14, s15
  3ef7f0:	ed9d7a0b 	flds	s14, [sp, #44]
  3ef7f4:	edcd7a1c 	fsts	s15, [sp, #112]
  3ef7f8:	ee367a87 	fadds	s14, s13, s14
  3ef7fc:	eddd7a0c 	flds	s15, [sp, #48]
  3ef800:	eddd6a1e 	flds	s13, [sp, #120]
  3ef804:	ee767aa7 	fadds	s15, s13, s15
  3ef808:	ed8d7a1d 	fsts	s14, [sp, #116]
  3ef80c:	edcd7a1e 	fsts	s15, [sp, #120]
  3ef810:	eafffea9 	b	3ef2bc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x394>
  3ef814:	e51f0358 	ldr	r0, [pc, #-856]	; 3ef4c4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x59c>
  3ef818:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef81c:	e51f235c 	ldr	r2, [pc, #-860]	; 3ef4c8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5a0>
  3ef820:	e51f335c 	ldr	r3, [pc, #-860]	; 3ef4cc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5a4>
  3ef824:	e08f0000 	add	r0, pc, r0
  3ef828:	e08f2002 	add	r2, pc, r2
  3ef82c:	e08f3003 	add	r3, pc, r3
  3ef830:	ebfe06d2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef834:	e5983024 	ldr	r3, [r8, #36]
  3ef838:	eafffea2 	b	3ef2c8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x3a0>
  3ef83c:	e51f0374 	ldr	r0, [pc, #-884]	; 3ef4d0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5a8>
  3ef840:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef844:	e51f2378 	ldr	r2, [pc, #-888]	; 3ef4d4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5ac>
  3ef848:	e51f3378 	ldr	r3, [pc, #-888]	; 3ef4d8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5b0>
  3ef84c:	e08f0000 	add	r0, pc, r0
  3ef850:	e08f2002 	add	r2, pc, r2
  3ef854:	e08f3003 	add	r3, pc, r3
  3ef858:	ebfe06c8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef85c:	e5980020 	ldr	r0, [r8, #32]
  3ef860:	eb00395c 	bl	3fddd8 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE18reinitVertexBufferEv>
  3ef864:	eafffe9c 	b	3ef2dc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x3b4>
  3ef868:	e51f0394 	ldr	r0, [pc, #-916]	; 3ef4dc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5b4>
  3ef86c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef870:	e51f2398 	ldr	r2, [pc, #-920]	; 3ef4e0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5b8>
  3ef874:	e51f3398 	ldr	r3, [pc, #-920]	; 3ef4e4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5bc>
  3ef878:	e08f0000 	add	r0, pc, r0
  3ef87c:	e08f2002 	add	r2, pc, r2
  3ef880:	e08f3003 	add	r3, pc, r3
  3ef884:	ebfe06bd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef888:	e59730d8 	ldr	r3, [r7, #216]
  3ef88c:	eaffff7e 	b	3ef68c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x764>
  3ef890:	ebfe8744 	bl	3915a8 <_Z9GetDevicev>
  3ef894:	e5900018 	ldr	r0, [r0, #24]
  3ef898:	e2800004 	add	r0, r0, #4	; 0x4
  3ef89c:	eb0014f5 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3ef8a0:	e5983024 	ldr	r3, [r8, #36]
  3ef8a4:	e3530000 	cmp	r3, #0	; 0x0
  3ef8a8:	e5902000 	ldr	r2, [r0]
  3ef8ac:	e1a07000 	mov	r7, r0
  3ef8b0:	e5926070 	ldr	r6, [r2, #112]
  3ef8b4:	e58d309c 	str	r3, [sp, #156]
  3ef8b8:	0a000004 	beq	3ef8d0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x9a8>
  3ef8bc:	e5932000 	ldr	r2, [r3]
  3ef8c0:	e512000c 	ldr	r0, [r2, #-12]
  3ef8c4:	e2800004 	add	r0, r0, #4	; 0x4
  3ef8c8:	e0830000 	add	r0, r3, r0
  3ef8cc:	ebfe6739 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3ef8d0:	e28d509c 	add	r5, sp, #156	; 0x9c
  3ef8d4:	e1a00007 	mov	r0, r7
  3ef8d8:	e1a01005 	mov	r1, r5
  3ef8dc:	e12fff36 	blx	r6
  3ef8e0:	e1a00005 	mov	r0, r5
  3ef8e4:	eb0014f5 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3ef8e8:	eafffe79 	b	3ef2d4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x3ac>
  3ef8ec:	e51f040c 	ldr	r0, [pc, #-1036]	; 3ef4e8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5c0>
  3ef8f0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef8f4:	e51f2410 	ldr	r2, [pc, #-1040]	; 3ef4ec <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5c4>
  3ef8f8:	e51f3410 	ldr	r3, [pc, #-1040]	; 3ef4f0 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5c8>
  3ef8fc:	e08f0000 	add	r0, pc, r0
  3ef900:	e08f2002 	add	r2, pc, r2
  3ef904:	e08f3003 	add	r3, pc, r3
  3ef908:	ebfe069c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef90c:	e5973000 	ldr	r3, [r7]
  3ef910:	eaffff06 	b	3ef530 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x608>
  3ef914:	e51f0428 	ldr	r0, [pc, #-1064]	; 3ef4f4 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5cc>
  3ef918:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef91c:	e51f242c 	ldr	r2, [pc, #-1068]	; 3ef4f8 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5d0>
  3ef920:	e51f342c 	ldr	r3, [pc, #-1068]	; 3ef4fc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5d4>
  3ef924:	e08f0000 	add	r0, pc, r0
  3ef928:	e08f2002 	add	r2, pc, r2
  3ef92c:	e08f3003 	add	r3, pc, r3
  3ef930:	ebfe0692 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef934:	eafffea8 	b	3ef3dc <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x4b4>
  3ef938:	e51f3440 	ldr	r3, [pc, #-1088]	; 3ef500 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5d8>
  3ef93c:	e7943003 	ldr	r3, [r4, r3]
  3ef940:	e5933000 	ldr	r3, [r3]
  3ef944:	e5938058 	ldr	r8, [r3, #88]
  3ef948:	e1a08508 	lsl	r8, r8, #10
  3ef94c:	e1a00008 	mov	r0, r8
  3ef950:	ebfe72d6 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  3ef954:	e794700a 	ldr	r7, [r4, sl]
  3ef958:	e1a09000 	mov	r9, r0
  3ef95c:	e1a00007 	mov	r0, r7
  3ef960:	eb0013d2 	bl	3f48b0 <_ZNK5boost13intrusive_ptrIN6glitch5video7IBufferEEptEv>
  3ef964:	e1a02009 	mov	r2, r9
  3ef968:	e3a03001 	mov	r3, #1	; 0x1
  3ef96c:	e1a01008 	mov	r1, r8
  3ef970:	e590c000 	ldr	ip, [r0]
  3ef974:	e1a0e00f 	mov	lr, pc
  3ef978:	e59cf00c 	ldr	pc, [ip, #12]
  3ef97c:	e1a00007 	mov	r0, r7
  3ef980:	eb0013ca 	bl	3f48b0 <_ZNK5boost13intrusive_ptrIN6glitch5video7IBufferEEptEv>
  3ef984:	e5d0201a 	ldrb	r2, [r0, #26]
  3ef988:	e1a03000 	mov	r3, r0
  3ef98c:	e3120010 	tst	r2, #16	; 0x10
  3ef990:	0a000001 	beq	3ef99c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0xa74>
  3ef994:	e3120006 	tst	r2, #6	; 0x6
  3ef998:	0afffee7 	beq	3ef53c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x614>
  3ef99c:	e5d32019 	ldrb	r2, [r3, #25]
  3ef9a0:	e3520004 	cmp	r2, #4	; 0x4
  3ef9a4:	0afffee4 	beq	3ef53c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x614>
  3ef9a8:	e1a00003 	mov	r0, r3
  3ef9ac:	e3a01006 	mov	r1, #6	; 0x6
  3ef9b0:	e5933000 	ldr	r3, [r3]
  3ef9b4:	e3a02000 	mov	r2, #0	; 0x0
  3ef9b8:	e1a0e00f 	mov	lr, pc
  3ef9bc:	e593f010 	ldr	pc, [r3, #16]
  3ef9c0:	eafffedd 	b	3ef53c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x614>
  3ef9c4:	e51f04c8 	ldr	r0, [pc, #-1224]	; 3ef504 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5dc>
  3ef9c8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ef9cc:	e51f24cc 	ldr	r2, [pc, #-1228]	; 3ef508 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5e0>
  3ef9d0:	e51f34cc 	ldr	r3, [pc, #-1228]	; 3ef50c <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x5e4>
  3ef9d4:	e08f0000 	add	r0, pc, r0
  3ef9d8:	e08f2002 	add	r2, pc, r2
  3ef9dc:	e08f3003 	add	r3, pc, r3
  3ef9e0:	ebfe0666 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ef9e4:	e5970020 	ldr	r0, [r7, #32]
  3ef9e8:	eafffeda 	b	3ef558 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff+0x630>
