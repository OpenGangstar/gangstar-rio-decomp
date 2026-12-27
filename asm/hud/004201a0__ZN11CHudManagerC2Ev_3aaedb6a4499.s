/* _ZN11CHudManagerC2Ev
 * CHudManager::CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17397
 * Address: 0x004201a0  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 17397
 * Status: analysis listing
 */

004201a0 <_ZN11CHudManagerC2Ev>:
  4201a0:	e59fc144 	ldr	ip, [pc, #324]	; 4202ec <_ZN11CHudManagerC2Ev+0x14c>
  4201a4:	e3a02050 	mov	r2, #80	; 0x50
  4201a8:	e59f1140 	ldr	r1, [pc, #320]	; 4202f0 <_ZN11CHudManagerC2Ev+0x150>
  4201ac:	e3a03001 	mov	r3, #1	; 0x1
  4201b0:	e08fc00c 	add	ip, pc, ip
  4201b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4201b8:	e59f5134 	ldr	r5, [pc, #308]	; 4202f4 <_ZN11CHudManagerC2Ev+0x154>
  4201bc:	e1a04000 	mov	r4, r0
  4201c0:	e79c1001 	ldr	r1, [ip, r1]
  4201c4:	e08f5005 	add	r5, pc, r5
  4201c8:	e3a06000 	mov	r6, #0	; 0x0
  4201cc:	e2811008 	add	r1, r1, #8	; 0x8
  4201d0:	e5806004 	str	r6, [r0, #4]
  4201d4:	e5841000 	str	r1, [r4]
  4201d8:	e3a00018 	mov	r0, #24	; 0x18
  4201dc:	e1a01005 	mov	r1, r5
  4201e0:	ebfdb031 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4201e4:	e1a01004 	mov	r1, r4
  4201e8:	e1a07000 	mov	r7, r0
  4201ec:	eb00162e 	bl	425aac <_ZN11CWalkingHudC1EP11CHudManager>
  4201f0:	e5847008 	str	r7, [r4, #8]
  4201f4:	e3a02051 	mov	r2, #81	; 0x51
  4201f8:	e3a03001 	mov	r3, #1	; 0x1
  4201fc:	e1a01005 	mov	r1, r5
  420200:	e3a00018 	mov	r0, #24	; 0x18
  420204:	ebfdb028 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420208:	e1a01004 	mov	r1, r4
  42020c:	e1a07000 	mov	r7, r0
  420210:	ebff46e4 	bl	3f1da8 <_ZN11CDrivingHudC1EP11CHudManager>
  420214:	e584700c 	str	r7, [r4, #12]
  420218:	e3a02052 	mov	r2, #82	; 0x52
  42021c:	e3a03001 	mov	r3, #1	; 0x1
  420220:	e1a01005 	mov	r1, r5
  420224:	e3a00018 	mov	r0, #24	; 0x18
  420228:	ebfdb01f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  42022c:	e1a01004 	mov	r1, r4
  420230:	e1a07000 	mov	r7, r0
  420234:	ebff4b84 	bl	3f304c <_ZN10CFlyingHudC1EP11CHudManager>
  420238:	e5847010 	str	r7, [r4, #16]
  42023c:	e3a02053 	mov	r2, #83	; 0x53
  420240:	e3a03001 	mov	r3, #1	; 0x1
  420244:	e1a01005 	mov	r1, r5
  420248:	e3a00018 	mov	r0, #24	; 0x18
  42024c:	ebfdb016 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420250:	e1a01004 	mov	r1, r4
  420254:	e1a07000 	mov	r7, r0
  420258:	eb001a31 	bl	426b24 <_ZN10CSniperHudC1EP11CHudManager>
  42025c:	e5847014 	str	r7, [r4, #20]
  420260:	e3a02054 	mov	r2, #84	; 0x54
  420264:	e3a03001 	mov	r3, #1	; 0x1
  420268:	e1a01005 	mov	r1, r5
  42026c:	e3a00018 	mov	r0, #24	; 0x18
  420270:	ebfdb00d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420274:	e1a01004 	mov	r1, r4
  420278:	e1a07000 	mov	r7, r0
  42027c:	ebff4530 	bl	3f1744 <_ZN10CCameraHudC1EP11CHudManager>
  420280:	e1a01005 	mov	r1, r5
  420284:	e3a02055 	mov	r2, #85	; 0x55
  420288:	e3a03001 	mov	r3, #1	; 0x1
  42028c:	e5847018 	str	r7, [r4, #24]
  420290:	e3a00018 	mov	r0, #24	; 0x18
  420294:	ebfdb004 	bl	38c2ac <_Z11CustomAllocjPKcii>
  420298:	e1a01004 	mov	r1, r4
  42029c:	e1a05000 	mov	r5, r0
  4202a0:	eb001439 	bl	42538c <_ZN14CJetpackingHudC1EP11CHudManager>
  4202a4:	eef77a00 	fconsts	s15, #112
  4202a8:	e3003008 	movw	r3, #8	; 0x8
  4202ac:	e3403030 	movt	r3, #48	; 0x30
  4202b0:	e584501c 	str	r5, [r4, #28]
  4202b4:	e5843024 	str	r3, [r4, #36]
  4202b8:	e1a00004 	mov	r0, r4
  4202bc:	e3a03502 	mov	r3, #8388608	; 0x800000
  4202c0:	e5c46114 	strb	r6, [r4, #276]
  4202c4:	e5846100 	str	r6, [r4, #256]
  4202c8:	e5843020 	str	r3, [r4, #32]
  4202cc:	e5846104 	str	r6, [r4, #260]
  4202d0:	e5846108 	str	r6, [r4, #264]
  4202d4:	e584610c 	str	r6, [r4, #268]
  4202d8:	e5846110 	str	r6, [r4, #272]
  4202dc:	edc47a0c 	fsts	s15, [r4, #48]
  4202e0:	edc47a0a 	fsts	s15, [r4, #40]
  4202e4:	edc47a0b 	fsts	s15, [r4, #44]
  4202e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4202ec:	00a652f4 	.word	0x00a652f4
  4202f0:	00001624 	.word	0x00001624
  4202f4:	0091634c 	.word	0x0091634c
