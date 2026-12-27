/* _ZN16GameDataFilesMgrC2Ev
 * GameDataFilesMgr::GameDataFilesMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29390
 * Address: 0x00389d58  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 29390
 * Status: analysis listing
 */

00389d58 <_ZN16GameDataFilesMgrC2Ev>:
  389d58:	e59f3190 	ldr	r3, [pc, #400]	; 389ef0 <_ZN16GameDataFilesMgrC2Ev+0x198>
  389d5c:	e59f2190 	ldr	r2, [pc, #400]	; 389ef4 <_ZN16GameDataFilesMgrC2Ev+0x19c>
  389d60:	e08f3003 	add	r3, pc, r3
  389d64:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  389d68:	e7932002 	ldr	r2, [r3, r2]
  389d6c:	e24dd034 	sub	sp, sp, #52	; 0x34
  389d70:	e1a04000 	mov	r4, r0
  389d74:	e28d500c 	add	r5, sp, #12	; 0xc
  389d78:	e3a06000 	mov	r6, #0	; 0x0
  389d7c:	e2822008 	add	r2, r2, #8	; 0x8
  389d80:	e5c06004 	strb	r6, [r0, #4]
  389d84:	e5842000 	str	r2, [r4]
  389d88:	e1a00005 	mov	r0, r5
  389d8c:	e5c46005 	strb	r6, [r4, #5]
  389d90:	e3a0a002 	mov	sl, #2	; 0x2
  389d94:	e5846008 	str	r6, [r4, #8]
  389d98:	e2858004 	add	r8, r5, #4	; 0x4
  389d9c:	e584600c 	str	r6, [r4, #12]
  389da0:	e2847008 	add	r7, r4, #8	; 0x8
  389da4:	e5846010 	str	r6, [r4, #16]
  389da8:	e3a0b001 	mov	fp, #1	; 0x1
  389dac:	e5c46014 	strb	r6, [r4, #20]
  389db0:	e3a09004 	mov	r9, #4	; 0x4
  389db4:	ebffffbc 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389db8:	e58da00c 	str	sl, [sp, #12]
  389dbc:	eb033541 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  389dc0:	e58d0004 	str	r0, [sp, #4]
  389dc4:	ebff99e6 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  389dc8:	e59d1004 	ldr	r1, [sp, #4]
  389dcc:	e1a02000 	mov	r2, r0
  389dd0:	e1a00008 	mov	r0, r8
  389dd4:	eb2397eb 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  389dd8:	e1a00007 	mov	r0, r7
  389ddc:	e1a01005 	mov	r1, r5
  389de0:	e58db014 	str	fp, [sp, #20]
  389de4:	e58da018 	str	sl, [sp, #24]
  389de8:	eb01ac06 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  389dec:	e59d0010 	ldr	r0, [sp, #16]
  389df0:	e28d102c 	add	r1, sp, #44	; 0x2c
  389df4:	e240000c 	sub	r0, r0, #12	; 0xc
  389df8:	eb23905e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  389dfc:	e1a00005 	mov	r0, r5
  389e00:	ebffffa9 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389e04:	e3a03003 	mov	r3, #3	; 0x3
  389e08:	e58d300c 	str	r3, [sp, #12]
  389e0c:	eb03496e 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  389e10:	e58d0004 	str	r0, [sp, #4]
  389e14:	ebff99d2 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  389e18:	e59d1004 	ldr	r1, [sp, #4]
  389e1c:	e1a02000 	mov	r2, r0
  389e20:	e1a00008 	mov	r0, r8
  389e24:	eb2397d7 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  389e28:	e1a00007 	mov	r0, r7
  389e2c:	e1a01005 	mov	r1, r5
  389e30:	e58d9014 	str	r9, [sp, #20]
  389e34:	e58da018 	str	sl, [sp, #24]
  389e38:	eb01abf2 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  389e3c:	e59d0010 	ldr	r0, [sp, #16]
  389e40:	e28d1028 	add	r1, sp, #40	; 0x28
  389e44:	e240000c 	sub	r0, r0, #12	; 0xc
  389e48:	eb23904a 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  389e4c:	e1a00005 	mov	r0, r5
  389e50:	ebffff95 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389e54:	e58d900c 	str	r9, [sp, #12]
  389e58:	eb03495f 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  389e5c:	e1a09000 	mov	r9, r0
  389e60:	ebff99bf 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  389e64:	e1a01009 	mov	r1, r9
  389e68:	e1a02000 	mov	r2, r0
  389e6c:	e1a00008 	mov	r0, r8
  389e70:	eb2397c4 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  389e74:	e1a00007 	mov	r0, r7
  389e78:	e1a01005 	mov	r1, r5
  389e7c:	e58db014 	str	fp, [sp, #20]
  389e80:	e58da018 	str	sl, [sp, #24]
  389e84:	eb01abdf 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  389e88:	e59d0010 	ldr	r0, [sp, #16]
  389e8c:	e28d1024 	add	r1, sp, #36	; 0x24
  389e90:	e240000c 	sub	r0, r0, #12	; 0xc
  389e94:	eb239037 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  389e98:	e1a00005 	mov	r0, r5
  389e9c:	ebffff82 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389ea0:	e59f1050 	ldr	r1, [pc, #80]	; 389ef8 <_ZN16GameDataFilesMgrC2Ev+0x1a0>
  389ea4:	e3a0200a 	mov	r2, #10	; 0xa
  389ea8:	e1a00008 	mov	r0, r8
  389eac:	e08f1001 	add	r1, pc, r1
  389eb0:	e58d600c 	str	r6, [sp, #12]
  389eb4:	eb2397b3 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  389eb8:	e1a00007 	mov	r0, r7
  389ebc:	e1a01005 	mov	r1, r5
  389ec0:	e3a03003 	mov	r3, #3	; 0x3
  389ec4:	e58d3018 	str	r3, [sp, #24]
  389ec8:	e3a03b12 	mov	r3, #18432	; 0x4800
  389ecc:	e58d3014 	str	r3, [sp, #20]
  389ed0:	eb01abcc 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  389ed4:	e59d0010 	ldr	r0, [sp, #16]
  389ed8:	e28d1020 	add	r1, sp, #32	; 0x20
  389edc:	e240000c 	sub	r0, r0, #12	; 0xc
  389ee0:	eb239024 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  389ee4:	e1a00004 	mov	r0, r4
  389ee8:	e28dd034 	add	sp, sp, #52	; 0x34
  389eec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  389ef0:	00afb744 	.word	0x00afb744
  389ef4:	0000298c 	.word	0x0000298c
  389ef8:	0099fe70 	.word	0x0099fe70
