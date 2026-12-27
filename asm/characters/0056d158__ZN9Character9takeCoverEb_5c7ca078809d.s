/* _ZN9Character9takeCoverEb
 * Character::takeCover(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24501
 * Address: 0x0056d158  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24501
 * Status: analysis listing
 */

0056d158 <_ZN9Character9takeCoverEb>:
  56d158:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56d15c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  56d160:	e5903000 	ldr	r3, [r0]
  56d164:	e1a04000 	mov	r4, r0
  56d168:	e1a06001 	mov	r6, r1
  56d16c:	e1a0e00f 	mov	lr, pc
  56d170:	e593f144 	ldr	pc, [r3, #324]
  56d174:	e2505000 	subs	r5, r0, #0	; 0x0
  56d178:	1a000038 	bne	56d260 <_ZN9Character9takeCoverEb+0x108>
  56d17c:	e3560000 	cmp	r6, #0	; 0x0
  56d180:	1a000038 	bne	56d268 <_ZN9Character9takeCoverEb+0x110>
  56d184:	e59f2178 	ldr	r2, [pc, #376]	; 56d304 <_ZN9Character9takeCoverEb+0x1ac>
  56d188:	e3073abc 	movw	r3, #31420	; 0x7abc
  56d18c:	e3403001 	movt	r3, #1	; 0x1
  56d190:	e79f2002 	ldr	r2, [pc, r2]
  56d194:	e5922000 	ldr	r2, [r2]
  56d198:	e7923003 	ldr	r3, [r2, r3]
  56d19c:	e593301c 	ldr	r3, [r3, #28]
  56d1a0:	e1a00003 	mov	r0, r3
  56d1a4:	e5933000 	ldr	r3, [r3]
  56d1a8:	e1a0e00f 	mov	lr, pc
  56d1ac:	e593f010 	ldr	pc, [r3, #16]
  56d1b0:	e59f2150 	ldr	r2, [pc, #336]	; 56d308 <_ZN9Character9takeCoverEb+0x1b0>
  56d1b4:	e3a03000 	mov	r3, #0	; 0x0
  56d1b8:	e5c43ab8 	strb	r3, [r4, #2744]
  56d1bc:	e79f5002 	ldr	r5, [pc, r2]
  56d1c0:	e58439c0 	str	r3, [r4, #2496]
  56d1c4:	e58409d0 	str	r0, [r4, #2512]
  56d1c8:	e5956000 	ldr	r6, [r5]
  56d1cc:	e1560003 	cmp	r6, r3
  56d1d0:	0a00003e 	beq	56d2d0 <_ZN9Character9takeCoverEb+0x178>
  56d1d4:	e5943000 	ldr	r3, [r4]
  56d1d8:	e1a00004 	mov	r0, r4
  56d1dc:	e1a0e00f 	mov	lr, pc
  56d1e0:	e593f164 	ldr	pc, [r3, #356]
  56d1e4:	e1a01004 	mov	r1, r4
  56d1e8:	e1a02000 	mov	r2, r0
  56d1ec:	e1a00006 	mov	r0, r6
  56d1f0:	eb01e253 	bl	5e5b44 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  56d1f4:	e5d43556 	ldrb	r3, [r4, #1366]
  56d1f8:	e1a00004 	mov	r0, r4
  56d1fc:	e3a010a3 	mov	r1, #163	; 0xa3
  56d200:	e3530000 	cmp	r3, #0	; 0x0
  56d204:	13a0209b 	movne	r2, #155	; 0x9b
  56d208:	03a0209c 	moveq	r2, #156	; 0x9c
  56d20c:	eb0027e6 	bl	5771ac <_ZN9Character9setActionEii>
  56d210:	e1a00004 	mov	r0, r4
  56d214:	e3a010a3 	mov	r1, #163	; 0xa3
  56d218:	eb0027c3 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  56d21c:	e3500000 	cmp	r0, #0	; 0x0
  56d220:	1a000004 	bne	56d238 <_ZN9Character9takeCoverEb+0xe0>
  56d224:	e1a00004 	mov	r0, r4
  56d228:	e3a01001 	mov	r1, #1	; 0x1
  56d22c:	e28dd00c 	add	sp, sp, #12	; 0xc
  56d230:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56d234:	ea009938 	b	59371c <_ZN9Character13setCoverStateEb>
  56d238:	e59fc0cc 	ldr	ip, [pc, #204]	; 56d30c <_ZN9Character9takeCoverEb+0x1b4>
  56d23c:	e1a00004 	mov	r0, r4
  56d240:	e3a010a3 	mov	r1, #163	; 0xa3
  56d244:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56d248:	e3a03001 	mov	r3, #1	; 0x1
  56d24c:	e79fc00c 	ldr	ip, [pc, ip]
  56d250:	e58dc000 	str	ip, [sp]
  56d254:	e3a0c000 	mov	ip, #0	; 0x0
  56d258:	e58dc004 	str	ip, [sp, #4]
  56d25c:	eb002807 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  56d260:	e28dd00c 	add	sp, sp, #12	; 0xc
  56d264:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56d268:	e30038b8 	movw	r3, #2232	; 0x8b8
  56d26c:	e5942670 	ldr	r2, [r4, #1648]
  56d270:	e3e0871e 	mvn	r8, #7864320	; 0x780000
  56d274:	e3e09000 	mvn	r9, #0	; 0x0
  56d278:	e184a0d3 	ldrd	sl, [r4, r3]
  56d27c:	e3822040 	orr	r2, r2, #64	; 0x40
  56d280:	e1a00004 	mov	r0, r4
  56d284:	e5842670 	str	r2, [r4, #1648]
  56d288:	e1a01005 	mov	r1, r5
  56d28c:	e00a6008 	and	r6, sl, r8
  56d290:	e00b7009 	and	r7, fp, r9
  56d294:	e18460f3 	strd	r6, [r4, r3]
  56d298:	eb004dbf 	bl	58099c <_ZN9Character11setClimbingEb>
  56d29c:	e59425ac 	ldr	r2, [r4, #1452]
  56d2a0:	e5c45623 	strb	r5, [r4, #1571]
  56d2a4:	e3a03001 	mov	r3, #1	; 0x1
  56d2a8:	e5845638 	str	r5, [r4, #1592]
  56d2ac:	e5c43554 	strb	r3, [r4, #1364]
  56d2b0:	e5922020 	ldr	r2, [r2, #32]
  56d2b4:	e59220a4 	ldr	r2, [r2, #164]
  56d2b8:	e582400c 	str	r4, [r2, #12]
  56d2bc:	e3e02000 	mvn	r2, #0	; 0x0
  56d2c0:	e5c43555 	strb	r3, [r4, #1365]
  56d2c4:	e5842560 	str	r2, [r4, #1376]
  56d2c8:	e5c43557 	strb	r3, [r4, #1367]
  56d2cc:	eaffffac 	b	56d184 <_ZN9Character9takeCoverEb+0x2c>
  56d2d0:	e59f1038 	ldr	r1, [pc, #56]	; 56d310 <_ZN9Character9takeCoverEb+0x1b8>
  56d2d4:	e3a020c0 	mov	r2, #192	; 0xc0
  56d2d8:	e3a03001 	mov	r3, #1	; 0x1
  56d2dc:	e3a0004c 	mov	r0, #76	; 0x4c
  56d2e0:	e08f1001 	add	r1, pc, r1
  56d2e4:	ebf87bf0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56d2e8:	e1a06000 	mov	r6, r0
  56d2ec:	eb01e171 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  56d2f0:	e1a00006 	mov	r0, r6
  56d2f4:	e5856000 	str	r6, [r5]
  56d2f8:	eb01e1bf 	bl	5e59fc <_ZN16AnimationManager4initEv>
  56d2fc:	e5956000 	ldr	r6, [r5]
  56d300:	eaffffb3 	b	56d1d4 <_ZN9Character9takeCoverEb+0x7c>
  56d304:	0091caf4 	.word	0x0091caf4
  56d308:	0091c920 	.word	0x0091c920
  56d30c:	0091a598 	.word	0x0091a598
  56d310:	007c9718 	.word	0x007c9718
