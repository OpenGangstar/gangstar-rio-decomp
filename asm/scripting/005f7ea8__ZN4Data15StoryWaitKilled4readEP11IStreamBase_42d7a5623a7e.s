/* _ZN4Data15StoryWaitKilled4readEP11IStreamBase
 * Data::StoryWaitKilled::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36213
 * Address: 0x005f7ea8  Size: 0x3e8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitKilled
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36213
 * Status: analysis listing
 */

005f7ea8 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase>:
  5f7ea8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5f7eac:	e1a04001 	mov	r4, r1
  5f7eb0:	e24dd034 	sub	sp, sp, #52	; 0x34
  5f7eb4:	e2801004 	add	r1, r0, #4	; 0x4
  5f7eb8:	e3a03000 	mov	r3, #0	; 0x0
  5f7ebc:	e1a05000 	mov	r5, r0
  5f7ec0:	e594c000 	ldr	ip, [r4]
  5f7ec4:	e1a00004 	mov	r0, r4
  5f7ec8:	e3a02004 	mov	r2, #4	; 0x4
  5f7ecc:	e1a0e00f 	mov	lr, pc
  5f7ed0:	e59cf014 	ldr	pc, [ip, #20]
  5f7ed4:	e3a03001 	mov	r3, #1	; 0x1
  5f7ed8:	e3530000 	cmp	r3, #0	; 0x0
  5f7edc:	e58d3004 	str	r3, [sp, #4]
  5f7ee0:	1a00000f 	bne	5f7f24 <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x7c>
  5f7ee4:	e2853005 	add	r3, r5, #5	; 0x5
  5f7ee8:	e2852006 	add	r2, r5, #6	; 0x6
  5f7eec:	e5d20001 	ldrb	r0, [r2, #1]
  5f7ef0:	e1530002 	cmp	r3, r2
  5f7ef4:	e5531001 	ldrb	r1, [r3, #-1]
  5f7ef8:	e0201001 	eor	r1, r0, r1
  5f7efc:	e5431001 	strb	r1, [r3, #-1]
  5f7f00:	e5d20001 	ldrb	r0, [r2, #1]
  5f7f04:	e0211000 	eor	r1, r1, r0
  5f7f08:	e5c21001 	strb	r1, [r2, #1]
  5f7f0c:	e5530001 	ldrb	r0, [r3, #-1]
  5f7f10:	e2422001 	sub	r2, r2, #1	; 0x1
  5f7f14:	e0211000 	eor	r1, r1, r0
  5f7f18:	e5431001 	strb	r1, [r3, #-1]
  5f7f1c:	e2833001 	add	r3, r3, #1	; 0x1
  5f7f20:	3afffff1 	bcc	5f7eec <_ZN4Data15StoryWaitKilled4readEP11IStreamBase+0x44>
  5f7f24:	e28d602c 	add	r6, sp, #44	; 0x2c
  5f7f28:	e594c000 	ldr	ip, [r4]
  5f7f2c:	e3a02001 	mov	r2, #1	; 0x1
  5f7f30:	e3a03000 	mov	r3, #0	; 0x0
  5f7f34:	e1a00004 	mov	r0, r4
  5f7f38:	e2851008 	add	r1, r5, #8	; 0x8
  5f7f3c:	e1a0e00f 	mov	lr, pc
  5f7f40:	e59cf014 	ldr	pc, [ip, #20]
  5f7f44:	e594c000 	ldr	ip, [r4]
  5f7f48:	e3a02004 	mov	r2, #4	; 0x4
  5f7f4c:	e3a03000 	mov	r3, #0	; 0x0
  5f7f50:	e1a00004 	mov	r0, r4
  5f7f54:	e1a01006 	mov	r1, r6
  5f7f58:	e1a0e00f 	mov	lr, pc
  5f7f5c:	e59cf014 	ldr	pc, [ip, #20]
  5f7f60:	e285700c 	add	r7, r5, #12	; 0xc
  5f7f64:	e1a00006 	mov	r0, r6
  5f7f68:	e28d8028 	add	r8, sp, #40	; 0x28
  5f7f6c:	eb00788b 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7f70:	e59d102c 	ldr	r1, [sp, #44]
  5f7f74:	e1a00007 	mov	r0, r7
  5f7f78:	e2856010 	add	r6, r5, #16	; 0x10
  5f7f7c:	ebfd4269 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7f80:	e1a00007 	mov	r0, r7
  5f7f84:	eb007fd6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7f88:	e59d202c 	ldr	r2, [sp, #44]
  5f7f8c:	e3a03000 	mov	r3, #0	; 0x0
  5f7f90:	e28da024 	add	sl, sp, #36	; 0x24
  5f7f94:	e2857014 	add	r7, r5, #20	; 0x14
  5f7f98:	e1a01000 	mov	r1, r0
  5f7f9c:	e1a00004 	mov	r0, r4
  5f7fa0:	ebf65d1e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7fa4:	e594c000 	ldr	ip, [r4]
  5f7fa8:	e3a02004 	mov	r2, #4	; 0x4
  5f7fac:	e3a03000 	mov	r3, #0	; 0x0
  5f7fb0:	e1a00004 	mov	r0, r4
  5f7fb4:	e1a01008 	mov	r1, r8
  5f7fb8:	e1a0e00f 	mov	lr, pc
  5f7fbc:	e59cf014 	ldr	pc, [ip, #20]
  5f7fc0:	e1a00008 	mov	r0, r8
  5f7fc4:	eb007875 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7fc8:	e59d1028 	ldr	r1, [sp, #40]
  5f7fcc:	e1a00006 	mov	r0, r6
  5f7fd0:	e2858018 	add	r8, r5, #24	; 0x18
  5f7fd4:	ebfd4253 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7fd8:	e1a00006 	mov	r0, r6
  5f7fdc:	eb007fc0 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7fe0:	e59d2028 	ldr	r2, [sp, #40]
  5f7fe4:	e3a03000 	mov	r3, #0	; 0x0
  5f7fe8:	e28d6020 	add	r6, sp, #32	; 0x20
  5f7fec:	e1a01000 	mov	r1, r0
  5f7ff0:	e1a00004 	mov	r0, r4
  5f7ff4:	ebf65d09 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7ff8:	e594c000 	ldr	ip, [r4]
  5f7ffc:	e3a02004 	mov	r2, #4	; 0x4
  5f8000:	e3a03000 	mov	r3, #0	; 0x0
  5f8004:	e1a00004 	mov	r0, r4
  5f8008:	e1a0100a 	mov	r1, sl
  5f800c:	e1a0e00f 	mov	lr, pc
  5f8010:	e59cf014 	ldr	pc, [ip, #20]
  5f8014:	e1a0000a 	mov	r0, sl
  5f8018:	eb007860 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f801c:	e59d1024 	ldr	r1, [sp, #36]
  5f8020:	e1a00007 	mov	r0, r7
  5f8024:	ebfd423f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8028:	e1a00007 	mov	r0, r7
  5f802c:	eb007fac 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8030:	e59d2024 	ldr	r2, [sp, #36]
  5f8034:	e3a03000 	mov	r3, #0	; 0x0
  5f8038:	e28d701c 	add	r7, sp, #28	; 0x1c
  5f803c:	e1a01000 	mov	r1, r0
  5f8040:	e1a00004 	mov	r0, r4
  5f8044:	ebf65cf5 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8048:	e594c000 	ldr	ip, [r4]
  5f804c:	e3a02004 	mov	r2, #4	; 0x4
  5f8050:	e3a03000 	mov	r3, #0	; 0x0
  5f8054:	e1a00004 	mov	r0, r4
  5f8058:	e1a01006 	mov	r1, r6
  5f805c:	e1a0e00f 	mov	lr, pc
  5f8060:	e59cf014 	ldr	pc, [ip, #20]
  5f8064:	e1a00006 	mov	r0, r6
  5f8068:	eb00784c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f806c:	e59d1020 	ldr	r1, [sp, #32]
  5f8070:	e1a00008 	mov	r0, r8
  5f8074:	e285601c 	add	r6, r5, #28	; 0x1c
  5f8078:	ebfd422a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f807c:	e1a00008 	mov	r0, r8
  5f8080:	eb007f97 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8084:	e59d2020 	ldr	r2, [sp, #32]
  5f8088:	e3a03000 	mov	r3, #0	; 0x0
  5f808c:	e28d8018 	add	r8, sp, #24	; 0x18
  5f8090:	e1a01000 	mov	r1, r0
  5f8094:	e1a00004 	mov	r0, r4
  5f8098:	ebf65ce0 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f809c:	e594c000 	ldr	ip, [r4]
  5f80a0:	e3a02004 	mov	r2, #4	; 0x4
  5f80a4:	e3a03000 	mov	r3, #0	; 0x0
  5f80a8:	e1a00004 	mov	r0, r4
  5f80ac:	e1a01007 	mov	r1, r7
  5f80b0:	e1a0e00f 	mov	lr, pc
  5f80b4:	e59cf014 	ldr	pc, [ip, #20]
  5f80b8:	e1a00007 	mov	r0, r7
  5f80bc:	eb007837 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f80c0:	e59d101c 	ldr	r1, [sp, #28]
  5f80c4:	e1a00006 	mov	r0, r6
  5f80c8:	e2857020 	add	r7, r5, #32	; 0x20
  5f80cc:	ebfd4215 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f80d0:	e1a00006 	mov	r0, r6
  5f80d4:	eb007f82 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f80d8:	e59d201c 	ldr	r2, [sp, #28]
  5f80dc:	e3a03000 	mov	r3, #0	; 0x0
  5f80e0:	e28d6014 	add	r6, sp, #20	; 0x14
  5f80e4:	e1a01000 	mov	r1, r0
  5f80e8:	e1a00004 	mov	r0, r4
  5f80ec:	ebf65ccb 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f80f0:	e594c000 	ldr	ip, [r4]
  5f80f4:	e3a02004 	mov	r2, #4	; 0x4
  5f80f8:	e3a03000 	mov	r3, #0	; 0x0
  5f80fc:	e1a00004 	mov	r0, r4
  5f8100:	e1a01008 	mov	r1, r8
  5f8104:	e1a0e00f 	mov	lr, pc
  5f8108:	e59cf014 	ldr	pc, [ip, #20]
  5f810c:	e1a00008 	mov	r0, r8
  5f8110:	eb007822 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8114:	e59d1018 	ldr	r1, [sp, #24]
  5f8118:	e1a00007 	mov	r0, r7
  5f811c:	e2858024 	add	r8, r5, #36	; 0x24
  5f8120:	ebfd4200 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8124:	e1a00007 	mov	r0, r7
  5f8128:	eb007f6d 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f812c:	e59d2018 	ldr	r2, [sp, #24]
  5f8130:	e3a03000 	mov	r3, #0	; 0x0
  5f8134:	e28d7010 	add	r7, sp, #16	; 0x10
  5f8138:	e1a01000 	mov	r1, r0
  5f813c:	e1a00004 	mov	r0, r4
  5f8140:	ebf65cb6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8144:	e594c000 	ldr	ip, [r4]
  5f8148:	e3a02004 	mov	r2, #4	; 0x4
  5f814c:	e3a03000 	mov	r3, #0	; 0x0
  5f8150:	e1a00004 	mov	r0, r4
  5f8154:	e1a01006 	mov	r1, r6
  5f8158:	e1a0e00f 	mov	lr, pc
  5f815c:	e59cf014 	ldr	pc, [ip, #20]
  5f8160:	e1a00006 	mov	r0, r6
  5f8164:	eb00780d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8168:	e59d1014 	ldr	r1, [sp, #20]
  5f816c:	e1a00008 	mov	r0, r8
  5f8170:	e2856028 	add	r6, r5, #40	; 0x28
  5f8174:	ebfd41eb 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8178:	e1a00008 	mov	r0, r8
  5f817c:	eb007f58 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8180:	e59d2014 	ldr	r2, [sp, #20]
  5f8184:	e3a03000 	mov	r3, #0	; 0x0
  5f8188:	e28d800c 	add	r8, sp, #12	; 0xc
  5f818c:	e1a01000 	mov	r1, r0
  5f8190:	e1a00004 	mov	r0, r4
  5f8194:	ebf65ca1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8198:	e594c000 	ldr	ip, [r4]
  5f819c:	e3a02004 	mov	r2, #4	; 0x4
  5f81a0:	e3a03000 	mov	r3, #0	; 0x0
  5f81a4:	e1a00004 	mov	r0, r4
  5f81a8:	e1a01007 	mov	r1, r7
  5f81ac:	e1a0e00f 	mov	lr, pc
  5f81b0:	e59cf014 	ldr	pc, [ip, #20]
  5f81b4:	e1a00007 	mov	r0, r7
  5f81b8:	eb0077f8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f81bc:	e59d1010 	ldr	r1, [sp, #16]
  5f81c0:	e1a00006 	mov	r0, r6
  5f81c4:	e285702c 	add	r7, r5, #44	; 0x2c
  5f81c8:	ebfd41d6 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f81cc:	e1a00006 	mov	r0, r6
  5f81d0:	eb007f43 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f81d4:	e59d2010 	ldr	r2, [sp, #16]
  5f81d8:	e3a03000 	mov	r3, #0	; 0x0
  5f81dc:	e28d6008 	add	r6, sp, #8	; 0x8
  5f81e0:	e2855030 	add	r5, r5, #48	; 0x30
  5f81e4:	e1a01000 	mov	r1, r0
  5f81e8:	e1a00004 	mov	r0, r4
  5f81ec:	ebf65c8b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f81f0:	e594c000 	ldr	ip, [r4]
  5f81f4:	e3a02004 	mov	r2, #4	; 0x4
  5f81f8:	e3a03000 	mov	r3, #0	; 0x0
  5f81fc:	e1a00004 	mov	r0, r4
  5f8200:	e1a01008 	mov	r1, r8
  5f8204:	e1a0e00f 	mov	lr, pc
  5f8208:	e59cf014 	ldr	pc, [ip, #20]
  5f820c:	e1a00008 	mov	r0, r8
  5f8210:	eb0077e2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8214:	e59d100c 	ldr	r1, [sp, #12]
  5f8218:	e1a00007 	mov	r0, r7
  5f821c:	ebfd41c1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8220:	e1a00007 	mov	r0, r7
  5f8224:	eb007f2e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8228:	e59d200c 	ldr	r2, [sp, #12]
  5f822c:	e3a03000 	mov	r3, #0	; 0x0
  5f8230:	e1a01000 	mov	r1, r0
  5f8234:	e1a00004 	mov	r0, r4
  5f8238:	ebf65c78 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f823c:	e3a02004 	mov	r2, #4	; 0x4
  5f8240:	e3a03000 	mov	r3, #0	; 0x0
  5f8244:	e594c000 	ldr	ip, [r4]
  5f8248:	e1a00004 	mov	r0, r4
  5f824c:	e1a01006 	mov	r1, r6
  5f8250:	e1a0e00f 	mov	lr, pc
  5f8254:	e59cf014 	ldr	pc, [ip, #20]
  5f8258:	e1a00006 	mov	r0, r6
  5f825c:	eb0077cf 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8260:	e59d1008 	ldr	r1, [sp, #8]
  5f8264:	e1a00005 	mov	r0, r5
  5f8268:	ebfd41ae 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f826c:	e1a00005 	mov	r0, r5
  5f8270:	eb007f1b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8274:	e59d2008 	ldr	r2, [sp, #8]
  5f8278:	e3a03000 	mov	r3, #0	; 0x0
  5f827c:	e1a01000 	mov	r1, r0
  5f8280:	e1a00004 	mov	r0, r4
  5f8284:	ebf65c65 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8288:	e28dd034 	add	sp, sp, #52	; 0x34
  5f828c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
