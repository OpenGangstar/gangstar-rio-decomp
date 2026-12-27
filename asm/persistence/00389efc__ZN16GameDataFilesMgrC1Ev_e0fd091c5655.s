/* _ZN16GameDataFilesMgrC1Ev
 * GameDataFilesMgr::GameDataFilesMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3764
 * Address: 0x00389efc  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 3764
 * Status: analysis listing
 */

00389efc <_ZN16GameDataFilesMgrC1Ev>:
  389efc:	e59f3190 	ldr	r3, [pc, #400]	; 38a094 <_ZN16GameDataFilesMgrC1Ev+0x198>
  389f00:	e59f2190 	ldr	r2, [pc, #400]	; 38a098 <_ZN16GameDataFilesMgrC1Ev+0x19c>
  389f04:	e08f3003 	add	r3, pc, r3
  389f08:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  389f0c:	e7932002 	ldr	r2, [r3, r2]
  389f10:	e24dd034 	sub	sp, sp, #52	; 0x34
  389f14:	e1a04000 	mov	r4, r0
  389f18:	e28d500c 	add	r5, sp, #12	; 0xc
  389f1c:	e3a06000 	mov	r6, #0	; 0x0
  389f20:	e2822008 	add	r2, r2, #8	; 0x8
  389f24:	e5c06004 	strb	r6, [r0, #4]
  389f28:	e5842000 	str	r2, [r4]
  389f2c:	e1a00005 	mov	r0, r5
  389f30:	e5c46005 	strb	r6, [r4, #5]
  389f34:	e3a0a002 	mov	sl, #2	; 0x2
  389f38:	e5846008 	str	r6, [r4, #8]
  389f3c:	e2858004 	add	r8, r5, #4	; 0x4
  389f40:	e584600c 	str	r6, [r4, #12]
  389f44:	e2847008 	add	r7, r4, #8	; 0x8
  389f48:	e5846010 	str	r6, [r4, #16]
  389f4c:	e3a0b001 	mov	fp, #1	; 0x1
  389f50:	e5c46014 	strb	r6, [r4, #20]
  389f54:	e3a09004 	mov	r9, #4	; 0x4
  389f58:	ebffff53 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389f5c:	e58da00c 	str	sl, [sp, #12]
  389f60:	eb0334d8 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  389f64:	e58d0004 	str	r0, [sp, #4]
  389f68:	ebff997d 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  389f6c:	e59d1004 	ldr	r1, [sp, #4]
  389f70:	e1a02000 	mov	r2, r0
  389f74:	e1a00008 	mov	r0, r8
  389f78:	eb239782 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  389f7c:	e1a00007 	mov	r0, r7
  389f80:	e1a01005 	mov	r1, r5
  389f84:	e58db014 	str	fp, [sp, #20]
  389f88:	e58da018 	str	sl, [sp, #24]
  389f8c:	eb01ab9d 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  389f90:	e59d0010 	ldr	r0, [sp, #16]
  389f94:	e28d102c 	add	r1, sp, #44	; 0x2c
  389f98:	e240000c 	sub	r0, r0, #12	; 0xc
  389f9c:	eb238ff5 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  389fa0:	e1a00005 	mov	r0, r5
  389fa4:	ebffff40 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389fa8:	e3a03003 	mov	r3, #3	; 0x3
  389fac:	e58d300c 	str	r3, [sp, #12]
  389fb0:	eb034905 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  389fb4:	e58d0004 	str	r0, [sp, #4]
  389fb8:	ebff9969 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  389fbc:	e59d1004 	ldr	r1, [sp, #4]
  389fc0:	e1a02000 	mov	r2, r0
  389fc4:	e1a00008 	mov	r0, r8
  389fc8:	eb23976e 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  389fcc:	e1a00007 	mov	r0, r7
  389fd0:	e1a01005 	mov	r1, r5
  389fd4:	e58d9014 	str	r9, [sp, #20]
  389fd8:	e58da018 	str	sl, [sp, #24]
  389fdc:	eb01ab89 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  389fe0:	e59d0010 	ldr	r0, [sp, #16]
  389fe4:	e28d1028 	add	r1, sp, #40	; 0x28
  389fe8:	e240000c 	sub	r0, r0, #12	; 0xc
  389fec:	eb238fe1 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  389ff0:	e1a00005 	mov	r0, r5
  389ff4:	ebffff2c 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  389ff8:	e58d900c 	str	r9, [sp, #12]
  389ffc:	eb0348f6 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  38a000:	e1a09000 	mov	r9, r0
  38a004:	ebff9956 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  38a008:	e1a01009 	mov	r1, r9
  38a00c:	e1a02000 	mov	r2, r0
  38a010:	e1a00008 	mov	r0, r8
  38a014:	eb23975b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  38a018:	e1a00007 	mov	r0, r7
  38a01c:	e1a01005 	mov	r1, r5
  38a020:	e58db014 	str	fp, [sp, #20]
  38a024:	e58da018 	str	sl, [sp, #24]
  38a028:	eb01ab76 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  38a02c:	e59d0010 	ldr	r0, [sp, #16]
  38a030:	e28d1024 	add	r1, sp, #36	; 0x24
  38a034:	e240000c 	sub	r0, r0, #12	; 0xc
  38a038:	eb238fce 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38a03c:	e1a00005 	mov	r0, r5
  38a040:	ebffff19 	bl	389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>
  38a044:	e59f1050 	ldr	r1, [pc, #80]	; 38a09c <_ZN16GameDataFilesMgrC1Ev+0x1a0>
  38a048:	e3a0200a 	mov	r2, #10	; 0xa
  38a04c:	e1a00008 	mov	r0, r8
  38a050:	e08f1001 	add	r1, pc, r1
  38a054:	e58d600c 	str	r6, [sp, #12]
  38a058:	eb23974a 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  38a05c:	e1a00007 	mov	r0, r7
  38a060:	e1a01005 	mov	r1, r5
  38a064:	e3a03003 	mov	r3, #3	; 0x3
  38a068:	e58d3018 	str	r3, [sp, #24]
  38a06c:	e3a03b12 	mov	r3, #18432	; 0x4800
  38a070:	e58d3014 	str	r3, [sp, #20]
  38a074:	eb01ab63 	bl	3f4e08 <_ZNSt6vectorIN16GameDataFilesMgr8FileInfoE13GameAllocatorIS1_EE9push_backERKS1_>
  38a078:	e59d0010 	ldr	r0, [sp, #16]
  38a07c:	e28d1020 	add	r1, sp, #32	; 0x20
  38a080:	e240000c 	sub	r0, r0, #12	; 0xc
  38a084:	eb238fbb 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38a088:	e1a00004 	mov	r0, r4
  38a08c:	e28dd034 	add	sp, sp, #52	; 0x34
  38a090:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  38a094:	00afb5a0 	.word	0x00afb5a0
  38a098:	0000298c 	.word	0x0000298c
  38a09c:	0099fccc 	.word	0x0099fccc
