/* _ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Helicopter::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1195
 * Address: 0x004e5d54  Size: 0x3a8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 1195
 * Status: analysis listing
 */

004e5d54 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4e5d54:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4e5d58:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4e5d5c:	e1a04002 	mov	r4, r2
  4e5d60:	e59d5050 	ldr	r5, [sp, #80]
  4e5d64:	e58d5000 	str	r5, [sp]
  4e5d68:	eb04dc24 	bl	61ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4e5d6c:	e59f2358 	ldr	r2, [pc, #856]	; 4e60cc <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x378>
  4e5d70:	e1a01004 	mov	r1, r4
  4e5d74:	e08f2002 	add	r2, pc, r2
  4e5d78:	e1a06000 	mov	r6, r0
  4e5d7c:	e28d0034 	add	r0, sp, #52	; 0x34
  4e5d80:	eb06cb0e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5d84:	e59d3034 	ldr	r3, [sp, #52]
  4e5d88:	e3530000 	cmp	r3, #0	; 0x0
  4e5d8c:	e5853060 	str	r3, [r5, #96]
  4e5d90:	0a000003 	beq	4e5da4 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x50>
  4e5d94:	e5932000 	ldr	r2, [r3]
  4e5d98:	e512000c 	ldr	r0, [r2, #-12]
  4e5d9c:	e0830000 	add	r0, r3, r0
  4e5da0:	ebfa8e0d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5da4:	e59f2324 	ldr	r2, [pc, #804]	; 4e60d0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x37c>
  4e5da8:	e28d0030 	add	r0, sp, #48	; 0x30
  4e5dac:	e1a01004 	mov	r1, r4
  4e5db0:	e08f2002 	add	r2, pc, r2
  4e5db4:	eb06cb01 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5db8:	e59d3030 	ldr	r3, [sp, #48]
  4e5dbc:	e3530000 	cmp	r3, #0	; 0x0
  4e5dc0:	e585306c 	str	r3, [r5, #108]
  4e5dc4:	0a000003 	beq	4e5dd8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x84>
  4e5dc8:	e5932000 	ldr	r2, [r3]
  4e5dcc:	e512000c 	ldr	r0, [r2, #-12]
  4e5dd0:	e0830000 	add	r0, r3, r0
  4e5dd4:	ebfa8e00 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5dd8:	e59f22f4 	ldr	r2, [pc, #756]	; 4e60d4 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x380>
  4e5ddc:	e28d002c 	add	r0, sp, #44	; 0x2c
  4e5de0:	e1a01004 	mov	r1, r4
  4e5de4:	e08f2002 	add	r2, pc, r2
  4e5de8:	eb06caf4 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5dec:	e59d302c 	ldr	r3, [sp, #44]
  4e5df0:	e3530000 	cmp	r3, #0	; 0x0
  4e5df4:	e585307c 	str	r3, [r5, #124]
  4e5df8:	0a000003 	beq	4e5e0c <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xb8>
  4e5dfc:	e5932000 	ldr	r2, [r3]
  4e5e00:	e512000c 	ldr	r0, [r2, #-12]
  4e5e04:	e0830000 	add	r0, r3, r0
  4e5e08:	ebfa8df3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5e0c:	e59f22c4 	ldr	r2, [pc, #708]	; 4e60d8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x384>
  4e5e10:	e28d0028 	add	r0, sp, #40	; 0x28
  4e5e14:	e1a01004 	mov	r1, r4
  4e5e18:	e08f2002 	add	r2, pc, r2
  4e5e1c:	eb06cae7 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5e20:	e59d3028 	ldr	r3, [sp, #40]
  4e5e24:	e3530000 	cmp	r3, #0	; 0x0
  4e5e28:	e5853080 	str	r3, [r5, #128]
  4e5e2c:	0a000003 	beq	4e5e40 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xec>
  4e5e30:	e5932000 	ldr	r2, [r3]
  4e5e34:	e512000c 	ldr	r0, [r2, #-12]
  4e5e38:	e0830000 	add	r0, r3, r0
  4e5e3c:	ebfa8de6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5e40:	e59f2294 	ldr	r2, [pc, #660]	; 4e60dc <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x388>
  4e5e44:	e28d0024 	add	r0, sp, #36	; 0x24
  4e5e48:	e1a01004 	mov	r1, r4
  4e5e4c:	e08f2002 	add	r2, pc, r2
  4e5e50:	eb06cada 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5e54:	e59d3024 	ldr	r3, [sp, #36]
  4e5e58:	e3530000 	cmp	r3, #0	; 0x0
  4e5e5c:	e5853084 	str	r3, [r5, #132]
  4e5e60:	0a000003 	beq	4e5e74 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x120>
  4e5e64:	e5932000 	ldr	r2, [r3]
  4e5e68:	e512000c 	ldr	r0, [r2, #-12]
  4e5e6c:	e0830000 	add	r0, r3, r0
  4e5e70:	ebfa8dd9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5e74:	e59f2264 	ldr	r2, [pc, #612]	; 4e60e0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x38c>
  4e5e78:	e28d0020 	add	r0, sp, #32	; 0x20
  4e5e7c:	e1a01004 	mov	r1, r4
  4e5e80:	e08f2002 	add	r2, pc, r2
  4e5e84:	eb06cacd 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5e88:	e59d3020 	ldr	r3, [sp, #32]
  4e5e8c:	e3530000 	cmp	r3, #0	; 0x0
  4e5e90:	e5853088 	str	r3, [r5, #136]
  4e5e94:	0a000003 	beq	4e5ea8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x154>
  4e5e98:	e5932000 	ldr	r2, [r3]
  4e5e9c:	e512000c 	ldr	r0, [r2, #-12]
  4e5ea0:	e0830000 	add	r0, r3, r0
  4e5ea4:	ebfa8dcc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5ea8:	e59f2234 	ldr	r2, [pc, #564]	; 4e60e4 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x390>
  4e5eac:	e28d001c 	add	r0, sp, #28	; 0x1c
  4e5eb0:	e1a01004 	mov	r1, r4
  4e5eb4:	e08f2002 	add	r2, pc, r2
  4e5eb8:	eb06cac0 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5ebc:	e59d301c 	ldr	r3, [sp, #28]
  4e5ec0:	e3530000 	cmp	r3, #0	; 0x0
  4e5ec4:	e5853078 	str	r3, [r5, #120]
  4e5ec8:	0a000003 	beq	4e5edc <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x188>
  4e5ecc:	e5932000 	ldr	r2, [r3]
  4e5ed0:	e512000c 	ldr	r0, [r2, #-12]
  4e5ed4:	e0830000 	add	r0, r3, r0
  4e5ed8:	ebfa8dbf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5edc:	e59f2204 	ldr	r2, [pc, #516]	; 4e60e8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x394>
  4e5ee0:	e28d0018 	add	r0, sp, #24	; 0x18
  4e5ee4:	e1a01004 	mov	r1, r4
  4e5ee8:	e08f2002 	add	r2, pc, r2
  4e5eec:	eb06cab3 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5ef0:	e59d3018 	ldr	r3, [sp, #24]
  4e5ef4:	e3530000 	cmp	r3, #0	; 0x0
  4e5ef8:	e5853044 	str	r3, [r5, #68]
  4e5efc:	0a000003 	beq	4e5f10 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1bc>
  4e5f00:	e5932000 	ldr	r2, [r3]
  4e5f04:	e512000c 	ldr	r0, [r2, #-12]
  4e5f08:	e0830000 	add	r0, r3, r0
  4e5f0c:	ebfa8db2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5f10:	e59f21d4 	ldr	r2, [pc, #468]	; 4e60ec <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x398>
  4e5f14:	e28d0014 	add	r0, sp, #20	; 0x14
  4e5f18:	e1a01004 	mov	r1, r4
  4e5f1c:	e08f2002 	add	r2, pc, r2
  4e5f20:	eb06caa6 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5f24:	e59d3014 	ldr	r3, [sp, #20]
  4e5f28:	e3530000 	cmp	r3, #0	; 0x0
  4e5f2c:	e585308c 	str	r3, [r5, #140]
  4e5f30:	0a000003 	beq	4e5f44 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1f0>
  4e5f34:	e5932000 	ldr	r2, [r3]
  4e5f38:	e512000c 	ldr	r0, [r2, #-12]
  4e5f3c:	e0830000 	add	r0, r3, r0
  4e5f40:	ebfa8da5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5f44:	e59f21a4 	ldr	r2, [pc, #420]	; 4e60f0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x39c>
  4e5f48:	e28d0010 	add	r0, sp, #16	; 0x10
  4e5f4c:	e1a01004 	mov	r1, r4
  4e5f50:	e08f2002 	add	r2, pc, r2
  4e5f54:	eb06ca99 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5f58:	e59d3010 	ldr	r3, [sp, #16]
  4e5f5c:	e3530000 	cmp	r3, #0	; 0x0
  4e5f60:	0a000004 	beq	4e5f78 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x224>
  4e5f64:	e1a00003 	mov	r0, r3
  4e5f68:	e3e01001 	mvn	r1, #1	; 0x1
  4e5f6c:	e5933000 	ldr	r3, [r3]
  4e5f70:	e1a0e00f 	mov	lr, pc
  4e5f74:	e593f0d4 	ldr	pc, [r3, #212]
  4e5f78:	e59f2174 	ldr	r2, [pc, #372]	; 4e60f4 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3a0>
  4e5f7c:	e28d000c 	add	r0, sp, #12	; 0xc
  4e5f80:	e1a01004 	mov	r1, r4
  4e5f84:	e08f2002 	add	r2, pc, r2
  4e5f88:	eb06ca8c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e5f8c:	e59d700c 	ldr	r7, [sp, #12]
  4e5f90:	e3570000 	cmp	r7, #0	; 0x0
  4e5f94:	0a000005 	beq	4e5fb0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x25c>
  4e5f98:	e5973000 	ldr	r3, [r7]
  4e5f9c:	e3a01001 	mov	r1, #1	; 0x1
  4e5fa0:	e513000c 	ldr	r0, [r3, #-12]
  4e5fa4:	e2800004 	add	r0, r0, #4	; 0x4
  4e5fa8:	e0870000 	add	r0, r7, r0
  4e5fac:	ebfa8323 	bl	386c40 <__aeabi_uwrite8+0x610>
  4e5fb0:	e59d3010 	ldr	r3, [sp, #16]
  4e5fb4:	e58d7010 	str	r7, [sp, #16]
  4e5fb8:	e3530000 	cmp	r3, #0	; 0x0
  4e5fbc:	0a000003 	beq	4e5fd0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x27c>
  4e5fc0:	e5932000 	ldr	r2, [r3]
  4e5fc4:	e512000c 	ldr	r0, [r2, #-12]
  4e5fc8:	e0830000 	add	r0, r3, r0
  4e5fcc:	ebfa8d82 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5fd0:	e59d300c 	ldr	r3, [sp, #12]
  4e5fd4:	e3530000 	cmp	r3, #0	; 0x0
  4e5fd8:	0a000003 	beq	4e5fec <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x298>
  4e5fdc:	e5932000 	ldr	r2, [r3]
  4e5fe0:	e512000c 	ldr	r0, [r2, #-12]
  4e5fe4:	e0830000 	add	r0, r3, r0
  4e5fe8:	ebfa8d7b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5fec:	e59d3010 	ldr	r3, [sp, #16]
  4e5ff0:	e3530000 	cmp	r3, #0	; 0x0
  4e5ff4:	0a000004 	beq	4e600c <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2b8>
  4e5ff8:	e1a00003 	mov	r0, r3
  4e5ffc:	e3e01001 	mvn	r1, #1	; 0x1
  4e6000:	e5933000 	ldr	r3, [r3]
  4e6004:	e1a0e00f 	mov	lr, pc
  4e6008:	e593f0d4 	ldr	pc, [r3, #212]
  4e600c:	e59f20e4 	ldr	r2, [pc, #228]	; 4e60f8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3a4>
  4e6010:	e1a01004 	mov	r1, r4
  4e6014:	e28d0008 	add	r0, sp, #8	; 0x8
  4e6018:	e08f2002 	add	r2, pc, r2
  4e601c:	eb06ca67 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6020:	e59d4008 	ldr	r4, [sp, #8]
  4e6024:	e3540000 	cmp	r4, #0	; 0x0
  4e6028:	0a000005 	beq	4e6044 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2f0>
  4e602c:	e5943000 	ldr	r3, [r4]
  4e6030:	e3a01001 	mov	r1, #1	; 0x1
  4e6034:	e513000c 	ldr	r0, [r3, #-12]
  4e6038:	e2800004 	add	r0, r0, #4	; 0x4
  4e603c:	e0840000 	add	r0, r4, r0
  4e6040:	ebfa82fe 	bl	386c40 <__aeabi_uwrite8+0x610>
  4e6044:	e59d3010 	ldr	r3, [sp, #16]
  4e6048:	e58d4010 	str	r4, [sp, #16]
  4e604c:	e3530000 	cmp	r3, #0	; 0x0
  4e6050:	0a000003 	beq	4e6064 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x310>
  4e6054:	e5932000 	ldr	r2, [r3]
  4e6058:	e512000c 	ldr	r0, [r2, #-12]
  4e605c:	e0830000 	add	r0, r3, r0
  4e6060:	ebfa8d5d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6064:	e59d3008 	ldr	r3, [sp, #8]
  4e6068:	e3530000 	cmp	r3, #0	; 0x0
  4e606c:	0a000003 	beq	4e6080 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x32c>
  4e6070:	e5932000 	ldr	r2, [r3]
  4e6074:	e512000c 	ldr	r0, [r2, #-12]
  4e6078:	e0830000 	add	r0, r3, r0
  4e607c:	ebfa8d56 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6080:	e59d3010 	ldr	r3, [sp, #16]
  4e6084:	e3530000 	cmp	r3, #0	; 0x0
  4e6088:	e5853090 	str	r3, [r5, #144]
  4e608c:	0a00000b 	beq	4e60c0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x36c>
  4e6090:	e1a00003 	mov	r0, r3
  4e6094:	e3a01000 	mov	r1, #0	; 0x0
  4e6098:	e5933000 	ldr	r3, [r3]
  4e609c:	e1a0e00f 	mov	lr, pc
  4e60a0:	e593f054 	ldr	pc, [r3, #84]
  4e60a4:	e59d3010 	ldr	r3, [sp, #16]
  4e60a8:	e3530000 	cmp	r3, #0	; 0x0
  4e60ac:	0a000003 	beq	4e60c0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x36c>
  4e60b0:	e5932000 	ldr	r2, [r3]
  4e60b4:	e512000c 	ldr	r0, [r2, #-12]
  4e60b8:	e0830000 	add	r0, r3, r0
  4e60bc:	ebfa8d46 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e60c0:	e1a00006 	mov	r0, r6
  4e60c4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4e60c8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4e60cc:	0085d754 	.word	0x0085d754
  4e60d0:	0085dc28 	.word	0x0085dc28
  4e60d4:	0085d648 	.word	0x0085d648
  4e60d8:	0085d62c 	.word	0x0085d62c
  4e60dc:	0085d610 	.word	0x0085d610
  4e60e0:	0085d5f4 	.word	0x0085d5f4
  4e60e4:	0085d5d8 	.word	0x0085d5d8
  4e60e8:	0085d5b4 	.word	0x0085d5b4
  4e60ec:	0085d590 	.word	0x0085d590
  4e60f0:	0085da98 	.word	0x0085da98
  4e60f4:	0085da74 	.word	0x0085da74
  4e60f8:	0085d4c0 	.word	0x0085d4c0
