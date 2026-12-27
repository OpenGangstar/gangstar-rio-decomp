/* _ZN7EnvZoneD1Ev
 * EnvZone::~EnvZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15559
 * Address: 0x0048836c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 15559
 * Status: analysis listing
 */

0048836c <_ZN7EnvZoneD1Ev>:
  48836c:	e92d4030 	push	{r4, r5, lr}
  488370:	e59f5094 	ldr	r5, [pc, #148]	; 48840c <_ZN7EnvZoneD1Ev+0xa0>
  488374:	e59f3094 	ldr	r3, [pc, #148]	; 488410 <_ZN7EnvZoneD1Ev+0xa4>
  488378:	e1a04000 	mov	r4, r0
  48837c:	e08f5005 	add	r5, pc, r5
  488380:	e59000e0 	ldr	r0, [r0, #224]
  488384:	e24dd014 	sub	sp, sp, #20	; 0x14
  488388:	e7953003 	ldr	r3, [r5, r3]
  48838c:	e28d100c 	add	r1, sp, #12	; 0xc
  488390:	e240000c 	sub	r0, r0, #12	; 0xc
  488394:	e2832f45 	add	r2, r3, #276	; 0x114
  488398:	e2833008 	add	r3, r3, #8	; 0x8
  48839c:	e5842004 	str	r2, [r4, #4]
  4883a0:	e5843000 	str	r3, [r4]
  4883a4:	ebfdf32d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4883a8:	e28400b8 	add	r0, r4, #184	; 0xb8
  4883ac:	eb124111 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4883b0:	e59400b4 	ldr	r0, [r4, #180]
  4883b4:	e28d1008 	add	r1, sp, #8	; 0x8
  4883b8:	e240000c 	sub	r0, r0, #12	; 0xc
  4883bc:	ebfdf327 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4883c0:	e59400b0 	ldr	r0, [r4, #176]
  4883c4:	e28d1004 	add	r1, sp, #4	; 0x4
  4883c8:	e240000c 	sub	r0, r0, #12	; 0xc
  4883cc:	ebfdf323 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4883d0:	e59400ac 	ldr	r0, [r4, #172]
  4883d4:	e1a0100d 	mov	r1, sp
  4883d8:	e240000c 	sub	r0, r0, #12	; 0xc
  4883dc:	ebfdf31f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4883e0:	e59f302c 	ldr	r3, [pc, #44]	; 488414 <_ZN7EnvZoneD1Ev+0xa8>
  4883e4:	e1a00004 	mov	r0, r4
  4883e8:	e7953003 	ldr	r3, [r5, r3]
  4883ec:	e2832f45 	add	r2, r3, #276	; 0x114
  4883f0:	e2833008 	add	r3, r3, #8	; 0x8
  4883f4:	e5842004 	str	r2, [r4, #4]
  4883f8:	e5843000 	str	r3, [r4]
  4883fc:	ebfd0958 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  488400:	e1a00004 	mov	r0, r4
  488404:	e28dd014 	add	sp, sp, #20	; 0x14
  488408:	e8bd8030 	pop	{r4, r5, pc}
  48840c:	009fd128 	.word	0x009fd128
  488410:	00001b94 	.word	0x00001b94
  488414:	00000824 	.word	0x00000824
