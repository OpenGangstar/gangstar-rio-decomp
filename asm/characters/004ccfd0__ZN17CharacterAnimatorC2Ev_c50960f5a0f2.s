/* _ZN17CharacterAnimatorC2Ev
 * CharacterAnimator::CharacterAnimator()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5040
 * Address: 0x004ccfd0  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5040
 * Status: analysis listing
 */

004ccfd0 <_ZN17CharacterAnimatorC2Ev>:
  4ccfd0:	eeb77a00 	fconsts	s14, #112
  4ccfd4:	e59fc194 	ldr	ip, [pc, #404]	; 4cd170 <_ZN17CharacterAnimatorC2Ev+0x1a0>
  4ccfd8:	e92d0030 	push	{r4, r5}
  4ccfdc:	eddf7a62 	flds	s15, [pc, #392]
  4ccfe0:	e59f518c 	ldr	r5, [pc, #396]	; 4cd174 <_ZN17CharacterAnimatorC2Ev+0x1a4>
  4ccfe4:	e59f418c 	ldr	r4, [pc, #396]	; 4cd178 <_ZN17CharacterAnimatorC2Ev+0x1a8>
  4ccfe8:	e08fc00c 	add	ip, pc, ip
  4ccfec:	e3a02000 	mov	r2, #0	; 0x0
  4ccff0:	e3e01000 	mvn	r1, #0	; 0x0
  4ccff4:	e79c5005 	ldr	r5, [ip, r5]
  4ccff8:	e79c4004 	ldr	r4, [ip, r4]
  4ccffc:	e3a0c07d 	mov	ip, #125	; 0x7d
  4cd000:	e58013e4 	str	r1, [r0, #996]
  4cd004:	e2855008 	add	r5, r5, #8	; 0x8
  4cd008:	e58013f0 	str	r1, [r0, #1008]
  4cd00c:	e2844008 	add	r4, r4, #8	; 0x8
  4cd010:	e58013f4 	str	r1, [r0, #1012]
  4cd014:	e58043c0 	str	r4, [r0, #960]
  4cd018:	ed807aff 	fsts	s14, [r0, #1020]
  4cd01c:	e5801400 	str	r1, [r0, #1024]
  4cd020:	e3a04001 	mov	r4, #1	; 0x1
  4cd024:	e5801418 	str	r1, [r0, #1048]
  4cd028:	e5c04000 	strb	r4, [r0]
  4cd02c:	ee174a10 	fmrs	r4, s14
  4cd030:	e580141c 	str	r1, [r0, #1052]
  4cd034:	e5801428 	str	r1, [r0, #1064]
  4cd038:	e58023c4 	str	r2, [r0, #964]
  4cd03c:	e5805004 	str	r5, [r0, #4]
  4cd040:	e58023cc 	str	r2, [r0, #972]
  4cd044:	e58023dc 	str	r2, [r0, #988]
  4cd048:	e58023e0 	str	r2, [r0, #992]
  4cd04c:	e5c023e8 	strb	r2, [r0, #1000]
  4cd050:	e5c023e9 	strb	r2, [r0, #1001]
  4cd054:	e5c023ea 	strb	r2, [r0, #1002]
  4cd058:	e58023ec 	str	r2, [r0, #1004]
  4cd05c:	e580c3f8 	str	ip, [r0, #1016]
  4cd060:	e5802404 	str	r2, [r0, #1028]
  4cd064:	e5802408 	str	r2, [r0, #1032]
  4cd068:	e5c0240c 	strb	r2, [r0, #1036]
  4cd06c:	e5c02410 	strb	r2, [r0, #1040]
  4cd070:	e5c02411 	strb	r2, [r0, #1041]
  4cd074:	e5c02412 	strb	r2, [r0, #1042]
  4cd078:	e5802414 	str	r2, [r0, #1044]
  4cd07c:	e580c420 	str	ip, [r0, #1056]
  4cd080:	e5804424 	str	r4, [r0, #1060]
  4cd084:	e580242c 	str	r2, [r0, #1068]
  4cd088:	e5802430 	str	r2, [r0, #1072]
  4cd08c:	e58014a0 	str	r1, [r0, #1184]
  4cd090:	e5801444 	str	r1, [r0, #1092]
  4cd094:	e5801450 	str	r1, [r0, #1104]
  4cd098:	e5801468 	str	r1, [r0, #1128]
  4cd09c:	e580146c 	str	r1, [r0, #1132]
  4cd0a0:	e5801478 	str	r1, [r0, #1144]
  4cd0a4:	e5801490 	str	r1, [r0, #1168]
  4cd0a8:	e5801494 	str	r1, [r0, #1172]
  4cd0ac:	e3e01001 	mvn	r1, #1	; 0x1
  4cd0b0:	e5c02434 	strb	r2, [r0, #1076]
  4cd0b4:	e5c02438 	strb	r2, [r0, #1080]
  4cd0b8:	e5c02439 	strb	r2, [r0, #1081]
  4cd0bc:	e5c0243a 	strb	r2, [r0, #1082]
  4cd0c0:	e580243c 	str	r2, [r0, #1084]
  4cd0c4:	e580c448 	str	ip, [r0, #1096]
  4cd0c8:	e580444c 	str	r4, [r0, #1100]
  4cd0cc:	e5802454 	str	r2, [r0, #1108]
  4cd0d0:	e5802458 	str	r2, [r0, #1112]
  4cd0d4:	e5c0245c 	strb	r2, [r0, #1116]
  4cd0d8:	e5c02460 	strb	r2, [r0, #1120]
  4cd0dc:	e5c02461 	strb	r2, [r0, #1121]
  4cd0e0:	e5c02462 	strb	r2, [r0, #1122]
  4cd0e4:	e5802464 	str	r2, [r0, #1124]
  4cd0e8:	e580c470 	str	ip, [r0, #1136]
  4cd0ec:	e5804474 	str	r4, [r0, #1140]
  4cd0f0:	e580247c 	str	r2, [r0, #1148]
  4cd0f4:	e5802480 	str	r2, [r0, #1152]
  4cd0f8:	e5c02484 	strb	r2, [r0, #1156]
  4cd0fc:	e5c02488 	strb	r2, [r0, #1160]
  4cd100:	e5c02489 	strb	r2, [r0, #1161]
  4cd104:	e5c0248a 	strb	r2, [r0, #1162]
  4cd108:	e580248c 	str	r2, [r0, #1164]
  4cd10c:	e580c498 	str	ip, [r0, #1176]
  4cd110:	e580449c 	str	r4, [r0, #1180]
  4cd114:	e58024a4 	str	r2, [r0, #1188]
  4cd118:	e5801440 	str	r1, [r0, #1088]
  4cd11c:	ee171a90 	fmrs	r1, s15
  4cd120:	e58024a8 	str	r2, [r0, #1192]
  4cd124:	e58044bc 	str	r4, [r0, #1212]
  4cd128:	e580c4c0 	str	ip, [r0, #1216]
  4cd12c:	e58014dc 	str	r1, [r0, #1244]
  4cd130:	e58024e0 	str	r2, [r0, #1248]
  4cd134:	e5c024ac 	strb	r2, [r0, #1196]
  4cd138:	e58024b0 	str	r2, [r0, #1200]
  4cd13c:	e5c024b5 	strb	r2, [r0, #1205]
  4cd140:	e5c024b6 	strb	r2, [r0, #1206]
  4cd144:	e5c024b7 	strb	r2, [r0, #1207]
  4cd148:	e58044b8 	str	r4, [r0, #1208]
  4cd14c:	e58014c4 	str	r1, [r0, #1220]
  4cd150:	e58014c8 	str	r1, [r0, #1224]
  4cd154:	e58014cc 	str	r1, [r0, #1228]
  4cd158:	e58014d0 	str	r1, [r0, #1232]
  4cd15c:	e58014d4 	str	r1, [r0, #1236]
  4cd160:	e58014d8 	str	r1, [r0, #1240]
  4cd164:	e8bd0030 	pop	{r4, r5}
  4cd168:	e12fff1e 	bx	lr
  4cd16c:	00000000 	.word	0x00000000
  4cd170:	009b84bc 	.word	0x009b84bc
  4cd174:	00002a0c 	.word	0x00002a0c
  4cd178:	00000d8c 	.word	0x00000d8c
