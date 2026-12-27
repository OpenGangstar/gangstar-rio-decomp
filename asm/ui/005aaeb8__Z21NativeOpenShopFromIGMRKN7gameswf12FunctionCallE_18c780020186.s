/* _Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE
 * NativeOpenShopFromIGM(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1846
 * Address: 0x005aaeb8  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1846
 * Status: analysis listing
 */

005aaeb8 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE>:
  5aaeb8:	e59f3200 	ldr	r3, [pc, #512]	; 5ab0c0 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x208>
  5aaebc:	e92d4070 	push	{r4, r5, r6, lr}
  5aaec0:	e79f3003 	ldr	r3, [pc, r3]
  5aaec4:	e24dd028 	sub	sp, sp, #40	; 0x28
  5aaec8:	e3a04001 	mov	r4, #1	; 0x1
  5aaecc:	e5c34000 	strb	r4, [r3]
  5aaed0:	ebf796cd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5aaed4:	e1a01004 	mov	r1, r4
  5aaed8:	eb006aa1 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  5aaedc:	ebf796ca 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5aaee0:	e59030e4 	ldr	r3, [r0, #228]
  5aaee4:	e3530003 	cmp	r3, #3	; 0x3
  5aaee8:	908ff103 	addls	pc, pc, r3, lsl #2
  5aaeec:	ea000010 	b	5aaf34 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x7c>
  5aaef0:	ea000056 	b	5ab050 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x198>
  5aaef4:	ea000039 	b	5aafe0 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x128>
  5aaef8:	ea00001c 	b	5aaf70 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0xb8>
  5aaefc:	eaffffff 	b	5aaf00 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x48>
  5aaf00:	ebf797f5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aaf04:	e59f11b8 	ldr	r1, [pc, #440]	; 5ab0c4 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x20c>
  5aaf08:	e3a0205f 	mov	r2, #95	; 0x5f
  5aaf0c:	e3a03001 	mov	r3, #1	; 0x1
  5aaf10:	e08f1001 	add	r1, pc, r1
  5aaf14:	e1a04000 	mov	r4, r0
  5aaf18:	e3a00008 	mov	r0, #8	; 0x8
  5aaf1c:	ebf784e2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5aaf20:	e1a05000 	mov	r5, r0
  5aaf24:	ebf8628e 	bl	3c3964 <_ZN17GSRespectShopMenuC1Ev>
  5aaf28:	e1a00004 	mov	r0, r4
  5aaf2c:	e1a01005 	mov	r1, r5
  5aaf30:	ebf7ecb3 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5aaf34:	ebf797e8 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aaf38:	e59f1188 	ldr	r1, [pc, #392]	; 5ab0c8 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x210>
  5aaf3c:	e3a0205f 	mov	r2, #95	; 0x5f
  5aaf40:	e3a03001 	mov	r3, #1	; 0x1
  5aaf44:	e08f1001 	add	r1, pc, r1
  5aaf48:	e1a04000 	mov	r4, r0
  5aaf4c:	e3a00020 	mov	r0, #32	; 0x20
  5aaf50:	ebf784d5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5aaf54:	e1a05000 	mov	r5, r0
  5aaf58:	ebf8478d 	bl	3bcd94 <_ZN14GSCashShopMenuC1Ev>
  5aaf5c:	e1a00004 	mov	r0, r4
  5aaf60:	e1a01005 	mov	r1, r5
  5aaf64:	ebf7eca6 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5aaf68:	e28dd028 	add	sp, sp, #40	; 0x28
  5aaf6c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5aaf70:	ebf797d9 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aaf74:	e59f1150 	ldr	r1, [pc, #336]	; 5ab0cc <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x214>
  5aaf78:	e3a03001 	mov	r3, #1	; 0x1
  5aaf7c:	e3a0205f 	mov	r2, #95	; 0x5f
  5aaf80:	e08f1001 	add	r1, pc, r1
  5aaf84:	e28d4004 	add	r4, sp, #4	; 0x4
  5aaf88:	e1a05000 	mov	r5, r0
  5aaf8c:	e3a00028 	mov	r0, #40	; 0x28
  5aaf90:	ebf784c5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5aaf94:	e1a06000 	mov	r6, r0
  5aaf98:	ebf83bf7 	bl	3b9f7c <_ZN15GSCarRentalMenuC1Ev>
  5aaf9c:	e1a00005 	mov	r0, r5
  5aafa0:	e1a01006 	mov	r1, r6
  5aafa4:	ebf7ec96 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5aafa8:	e59f1120 	ldr	r1, [pc, #288]	; 5ab0d0 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x218>
  5aafac:	e28d201c 	add	r2, sp, #28	; 0x1c
  5aafb0:	e1a00004 	mov	r0, r4
  5aafb4:	e08f1001 	add	r1, pc, r1
  5aafb8:	ebf92822 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5aafbc:	e1a00006 	mov	r0, r6
  5aafc0:	e1a02004 	mov	r2, r4
  5aafc4:	e3a01001 	mov	r1, #1	; 0x1
  5aafc8:	ebf83c3d 	bl	3ba0c4 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5aafcc:	e59d0004 	ldr	r0, [sp, #4]
  5aafd0:	e28d1010 	add	r1, sp, #16	; 0x10
  5aafd4:	e240000c 	sub	r0, r0, #12	; 0xc
  5aafd8:	ebf96820 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5aafdc:	eaffffe1 	b	5aaf68 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0xb0>
  5aafe0:	ebf797bd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5aafe4:	e59f10e8 	ldr	r1, [pc, #232]	; 5ab0d4 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x21c>
  5aafe8:	e3a03001 	mov	r3, #1	; 0x1
  5aafec:	e3a0205f 	mov	r2, #95	; 0x5f
  5aaff0:	e08f1001 	add	r1, pc, r1
  5aaff4:	e28d400c 	add	r4, sp, #12	; 0xc
  5aaff8:	e1a05000 	mov	r5, r0
  5aaffc:	e3a00038 	mov	r0, #56	; 0x38
  5ab000:	ebf784a9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ab004:	e1a06000 	mov	r6, r0
  5ab008:	ebf871b2 	bl	3c76d8 <_ZN16GSWeaponShopMenuC1Ev>
  5ab00c:	e1a00005 	mov	r0, r5
  5ab010:	e1a01006 	mov	r1, r6
  5ab014:	ebf7ec7a 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5ab018:	e59f10b8 	ldr	r1, [pc, #184]	; 5ab0d8 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x220>
  5ab01c:	e28d2024 	add	r2, sp, #36	; 0x24
  5ab020:	e1a00004 	mov	r0, r4
  5ab024:	e08f1001 	add	r1, pc, r1
  5ab028:	ebf92806 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5ab02c:	e1a00006 	mov	r0, r6
  5ab030:	e1a02004 	mov	r2, r4
  5ab034:	e3a01001 	mov	r1, #1	; 0x1
  5ab038:	ebf8723d 	bl	3c7934 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ab03c:	e59d000c 	ldr	r0, [sp, #12]
  5ab040:	e28d1018 	add	r1, sp, #24	; 0x18
  5ab044:	e240000c 	sub	r0, r0, #12	; 0xc
  5ab048:	ebf96804 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ab04c:	eaffffc5 	b	5aaf68 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0xb0>
  5ab050:	ebf797a1 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ab054:	e59f1080 	ldr	r1, [pc, #128]	; 5ab0dc <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x224>
  5ab058:	e3a03001 	mov	r3, #1	; 0x1
  5ab05c:	e3a0205f 	mov	r2, #95	; 0x5f
  5ab060:	e08f1001 	add	r1, pc, r1
  5ab064:	e28d4008 	add	r4, sp, #8	; 0x8
  5ab068:	e1a05000 	mov	r5, r0
  5ab06c:	e3a00058 	mov	r0, #88	; 0x58
  5ab070:	ebf7848d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ab074:	e1a06000 	mov	r6, r0
  5ab078:	ebf84f93 	bl	3beecc <_ZN16GSCustomShopMenuC1Ev>
  5ab07c:	e1a00005 	mov	r0, r5
  5ab080:	e1a01006 	mov	r1, r6
  5ab084:	ebf7ec5e 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5ab088:	e59f1050 	ldr	r1, [pc, #80]	; 5ab0e0 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0x228>
  5ab08c:	e28d2020 	add	r2, sp, #32	; 0x20
  5ab090:	e1a00004 	mov	r0, r4
  5ab094:	e08f1001 	add	r1, pc, r1
  5ab098:	ebf927ea 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5ab09c:	e1a00006 	mov	r0, r6
  5ab0a0:	e1a02004 	mov	r2, r4
  5ab0a4:	e3a01001 	mov	r1, #1	; 0x1
  5ab0a8:	ebf84fc1 	bl	3befb4 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ab0ac:	e59d0008 	ldr	r0, [sp, #8]
  5ab0b0:	e28d1014 	add	r1, sp, #20	; 0x14
  5ab0b4:	e240000c 	sub	r0, r0, #12	; 0xc
  5ab0b8:	ebf967e8 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ab0bc:	eaffffa9 	b	5aaf68 <_Z21NativeOpenShopFromIGMRKN7gameswf12FunctionCallE+0xb0>
  5ab0c0:	008de314 	.word	0x008de314
  5ab0c4:	0077f540 	.word	0x0077f540
  5ab0c8:	0077f50c 	.word	0x0077f50c
  5ab0cc:	0077f4d0 	.word	0x0077f4d0
  5ab0d0:	007a50dc 	.word	0x007a50dc
  5ab0d4:	0077f460 	.word	0x0077f460
  5ab0d8:	007a504c 	.word	0x007a504c
  5ab0dc:	0077f3f0 	.word	0x0077f3f0
  5ab0e0:	007a4fec 	.word	0x007a4fec
