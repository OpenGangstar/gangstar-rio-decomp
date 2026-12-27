/* _ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE
 * SideMission::disableCheckpoints(std::vector<Checkpoint*, GameAllocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28937
 * Address: 0x0047bd2c  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28937
 * Status: analysis listing
 */

0047bd2c <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>:
  47bd2c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47bd30:	e5902004 	ldr	r2, [r0, #4]
  47bd34:	e5903000 	ldr	r3, [r0]
  47bd38:	e24dd014 	sub	sp, sp, #20	; 0x14
  47bd3c:	e59f4140 	ldr	r4, [pc, #320]	; 47be84 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x158>
  47bd40:	e1a07000 	mov	r7, r0
  47bd44:	e0631002 	rsb	r1, r3, r2
  47bd48:	e1b01121 	lsrs	r1, r1, #2
  47bd4c:	e08f4004 	add	r4, pc, r4
  47bd50:	0a000031 	beq	47be1c <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xf0>
  47bd54:	e59f112c 	ldr	r1, [pc, #300]	; 47be88 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x15c>
  47bd58:	e3a08000 	mov	r8, #0	; 0x0
  47bd5c:	e59fa128 	ldr	sl, [pc, #296]	; 47be8c <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x160>
  47bd60:	e1a06008 	mov	r6, r8
  47bd64:	e59f5124 	ldr	r5, [pc, #292]	; 47be90 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x164>
  47bd68:	e58d1004 	str	r1, [sp, #4]
  47bd6c:	e59f1120 	ldr	r1, [pc, #288]	; 47be94 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x168>
  47bd70:	e58d1008 	str	r1, [sp, #8]
  47bd74:	e59f111c 	ldr	r1, [pc, #284]	; 47be98 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x16c>
  47bd78:	e58d100c 	str	r1, [sp, #12]
  47bd7c:	e7930108 	ldr	r0, [r3, r8, lsl #2]
  47bd80:	e1a08108 	lsl	r8, r8, #2
  47bd84:	e3500000 	cmp	r0, #0	; 0x0
  47bd88:	0a00001e 	beq	47be08 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xdc>
  47bd8c:	e3a01000 	mov	r1, #0	; 0x0
  47bd90:	e3a02001 	mov	r2, #1	; 0x1
  47bd94:	ebfe91db 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47bd98:	e794900a 	ldr	r9, [r4, sl]
  47bd9c:	e5993000 	ldr	r3, [r9]
  47bda0:	e3130001 	tst	r3, #1	; 0x1
  47bda4:	0a000026 	beq	47be44 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x118>
  47bda8:	e7942005 	ldr	r2, [r4, r5]
  47bdac:	e5971000 	ldr	r1, [r7]
  47bdb0:	e5b230fc 	ldr	r3, [r2, #252]!
  47bdb4:	e791b008 	ldr	fp, [r1, r8]
  47bdb8:	e1530002 	cmp	r3, r2
  47bdbc:	0a00000a 	beq	47bdec <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xc0>
  47bdc0:	e5932008 	ldr	r2, [r3, #8]
  47bdc4:	e5939000 	ldr	r9, [r3]
  47bdc8:	e15b0002 	cmp	fp, r2
  47bdcc:	0a000014 	beq	47be24 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xf8>
  47bdd0:	e7942005 	ldr	r2, [r4, r5]
  47bdd4:	e1a03009 	mov	r3, r9
  47bdd8:	e28220fc 	add	r2, r2, #252	; 0xfc
  47bddc:	e1590002 	cmp	r9, r2
  47bde0:	1afffff6 	bne	47bdc0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x94>
  47bde4:	e5973000 	ldr	r3, [r7]
  47bde8:	e793b008 	ldr	fp, [r3, r8]
  47bdec:	e59d3004 	ldr	r3, [sp, #4]
  47bdf0:	e3a02000 	mov	r2, #0	; 0x0
  47bdf4:	e1a0100b 	mov	r1, fp
  47bdf8:	e7940003 	ldr	r0, [r4, r3]
  47bdfc:	eb058c8c 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  47be00:	e5972004 	ldr	r2, [r7, #4]
  47be04:	e5973000 	ldr	r3, [r7]
  47be08:	e0631002 	rsb	r1, r3, r2
  47be0c:	e2866001 	add	r6, r6, #1	; 0x1
  47be10:	e1a08006 	mov	r8, r6
  47be14:	e1560141 	cmp	r6, r1, asr #2
  47be18:	3affffd7 	bcc	47bd7c <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x50>
  47be1c:	e28dd014 	add	sp, sp, #20	; 0x14
  47be20:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47be24:	e1a00003 	mov	r0, r3
  47be28:	e58d3000 	str	r3, [sp]
  47be2c:	eb1efd81 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47be30:	e59d3000 	ldr	r3, [sp]
  47be34:	e3a01000 	mov	r1, #0	; 0x0
  47be38:	e1a00003 	mov	r0, r3
  47be3c:	ebfc414f 	bl	38c380 <_Z10CustomFreePvi>
  47be40:	eaffffe2 	b	47bdd0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xa4>
  47be44:	e1a00009 	mov	r0, r9
  47be48:	ebfbd41a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  47be4c:	e3500000 	cmp	r0, #0	; 0x0
  47be50:	0affffd4 	beq	47bda8 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x7c>
  47be54:	e794b005 	ldr	fp, [r4, r5]
  47be58:	e1a0000b 	mov	r0, fp
  47be5c:	eb04f879 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  47be60:	e1a00009 	mov	r0, r9
  47be64:	ebfbd4c1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  47be68:	e59d3008 	ldr	r3, [sp, #8]
  47be6c:	e1a0000b 	mov	r0, fp
  47be70:	e7941003 	ldr	r1, [r4, r3]
  47be74:	e59d300c 	ldr	r3, [sp, #12]
  47be78:	e7942003 	ldr	r2, [r4, r3]
  47be7c:	ebfbd2e7 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  47be80:	eaffffc8 	b	47bda8 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x7c>
  47be84:	00a09758 	.word	0x00a09758
  47be88:	00003600 	.word	0x00003600
  47be8c:	00000fd4 	.word	0x00000fd4
  47be90:	00002a7c 	.word	0x00002a7c
  47be94:	00003998 	.word	0x00003998
  47be98:	00001838 	.word	0x00001838
