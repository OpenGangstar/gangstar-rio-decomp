/* _ZN20AmbulanceSideMissionD1Ev
 * AmbulanceSideMission::~AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5887
 * Address: 0x0047adac  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5887
 * Status: analysis listing
 */

0047adac <_ZN20AmbulanceSideMissionD1Ev>:
  47adac:	e92d4030 	push	{r4, r5, lr}
  47adb0:	e59f5058 	ldr	r5, [pc, #88]	; 47ae10 <_ZN20AmbulanceSideMissionD1Ev+0x64>
  47adb4:	e59f3058 	ldr	r3, [pc, #88]	; 47ae14 <_ZN20AmbulanceSideMissionD1Ev+0x68>
  47adb8:	e1a04000 	mov	r4, r0
  47adbc:	e08f5005 	add	r5, pc, r5
  47adc0:	e590002c 	ldr	r0, [r0, #44]
  47adc4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47adc8:	e7953003 	ldr	r3, [r5, r3]
  47adcc:	e3500000 	cmp	r0, #0	; 0x0
  47add0:	e2833008 	add	r3, r3, #8	; 0x8
  47add4:	e5843000 	str	r3, [r4]
  47add8:	0a000001 	beq	47ade4 <_ZN20AmbulanceSideMissionD1Ev+0x38>
  47addc:	e3a01000 	mov	r1, #0	; 0x0
  47ade0:	ebfc4566 	bl	38c380 <_Z10CustomFreePvi>
  47ade4:	e59f302c 	ldr	r3, [pc, #44]	; 47ae18 <_ZN20AmbulanceSideMissionD1Ev+0x6c>
  47ade8:	e28d1004 	add	r1, sp, #4	; 0x4
  47adec:	e5940024 	ldr	r0, [r4, #36]
  47adf0:	e7953003 	ldr	r3, [r5, r3]
  47adf4:	e240000c 	sub	r0, r0, #12	; 0xc
  47adf8:	e2833008 	add	r3, r3, #8	; 0x8
  47adfc:	e5843000 	str	r3, [r4]
  47ae00:	ebfe2896 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47ae04:	e1a00004 	mov	r0, r4
  47ae08:	e28dd00c 	add	sp, sp, #12	; 0xc
  47ae0c:	e8bd8030 	pop	{r4, r5, pc}
  47ae10:	00a0a6e8 	.word	0x00a0a6e8
  47ae14:	00000cd8 	.word	0x00000cd8
  47ae18:	0000455c 	.word	0x0000455c
