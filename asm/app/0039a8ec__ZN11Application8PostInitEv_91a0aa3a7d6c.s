/* _ZN11Application8PostInitEv
 * Application::PostInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13691
 * Address: 0x0039a8ec  Size: 0x588
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 13691
 * Status: analysis listing
 */

0039a8ec <_ZN11Application8PostInitEv>:
  39a8ec:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  39a8f0:	e24dd008 	sub	sp, sp, #8	; 0x8
  39a8f4:	e1a04000 	mov	r4, r0
  39a8f8:	ebff6a96 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  39a8fc:	e59f54d8 	ldr	r5, [pc, #1240]	; 39addc <_ZN11Application8PostInitEv+0x4f0>
  39a900:	e301220e 	movw	r2, #4622	; 0x120e
  39a904:	e3a03001 	mov	r3, #1	; 0x1
  39a908:	e3077ad8 	movw	r7, #31448	; 0x7ad8
  39a90c:	e08f5005 	add	r5, pc, r5
  39a910:	e3407001 	movt	r7, #1	; 0x1
  39a914:	e1a01005 	mov	r1, r5
  39a918:	e3078ad4 	movw	r8, #31444	; 0x7ad4
  39a91c:	e3408001 	movt	r8, #1	; 0x1
  39a920:	e1a0a000 	mov	sl, r0
  39a924:	e3a00004 	mov	r0, #4	; 0x4
  39a928:	ebffc65f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39a92c:	e1a06000 	mov	r6, r0
  39a930:	eb06520e 	bl	52f170 <_ZN13FileSystemGlfC1Ev>
  39a934:	e3071ad0 	movw	r1, #31440	; 0x7ad0
  39a938:	e301220f 	movw	r2, #4623	; 0x120f
  39a93c:	e3401001 	movt	r1, #1	; 0x1
  39a940:	e3a03001 	mov	r3, #1	; 0x1
  39a944:	e3a00050 	mov	r0, #80	; 0x50
  39a948:	e7846001 	str	r6, [r4, r1]
  39a94c:	e1a01005 	mov	r1, r5
  39a950:	ebffc655 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39a954:	e1a0100a 	mov	r1, sl
  39a958:	e1a06000 	mov	r6, r0
  39a95c:	eb06504e 	bl	52ea9c <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE>
  39a960:	e1a01005 	mov	r1, r5
  39a964:	e3012210 	movw	r2, #4624	; 0x1210
  39a968:	e3a03001 	mov	r3, #1	; 0x1
  39a96c:	e7846007 	str	r6, [r4, r7]
  39a970:	e3a00f76 	mov	r0, #472	; 0x1d8
  39a974:	e3076adc 	movw	r6, #31452	; 0x7adc
  39a978:	ebffc64b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39a97c:	e3406001 	movt	r6, #1	; 0x1
  39a980:	e1a09000 	mov	r9, r0
  39a984:	eb065d2a 	bl	531e34 <_ZN14TouchScreenGlfC1Ev>
  39a988:	e3a03001 	mov	r3, #1	; 0x1
  39a98c:	e3012211 	movw	r2, #4625	; 0x1211
  39a990:	e1a01005 	mov	r1, r5
  39a994:	e7849008 	str	r9, [r4, r8]
  39a998:	e3a00014 	mov	r0, #20	; 0x14
  39a99c:	e28d5004 	add	r5, sp, #4	; 0x4
  39a9a0:	ebffc641 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39a9a4:	e1a0100a 	mov	r1, sl
  39a9a8:	e1a09000 	mov	r9, r0
  39a9ac:	eb0650c8 	bl	52ecd4 <_ZN16GyroscopeBaseGlfC1ERN3glf12InputManagerE>
  39a9b0:	e7849006 	str	r9, [r4, r6]
  39a9b4:	e1a00004 	mov	r0, r4
  39a9b8:	e7941007 	ldr	r1, [r4, r7]
  39a9bc:	ebfff66d 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  39a9c0:	e7941006 	ldr	r1, [r4, r6]
  39a9c4:	e1a00004 	mov	r0, r4
  39a9c8:	e59f6410 	ldr	r6, [pc, #1040]	; 39ade0 <_ZN11Application8PostInitEv+0x4f4>
  39a9cc:	ebfff669 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  39a9d0:	e7941008 	ldr	r1, [r4, r8]
  39a9d4:	e1a00004 	mov	r0, r4
  39a9d8:	e08f6006 	add	r6, pc, r6
  39a9dc:	ebfff665 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  39a9e0:	e1a00004 	mov	r0, r4
  39a9e4:	ebff6918 	bl	374e4c <_ZN3glf3App15SetAsMainThreadEv>
  39a9e8:	e1a00005 	mov	r0, r5
  39a9ec:	e1a01004 	mov	r1, r4
  39a9f0:	eb120793 	bl	81c844 <_ZN6glitch14createDeviceExEPN3glf3AppE>
  39a9f4:	e59d3004 	ldr	r3, [sp, #4]
  39a9f8:	e3530000 	cmp	r3, #0	; 0x0
  39a9fc:	0a000060 	beq	39ab84 <_ZN11Application8PostInitEv+0x298>
  39aa00:	e593102c 	ldr	r1, [r3, #44]
  39aa04:	e3072acc 	movw	r2, #31436	; 0x7acc
  39aa08:	e3402001 	movt	r2, #1	; 0x1
  39aa0c:	e3530000 	cmp	r3, #0	; 0x0
  39aa10:	e7841002 	str	r1, [r4, r2]
  39aa14:	0a000069 	beq	39abc0 <_ZN11Application8PostInitEv+0x2d4>
  39aa18:	e5931008 	ldr	r1, [r3, #8]
  39aa1c:	e301221c 	movw	r2, #4636	; 0x121c
  39aa20:	e3a03001 	mov	r3, #1	; 0x1
  39aa24:	e3a00008 	mov	r0, #8	; 0x8
  39aa28:	e59170c8 	ldr	r7, [r1, #200]
  39aa2c:	e59f13b0 	ldr	r1, [pc, #944]	; 39ade4 <_ZN11Application8PostInitEv+0x4f8>
  39aa30:	e08f1001 	add	r1, pc, r1
  39aa34:	ebffc61c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39aa38:	e1a01007 	mov	r1, r7
  39aa3c:	e1a08000 	mov	r8, r0
  39aa40:	eb03377b 	bl	468834 <_ZN27CustomTexturePolicySelectorC1EPN6glitch5video15CTextureManagerE>
  39aa44:	e59730cc 	ldr	r3, [r7, #204]
  39aa48:	e1580003 	cmp	r8, r3
  39aa4c:	0a000006 	beq	39aa6c <_ZN11Application8PostInitEv+0x180>
  39aa50:	e3530000 	cmp	r3, #0	; 0x0
  39aa54:	0a000003 	beq	39aa68 <_ZN11Application8PostInitEv+0x17c>
  39aa58:	e1a00003 	mov	r0, r3
  39aa5c:	e5933000 	ldr	r3, [r3]
  39aa60:	e1a0e00f 	mov	lr, pc
  39aa64:	e593f004 	ldr	pc, [r3, #4]
  39aa68:	e58780cc 	str	r8, [r7, #204]
  39aa6c:	e59d3004 	ldr	r3, [sp, #4]
  39aa70:	e3530000 	cmp	r3, #0	; 0x0
  39aa74:	0a00005b 	beq	39abe8 <_ZN11Application8PostInitEv+0x2fc>
  39aa78:	e5933008 	ldr	r3, [r3, #8]
  39aa7c:	e3a01001 	mov	r1, #1	; 0x1
  39aa80:	e59f7360 	ldr	r7, [pc, #864]	; 39ade8 <_ZN11Application8PostInitEv+0x4fc>
  39aa84:	e3a02000 	mov	r2, #0	; 0x0
  39aa88:	e1a00003 	mov	r0, r3
  39aa8c:	e5933000 	ldr	r3, [r3]
  39aa90:	e1a0e00f 	mov	lr, pc
  39aa94:	e593f084 	ldr	pc, [r3, #132]
  39aa98:	e7963007 	ldr	r3, [r6, r7]
  39aa9c:	e3a02001 	mov	r2, #1	; 0x1
  39aaa0:	e5832000 	str	r2, [r3]
  39aaa4:	eb06b134 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39aaa8:	e59f133c 	ldr	r1, [pc, #828]	; 39adec <_ZN11Application8PostInitEv+0x500>
  39aaac:	e08f1001 	add	r1, pc, r1
  39aab0:	ebff5a11 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39aab4:	e3500000 	cmp	r0, #0	; 0x0
  39aab8:	0a00005e 	beq	39ac38 <_ZN11Application8PostInitEv+0x34c>
  39aabc:	e7963007 	ldr	r3, [r6, r7]
  39aac0:	e3a02002 	mov	r2, #2	; 0x2
  39aac4:	e5832000 	str	r2, [r3]
  39aac8:	e59f1320 	ldr	r1, [pc, #800]	; 39adf0 <_ZN11Application8PostInitEv+0x504>
  39aacc:	e301224c 	movw	r2, #4684	; 0x124c
  39aad0:	e3a03001 	mov	r3, #1	; 0x1
  39aad4:	e3a00004 	mov	r0, #4	; 0x4
  39aad8:	e08f1001 	add	r1, pc, r1
  39aadc:	ebffc5f2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39aae0:	e59f130c 	ldr	r1, [pc, #780]	; 39adf4 <_ZN11Application8PostInitEv+0x508>
  39aae4:	e59f230c 	ldr	r2, [pc, #780]	; 39adf8 <_ZN11Application8PostInitEv+0x50c>
  39aae8:	e3073ae0 	movw	r3, #31456	; 0x7ae0
  39aaec:	e3403001 	movt	r3, #1	; 0x1
  39aaf0:	e796e001 	ldr	lr, [r6, r1]
  39aaf4:	e7962002 	ldr	r2, [r6, r2]
  39aaf8:	e59f12fc 	ldr	r1, [pc, #764]	; 39adfc <_ZN11Application8PostInitEv+0x510>
  39aafc:	e2822008 	add	r2, r2, #8	; 0x8
  39ab00:	e08f1001 	add	r1, pc, r1
  39ab04:	e1a0c000 	mov	ip, r0
  39ab08:	e3a00000 	mov	r0, #0	; 0x0
  39ab0c:	e58c2000 	str	r2, [ip]
  39ab10:	e784c003 	str	ip, [r4, r3]
  39ab14:	e3a03001 	mov	r3, #1	; 0x1
  39ab18:	e5ce3000 	strb	r3, [lr]
  39ab1c:	eb15c74e 	bl	90c85c <_ZN3glf2fs19SetAlternateDataDirEjPKc>
  39ab20:	eb15d6ec 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  39ab24:	e1a00004 	mov	r0, r4
  39ab28:	e1a01005 	mov	r1, r5
  39ab2c:	ebffe492 	bl	393d7c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE>
  39ab30:	e59f32c8 	ldr	r3, [pc, #712]	; 39ae00 <_ZN11Application8PostInitEv+0x514>
  39ab34:	e3a02705 	mov	r2, #1310720	; 0x140000
  39ab38:	e7963003 	ldr	r3, [r6, r3]
  39ab3c:	e5933000 	ldr	r3, [r3]
  39ab40:	e1a00003 	mov	r0, r3
  39ab44:	e5832018 	str	r2, [r3, #24]
  39ab48:	eb10f7fd 	bl	7d8b44 <_ZN6glitch7collada26CAnimationStreamingManager16checkMemoryUsageEv>
  39ab4c:	e59d3004 	ldr	r3, [sp, #4]
  39ab50:	e3530000 	cmp	r3, #0	; 0x0
  39ab54:	0a00002d 	beq	39ac10 <_ZN11Application8PostInitEv+0x324>
  39ab58:	e1a00003 	mov	r0, r3
  39ab5c:	e3a01001 	mov	r1, #1	; 0x1
  39ab60:	e5933000 	ldr	r3, [r3]
  39ab64:	e1a0e00f 	mov	lr, pc
  39ab68:	e593f030 	ldr	pc, [r3, #48]
  39ab6c:	e59d0004 	ldr	r0, [sp, #4]
  39ab70:	e3500000 	cmp	r0, #0	; 0x0
  39ab74:	0a000000 	beq	39ab7c <_ZN11Application8PostInitEv+0x290>
  39ab78:	ebffba97 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  39ab7c:	e28dd008 	add	sp, sp, #8	; 0x8
  39ab80:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  39ab84:	e59f0278 	ldr	r0, [pc, #632]	; 39ae04 <_ZN11Application8PostInitEv+0x518>
  39ab88:	e3a010a6 	mov	r1, #166	; 0xa6
  39ab8c:	e59f2274 	ldr	r2, [pc, #628]	; 39ae08 <_ZN11Application8PostInitEv+0x51c>
  39ab90:	e59f3274 	ldr	r3, [pc, #628]	; 39ae0c <_ZN11Application8PostInitEv+0x520>
  39ab94:	e08f0000 	add	r0, pc, r0
  39ab98:	e08f2002 	add	r2, pc, r2
  39ab9c:	e08f3003 	add	r3, pc, r3
  39aba0:	ebff59f6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  39aba4:	e59d3004 	ldr	r3, [sp, #4]
  39aba8:	e3072acc 	movw	r2, #31436	; 0x7acc
  39abac:	e3402001 	movt	r2, #1	; 0x1
  39abb0:	e593102c 	ldr	r1, [r3, #44]
  39abb4:	e3530000 	cmp	r3, #0	; 0x0
  39abb8:	e7841002 	str	r1, [r4, r2]
  39abbc:	1affff95 	bne	39aa18 <_ZN11Application8PostInitEv+0x12c>
  39abc0:	e59f0248 	ldr	r0, [pc, #584]	; 39ae10 <_ZN11Application8PostInitEv+0x524>
  39abc4:	e3a010a6 	mov	r1, #166	; 0xa6
  39abc8:	e59f2244 	ldr	r2, [pc, #580]	; 39ae14 <_ZN11Application8PostInitEv+0x528>
  39abcc:	e59f3244 	ldr	r3, [pc, #580]	; 39ae18 <_ZN11Application8PostInitEv+0x52c>
  39abd0:	e08f0000 	add	r0, pc, r0
  39abd4:	e08f2002 	add	r2, pc, r2
  39abd8:	e08f3003 	add	r3, pc, r3
  39abdc:	ebff59e7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  39abe0:	e59d3004 	ldr	r3, [sp, #4]
  39abe4:	eaffff8b 	b	39aa18 <_ZN11Application8PostInitEv+0x12c>
  39abe8:	e59f022c 	ldr	r0, [pc, #556]	; 39ae1c <_ZN11Application8PostInitEv+0x530>
  39abec:	e3a010a6 	mov	r1, #166	; 0xa6
  39abf0:	e59f2228 	ldr	r2, [pc, #552]	; 39ae20 <_ZN11Application8PostInitEv+0x534>
  39abf4:	e59f3228 	ldr	r3, [pc, #552]	; 39ae24 <_ZN11Application8PostInitEv+0x538>
  39abf8:	e08f0000 	add	r0, pc, r0
  39abfc:	e08f2002 	add	r2, pc, r2
  39ac00:	e08f3003 	add	r3, pc, r3
  39ac04:	ebff59dd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  39ac08:	e59d3004 	ldr	r3, [sp, #4]
  39ac0c:	eaffff99 	b	39aa78 <_ZN11Application8PostInitEv+0x18c>
  39ac10:	e59f0210 	ldr	r0, [pc, #528]	; 39ae28 <_ZN11Application8PostInitEv+0x53c>
  39ac14:	e3a010a6 	mov	r1, #166	; 0xa6
  39ac18:	e59f220c 	ldr	r2, [pc, #524]	; 39ae2c <_ZN11Application8PostInitEv+0x540>
  39ac1c:	e59f320c 	ldr	r3, [pc, #524]	; 39ae30 <_ZN11Application8PostInitEv+0x544>
  39ac20:	e08f0000 	add	r0, pc, r0
  39ac24:	e08f2002 	add	r2, pc, r2
  39ac28:	e08f3003 	add	r3, pc, r3
  39ac2c:	ebff59d3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  39ac30:	e59d3004 	ldr	r3, [sp, #4]
  39ac34:	eaffffc7 	b	39ab58 <_ZN11Application8PostInitEv+0x26c>
  39ac38:	eb06b0cf 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ac3c:	e59f11f0 	ldr	r1, [pc, #496]	; 39ae34 <_ZN11Application8PostInitEv+0x548>
  39ac40:	e08f1001 	add	r1, pc, r1
  39ac44:	ebff59ac 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ac48:	e3500000 	cmp	r0, #0	; 0x0
  39ac4c:	1affff9a 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39ac50:	eb06b0c9 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ac54:	e59f11dc 	ldr	r1, [pc, #476]	; 39ae38 <_ZN11Application8PostInitEv+0x54c>
  39ac58:	e08f1001 	add	r1, pc, r1
  39ac5c:	ebff59a6 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ac60:	e3500000 	cmp	r0, #0	; 0x0
  39ac64:	1affff94 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39ac68:	eb06b0c3 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ac6c:	e59f11c8 	ldr	r1, [pc, #456]	; 39ae3c <_ZN11Application8PostInitEv+0x550>
  39ac70:	e08f1001 	add	r1, pc, r1
  39ac74:	ebff59a0 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ac78:	e3500000 	cmp	r0, #0	; 0x0
  39ac7c:	1affff8e 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39ac80:	eb06b0bd 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ac84:	e59f11b4 	ldr	r1, [pc, #436]	; 39ae40 <_ZN11Application8PostInitEv+0x554>
  39ac88:	e08f1001 	add	r1, pc, r1
  39ac8c:	ebff599a 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ac90:	e3500000 	cmp	r0, #0	; 0x0
  39ac94:	1affff88 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39ac98:	eb06b0b7 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ac9c:	e59f11a0 	ldr	r1, [pc, #416]	; 39ae44 <_ZN11Application8PostInitEv+0x558>
  39aca0:	e08f1001 	add	r1, pc, r1
  39aca4:	ebff5994 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39aca8:	e3500000 	cmp	r0, #0	; 0x0
  39acac:	1affff82 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39acb0:	eb06b0b1 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39acb4:	e59f118c 	ldr	r1, [pc, #396]	; 39ae48 <_ZN11Application8PostInitEv+0x55c>
  39acb8:	e08f1001 	add	r1, pc, r1
  39acbc:	ebff598e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39acc0:	e3500000 	cmp	r0, #0	; 0x0
  39acc4:	1affff7c 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39acc8:	eb06b0ab 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39accc:	e59f1178 	ldr	r1, [pc, #376]	; 39ae4c <_ZN11Application8PostInitEv+0x560>
  39acd0:	e08f1001 	add	r1, pc, r1
  39acd4:	ebff5988 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39acd8:	e3500000 	cmp	r0, #0	; 0x0
  39acdc:	1affff76 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39ace0:	eb06b0a5 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ace4:	e59f1164 	ldr	r1, [pc, #356]	; 39ae50 <_ZN11Application8PostInitEv+0x564>
  39ace8:	e08f1001 	add	r1, pc, r1
  39acec:	ebff5982 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39acf0:	e3500000 	cmp	r0, #0	; 0x0
  39acf4:	1affff70 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39acf8:	eb06b09f 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39acfc:	e59f1150 	ldr	r1, [pc, #336]	; 39ae54 <_ZN11Application8PostInitEv+0x568>
  39ad00:	e08f1001 	add	r1, pc, r1
  39ad04:	ebff597c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ad08:	e3500000 	cmp	r0, #0	; 0x0
  39ad0c:	1affff6a 	bne	39aabc <_ZN11Application8PostInitEv+0x1d0>
  39ad10:	eb06b099 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ad14:	e59f113c 	ldr	r1, [pc, #316]	; 39ae58 <_ZN11Application8PostInitEv+0x56c>
  39ad18:	e08f1001 	add	r1, pc, r1
  39ad1c:	ebff5976 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ad20:	e3500000 	cmp	r0, #0	; 0x0
  39ad24:	0a000003 	beq	39ad38 <_ZN11Application8PostInitEv+0x44c>
  39ad28:	e7963007 	ldr	r3, [r6, r7]
  39ad2c:	e3a02003 	mov	r2, #3	; 0x3
  39ad30:	e5832000 	str	r2, [r3]
  39ad34:	eaffff63 	b	39aac8 <_ZN11Application8PostInitEv+0x1dc>
  39ad38:	eb06b08f 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ad3c:	e59f1118 	ldr	r1, [pc, #280]	; 39ae5c <_ZN11Application8PostInitEv+0x570>
  39ad40:	e08f1001 	add	r1, pc, r1
  39ad44:	ebff596c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ad48:	e3500000 	cmp	r0, #0	; 0x0
  39ad4c:	1afffff5 	bne	39ad28 <_ZN11Application8PostInitEv+0x43c>
  39ad50:	eb06b089 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ad54:	e59f1104 	ldr	r1, [pc, #260]	; 39ae60 <_ZN11Application8PostInitEv+0x574>
  39ad58:	e08f1001 	add	r1, pc, r1
  39ad5c:	ebff5966 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ad60:	e3500000 	cmp	r0, #0	; 0x0
  39ad64:	0a000003 	beq	39ad78 <_ZN11Application8PostInitEv+0x48c>
  39ad68:	e7963007 	ldr	r3, [r6, r7]
  39ad6c:	e3a02004 	mov	r2, #4	; 0x4
  39ad70:	e5832000 	str	r2, [r3]
  39ad74:	eaffff53 	b	39aac8 <_ZN11Application8PostInitEv+0x1dc>
  39ad78:	eb06b07f 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ad7c:	e59f10e0 	ldr	r1, [pc, #224]	; 39ae64 <_ZN11Application8PostInitEv+0x578>
  39ad80:	e08f1001 	add	r1, pc, r1
  39ad84:	ebff595c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ad88:	e3500000 	cmp	r0, #0	; 0x0
  39ad8c:	1afffff5 	bne	39ad68 <_ZN11Application8PostInitEv+0x47c>
  39ad90:	eb06b079 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39ad94:	e59f10cc 	ldr	r1, [pc, #204]	; 39ae68 <_ZN11Application8PostInitEv+0x57c>
  39ad98:	e08f1001 	add	r1, pc, r1
  39ad9c:	ebff5956 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39ada0:	e3500000 	cmp	r0, #0	; 0x0
  39ada4:	1affffef 	bne	39ad68 <_ZN11Application8PostInitEv+0x47c>
  39ada8:	eb06b073 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39adac:	e59f10b8 	ldr	r1, [pc, #184]	; 39ae6c <_ZN11Application8PostInitEv+0x580>
  39adb0:	e08f1001 	add	r1, pc, r1
  39adb4:	ebff5950 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39adb8:	e3500000 	cmp	r0, #0	; 0x0
  39adbc:	1affffe9 	bne	39ad68 <_ZN11Application8PostInitEv+0x47c>
  39adc0:	eb06b06d 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39adc4:	e59f10a4 	ldr	r1, [pc, #164]	; 39ae70 <_ZN11Application8PostInitEv+0x584>
  39adc8:	e08f1001 	add	r1, pc, r1
  39adcc:	ebff594a 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  39add0:	e3500000 	cmp	r0, #0	; 0x0
  39add4:	1affffe3 	bne	39ad68 <_ZN11Application8PostInitEv+0x47c>
  39add8:	eaffff3a 	b	39aac8 <_ZN11Application8PostInitEv+0x1dc>
  39addc:	0098fad8 	.word	0x0098fad8
  39ade0:	00aeaacc 	.word	0x00aeaacc
  39ade4:	0098f9b4 	.word	0x0098f9b4
  39ade8:	00003414 	.word	0x00003414
  39adec:	0098f6f0 	.word	0x0098f6f0
  39adf0:	0098f90c 	.word	0x0098f90c
  39adf4:	00002fa0 	.word	0x00002fa0
  39adf8:	0000272c 	.word	0x0000272c
  39adfc:	0098fca0 	.word	0x0098fca0
  39ae00:	00000940 	.word	0x00000940
  39ae04:	0098f200 	.word	0x0098f200
  39ae08:	0099b810 	.word	0x0099b810
  39ae0c:	0098f234 	.word	0x0098f234
  39ae10:	0098f1c4 	.word	0x0098f1c4
  39ae14:	0099b7d4 	.word	0x0099b7d4
  39ae18:	0098f1f8 	.word	0x0098f1f8
  39ae1c:	0098f19c 	.word	0x0098f19c
  39ae20:	0099b7ac 	.word	0x0099b7ac
  39ae24:	0098f1d0 	.word	0x0098f1d0
  39ae28:	0098f174 	.word	0x0098f174
  39ae2c:	0099b784 	.word	0x0099b784
  39ae30:	0098f1a8 	.word	0x0098f1a8
  39ae34:	0098f7ec 	.word	0x0098f7ec
  39ae38:	0098faf0 	.word	0x0098faf0
  39ae3c:	0098f7d4 	.word	0x0098f7d4
  39ae40:	0098facc 	.word	0x0098facc
  39ae44:	0098fabc 	.word	0x0098fabc
  39ae48:	0098faac 	.word	0x0098faac
  39ae4c:	0098fa9c 	.word	0x0098fa9c
  39ae50:	0098fa94 	.word	0x0098fa94
  39ae54:	0098fa88 	.word	0x0098fa88
  39ae58:	008f5014 	.word	0x008f5014
  39ae5c:	008f4f6c 	.word	0x008f4f6c
  39ae60:	0098fa58 	.word	0x0098fa58
  39ae64:	0098fa10 	.word	0x0098fa10
  39ae68:	0098fa20 	.word	0x0098fa20
  39ae6c:	0098f9e8 	.word	0x0098f9e8
  39ae70:	0098f9f8 	.word	0x0098f9f8
