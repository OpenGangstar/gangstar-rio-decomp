/* _ZN7EnvZone8ActivateEib
 * EnvZone::Activate(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34016
 * Address: 0x00488e2c  Size: 0x1d8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 34016
 * Status: analysis listing
 */

00488e2c <_ZN7EnvZone8ActivateEib>:
  488e2c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  488e30:	e24dd034 	sub	sp, sp, #52	; 0x34
  488e34:	e1a06000 	mov	r6, r0
  488e38:	e1a08002 	mov	r8, r2
  488e3c:	ebfcc1de 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  488e40:	e59f51a4 	ldr	r5, [pc, #420]	; 488fec <_ZN7EnvZone8ActivateEib+0x1c0>
  488e44:	e08f5005 	add	r5, pc, r5
  488e48:	e3500000 	cmp	r0, #0	; 0x0
  488e4c:	0a000021 	beq	488ed8 <_ZN7EnvZone8ActivateEib+0xac>
  488e50:	ebfc1fb6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  488e54:	e1a07000 	mov	r7, r0
  488e58:	ebfc7643 	bl	3a676c <_ZN7DayTime3GetEv>
  488e5c:	eb0525dd 	bl	5d25d8 <_ZNK7DayTime7getTimeEv>
  488e60:	e59f2188 	ldr	r2, [pc, #392]	; 488ff0 <_ZN7EnvZone8ActivateEib+0x1c4>
  488e64:	e59f3188 	ldr	r3, [pc, #392]	; 488ff4 <_ZN7EnvZone8ActivateEib+0x1c8>
  488e68:	e7952002 	ldr	r2, [r5, r2]
  488e6c:	ed927a00 	flds	s14, [r2]
  488e70:	e7953003 	ldr	r3, [r5, r3]
  488e74:	e283300c 	add	r3, r3, #12	; 0xc
  488e78:	e58d3028 	str	r3, [sp, #40]
  488e7c:	ee070a90 	fmsr	s15, r0
  488e80:	eef47ac7 	fcmpes	s15, s14
  488e84:	eef1fa10 	fmstat
  488e88:	aa000005 	bge	488ea4 <_ZN7EnvZone8ActivateEib+0x78>
  488e8c:	e59f3164 	ldr	r3, [pc, #356]	; 488ff8 <_ZN7EnvZone8ActivateEib+0x1cc>
  488e90:	e7953003 	ldr	r3, [r5, r3]
  488e94:	ed937a00 	flds	s14, [r3]
  488e98:	eef47ac7 	fcmpes	s15, s14
  488e9c:	eef1fa10 	fmstat
  488ea0:	5a000011 	bpl	488eec <_ZN7EnvZone8ActivateEib+0xc0>
  488ea4:	e28da028 	add	sl, sp, #40	; 0x28
  488ea8:	e28610b0 	add	r1, r6, #176	; 0xb0
  488eac:	e1a0000a 	mov	r0, sl
  488eb0:	eb000e69 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  488eb4:	e59d3028 	ldr	r3, [sp, #40]
  488eb8:	e243000c 	sub	r0, r3, #12	; 0xc
  488ebc:	e513300c 	ldr	r3, [r3, #-12]
  488ec0:	e3530000 	cmp	r3, #0	; 0x0
  488ec4:	1a00000d 	bne	488f00 <_ZN7EnvZone8ActivateEib+0xd4>
  488ec8:	e28d102c 	add	r1, sp, #44	; 0x2c
  488ecc:	ebfdf063 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488ed0:	e28dd034 	add	sp, sp, #52	; 0x34
  488ed4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  488ed8:	ebfc1f50 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  488edc:	eb03368a 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  488ee0:	e3500000 	cmp	r0, #0	; 0x0
  488ee4:	0afffff9 	beq	488ed0 <_ZN7EnvZone8ActivateEib+0xa4>
  488ee8:	eaffffd8 	b	488e50 <_ZN7EnvZone8ActivateEib+0x24>
  488eec:	e28da028 	add	sl, sp, #40	; 0x28
  488ef0:	e28610ac 	add	r1, r6, #172	; 0xac
  488ef4:	e1a0000a 	mov	r0, sl
  488ef8:	eb000e57 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  488efc:	eaffffec 	b	488eb4 <_ZN7EnvZone8ActivateEib+0x88>
  488f00:	e28640b8 	add	r4, r6, #184	; 0xb8
  488f04:	e1a00007 	mov	r0, r7
  488f08:	e1a01004 	mov	r1, r4
  488f0c:	eb02e533 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  488f10:	e3500000 	cmp	r0, #0	; 0x0
  488f14:	1a00001f 	bne	488f98 <_ZN7EnvZone8ActivateEib+0x16c>
  488f18:	e1a0100a 	mov	r1, sl
  488f1c:	e28600b4 	add	r0, r6, #180	; 0xb4
  488f20:	eb000e4d 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  488f24:	e59f30d0 	ldr	r3, [pc, #208]	; 488ffc <_ZN7EnvZone8ActivateEib+0x1d0>
  488f28:	e7953003 	ldr	r3, [r5, r3]
  488f2c:	e5d33000 	ldrb	r3, [r3]
  488f30:	e3530000 	cmp	r3, #0	; 0x0
  488f34:	1a000017 	bne	488f98 <_ZN7EnvZone8ActivateEib+0x16c>
  488f38:	e3580000 	cmp	r8, #0	; 0x0
  488f3c:	0a00000a 	beq	488f6c <_ZN7EnvZone8ActivateEib+0x140>
  488f40:	e59f30b8 	ldr	r3, [pc, #184]	; 489000 <_ZN7EnvZone8ActivateEib+0x1d4>
  488f44:	e30028b8 	movw	r2, #2232	; 0x8b8
  488f48:	e3a0ac01 	mov	sl, #256	; 0x100
  488f4c:	e3a0b000 	mov	fp, #0	; 0x0
  488f50:	e7953003 	ldr	r3, [r5, r3]
  488f54:	e5933000 	ldr	r3, [r3]
  488f58:	e18380d2 	ldrd	r8, [r3, r2]
  488f5c:	e008000a 	and	r0, r8, sl
  488f60:	e009100b 	and	r1, r9, fp
  488f64:	e3500c01 	cmp	r0, #256	; 0x100
  488f68:	0a00000d 	beq	488fa4 <_ZN7EnvZone8ActivateEib+0x178>
  488f6c:	e59620b4 	ldr	r2, [r6, #180]
  488f70:	e1a01007 	mov	r1, r7
  488f74:	e3a03001 	mov	r3, #1	; 0x1
  488f78:	e1a0000d 	mov	r0, sp
  488f7c:	eb0056c6 	bl	49ea9c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xffc>
  488f80:	e1a00004 	mov	r0, r4
  488f84:	e1a0100d 	mov	r1, sp
  488f88:	e1a0500d 	mov	r5, sp
  488f8c:	eb123e7c 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  488f90:	e1a0000d 	mov	r0, sp
  488f94:	eb123e17 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  488f98:	e59d0028 	ldr	r0, [sp, #40]
  488f9c:	e240000c 	sub	r0, r0, #12	; 0xc
  488fa0:	eaffffc8 	b	488ec8 <_ZN7EnvZone8ActivateEib+0x9c>
  488fa4:	e3510000 	cmp	r1, #0	; 0x0
  488fa8:	1affffef 	bne	488f6c <_ZN7EnvZone8ActivateEib+0x140>
  488fac:	e3a0a502 	mov	sl, #8388608	; 0x800000
  488fb0:	e3a0b000 	mov	fp, #0	; 0x0
  488fb4:	e008000a 	and	r0, r8, sl
  488fb8:	e009100b 	and	r1, r9, fp
  488fbc:	e3500502 	cmp	r0, #8388608	; 0x800000
  488fc0:	1affffe9 	bne	488f6c <_ZN7EnvZone8ActivateEib+0x140>
  488fc4:	e3510000 	cmp	r1, #0	; 0x0
  488fc8:	1affffe7 	bne	488f6c <_ZN7EnvZone8ActivateEib+0x140>
  488fcc:	e1a00003 	mov	r0, r3
  488fd0:	e5933000 	ldr	r3, [r3]
  488fd4:	e1a0e00f 	mov	lr, pc
  488fd8:	e593f140 	ldr	pc, [r3, #320]
  488fdc:	e5d031a8 	ldrb	r3, [r0, #424]
  488fe0:	e3530000 	cmp	r3, #0	; 0x0
  488fe4:	1affffe0 	bne	488f6c <_ZN7EnvZone8ActivateEib+0x140>
  488fe8:	eaffffea 	b	488f98 <_ZN7EnvZone8ActivateEib+0x16c>
  488fec:	009fc660 	.word	0x009fc660
  488ff0:	00003158 	.word	0x00003158
  488ff4:	000041b8 	.word	0x000041b8
  488ff8:	00003b98 	.word	0x00003b98
  488ffc:	0000469c 	.word	0x0000469c
  489000:	00003748 	.word	0x00003748
