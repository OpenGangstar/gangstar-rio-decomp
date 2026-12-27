/* _ZN17CharacterAnimatorC1Ev
 * CharacterAnimator::CharacterAnimator()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2250
 * Address: 0x004cd17c  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2250
 * Status: analysis listing
 */

004cd17c <_ZN17CharacterAnimatorC1Ev>:
  4cd17c:	eeb77a00 	fconsts	s14, #112
  4cd180:	e59fc194 	ldr	ip, [pc, #404]	; 4cd31c <_ZN17CharacterAnimatorC1Ev+0x1a0>
  4cd184:	e92d0030 	push	{r4, r5}
  4cd188:	eddf7a62 	flds	s15, [pc, #392]
  4cd18c:	e59f518c 	ldr	r5, [pc, #396]	; 4cd320 <_ZN17CharacterAnimatorC1Ev+0x1a4>
  4cd190:	e59f418c 	ldr	r4, [pc, #396]	; 4cd324 <_ZN17CharacterAnimatorC1Ev+0x1a8>
  4cd194:	e08fc00c 	add	ip, pc, ip
  4cd198:	e3a02000 	mov	r2, #0	; 0x0
  4cd19c:	e3e01000 	mvn	r1, #0	; 0x0
  4cd1a0:	e79c5005 	ldr	r5, [ip, r5]
  4cd1a4:	e79c4004 	ldr	r4, [ip, r4]
  4cd1a8:	e3a0c07d 	mov	ip, #125	; 0x7d
  4cd1ac:	e58013e4 	str	r1, [r0, #996]
  4cd1b0:	e2855008 	add	r5, r5, #8	; 0x8
  4cd1b4:	e58013f0 	str	r1, [r0, #1008]
  4cd1b8:	e2844008 	add	r4, r4, #8	; 0x8
  4cd1bc:	e58013f4 	str	r1, [r0, #1012]
  4cd1c0:	e58043c0 	str	r4, [r0, #960]
  4cd1c4:	ed807aff 	fsts	s14, [r0, #1020]
  4cd1c8:	e5801400 	str	r1, [r0, #1024]
  4cd1cc:	e3a04001 	mov	r4, #1	; 0x1
  4cd1d0:	e5801418 	str	r1, [r0, #1048]
  4cd1d4:	e5c04000 	strb	r4, [r0]
  4cd1d8:	ee174a10 	fmrs	r4, s14
  4cd1dc:	e580141c 	str	r1, [r0, #1052]
  4cd1e0:	e5801428 	str	r1, [r0, #1064]
  4cd1e4:	e58023c4 	str	r2, [r0, #964]
  4cd1e8:	e5805004 	str	r5, [r0, #4]
  4cd1ec:	e58023cc 	str	r2, [r0, #972]
  4cd1f0:	e58023dc 	str	r2, [r0, #988]
  4cd1f4:	e58023e0 	str	r2, [r0, #992]
  4cd1f8:	e5c023e8 	strb	r2, [r0, #1000]
  4cd1fc:	e5c023e9 	strb	r2, [r0, #1001]
  4cd200:	e5c023ea 	strb	r2, [r0, #1002]
  4cd204:	e58023ec 	str	r2, [r0, #1004]
  4cd208:	e580c3f8 	str	ip, [r0, #1016]
  4cd20c:	e5802404 	str	r2, [r0, #1028]
  4cd210:	e5802408 	str	r2, [r0, #1032]
  4cd214:	e5c0240c 	strb	r2, [r0, #1036]
  4cd218:	e5c02410 	strb	r2, [r0, #1040]
  4cd21c:	e5c02411 	strb	r2, [r0, #1041]
  4cd220:	e5c02412 	strb	r2, [r0, #1042]
  4cd224:	e5802414 	str	r2, [r0, #1044]
  4cd228:	e580c420 	str	ip, [r0, #1056]
  4cd22c:	e5804424 	str	r4, [r0, #1060]
  4cd230:	e580242c 	str	r2, [r0, #1068]
  4cd234:	e5802430 	str	r2, [r0, #1072]
  4cd238:	e58014a0 	str	r1, [r0, #1184]
  4cd23c:	e5801444 	str	r1, [r0, #1092]
  4cd240:	e5801450 	str	r1, [r0, #1104]
  4cd244:	e5801468 	str	r1, [r0, #1128]
  4cd248:	e580146c 	str	r1, [r0, #1132]
  4cd24c:	e5801478 	str	r1, [r0, #1144]
  4cd250:	e5801490 	str	r1, [r0, #1168]
  4cd254:	e5801494 	str	r1, [r0, #1172]
  4cd258:	e3e01001 	mvn	r1, #1	; 0x1
  4cd25c:	e5c02434 	strb	r2, [r0, #1076]
  4cd260:	e5c02438 	strb	r2, [r0, #1080]
  4cd264:	e5c02439 	strb	r2, [r0, #1081]
  4cd268:	e5c0243a 	strb	r2, [r0, #1082]
  4cd26c:	e580243c 	str	r2, [r0, #1084]
  4cd270:	e580c448 	str	ip, [r0, #1096]
  4cd274:	e580444c 	str	r4, [r0, #1100]
  4cd278:	e5802454 	str	r2, [r0, #1108]
  4cd27c:	e5802458 	str	r2, [r0, #1112]
  4cd280:	e5c0245c 	strb	r2, [r0, #1116]
  4cd284:	e5c02460 	strb	r2, [r0, #1120]
  4cd288:	e5c02461 	strb	r2, [r0, #1121]
  4cd28c:	e5c02462 	strb	r2, [r0, #1122]
  4cd290:	e5802464 	str	r2, [r0, #1124]
  4cd294:	e580c470 	str	ip, [r0, #1136]
  4cd298:	e5804474 	str	r4, [r0, #1140]
  4cd29c:	e580247c 	str	r2, [r0, #1148]
  4cd2a0:	e5802480 	str	r2, [r0, #1152]
  4cd2a4:	e5c02484 	strb	r2, [r0, #1156]
  4cd2a8:	e5c02488 	strb	r2, [r0, #1160]
  4cd2ac:	e5c02489 	strb	r2, [r0, #1161]
  4cd2b0:	e5c0248a 	strb	r2, [r0, #1162]
  4cd2b4:	e580248c 	str	r2, [r0, #1164]
  4cd2b8:	e580c498 	str	ip, [r0, #1176]
  4cd2bc:	e580449c 	str	r4, [r0, #1180]
  4cd2c0:	e58024a4 	str	r2, [r0, #1188]
  4cd2c4:	e5801440 	str	r1, [r0, #1088]
  4cd2c8:	ee171a90 	fmrs	r1, s15
  4cd2cc:	e58024a8 	str	r2, [r0, #1192]
  4cd2d0:	e58044bc 	str	r4, [r0, #1212]
  4cd2d4:	e580c4c0 	str	ip, [r0, #1216]
  4cd2d8:	e58014dc 	str	r1, [r0, #1244]
  4cd2dc:	e58024e0 	str	r2, [r0, #1248]
  4cd2e0:	e5c024ac 	strb	r2, [r0, #1196]
  4cd2e4:	e58024b0 	str	r2, [r0, #1200]
  4cd2e8:	e5c024b5 	strb	r2, [r0, #1205]
  4cd2ec:	e5c024b6 	strb	r2, [r0, #1206]
  4cd2f0:	e5c024b7 	strb	r2, [r0, #1207]
  4cd2f4:	e58044b8 	str	r4, [r0, #1208]
  4cd2f8:	e58014c4 	str	r1, [r0, #1220]
  4cd2fc:	e58014c8 	str	r1, [r0, #1224]
  4cd300:	e58014cc 	str	r1, [r0, #1228]
  4cd304:	e58014d0 	str	r1, [r0, #1232]
  4cd308:	e58014d4 	str	r1, [r0, #1236]
  4cd30c:	e58014d8 	str	r1, [r0, #1240]
  4cd310:	e8bd0030 	pop	{r4, r5}
  4cd314:	e12fff1e 	bx	lr
  4cd318:	00000000 	.word	0x00000000
  4cd31c:	009b8310 	.word	0x009b8310
  4cd320:	00002a0c 	.word	0x00002a0c
  4cd324:	00000d8c 	.word	0x00000d8c
