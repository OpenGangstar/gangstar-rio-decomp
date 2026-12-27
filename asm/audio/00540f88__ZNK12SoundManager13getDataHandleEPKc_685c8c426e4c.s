/* _ZNK12SoundManager13getDataHandleEPKc
 * SoundManager::getDataHandle(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26435
 * Address: 0x00540f88  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 26435
 * Status: analysis listing
 */

00540f88 <_ZNK12SoundManager13getDataHandleEPKc>:
  540f88:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  540f8c:	e59fe0a0 	ldr	lr, [pc, #160]	; 541034 <_ZNK12SoundManager13getDataHandleEPKc+0xac>
  540f90:	e59f30a0 	ldr	r3, [pc, #160]	; 541038 <_ZNK12SoundManager13getDataHandleEPKc+0xb0>
  540f94:	e1a04000 	mov	r4, r0
  540f98:	e08fe00e 	add	lr, pc, lr
  540f9c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  540fa0:	e1a05001 	mov	r5, r1
  540fa4:	e3a0c000 	mov	ip, #0	; 0x0
  540fa8:	e79e3003 	ldr	r3, [lr, r3]
  540fac:	e1a01002 	mov	r1, r2
  540fb0:	e580c020 	str	ip, [r0, #32]
  540fb4:	e3e06000 	mvn	r6, #0	; 0x0
  540fb8:	e2833008 	add	r3, r3, #8	; 0x8
  540fbc:	e3e07000 	mvn	r7, #0	; 0x0
  540fc0:	e28d2020 	add	r2, sp, #32	; 0x20
  540fc4:	e1c060f8 	strd	r6, [r0, #8]
  540fc8:	e5843000 	str	r3, [r4]
  540fcc:	e2850004 	add	r0, r5, #4	; 0x4
  540fd0:	e584c010 	str	ip, [r4, #16]
  540fd4:	e28d301c 	add	r3, sp, #28	; 0x1c
  540fd8:	e584c014 	str	ip, [r4, #20]
  540fdc:	e584c018 	str	ip, [r4, #24]
  540fe0:	e584c01c 	str	ip, [r4, #28]
  540fe4:	e28dc018 	add	ip, sp, #24	; 0x18
  540fe8:	e58dc000 	str	ip, [sp]
  540fec:	e28dc027 	add	ip, sp, #39	; 0x27
  540ff0:	e58dc004 	str	ip, [sp, #4]
  540ff4:	e28dc014 	add	ip, sp, #20	; 0x14
  540ff8:	e58dc008 	str	ip, [sp, #8]
  540ffc:	e28dc010 	add	ip, sp, #16	; 0x10
  541000:	e58dc00c 	str	ip, [sp, #12]
  541004:	eb100af0 	bl	943bcc <_ZNK3vox15VoxSoundPackXML14GetEmitterInfoEPKcRiS3_S3_RbRNS_14Vox3DSoundTypeERS2_>
  541008:	e3500000 	cmp	r0, #0	; 0x0
  54100c:	0a000005 	beq	541028 <_ZNK12SoundManager13getDataHandleEPKc+0xa0>
  541010:	e59d3020 	ldr	r3, [sp, #32]
  541014:	e1a00004 	mov	r0, r4
  541018:	e5952064 	ldr	r2, [r5, #100]
  54101c:	e0833103 	add	r3, r3, r3, lsl #2
  541020:	e0821183 	add	r1, r2, r3, lsl #3
  541024:	eb0f5d73 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  541028:	e1a00004 	mov	r0, r4
  54102c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  541030:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  541034:	0094450c 	.word	0x0094450c
  541038:	00001950 	.word	0x00001950
