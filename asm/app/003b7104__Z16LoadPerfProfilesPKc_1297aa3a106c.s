/* _Z16LoadPerfProfilesPKc
 * LoadPerfProfiles(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24543
 * Address: 0x003b7104  Size: 0x9cc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:LoadPerfProfiles
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24543
 * Status: analysis listing
 */

003b7104 <_Z16LoadPerfProfilesPKc>:
  3b7104:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b7108:	e59f19a4 	ldr	r1, [pc, #2468]	; 3b7ab4 <_Z16LoadPerfProfilesPKc+0x9b0>
  3b710c:	e24dde6a 	sub	sp, sp, #1696	; 0x6a0
  3b7110:	e59f49a0 	ldr	r4, [pc, #2464]	; 3b7ab8 <_Z16LoadPerfProfilesPKc+0x9b4>
  3b7114:	e24dd004 	sub	sp, sp, #4	; 0x4
  3b7118:	e08f4004 	add	r4, pc, r4
  3b711c:	e28d3d0a 	add	r3, sp, #640	; 0x280
  3b7120:	e58d1004 	str	r1, [sp, #4]
  3b7124:	e2433004 	sub	r3, r3, #4	; 0x4
  3b7128:	e59d2004 	ldr	r2, [sp, #4]
  3b712c:	e1a01000 	mov	r1, r0
  3b7130:	e58d3000 	str	r3, [sp]
  3b7134:	e1a00003 	mov	r0, r3
  3b7138:	e7943002 	ldr	r3, [r4, r2]
  3b713c:	e3a02001 	mov	r2, #1	; 0x1
  3b7140:	e5933000 	ldr	r3, [r3]
  3b7144:	e58d369c 	str	r3, [sp, #1692]
  3b7148:	eb05fc3a 	bl	536238 <_ZN9ResStreamC1EPKci>
  3b714c:	e5dd5280 	ldrb	r5, [sp, #640]
  3b7150:	e3550000 	cmp	r5, #0	; 0x0
  3b7154:	1a00000b 	bne	3b7188 <_Z16LoadPerfProfilesPKc+0x84>
  3b7158:	e59d0000 	ldr	r0, [sp]
  3b715c:	eb05fc68 	bl	536304 <_ZN9ResStreamD1Ev>
  3b7160:	e59d1004 	ldr	r1, [sp, #4]
  3b7164:	e59d269c 	ldr	r2, [sp, #1692]
  3b7168:	e1a00005 	mov	r0, r5
  3b716c:	e7943001 	ldr	r3, [r4, r1]
  3b7170:	e5933000 	ldr	r3, [r3]
  3b7174:	e1520003 	cmp	r2, r3
  3b7178:	1a0001f8 	bne	3b7960 <_Z16LoadPerfProfilesPKc+0x85c>
  3b717c:	e28ddfa9 	add	sp, sp, #676	; 0x2a4
  3b7180:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3b7184:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b7188:	e28d6e27 	add	r6, sp, #624	; 0x270
  3b718c:	e59d1000 	ldr	r1, [sp]
  3b7190:	e2466004 	sub	r6, r6, #4	; 0x4
  3b7194:	e3a02000 	mov	r2, #0	; 0x0
  3b7198:	e1a00006 	mov	r0, r6
  3b719c:	e59f5918 	ldr	r5, [pc, #2328]	; 3b7abc <_Z16LoadPerfProfilesPKc+0x9b8>
  3b71a0:	eb05f831 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3b71a4:	e1a00006 	mov	r0, r6
  3b71a8:	eb05f88e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3b71ac:	e59f990c 	ldr	r9, [pc, #2316]	; 3b7ac0 <_Z16LoadPerfProfilesPKc+0x9bc>
  3b71b0:	e794a005 	ldr	sl, [r4, r5]
  3b71b4:	e3a03000 	mov	r3, #0	; 0x0
  3b71b8:	e58d3240 	str	r3, [sp, #576]
  3b71bc:	e7942009 	ldr	r2, [r4, r9]
  3b71c0:	e89a0082 	ldm	sl, {r1, r7}
  3b71c4:	e282200c 	add	r2, r2, #12	; 0xc
  3b71c8:	e58d3148 	str	r3, [sp, #328]
  3b71cc:	e0618007 	rsb	r8, r1, r7
  3b71d0:	e58d220c 	str	r2, [sp, #524]
  3b71d4:	e58d314c 	str	r3, [sp, #332]
  3b71d8:	e1a08148 	asr	r8, r8, #2
  3b71dc:	e58d3150 	str	r3, [sp, #336]
  3b71e0:	e58d3154 	str	r3, [sp, #340]
  3b71e4:	e0688188 	rsb	r8, r8, r8, lsl #3
  3b71e8:	e58d3158 	str	r3, [sp, #344]
  3b71ec:	e58d315c 	str	r3, [sp, #348]
  3b71f0:	e0888488 	add	r8, r8, r8, lsl #9
  3b71f4:	e58d3160 	str	r3, [sp, #352]
  3b71f8:	e58d3164 	str	r3, [sp, #356]
  3b71fc:	e0888908 	add	r8, r8, r8, lsl #18
  3b7200:	e58d3168 	str	r3, [sp, #360]
  3b7204:	e2688000 	rsb	r8, r8, #0	; 0x0
  3b7208:	e58d316c 	str	r3, [sp, #364]
  3b720c:	e58d3170 	str	r3, [sp, #368]
  3b7210:	e58d3174 	str	r3, [sp, #372]
  3b7214:	e58d2178 	str	r2, [sp, #376]
  3b7218:	e58d317c 	str	r3, [sp, #380]
  3b721c:	e58d3180 	str	r3, [sp, #384]
  3b7220:	e58d3184 	str	r3, [sp, #388]
  3b7224:	e58d3188 	str	r3, [sp, #392]
  3b7228:	e58d318c 	str	r3, [sp, #396]
  3b722c:	e58d3190 	str	r3, [sp, #400]
  3b7230:	e58d2198 	str	r2, [sp, #408]
  3b7234:	e58d31c0 	str	r3, [sp, #448]
  3b7238:	e58d31c4 	str	r3, [sp, #452]
  3b723c:	e58d31c8 	str	r3, [sp, #456]
  3b7240:	e58d31f4 	str	r3, [sp, #500]
  3b7244:	e58d31f8 	str	r3, [sp, #504]
  3b7248:	e1500008 	cmp	r0, r8
  3b724c:	e58d31fc 	str	r3, [sp, #508]
  3b7250:	e58d3238 	str	r3, [sp, #568]
  3b7254:	e1a0b000 	mov	fp, r0
  3b7258:	e58d323c 	str	r3, [sp, #572]
  3b725c:	2a00004d 	bcs	3b7398 <_Z16LoadPerfProfilesPKc+0x294>
  3b7260:	e3a03f49 	mov	r3, #292	; 0x124
  3b7264:	e02b1093 	mla	fp, r3, r0, r1
  3b7268:	e15b0007 	cmp	fp, r7
  3b726c:	0a000005 	beq	3b7288 <_Z16LoadPerfProfilesPKc+0x184>
  3b7270:	e1a0800b 	mov	r8, fp
  3b7274:	e1a00008 	mov	r0, r8
  3b7278:	e2888f49 	add	r8, r8, #292	; 0x124
  3b727c:	ebfffdcc 	bl	3b69b4 <_ZN7Structs11PerfProfileD1Ev>
  3b7280:	e1580007 	cmp	r8, r7
  3b7284:	1afffffa 	bne	3b7274 <_Z16LoadPerfProfilesPKc+0x170>
  3b7288:	e7943005 	ldr	r3, [r4, r5]
  3b728c:	e28d0e15 	add	r0, sp, #336	; 0x150
  3b7290:	e2400008 	sub	r0, r0, #8	; 0x8
  3b7294:	e58d0008 	str	r0, [sp, #8]
  3b7298:	e583b004 	str	fp, [r3, #4]
  3b729c:	ebfffdc4 	bl	3b69b4 <_ZN7Structs11PerfProfileD1Ev>
  3b72a0:	e7943005 	ldr	r3, [r4, r5]
  3b72a4:	e893000c 	ldm	r3, {r2, r3}
  3b72a8:	e0623003 	rsb	r3, r2, r3
  3b72ac:	e1a03143 	asr	r3, r3, #2
  3b72b0:	e0633183 	rsb	r3, r3, r3, lsl #3
  3b72b4:	e0833483 	add	r3, r3, r3, lsl #9
  3b72b8:	e0833903 	add	r3, r3, r3, lsl #18
  3b72bc:	e3530000 	cmp	r3, #0	; 0x0
  3b72c0:	0a00002e 	beq	3b7380 <_Z16LoadPerfProfilesPKc+0x27c>
  3b72c4:	e59f97f8 	ldr	r9, [pc, #2040]	; 3b7ac4 <_Z16LoadPerfProfilesPKc+0x9c0>
  3b72c8:	e3a07000 	mov	r7, #0	; 0x0
  3b72cc:	e1a08007 	mov	r8, r7
  3b72d0:	e08f9009 	add	r9, pc, r9
  3b72d4:	e1a00006 	mov	r0, r6
  3b72d8:	eb05f842 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3b72dc:	e794a005 	ldr	sl, [r4, r5]
  3b72e0:	e1a01006 	mov	r1, r6
  3b72e4:	e59a0000 	ldr	r0, [sl]
  3b72e8:	e0800007 	add	r0, r0, r7
  3b72ec:	ebffbd62 	bl	3a687c <_ZN7Structs11PerfProfile4ReadER10DataStream>
  3b72f0:	e59a3000 	ldr	r3, [sl]
  3b72f4:	e0833007 	add	r3, r3, r7
  3b72f8:	e5d3210d 	ldrb	r2, [r3, #269]
  3b72fc:	e3520000 	cmp	r2, #0	; 0x0
  3b7300:	0a000008 	beq	3b7328 <_Z16LoadPerfProfilesPKc+0x224>
  3b7304:	e5d3210e 	ldrb	r2, [r3, #270]
  3b7308:	e3520000 	cmp	r2, #0	; 0x0
  3b730c:	1a000005 	bne	3b7328 <_Z16LoadPerfProfilesPKc+0x224>
  3b7310:	e5c3210d 	strb	r2, [r3, #269]
  3b7314:	e1a00009 	mov	r0, r9
  3b7318:	e1a01008 	mov	r1, r8
  3b731c:	eb1536f9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3b7320:	e59a3000 	ldr	r3, [sl]
  3b7324:	e0833007 	add	r3, r3, r7
  3b7328:	e7942005 	ldr	r2, [r4, r5]
  3b732c:	e2888001 	add	r8, r8, #1	; 0x1
  3b7330:	e593105c 	ldr	r1, [r3, #92]
  3b7334:	e2811e7d 	add	r1, r1, #2000	; 0x7d0
  3b7338:	e58310d4 	str	r1, [r3, #212]
  3b733c:	e5921000 	ldr	r1, [r2]
  3b7340:	e0811007 	add	r1, r1, r7
  3b7344:	e2877f49 	add	r7, r7, #292	; 0x124
  3b7348:	e591305c 	ldr	r3, [r1, #92]
  3b734c:	e2833d5d 	add	r3, r3, #5952	; 0x1740
  3b7350:	e2833030 	add	r3, r3, #48	; 0x30
  3b7354:	e58130e4 	str	r3, [r1, #228]
  3b7358:	e5923000 	ldr	r3, [r2]
  3b735c:	e5922004 	ldr	r2, [r2, #4]
  3b7360:	e0633002 	rsb	r3, r3, r2
  3b7364:	e1a03143 	asr	r3, r3, #2
  3b7368:	e0633183 	rsb	r3, r3, r3, lsl #3
  3b736c:	e0833483 	add	r3, r3, r3, lsl #9
  3b7370:	e0833903 	add	r3, r3, r3, lsl #18
  3b7374:	e2633000 	rsb	r3, r3, #0	; 0x0
  3b7378:	e1580003 	cmp	r8, r3
  3b737c:	3affffd4 	bcc	3b72d4 <_Z16LoadPerfProfilesPKc+0x1d0>
  3b7380:	e59f3740 	ldr	r3, [pc, #1856]	; 3b7ac8 <_Z16LoadPerfProfilesPKc+0x9c4>
  3b7384:	e3a05001 	mov	r5, #1	; 0x1
  3b7388:	e7943003 	ldr	r3, [r4, r3]
  3b738c:	e2833008 	add	r3, r3, #8	; 0x8
  3b7390:	e58d326c 	str	r3, [sp, #620]
  3b7394:	eaffff6f 	b	3b7158 <_Z16LoadPerfProfilesPKc+0x54>
  3b7398:	eb019e24 	bl	41ec30 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x6418>
  3b739c:	e05bb000 	subs	fp, fp, r0
  3b73a0:	0a00004e 	beq	3b74e0 <_Z16LoadPerfProfilesPKc+0x3dc>
  3b73a4:	e59a3008 	ldr	r3, [sl, #8]
  3b73a8:	e28d2e15 	add	r2, sp, #336	; 0x150
  3b73ac:	e2422008 	sub	r2, r2, #8	; 0x8
  3b73b0:	e58d2008 	str	r2, [sp, #8]
  3b73b4:	e0673003 	rsb	r3, r7, r3
  3b73b8:	e1a03143 	asr	r3, r3, #2
  3b73bc:	e0633183 	rsb	r3, r3, r3, lsl #3
  3b73c0:	e0833483 	add	r3, r3, r3, lsl #9
  3b73c4:	e0833903 	add	r3, r3, r3, lsl #18
  3b73c8:	e2633000 	rsb	r3, r3, #0	; 0x0
  3b73cc:	e15b0003 	cmp	fp, r3
  3b73d0:	8a000047 	bhi	3b74f4 <_Z16LoadPerfProfilesPKc+0x3f0>
  3b73d4:	e28d2030 	add	r2, sp, #48	; 0x30
  3b73d8:	e59d1008 	ldr	r1, [sp, #8]
  3b73dc:	e242200c 	sub	r2, r2, #12	; 0xc
  3b73e0:	e58d200c 	str	r2, [sp, #12]
  3b73e4:	e1a00002 	mov	r0, r2
  3b73e8:	ebfffdf8 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b73ec:	e59a8004 	ldr	r8, [sl, #4]
  3b73f0:	e30f31f9 	movw	r3, #61945	; 0xf1f9
  3b73f4:	e0672008 	rsb	r2, r7, r8
  3b73f8:	e34c37e3 	movt	r3, #51171	; 0xc7e3
  3b73fc:	e1a02142 	asr	r2, r2, #2
  3b7400:	e0030293 	mul	r3, r3, r2
  3b7404:	e15b0003 	cmp	fp, r3
  3b7408:	e58d3010 	str	r3, [sp, #16]
  3b740c:	2a00011b 	bcs	3b7880 <_Z16LoadPerfProfilesPKc+0x77c>
  3b7410:	e3a03f49 	mov	r3, #292	; 0x124
  3b7414:	e0030b93 	mul	r3, r3, fp
  3b7418:	e063b008 	rsb	fp, r3, r8
  3b741c:	e158000b 	cmp	r8, fp
  3b7420:	e58d3010 	str	r3, [sp, #16]
  3b7424:	0a00000b 	beq	3b7458 <_Z16LoadPerfProfilesPKc+0x354>
  3b7428:	e1a0900b 	mov	r9, fp
  3b742c:	e1a0a008 	mov	sl, r8
  3b7430:	ea000000 	b	3b7438 <_Z16LoadPerfProfilesPKc+0x334>
  3b7434:	e28aaf49 	add	sl, sl, #292	; 0x124
  3b7438:	e35a0000 	cmp	sl, #0	; 0x0
  3b743c:	0a000002 	beq	3b744c <_Z16LoadPerfProfilesPKc+0x348>
  3b7440:	e1a0000a 	mov	r0, sl
  3b7444:	e1a01009 	mov	r1, r9
  3b7448:	ebfffde0 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b744c:	e2899f49 	add	r9, r9, #292	; 0x124
  3b7450:	e1580009 	cmp	r8, r9
  3b7454:	1afffff6 	bne	3b7434 <_Z16LoadPerfProfilesPKc+0x330>
  3b7458:	e067a00b 	rsb	sl, r7, fp
  3b745c:	e30f31f9 	movw	r3, #61945	; 0xf1f9
  3b7460:	e34c37e3 	movt	r3, #51171	; 0xc7e3
  3b7464:	e7942005 	ldr	r2, [r4, r5]
  3b7468:	e1a0a14a 	asr	sl, sl, #2
  3b746c:	e59d0010 	ldr	r0, [sp, #16]
  3b7470:	e00a0a93 	mul	sl, r3, sl
  3b7474:	e5923004 	ldr	r3, [r2, #4]
  3b7478:	e0833000 	add	r3, r3, r0
  3b747c:	e5823004 	str	r3, [r2, #4]
  3b7480:	e35a0000 	cmp	sl, #0	; 0x0
  3b7484:	da000006 	ble	3b74a4 <_Z16LoadPerfProfilesPKc+0x3a0>
  3b7488:	e2488f49 	sub	r8, r8, #292	; 0x124
  3b748c:	e24bbf49 	sub	fp, fp, #292	; 0x124
  3b7490:	e1a00008 	mov	r0, r8
  3b7494:	e1a0100b 	mov	r1, fp
  3b7498:	ebfff777 	bl	3b527c <_ZN7Structs11PerfProfileaSERKS0_>
  3b749c:	e25aa001 	subs	sl, sl, #1	; 0x1
  3b74a0:	1afffff8 	bne	3b7488 <_Z16LoadPerfProfilesPKc+0x384>
  3b74a4:	e59d1010 	ldr	r1, [sp, #16]
  3b74a8:	e0878001 	add	r8, r7, r1
  3b74ac:	e1570008 	cmp	r7, r8
  3b74b0:	0a000006 	beq	3b74d0 <_Z16LoadPerfProfilesPKc+0x3cc>
  3b74b4:	e59da00c 	ldr	sl, [sp, #12]
  3b74b8:	e1a00007 	mov	r0, r7
  3b74bc:	e1a0100a 	mov	r1, sl
  3b74c0:	e2877f49 	add	r7, r7, #292	; 0x124
  3b74c4:	ebfff76c 	bl	3b527c <_ZN7Structs11PerfProfileaSERKS0_>
  3b74c8:	e1580007 	cmp	r8, r7
  3b74cc:	1afffff9 	bne	3b74b8 <_Z16LoadPerfProfilesPKc+0x3b4>
  3b74d0:	e59d000c 	ldr	r0, [sp, #12]
  3b74d4:	ebfffd36 	bl	3b69b4 <_ZN7Structs11PerfProfileD1Ev>
  3b74d8:	e59d0008 	ldr	r0, [sp, #8]
  3b74dc:	eaffff6e 	b	3b729c <_Z16LoadPerfProfilesPKc+0x198>
  3b74e0:	e28d1e15 	add	r1, sp, #336	; 0x150
  3b74e4:	e2411008 	sub	r1, r1, #8	; 0x8
  3b74e8:	e58d1008 	str	r1, [sp, #8]
  3b74ec:	e1a00001 	mov	r0, r1
  3b74f0:	eaffff69 	b	3b729c <_Z16LoadPerfProfilesPKc+0x198>
  3b74f4:	e3073038 	movw	r3, #28728	; 0x7038
  3b74f8:	e34030e0 	movt	r3, #224	; 0xe0
  3b74fc:	e1a02003 	mov	r2, r3
  3b7500:	e0603003 	rsb	r3, r0, r3
  3b7504:	e15b0003 	cmp	fp, r3
  3b7508:	8a00015d 	bhi	3b7a84 <_Z16LoadPerfProfilesPKc+0x980>
  3b750c:	e15b0000 	cmp	fp, r0
  3b7510:	2080300b 	addcs	r3, r0, fp
  3b7514:	30803000 	addcc	r3, r0, r0
  3b7518:	e1500003 	cmp	r0, r3
  3b751c:	858d2014 	strhi	r2, [sp, #20]
  3b7520:	8a000104 	bhi	3b7938 <_Z16LoadPerfProfilesPKc+0x834>
  3b7524:	e1530002 	cmp	r3, r2
  3b7528:	21a03002 	movcs	r3, r2
  3b752c:	e58d3014 	str	r3, [sp, #20]
  3b7530:	e3530000 	cmp	r3, #0	; 0x0
  3b7534:	058d3010 	streq	r3, [sp, #16]
  3b7538:	1a0000fe 	bne	3b7938 <_Z16LoadPerfProfilesPKc+0x834>
  3b753c:	e59d2010 	ldr	r2, [sp, #16]
  3b7540:	e3a03f49 	mov	r3, #292	; 0x124
  3b7544:	e1a0a00b 	mov	sl, fp
  3b7548:	e0282893 	mla	r8, r3, r8, r2
  3b754c:	ea000000 	b	3b7554 <_Z16LoadPerfProfilesPKc+0x450>
  3b7550:	e2888f49 	add	r8, r8, #292	; 0x124
  3b7554:	e3580000 	cmp	r8, #0	; 0x0
  3b7558:	0a000002 	beq	3b7568 <_Z16LoadPerfProfilesPKc+0x464>
  3b755c:	e1a00008 	mov	r0, r8
  3b7560:	e59d1008 	ldr	r1, [sp, #8]
  3b7564:	ebfffd99 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b7568:	e25aa001 	subs	sl, sl, #1	; 0x1
  3b756c:	1afffff7 	bne	3b7550 <_Z16LoadPerfProfilesPKc+0x44c>
  3b7570:	e7943005 	ldr	r3, [r4, r5]
  3b7574:	e593a000 	ldr	sl, [r3]
  3b7578:	e157000a 	cmp	r7, sl
  3b757c:	059d8010 	ldreq	r8, [sp, #16]
  3b7580:	0a000009 	beq	3b75ac <_Z16LoadPerfProfilesPKc+0x4a8>
  3b7584:	e59d8010 	ldr	r8, [sp, #16]
  3b7588:	e3580000 	cmp	r8, #0	; 0x0
  3b758c:	0a000002 	beq	3b759c <_Z16LoadPerfProfilesPKc+0x498>
  3b7590:	e1a00008 	mov	r0, r8
  3b7594:	e1a0100a 	mov	r1, sl
  3b7598:	ebfffd8c 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b759c:	e28aaf49 	add	sl, sl, #292	; 0x124
  3b75a0:	e2888f49 	add	r8, r8, #292	; 0x124
  3b75a4:	e157000a 	cmp	r7, sl
  3b75a8:	1afffff6 	bne	3b7588 <_Z16LoadPerfProfilesPKc+0x484>
  3b75ac:	e3a02f49 	mov	r2, #292	; 0x124
  3b75b0:	e7943005 	ldr	r3, [r4, r5]
  3b75b4:	e0228b92 	mla	r2, r2, fp, r8
  3b75b8:	e5938004 	ldr	r8, [r3, #4]
  3b75bc:	e1570008 	cmp	r7, r8
  3b75c0:	e58d2018 	str	r2, [sp, #24]
  3b75c4:	0a00000a 	beq	3b75f4 <_Z16LoadPerfProfilesPKc+0x4f0>
  3b75c8:	e1a0a002 	mov	sl, r2
  3b75cc:	e35a0000 	cmp	sl, #0	; 0x0
  3b75d0:	0a000002 	beq	3b75e0 <_Z16LoadPerfProfilesPKc+0x4dc>
  3b75d4:	e1a0000a 	mov	r0, sl
  3b75d8:	e1a01007 	mov	r1, r7
  3b75dc:	ebfffd7b 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b75e0:	e2877f49 	add	r7, r7, #292	; 0x124
  3b75e4:	e28aaf49 	add	sl, sl, #292	; 0x124
  3b75e8:	e1580007 	cmp	r8, r7
  3b75ec:	1afffff6 	bne	3b75cc <_Z16LoadPerfProfilesPKc+0x4c8>
  3b75f0:	e58da018 	str	sl, [sp, #24]
  3b75f4:	e7943005 	ldr	r3, [r4, r5]
  3b75f8:	e5930004 	ldr	r0, [r3, #4]
  3b75fc:	e593a000 	ldr	sl, [r3]
  3b7600:	e15a0000 	cmp	sl, r0
  3b7604:	e58d000c 	str	r0, [sp, #12]
  3b7608:	0a00008b 	beq	3b783c <_Z16LoadPerfProfilesPKc+0x738>
  3b760c:	e7947009 	ldr	r7, [r4, r9]
  3b7610:	e58d401c 	str	r4, [sp, #28]
  3b7614:	e59a40f0 	ldr	r4, [sl, #240]
  3b7618:	e28ab0f0 	add	fp, sl, #240	; 0xf0
  3b761c:	e59a90f4 	ldr	r9, [sl, #244]
  3b7620:	e1540009 	cmp	r4, r9
  3b7624:	0a000006 	beq	3b7644 <_Z16LoadPerfProfilesPKc+0x540>
  3b7628:	e5948000 	ldr	r8, [r4]
  3b762c:	e248800c 	sub	r8, r8, #12	; 0xc
  3b7630:	e1580007 	cmp	r8, r7
  3b7634:	1a000115 	bne	3b7a90 <_Z16LoadPerfProfilesPKc+0x98c>
  3b7638:	e2844008 	add	r4, r4, #8	; 0x8
  3b763c:	e1590004 	cmp	r9, r4
  3b7640:	1afffff8 	bne	3b7628 <_Z16LoadPerfProfilesPKc+0x524>
  3b7644:	e59b0000 	ldr	r0, [fp]
  3b7648:	e3500000 	cmp	r0, #0	; 0x0
  3b764c:	0a000001 	beq	3b7658 <_Z16LoadPerfProfilesPKc+0x554>
  3b7650:	e3a01000 	mov	r1, #0	; 0x0
  3b7654:	ebff5349 	bl	38c380 <_Z10CustomFreePvi>
  3b7658:	e59a40c4 	ldr	r4, [sl, #196]
  3b765c:	e244400c 	sub	r4, r4, #12	; 0xc
  3b7660:	e1540007 	cmp	r4, r7
  3b7664:	1a0000d0 	bne	3b79ac <_Z16LoadPerfProfilesPKc+0x8a8>
  3b7668:	e59a40ac 	ldr	r4, [sl, #172]
  3b766c:	e28ab0ac 	add	fp, sl, #172	; 0xac
  3b7670:	e59a90b0 	ldr	r9, [sl, #176]
  3b7674:	e1540009 	cmp	r4, r9
  3b7678:	0a000005 	beq	3b7694 <_Z16LoadPerfProfilesPKc+0x590>
  3b767c:	e4948004 	ldr	r8, [r4], #4
  3b7680:	e248800c 	sub	r8, r8, #12	; 0xc
  3b7684:	e1580007 	cmp	r8, r7
  3b7688:	1a0000f4 	bne	3b7a60 <_Z16LoadPerfProfilesPKc+0x95c>
  3b768c:	e1590004 	cmp	r9, r4
  3b7690:	1afffff9 	bne	3b767c <_Z16LoadPerfProfilesPKc+0x578>
  3b7694:	e59b0000 	ldr	r0, [fp]
  3b7698:	e3500000 	cmp	r0, #0	; 0x0
  3b769c:	0a000001 	beq	3b76a8 <_Z16LoadPerfProfilesPKc+0x5a4>
  3b76a0:	e3a01000 	mov	r1, #0	; 0x0
  3b76a4:	ebff5335 	bl	38c380 <_Z10CustomFreePvi>
  3b76a8:	e59a4078 	ldr	r4, [sl, #120]
  3b76ac:	e28ab078 	add	fp, sl, #120	; 0x78
  3b76b0:	e59a907c 	ldr	r9, [sl, #124]
  3b76b4:	e1540009 	cmp	r4, r9
  3b76b8:	0a000010 	beq	3b7700 <_Z16LoadPerfProfilesPKc+0x5fc>
  3b76bc:	e5940010 	ldr	r0, [r4, #16]
  3b76c0:	e3500000 	cmp	r0, #0	; 0x0
  3b76c4:	0a000001 	beq	3b76d0 <_Z16LoadPerfProfilesPKc+0x5cc>
  3b76c8:	e3a01000 	mov	r1, #0	; 0x0
  3b76cc:	ebff532b 	bl	38c380 <_Z10CustomFreePvi>
  3b76d0:	e5940004 	ldr	r0, [r4, #4]
  3b76d4:	e3500000 	cmp	r0, #0	; 0x0
  3b76d8:	0a000001 	beq	3b76e4 <_Z16LoadPerfProfilesPKc+0x5e0>
  3b76dc:	e3a01000 	mov	r1, #0	; 0x0
  3b76e0:	ebff5326 	bl	38c380 <_Z10CustomFreePvi>
  3b76e4:	e5948000 	ldr	r8, [r4]
  3b76e8:	e248800c 	sub	r8, r8, #12	; 0xc
  3b76ec:	e1580007 	cmp	r8, r7
  3b76f0:	1a0000b6 	bne	3b79d0 <_Z16LoadPerfProfilesPKc+0x8cc>
  3b76f4:	e284401c 	add	r4, r4, #28	; 0x1c
  3b76f8:	e1590004 	cmp	r9, r4
  3b76fc:	1affffee 	bne	3b76bc <_Z16LoadPerfProfilesPKc+0x5b8>
  3b7700:	e59b0000 	ldr	r0, [fp]
  3b7704:	e3500000 	cmp	r0, #0	; 0x0
  3b7708:	0a000001 	beq	3b7714 <_Z16LoadPerfProfilesPKc+0x610>
  3b770c:	e3a01000 	mov	r1, #0	; 0x0
  3b7710:	ebff531a 	bl	38c380 <_Z10CustomFreePvi>
  3b7714:	e59a4050 	ldr	r4, [sl, #80]
  3b7718:	e244400c 	sub	r4, r4, #12	; 0xc
  3b771c:	e1540007 	cmp	r4, r7
  3b7720:	1a0000b3 	bne	3b79f4 <_Z16LoadPerfProfilesPKc+0x8f0>
  3b7724:	e59a0040 	ldr	r0, [sl, #64]
  3b7728:	e3500000 	cmp	r0, #0	; 0x0
  3b772c:	0a000001 	beq	3b7738 <_Z16LoadPerfProfilesPKc+0x634>
  3b7730:	e3a01000 	mov	r1, #0	; 0x0
  3b7734:	ebff5311 	bl	38c380 <_Z10CustomFreePvi>
  3b7738:	e59a0034 	ldr	r0, [sl, #52]
  3b773c:	e3500000 	cmp	r0, #0	; 0x0
  3b7740:	0a000001 	beq	3b774c <_Z16LoadPerfProfilesPKc+0x648>
  3b7744:	e3a01000 	mov	r1, #0	; 0x0
  3b7748:	ebff530c 	bl	38c380 <_Z10CustomFreePvi>
  3b774c:	e59a4030 	ldr	r4, [sl, #48]
  3b7750:	e244400c 	sub	r4, r4, #12	; 0xc
  3b7754:	e1540007 	cmp	r4, r7
  3b7758:	1a000081 	bne	3b7964 <_Z16LoadPerfProfilesPKc+0x860>
  3b775c:	e59a4024 	ldr	r4, [sl, #36]
  3b7760:	e28ab024 	add	fp, sl, #36	; 0x24
  3b7764:	e59a9028 	ldr	r9, [sl, #40]
  3b7768:	e1540009 	cmp	r4, r9
  3b776c:	0a000005 	beq	3b7788 <_Z16LoadPerfProfilesPKc+0x684>
  3b7770:	e4948004 	ldr	r8, [r4], #4
  3b7774:	e248800c 	sub	r8, r8, #12	; 0xc
  3b7778:	e1580007 	cmp	r8, r7
  3b777c:	1a0000a5 	bne	3b7a18 <_Z16LoadPerfProfilesPKc+0x914>
  3b7780:	e1590004 	cmp	r9, r4
  3b7784:	1afffff9 	bne	3b7770 <_Z16LoadPerfProfilesPKc+0x66c>
  3b7788:	e59b0000 	ldr	r0, [fp]
  3b778c:	e3500000 	cmp	r0, #0	; 0x0
  3b7790:	0a000001 	beq	3b779c <_Z16LoadPerfProfilesPKc+0x698>
  3b7794:	e3a01000 	mov	r1, #0	; 0x0
  3b7798:	ebff52f8 	bl	38c380 <_Z10CustomFreePvi>
  3b779c:	e59a0018 	ldr	r0, [sl, #24]
  3b77a0:	e3500000 	cmp	r0, #0	; 0x0
  3b77a4:	0a000001 	beq	3b77b0 <_Z16LoadPerfProfilesPKc+0x6ac>
  3b77a8:	e3a01000 	mov	r1, #0	; 0x0
  3b77ac:	ebff52f3 	bl	38c380 <_Z10CustomFreePvi>
  3b77b0:	e59a400c 	ldr	r4, [sl, #12]
  3b77b4:	e28ab00c 	add	fp, sl, #12	; 0xc
  3b77b8:	e59a9010 	ldr	r9, [sl, #16]
  3b77bc:	e1540009 	cmp	r4, r9
  3b77c0:	0a000005 	beq	3b77dc <_Z16LoadPerfProfilesPKc+0x6d8>
  3b77c4:	e4948004 	ldr	r8, [r4], #4
  3b77c8:	e248800c 	sub	r8, r8, #12	; 0xc
  3b77cc:	e1580007 	cmp	r8, r7
  3b77d0:	1a00006c 	bne	3b7988 <_Z16LoadPerfProfilesPKc+0x884>
  3b77d4:	e1590004 	cmp	r9, r4
  3b77d8:	1afffff9 	bne	3b77c4 <_Z16LoadPerfProfilesPKc+0x6c0>
  3b77dc:	e59b0000 	ldr	r0, [fp]
  3b77e0:	e3500000 	cmp	r0, #0	; 0x0
  3b77e4:	0a000001 	beq	3b77f0 <_Z16LoadPerfProfilesPKc+0x6ec>
  3b77e8:	e3a01000 	mov	r1, #0	; 0x0
  3b77ec:	ebff52e3 	bl	38c380 <_Z10CustomFreePvi>
  3b77f0:	e89a0210 	ldm	sl, {r4, r9}
  3b77f4:	e1540009 	cmp	r4, r9
  3b77f8:	0a000005 	beq	3b7814 <_Z16LoadPerfProfilesPKc+0x710>
  3b77fc:	e4948004 	ldr	r8, [r4], #4
  3b7800:	e248800c 	sub	r8, r8, #12	; 0xc
  3b7804:	e1580007 	cmp	r8, r7
  3b7808:	1a00008b 	bne	3b7a3c <_Z16LoadPerfProfilesPKc+0x938>
  3b780c:	e1590004 	cmp	r9, r4
  3b7810:	1afffff9 	bne	3b77fc <_Z16LoadPerfProfilesPKc+0x6f8>
  3b7814:	e59a0000 	ldr	r0, [sl]
  3b7818:	e3500000 	cmp	r0, #0	; 0x0
  3b781c:	0a000001 	beq	3b7828 <_Z16LoadPerfProfilesPKc+0x724>
  3b7820:	e3a01000 	mov	r1, #0	; 0x0
  3b7824:	ebff52d5 	bl	38c380 <_Z10CustomFreePvi>
  3b7828:	e59d100c 	ldr	r1, [sp, #12]
  3b782c:	e28aaf49 	add	sl, sl, #292	; 0x124
  3b7830:	e151000a 	cmp	r1, sl
  3b7834:	1affff76 	bne	3b7614 <_Z16LoadPerfProfilesPKc+0x510>
  3b7838:	e59d401c 	ldr	r4, [sp, #28]
  3b783c:	e7943005 	ldr	r3, [r4, r5]
  3b7840:	e5930000 	ldr	r0, [r3]
  3b7844:	e3500000 	cmp	r0, #0	; 0x0
  3b7848:	0a000001 	beq	3b7854 <_Z16LoadPerfProfilesPKc+0x750>
  3b784c:	e3a01000 	mov	r1, #0	; 0x0
  3b7850:	ebff52ca 	bl	38c380 <_Z10CustomFreePvi>
  3b7854:	e59d0014 	ldr	r0, [sp, #20]
  3b7858:	e3a02f49 	mov	r2, #292	; 0x124
  3b785c:	e59d1010 	ldr	r1, [sp, #16]
  3b7860:	e7943005 	ldr	r3, [r4, r5]
  3b7864:	e0221092 	mla	r2, r2, r0, r1
  3b7868:	e59d0018 	ldr	r0, [sp, #24]
  3b786c:	e5831000 	str	r1, [r3]
  3b7870:	e5830004 	str	r0, [r3, #4]
  3b7874:	e59d0008 	ldr	r0, [sp, #8]
  3b7878:	e5832008 	str	r2, [r3, #8]
  3b787c:	eafffe86 	b	3b729c <_Z16LoadPerfProfilesPKc+0x198>
  3b7880:	e59d2010 	ldr	r2, [sp, #16]
  3b7884:	e05bb002 	subs	fp, fp, r2
  3b7888:	0a00000a 	beq	3b78b8 <_Z16LoadPerfProfilesPKc+0x7b4>
  3b788c:	e1a0900b 	mov	r9, fp
  3b7890:	e1a0a008 	mov	sl, r8
  3b7894:	ea000000 	b	3b789c <_Z16LoadPerfProfilesPKc+0x798>
  3b7898:	e28aaf49 	add	sl, sl, #292	; 0x124
  3b789c:	e35a0000 	cmp	sl, #0	; 0x0
  3b78a0:	0a000002 	beq	3b78b0 <_Z16LoadPerfProfilesPKc+0x7ac>
  3b78a4:	e1a0000a 	mov	r0, sl
  3b78a8:	e59d100c 	ldr	r1, [sp, #12]
  3b78ac:	ebfffcc7 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b78b0:	e2599001 	subs	r9, r9, #1	; 0x1
  3b78b4:	1afffff7 	bne	3b7898 <_Z16LoadPerfProfilesPKc+0x794>
  3b78b8:	e7943005 	ldr	r3, [r4, r5]
  3b78bc:	e3a02f49 	mov	r2, #292	; 0x124
  3b78c0:	e1570008 	cmp	r7, r8
  3b78c4:	e593a004 	ldr	sl, [r3, #4]
  3b78c8:	e02aab92 	mla	sl, r2, fp, sl
  3b78cc:	e583a004 	str	sl, [r3, #4]
  3b78d0:	0a00001e 	beq	3b7950 <_Z16LoadPerfProfilesPKc+0x84c>
  3b78d4:	e1a09007 	mov	r9, r7
  3b78d8:	ea000000 	b	3b78e0 <_Z16LoadPerfProfilesPKc+0x7dc>
  3b78dc:	e28aaf49 	add	sl, sl, #292	; 0x124
  3b78e0:	e35a0000 	cmp	sl, #0	; 0x0
  3b78e4:	0a000002 	beq	3b78f4 <_Z16LoadPerfProfilesPKc+0x7f0>
  3b78e8:	e1a0000a 	mov	r0, sl
  3b78ec:	e1a01009 	mov	r1, r9
  3b78f0:	ebfffcb6 	bl	3b6bd0 <_ZN7Structs11PerfProfileC1ERKS0_>
  3b78f4:	e2899f49 	add	r9, r9, #292	; 0x124
  3b78f8:	e1580009 	cmp	r8, r9
  3b78fc:	1afffff6 	bne	3b78dc <_Z16LoadPerfProfilesPKc+0x7d8>
  3b7900:	e7943005 	ldr	r3, [r4, r5]
  3b7904:	e3a01f49 	mov	r1, #292	; 0x124
  3b7908:	e59d0010 	ldr	r0, [sp, #16]
  3b790c:	e59da00c 	ldr	sl, [sp, #12]
  3b7910:	e5932004 	ldr	r2, [r3, #4]
  3b7914:	e0222091 	mla	r2, r1, r0, r2
  3b7918:	e5832004 	str	r2, [r3, #4]
  3b791c:	e1a00007 	mov	r0, r7
  3b7920:	e1a0100a 	mov	r1, sl
  3b7924:	e2877f49 	add	r7, r7, #292	; 0x124
  3b7928:	ebfff653 	bl	3b527c <_ZN7Structs11PerfProfileaSERKS0_>
  3b792c:	e1580007 	cmp	r8, r7
  3b7930:	1afffff9 	bne	3b791c <_Z16LoadPerfProfilesPKc+0x818>
  3b7934:	eafffee5 	b	3b74d0 <_Z16LoadPerfProfilesPKc+0x3cc>
  3b7938:	e59d1014 	ldr	r1, [sp, #20]
  3b793c:	e3a00f49 	mov	r0, #292	; 0x124
  3b7940:	e0000190 	mul	r0, r0, r1
  3b7944:	ebff5287 	bl	38c368 <_Z11CustomAllocj>
  3b7948:	e58d0010 	str	r0, [sp, #16]
  3b794c:	eafffefa 	b	3b753c <_Z16LoadPerfProfilesPKc+0x438>
  3b7950:	e59d0010 	ldr	r0, [sp, #16]
  3b7954:	e022a092 	mla	r2, r2, r0, sl
  3b7958:	e5832004 	str	r2, [r3, #4]
  3b795c:	eafffedb 	b	3b74d0 <_Z16LoadPerfProfilesPKc+0x3cc>
  3b7960:	ebfee431 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3b7964:	e2840008 	add	r0, r4, #8	; 0x8
  3b7968:	e3e01000 	mvn	r1, #0	; 0x0
  3b796c:	eb23315b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7970:	e3500000 	cmp	r0, #0	; 0x0
  3b7974:	caffff78 	bgt	3b775c <_Z16LoadPerfProfilesPKc+0x658>
  3b7978:	e1a00004 	mov	r0, r4
  3b797c:	e3a01000 	mov	r1, #0	; 0x0
  3b7980:	ebff527e 	bl	38c380 <_Z10CustomFreePvi>
  3b7984:	eaffff74 	b	3b775c <_Z16LoadPerfProfilesPKc+0x658>
  3b7988:	e2880008 	add	r0, r8, #8	; 0x8
  3b798c:	e3e01000 	mvn	r1, #0	; 0x0
  3b7990:	eb233152 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7994:	e3500000 	cmp	r0, #0	; 0x0
  3b7998:	caffff8d 	bgt	3b77d4 <_Z16LoadPerfProfilesPKc+0x6d0>
  3b799c:	e1a00008 	mov	r0, r8
  3b79a0:	e3a01000 	mov	r1, #0	; 0x0
  3b79a4:	ebff5275 	bl	38c380 <_Z10CustomFreePvi>
  3b79a8:	eaffff89 	b	3b77d4 <_Z16LoadPerfProfilesPKc+0x6d0>
  3b79ac:	e2840008 	add	r0, r4, #8	; 0x8
  3b79b0:	e3e01000 	mvn	r1, #0	; 0x0
  3b79b4:	eb233149 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b79b8:	e3500000 	cmp	r0, #0	; 0x0
  3b79bc:	caffff29 	bgt	3b7668 <_Z16LoadPerfProfilesPKc+0x564>
  3b79c0:	e1a00004 	mov	r0, r4
  3b79c4:	e3a01000 	mov	r1, #0	; 0x0
  3b79c8:	ebff526c 	bl	38c380 <_Z10CustomFreePvi>
  3b79cc:	eaffff25 	b	3b7668 <_Z16LoadPerfProfilesPKc+0x564>
  3b79d0:	e2880008 	add	r0, r8, #8	; 0x8
  3b79d4:	e3e01000 	mvn	r1, #0	; 0x0
  3b79d8:	eb233140 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b79dc:	e3500000 	cmp	r0, #0	; 0x0
  3b79e0:	caffff43 	bgt	3b76f4 <_Z16LoadPerfProfilesPKc+0x5f0>
  3b79e4:	e1a00008 	mov	r0, r8
  3b79e8:	e3a01000 	mov	r1, #0	; 0x0
  3b79ec:	ebff5263 	bl	38c380 <_Z10CustomFreePvi>
  3b79f0:	eaffff3f 	b	3b76f4 <_Z16LoadPerfProfilesPKc+0x5f0>
  3b79f4:	e2840008 	add	r0, r4, #8	; 0x8
  3b79f8:	e3e01000 	mvn	r1, #0	; 0x0
  3b79fc:	eb233137 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7a00:	e3500000 	cmp	r0, #0	; 0x0
  3b7a04:	caffff46 	bgt	3b7724 <_Z16LoadPerfProfilesPKc+0x620>
  3b7a08:	e1a00004 	mov	r0, r4
  3b7a0c:	e3a01000 	mov	r1, #0	; 0x0
  3b7a10:	ebff525a 	bl	38c380 <_Z10CustomFreePvi>
  3b7a14:	eaffff42 	b	3b7724 <_Z16LoadPerfProfilesPKc+0x620>
  3b7a18:	e2880008 	add	r0, r8, #8	; 0x8
  3b7a1c:	e3e01000 	mvn	r1, #0	; 0x0
  3b7a20:	eb23312e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7a24:	e3500000 	cmp	r0, #0	; 0x0
  3b7a28:	caffff54 	bgt	3b7780 <_Z16LoadPerfProfilesPKc+0x67c>
  3b7a2c:	e1a00008 	mov	r0, r8
  3b7a30:	e3a01000 	mov	r1, #0	; 0x0
  3b7a34:	ebff5251 	bl	38c380 <_Z10CustomFreePvi>
  3b7a38:	eaffff50 	b	3b7780 <_Z16LoadPerfProfilesPKc+0x67c>
  3b7a3c:	e2880008 	add	r0, r8, #8	; 0x8
  3b7a40:	e3e01000 	mvn	r1, #0	; 0x0
  3b7a44:	eb233125 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7a48:	e3500000 	cmp	r0, #0	; 0x0
  3b7a4c:	caffff6e 	bgt	3b780c <_Z16LoadPerfProfilesPKc+0x708>
  3b7a50:	e1a00008 	mov	r0, r8
  3b7a54:	e3a01000 	mov	r1, #0	; 0x0
  3b7a58:	ebff5248 	bl	38c380 <_Z10CustomFreePvi>
  3b7a5c:	eaffff6a 	b	3b780c <_Z16LoadPerfProfilesPKc+0x708>
  3b7a60:	e2880008 	add	r0, r8, #8	; 0x8
  3b7a64:	e3e01000 	mvn	r1, #0	; 0x0
  3b7a68:	eb23311c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7a6c:	e3500000 	cmp	r0, #0	; 0x0
  3b7a70:	caffff05 	bgt	3b768c <_Z16LoadPerfProfilesPKc+0x588>
  3b7a74:	e1a00008 	mov	r0, r8
  3b7a78:	e3a01000 	mov	r1, #0	; 0x0
  3b7a7c:	ebff523f 	bl	38c380 <_Z10CustomFreePvi>
  3b7a80:	eaffff01 	b	3b768c <_Z16LoadPerfProfilesPKc+0x588>
  3b7a84:	e59f0040 	ldr	r0, [pc, #64]	; 3b7acc <_Z16LoadPerfProfilesPKc+0x9c8>
  3b7a88:	e08f0000 	add	r0, pc, r0
  3b7a8c:	eb2206a7 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3b7a90:	e2880008 	add	r0, r8, #8	; 0x8
  3b7a94:	e3e01000 	mvn	r1, #0	; 0x0
  3b7a98:	eb233110 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b7a9c:	e3500000 	cmp	r0, #0	; 0x0
  3b7aa0:	cafffee4 	bgt	3b7638 <_Z16LoadPerfProfilesPKc+0x534>
  3b7aa4:	e1a00008 	mov	r0, r8
  3b7aa8:	e3a01000 	mov	r1, #0	; 0x0
  3b7aac:	ebff5233 	bl	38c380 <_Z10CustomFreePvi>
  3b7ab0:	eafffee0 	b	3b7638 <_Z16LoadPerfProfilesPKc+0x534>
  3b7ab4:	00004038 	.word	0x00004038
  3b7ab8:	00ace38c 	.word	0x00ace38c
  3b7abc:	0000429c 	.word	0x0000429c
  3b7ac0:	000041b8 	.word	0x000041b8
  3b7ac4:	00975ef4 	.word	0x00975ef4
  3b7ac8:	00003058 	.word	0x00003058
  3b7acc:	008d7d20 	.word	0x008d7d20
