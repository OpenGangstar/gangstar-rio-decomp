/* _Z14NativeSetSkillRKN7gameswf12FunctionCallE
 * NativeSetSkill(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35104
 * Address: 0x005a4f18  Size: 0x5a4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35104
 * Status: analysis listing
 */

005a4f18 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE>:
  5a4f18:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5a4f1c:	ed2d8b02 	vstmdb	sp!, {d8}
  5a4f20:	e590200c 	ldr	r2, [r0, #12]
  5a4f24:	e5903014 	ldr	r3, [r0, #20]
  5a4f28:	e24dd0fc 	sub	sp, sp, #252	; 0xfc
  5a4f2c:	e1a04000 	mov	r4, r0
  5a4f30:	e59f6540 	ldr	r6, [pc, #1344]	; 5a5478 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x560>
  5a4f34:	e5922000 	ldr	r2, [r2]
  5a4f38:	e28d708c 	add	r7, sp, #140	; 0x8c
  5a4f3c:	e0833083 	add	r3, r3, r3, lsl #1
  5a4f40:	e08f6006 	add	r6, pc, r6
  5a4f44:	e59f5530 	ldr	r5, [pc, #1328]	; 5a547c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x564>
  5a4f48:	e0820103 	add	r0, r2, r3, lsl #2
  5a4f4c:	eb11ccd9 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4f50:	e5943014 	ldr	r3, [r4, #20]
  5a4f54:	e594200c 	ldr	r2, [r4, #12]
  5a4f58:	e08f5005 	add	r5, pc, r5
  5a4f5c:	e2433001 	sub	r3, r3, #1	; 0x1
  5a4f60:	e5922000 	ldr	r2, [r2]
  5a4f64:	e0833083 	add	r3, r3, r3, lsl #1
  5a4f68:	ec410b17 	vmov	d7, r0, r1
  5a4f6c:	e0820103 	add	r0, r2, r3, lsl #2
  5a4f70:	eefd8bc7 	ftosizd	s17, d7
  5a4f74:	eb11cccf 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4f78:	e5942000 	ldr	r2, [r4]
  5a4f7c:	e3a03000 	mov	r3, #0	; 0x0
  5a4f80:	e5cd3090 	strb	r3, [sp, #144]
  5a4f84:	e5cd308d 	strb	r3, [sp, #141]
  5a4f88:	e3a03001 	mov	r3, #1	; 0x1
  5a4f8c:	e5cd308c 	strb	r3, [sp, #140]
  5a4f90:	ec410b17 	vmov	d7, r0, r1
  5a4f94:	e1a00002 	mov	r0, r2
  5a4f98:	e1a01007 	mov	r1, r7
  5a4f9c:	eebd8bc7 	ftosizd	s16, d7
  5a4fa0:	eb11cd6d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a4fa4:	e1a00007 	mov	r0, r7
  5a4fa8:	eb11ce46 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a4fac:	e5963000 	ldr	r3, [r6]
  5a4fb0:	e3130001 	tst	r3, #1	; 0x1
  5a4fb4:	0a0000a6 	beq	5a5254 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x33c>
  5a4fb8:	e59f64c0 	ldr	r6, [pc, #1216]	; 5a5480 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x568>
  5a4fbc:	ebf7af5b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a4fc0:	e08f6006 	add	r6, pc, r6
  5a4fc4:	e1a01006 	mov	r1, r6
  5a4fc8:	ebfe7504 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  5a4fcc:	e3500000 	cmp	r0, #0	; 0x0
  5a4fd0:	1a00009a 	bne	5a5240 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x328>
  5a4fd4:	ebf7af55 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a4fd8:	e59f24a4 	ldr	r2, [pc, #1188]	; 5a5484 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x56c>
  5a4fdc:	e1a0600d 	mov	r6, sp
  5a4fe0:	e08f2002 	add	r2, pc, r2
  5a4fe4:	e1a01000 	mov	r1, r0
  5a4fe8:	e1a0000d 	mov	r0, sp
  5a4fec:	eb0042c1 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a4ff0:	e59f0490 	ldr	r0, [pc, #1168]	; 5a5488 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x570>
  5a4ff4:	e1a0100d 	mov	r1, sp
  5a4ff8:	e08f0000 	add	r0, pc, r0
  5a4ffc:	eb0dce60 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5a5000:	e1a0000d 	mov	r0, sp
  5a5004:	eb0dcdfb 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a5008:	ee183a90 	fmrs	r3, s17
  5a500c:	e3530003 	cmp	r3, #3	; 0x3
  5a5010:	908ff103 	addls	pc, pc, r3, lsl #2
  5a5014:	ea000023 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5018:	ea000067 	b	5a51bc <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x2a4>
  5a501c:	ea000045 	b	5a5138 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x220>
  5a5020:	ea000023 	b	5a50b4 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x19c>
  5a5024:	eaffffff 	b	5a5028 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x110>
  5a5028:	ee183a10 	fmrs	r3, s16
  5a502c:	e3530000 	cmp	r3, #0	; 0x0
  5a5030:	ca000098 	bgt	5a5298 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x380>
  5a5034:	e59f3450 	ldr	r3, [pc, #1104]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a5038:	e28d6098 	add	r6, sp, #152	; 0x98
  5a503c:	e59f144c 	ldr	r1, [pc, #1100]	; 5a5490 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x578>
  5a5040:	e28d20d8 	add	r2, sp, #216	; 0xd8
  5a5044:	e1a00006 	mov	r0, r6
  5a5048:	e5947000 	ldr	r7, [r4]
  5a504c:	e7953003 	ldr	r3, [r5, r3]
  5a5050:	e08f1001 	add	r1, pc, r1
  5a5054:	e28d402c 	add	r4, sp, #44	; 0x2c
  5a5058:	e5935000 	ldr	r5, [r3]
  5a505c:	ebf93ff9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a5060:	e1a01006 	mov	r1, r6
  5a5064:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a5068:	e1a00005 	mov	r0, r5
  5a506c:	ebfc936c 	bl	4c9e24 <_ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a5070:	e1a01004 	mov	r1, r4
  5a5074:	e3a03001 	mov	r3, #1	; 0x1
  5a5078:	e5cd302c 	strb	r3, [sp, #44]
  5a507c:	e3a03000 	mov	r3, #0	; 0x0
  5a5080:	e5cd302d 	strb	r3, [sp, #45]
  5a5084:	e5cd0030 	strb	r0, [sp, #48]
  5a5088:	e1a00007 	mov	r0, r7
  5a508c:	eb11cd32 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a5090:	e1a00004 	mov	r0, r4
  5a5094:	eb11ce0b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5098:	e59d0098 	ldr	r0, [sp, #152]
  5a509c:	e28d10b8 	add	r1, sp, #184	; 0xb8
  5a50a0:	e240000c 	sub	r0, r0, #12	; 0xc
  5a50a4:	ebf97fed 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a50a8:	e28dd0fc 	add	sp, sp, #252	; 0xfc
  5a50ac:	ecbd8b02 	vldmia	sp!, {d8}
  5a50b0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5a50b4:	ee183a10 	fmrs	r3, s16
  5a50b8:	e3530000 	cmp	r3, #0	; 0x0
  5a50bc:	da0000cf 	ble	5a5400 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x4e8>
  5a50c0:	e59f33c4 	ldr	r3, [pc, #964]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a50c4:	e28d60a4 	add	r6, sp, #164	; 0xa4
  5a50c8:	e59f13c4 	ldr	r1, [pc, #964]	; 5a5494 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x57c>
  5a50cc:	e28d20e4 	add	r2, sp, #228	; 0xe4
  5a50d0:	e1a00006 	mov	r0, r6
  5a50d4:	e5947000 	ldr	r7, [r4]
  5a50d8:	e7953003 	ldr	r3, [r5, r3]
  5a50dc:	e08f1001 	add	r1, pc, r1
  5a50e0:	e28d4050 	add	r4, sp, #80	; 0x50
  5a50e4:	e5935000 	ldr	r5, [r3]
  5a50e8:	ebf93fd6 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a50ec:	e1a01006 	mov	r1, r6
  5a50f0:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a50f4:	e1a00005 	mov	r0, r5
  5a50f8:	ebfc932f 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a50fc:	e1a01004 	mov	r1, r4
  5a5100:	e3a03001 	mov	r3, #1	; 0x1
  5a5104:	e5cd3050 	strb	r3, [sp, #80]
  5a5108:	e3a03000 	mov	r3, #0	; 0x0
  5a510c:	e5cd3051 	strb	r3, [sp, #81]
  5a5110:	e5cd0054 	strb	r0, [sp, #84]
  5a5114:	e1a00007 	mov	r0, r7
  5a5118:	eb11cd0f 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a511c:	e1a00004 	mov	r0, r4
  5a5120:	eb11cde8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5124:	e59d00a4 	ldr	r0, [sp, #164]
  5a5128:	e28d10c4 	add	r1, sp, #196	; 0xc4
  5a512c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a5130:	ebf97fca 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a5134:	eaffffdb 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5138:	ee183a10 	fmrs	r3, s16
  5a513c:	e3530000 	cmp	r3, #0	; 0x0
  5a5140:	da000090 	ble	5a5388 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x470>
  5a5144:	e59f3340 	ldr	r3, [pc, #832]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a5148:	e28d60ac 	add	r6, sp, #172	; 0xac
  5a514c:	e59f1344 	ldr	r1, [pc, #836]	; 5a5498 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x580>
  5a5150:	e28d20ec 	add	r2, sp, #236	; 0xec
  5a5154:	e1a00006 	mov	r0, r6
  5a5158:	e5947000 	ldr	r7, [r4]
  5a515c:	e7953003 	ldr	r3, [r5, r3]
  5a5160:	e08f1001 	add	r1, pc, r1
  5a5164:	e28d4068 	add	r4, sp, #104	; 0x68
  5a5168:	e5935000 	ldr	r5, [r3]
  5a516c:	ebf93fb5 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a5170:	e1a01006 	mov	r1, r6
  5a5174:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a5178:	e1a00005 	mov	r0, r5
  5a517c:	ebfc930e 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a5180:	e1a01004 	mov	r1, r4
  5a5184:	e3a03001 	mov	r3, #1	; 0x1
  5a5188:	e5cd3068 	strb	r3, [sp, #104]
  5a518c:	e3a03000 	mov	r3, #0	; 0x0
  5a5190:	e5cd3069 	strb	r3, [sp, #105]
  5a5194:	e5cd006c 	strb	r0, [sp, #108]
  5a5198:	e1a00007 	mov	r0, r7
  5a519c:	eb11ccee 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a51a0:	e1a00004 	mov	r0, r4
  5a51a4:	eb11cdc7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a51a8:	e59d00ac 	ldr	r0, [sp, #172]
  5a51ac:	e28d10cc 	add	r1, sp, #204	; 0xcc
  5a51b0:	e240000c 	sub	r0, r0, #12	; 0xc
  5a51b4:	ebf97fa9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a51b8:	eaffffba 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a51bc:	ee183a10 	fmrs	r3, s16
  5a51c0:	e3530000 	cmp	r3, #0	; 0x0
  5a51c4:	da000051 	ble	5a5310 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x3f8>
  5a51c8:	e59f32bc 	ldr	r3, [pc, #700]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a51cc:	e28d60b4 	add	r6, sp, #180	; 0xb4
  5a51d0:	e59f12c4 	ldr	r1, [pc, #708]	; 5a549c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x584>
  5a51d4:	e28d20f4 	add	r2, sp, #244	; 0xf4
  5a51d8:	e1a00006 	mov	r0, r6
  5a51dc:	e5947000 	ldr	r7, [r4]
  5a51e0:	e7953003 	ldr	r3, [r5, r3]
  5a51e4:	e08f1001 	add	r1, pc, r1
  5a51e8:	e28d4080 	add	r4, sp, #128	; 0x80
  5a51ec:	e5935000 	ldr	r5, [r3]
  5a51f0:	ebf93f94 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a51f4:	e1a01006 	mov	r1, r6
  5a51f8:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a51fc:	e1a00005 	mov	r0, r5
  5a5200:	ebfc92ed 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a5204:	e1a01004 	mov	r1, r4
  5a5208:	e3a03001 	mov	r3, #1	; 0x1
  5a520c:	e5cd3080 	strb	r3, [sp, #128]
  5a5210:	e3a03000 	mov	r3, #0	; 0x0
  5a5214:	e5cd3081 	strb	r3, [sp, #129]
  5a5218:	e5cd0084 	strb	r0, [sp, #132]
  5a521c:	e1a00007 	mov	r0, r7
  5a5220:	eb11cccd 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a5224:	e1a00004 	mov	r0, r4
  5a5228:	eb11cda6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a522c:	e59d00b4 	ldr	r0, [sp, #180]
  5a5230:	e28d10d4 	add	r1, sp, #212	; 0xd4
  5a5234:	e240000c 	sub	r0, r0, #12	; 0xc
  5a5238:	ebf97f88 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a523c:	eaffff99 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5240:	ebf7aeba 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a5244:	e1a01006 	mov	r1, r6
  5a5248:	e3a02000 	mov	r2, #0	; 0x0
  5a524c:	ebfe709c 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  5a5250:	eaffff5f 	b	5a4fd4 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0xbc>
  5a5254:	e1a00006 	mov	r0, r6
  5a5258:	ebf72f16 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5a525c:	e3500000 	cmp	r0, #0	; 0x0
  5a5260:	0affff54 	beq	5a4fb8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0xa0>
  5a5264:	e59f7234 	ldr	r7, [pc, #564]	; 5a54a0 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x588>
  5a5268:	e08f7007 	add	r7, pc, r7
  5a526c:	e1a00007 	mov	r0, r7
  5a5270:	ebfdebe6 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5a5274:	e1a00006 	mov	r0, r6
  5a5278:	ebf72fbc 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5a527c:	e59f3220 	ldr	r3, [pc, #544]	; 5a54a4 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x58c>
  5a5280:	e1a00007 	mov	r0, r7
  5a5284:	e7951003 	ldr	r1, [r5, r3]
  5a5288:	e59f3218 	ldr	r3, [pc, #536]	; 5a54a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x590>
  5a528c:	e7952003 	ldr	r2, [r5, r3]
  5a5290:	ebf72de2 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5a5294:	eaffff47 	b	5a4fb8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0xa0>
  5a5298:	e59f31ec 	ldr	r3, [pc, #492]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a529c:	e28d609c 	add	r6, sp, #156	; 0x9c
  5a52a0:	e59f1204 	ldr	r1, [pc, #516]	; 5a54ac <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x594>
  5a52a4:	e28d20dc 	add	r2, sp, #220	; 0xdc
  5a52a8:	e1a00006 	mov	r0, r6
  5a52ac:	e5947000 	ldr	r7, [r4]
  5a52b0:	e7953003 	ldr	r3, [r5, r3]
  5a52b4:	e08f1001 	add	r1, pc, r1
  5a52b8:	e28d4038 	add	r4, sp, #56	; 0x38
  5a52bc:	e5935000 	ldr	r5, [r3]
  5a52c0:	ebf93f60 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a52c4:	e1a01006 	mov	r1, r6
  5a52c8:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a52cc:	e1a00005 	mov	r0, r5
  5a52d0:	ebfc92b9 	bl	4c9dbc <_ZN6Skills12UpgradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a52d4:	e1a01004 	mov	r1, r4
  5a52d8:	e3a03001 	mov	r3, #1	; 0x1
  5a52dc:	e5cd3038 	strb	r3, [sp, #56]
  5a52e0:	e3a03000 	mov	r3, #0	; 0x0
  5a52e4:	e5cd3039 	strb	r3, [sp, #57]
  5a52e8:	e5cd003c 	strb	r0, [sp, #60]
  5a52ec:	e1a00007 	mov	r0, r7
  5a52f0:	eb11cc99 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a52f4:	e1a00004 	mov	r0, r4
  5a52f8:	eb11cd72 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a52fc:	e59d009c 	ldr	r0, [sp, #156]
  5a5300:	e28d10bc 	add	r1, sp, #188	; 0xbc
  5a5304:	e240000c 	sub	r0, r0, #12	; 0xc
  5a5308:	ebf97f54 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a530c:	eaffff65 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5310:	e59f3174 	ldr	r3, [pc, #372]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a5314:	e28d60b0 	add	r6, sp, #176	; 0xb0
  5a5318:	e59f1190 	ldr	r1, [pc, #400]	; 5a54b0 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x598>
  5a531c:	e28d20f0 	add	r2, sp, #240	; 0xf0
  5a5320:	e1a00006 	mov	r0, r6
  5a5324:	e5947000 	ldr	r7, [r4]
  5a5328:	e7953003 	ldr	r3, [r5, r3]
  5a532c:	e08f1001 	add	r1, pc, r1
  5a5330:	e28d4074 	add	r4, sp, #116	; 0x74
  5a5334:	e5935000 	ldr	r5, [r3]
  5a5338:	ebf93f42 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a533c:	e1a01006 	mov	r1, r6
  5a5340:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a5344:	e1a00005 	mov	r0, r5
  5a5348:	ebfc92b5 	bl	4c9e24 <_ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a534c:	e1a01004 	mov	r1, r4
  5a5350:	e3a03001 	mov	r3, #1	; 0x1
  5a5354:	e5cd3074 	strb	r3, [sp, #116]
  5a5358:	e3a03000 	mov	r3, #0	; 0x0
  5a535c:	e5cd3075 	strb	r3, [sp, #117]
  5a5360:	e5cd0078 	strb	r0, [sp, #120]
  5a5364:	e1a00007 	mov	r0, r7
  5a5368:	eb11cc7b 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a536c:	e1a00004 	mov	r0, r4
  5a5370:	eb11cd54 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5374:	e59d00b0 	ldr	r0, [sp, #176]
  5a5378:	e28d10d0 	add	r1, sp, #208	; 0xd0
  5a537c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a5380:	ebf97f36 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a5384:	eaffff47 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5388:	e59f30fc 	ldr	r3, [pc, #252]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a538c:	e28d60a8 	add	r6, sp, #168	; 0xa8
  5a5390:	e59f111c 	ldr	r1, [pc, #284]	; 5a54b4 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x59c>
  5a5394:	e28d20e8 	add	r2, sp, #232	; 0xe8
  5a5398:	e1a00006 	mov	r0, r6
  5a539c:	e5947000 	ldr	r7, [r4]
  5a53a0:	e7953003 	ldr	r3, [r5, r3]
  5a53a4:	e08f1001 	add	r1, pc, r1
  5a53a8:	e28d405c 	add	r4, sp, #92	; 0x5c
  5a53ac:	e5935000 	ldr	r5, [r3]
  5a53b0:	ebf93f24 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a53b4:	e1a01006 	mov	r1, r6
  5a53b8:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a53bc:	e1a00005 	mov	r0, r5
  5a53c0:	ebfc9297 	bl	4c9e24 <_ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a53c4:	e1a01004 	mov	r1, r4
  5a53c8:	e3a03001 	mov	r3, #1	; 0x1
  5a53cc:	e5cd305c 	strb	r3, [sp, #92]
  5a53d0:	e3a03000 	mov	r3, #0	; 0x0
  5a53d4:	e5cd305d 	strb	r3, [sp, #93]
  5a53d8:	e5cd0060 	strb	r0, [sp, #96]
  5a53dc:	e1a00007 	mov	r0, r7
  5a53e0:	eb11cc5d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a53e4:	e1a00004 	mov	r0, r4
  5a53e8:	eb11cd36 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a53ec:	e59d00a8 	ldr	r0, [sp, #168]
  5a53f0:	e28d10c8 	add	r1, sp, #200	; 0xc8
  5a53f4:	e240000c 	sub	r0, r0, #12	; 0xc
  5a53f8:	ebf97f18 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a53fc:	eaffff29 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5400:	e59f3084 	ldr	r3, [pc, #132]	; 5a548c <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x574>
  5a5404:	e28d60a0 	add	r6, sp, #160	; 0xa0
  5a5408:	e59f10a8 	ldr	r1, [pc, #168]	; 5a54b8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x5a0>
  5a540c:	e28d20e0 	add	r2, sp, #224	; 0xe0
  5a5410:	e1a00006 	mov	r0, r6
  5a5414:	e5947000 	ldr	r7, [r4]
  5a5418:	e7953003 	ldr	r3, [r5, r3]
  5a541c:	e08f1001 	add	r1, pc, r1
  5a5420:	e28d4044 	add	r4, sp, #68	; 0x44
  5a5424:	e5935000 	ldr	r5, [r3]
  5a5428:	ebf93f06 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a542c:	e1a01006 	mov	r1, r6
  5a5430:	e2855eb1 	add	r5, r5, #2832	; 0xb10
  5a5434:	e1a00005 	mov	r0, r5
  5a5438:	ebfc9279 	bl	4c9e24 <_ZN6Skills14DowngradeSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a543c:	e1a01004 	mov	r1, r4
  5a5440:	e3a03001 	mov	r3, #1	; 0x1
  5a5444:	e5cd3044 	strb	r3, [sp, #68]
  5a5448:	e3a03000 	mov	r3, #0	; 0x0
  5a544c:	e5cd3045 	strb	r3, [sp, #69]
  5a5450:	e5cd0048 	strb	r0, [sp, #72]
  5a5454:	e1a00007 	mov	r0, r7
  5a5458:	eb11cc3f 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a545c:	e1a00004 	mov	r0, r4
  5a5460:	eb11cd18 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5464:	e59d00a0 	ldr	r0, [sp, #160]
  5a5468:	e28d10c0 	add	r1, sp, #192	; 0xc0
  5a546c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a5470:	ebf97efa 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a5474:	eaffff0b 	b	5a50a8 <_Z14NativeSetSkillRKN7gameswf12FunctionCallE+0x190>
  5a5478:	00a8b690 	.word	0x00a8b690
  5a547c:	008e054c 	.word	0x008e054c
  5a5480:	00a8b680 	.word	0x00a8b680
  5a5484:	007915e0 	.word	0x007915e0
  5a5488:	00a8b648 	.word	0x00a8b648
  5a548c:	00003748 	.word	0x00003748
  5a5490:	007886bc 	.word	0x007886bc
  5a5494:	00788628 	.word	0x00788628
  5a5498:	00788598 	.word	0x00788598
  5a549c:	0078850c 	.word	0x0078850c
  5a54a0:	00a8b3d8 	.word	0x00a8b3d8
  5a54a4:	000012a8 	.word	0x000012a8
  5a54a8:	00001838 	.word	0x00001838
  5a54ac:	00788458 	.word	0x00788458
  5a54b0:	007883c4 	.word	0x007883c4
  5a54b4:	00788354 	.word	0x00788354
  5a54b8:	007882e8 	.word	0x007882e8
