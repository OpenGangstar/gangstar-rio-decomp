/* _ZN20AmbulanceSideMissionD2Ev
 * AmbulanceSideMission::~AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29947
 * Address: 0x0047ad3c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29947
 * Status: analysis listing
 */

0047ad3c <_ZN20AmbulanceSideMissionD2Ev>:
  47ad3c:	e92d4030 	push	{r4, r5, lr}
  47ad40:	e59f5058 	ldr	r5, [pc, #88]	; 47ada0 <_ZN20AmbulanceSideMissionD2Ev+0x64>
  47ad44:	e59f3058 	ldr	r3, [pc, #88]	; 47ada4 <_ZN20AmbulanceSideMissionD2Ev+0x68>
  47ad48:	e1a04000 	mov	r4, r0
  47ad4c:	e08f5005 	add	r5, pc, r5
  47ad50:	e590002c 	ldr	r0, [r0, #44]
  47ad54:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47ad58:	e7953003 	ldr	r3, [r5, r3]
  47ad5c:	e3500000 	cmp	r0, #0	; 0x0
  47ad60:	e2833008 	add	r3, r3, #8	; 0x8
  47ad64:	e5843000 	str	r3, [r4]
  47ad68:	0a000001 	beq	47ad74 <_ZN20AmbulanceSideMissionD2Ev+0x38>
  47ad6c:	e3a01000 	mov	r1, #0	; 0x0
  47ad70:	ebfc4582 	bl	38c380 <_Z10CustomFreePvi>
  47ad74:	e59f302c 	ldr	r3, [pc, #44]	; 47ada8 <_ZN20AmbulanceSideMissionD2Ev+0x6c>
  47ad78:	e28d1004 	add	r1, sp, #4	; 0x4
  47ad7c:	e5940024 	ldr	r0, [r4, #36]
  47ad80:	e7953003 	ldr	r3, [r5, r3]
  47ad84:	e240000c 	sub	r0, r0, #12	; 0xc
  47ad88:	e2833008 	add	r3, r3, #8	; 0x8
  47ad8c:	e5843000 	str	r3, [r4]
  47ad90:	ebfe28b2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47ad94:	e1a00004 	mov	r0, r4
  47ad98:	e28dd00c 	add	sp, sp, #12	; 0xc
  47ad9c:	e8bd8030 	pop	{r4, r5, pc}
  47ada0:	00a0a758 	.word	0x00a0a758
  47ada4:	00000cd8 	.word	0x00000cd8
  47ada8:	0000455c 	.word	0x0000455c
