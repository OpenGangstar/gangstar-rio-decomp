/* _ZN8TrainCar4LoadERKN7Structs8TrainCarE
 * TrainCar::Load(Structs::TrainCar const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29995
 * Address: 0x004fa0c4  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29995
 * Status: analysis listing
 */

004fa0c4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE>:
  4fa0c4:	e92d4070 	push	{r4, r5, r6, lr}
  4fa0c8:	e3a02000 	mov	r2, #0	; 0x0
  4fa0cc:	e24dd018 	sub	sp, sp, #24	; 0x18
  4fa0d0:	e1a04000 	mov	r4, r0
  4fa0d4:	ebfff263 	bl	4f6a68 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>
  4fa0d8:	e3a01003 	mov	r1, #3	; 0x3
  4fa0dc:	e1a00004 	mov	r0, r4
  4fa0e0:	ebfb4f59 	bl	3cde4c <_ZN11LevelObject11setTypeFlagEi>
  4fa0e4:	e1a00004 	mov	r0, r4
  4fa0e8:	ebfb4631 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4fa0ec:	e2501000 	subs	r1, r0, #0	; 0x0
  4fa0f0:	0a000001 	beq	4fa0fc <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x38>
  4fa0f4:	e28dd018 	add	sp, sp, #24	; 0x18
  4fa0f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fa0fc:	e3a03001 	mov	r3, #1	; 0x1
  4fa100:	e1a02001 	mov	r2, r1
  4fa104:	e594c000 	ldr	ip, [r4]
  4fa108:	e1a00004 	mov	r0, r4
  4fa10c:	e1a0e00f 	mov	lr, pc
  4fa110:	e59cf004 	ldr	pc, [ip, #4]
  4fa114:	e59f21b8 	ldr	r2, [pc, #440]	; 4fa2d4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x210>
  4fa118:	e5946134 	ldr	r6, [r4, #308]
  4fa11c:	e08f2002 	add	r2, pc, r2
  4fa120:	e1a05000 	mov	r5, r0
  4fa124:	e28d0014 	add	r0, sp, #20	; 0x14
  4fa128:	e1a01005 	mov	r1, r5
  4fa12c:	eb067a23 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fa130:	e59d3014 	ldr	r3, [sp, #20]
  4fa134:	e5863000 	str	r3, [r6]
  4fa138:	e59d3014 	ldr	r3, [sp, #20]
  4fa13c:	e3530000 	cmp	r3, #0	; 0x0
  4fa140:	0a000003 	beq	4fa154 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x90>
  4fa144:	e5932000 	ldr	r2, [r3]
  4fa148:	e512000c 	ldr	r0, [r2, #-12]
  4fa14c:	e0830000 	add	r0, r3, r0
  4fa150:	ebfa3d21 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fa154:	e59f217c 	ldr	r2, [pc, #380]	; 4fa2d8 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x214>
  4fa158:	e28d0010 	add	r0, sp, #16	; 0x10
  4fa15c:	e1a01005 	mov	r1, r5
  4fa160:	e5946134 	ldr	r6, [r4, #308]
  4fa164:	e08f2002 	add	r2, pc, r2
  4fa168:	eb067a14 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fa16c:	e59d3010 	ldr	r3, [sp, #16]
  4fa170:	e5863004 	str	r3, [r6, #4]
  4fa174:	e59d3010 	ldr	r3, [sp, #16]
  4fa178:	e3530000 	cmp	r3, #0	; 0x0
  4fa17c:	0a000003 	beq	4fa190 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0xcc>
  4fa180:	e5932000 	ldr	r2, [r3]
  4fa184:	e512000c 	ldr	r0, [r2, #-12]
  4fa188:	e0830000 	add	r0, r3, r0
  4fa18c:	ebfa3d12 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fa190:	e59f2144 	ldr	r2, [pc, #324]	; 4fa2dc <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x218>
  4fa194:	e28d000c 	add	r0, sp, #12	; 0xc
  4fa198:	e1a01005 	mov	r1, r5
  4fa19c:	e5946134 	ldr	r6, [r4, #308]
  4fa1a0:	e08f2002 	add	r2, pc, r2
  4fa1a4:	eb067a05 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fa1a8:	e59d300c 	ldr	r3, [sp, #12]
  4fa1ac:	e5863008 	str	r3, [r6, #8]
  4fa1b0:	e59d300c 	ldr	r3, [sp, #12]
  4fa1b4:	e3530000 	cmp	r3, #0	; 0x0
  4fa1b8:	0a000003 	beq	4fa1cc <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x108>
  4fa1bc:	e5932000 	ldr	r2, [r3]
  4fa1c0:	e512000c 	ldr	r0, [r2, #-12]
  4fa1c4:	e0830000 	add	r0, r3, r0
  4fa1c8:	ebfa3d03 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fa1cc:	e59f210c 	ldr	r2, [pc, #268]	; 4fa2e0 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x21c>
  4fa1d0:	e28d0008 	add	r0, sp, #8	; 0x8
  4fa1d4:	e1a01005 	mov	r1, r5
  4fa1d8:	e5946134 	ldr	r6, [r4, #308]
  4fa1dc:	e08f2002 	add	r2, pc, r2
  4fa1e0:	eb0679f6 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fa1e4:	e59d3008 	ldr	r3, [sp, #8]
  4fa1e8:	e586300c 	str	r3, [r6, #12]
  4fa1ec:	e59d3008 	ldr	r3, [sp, #8]
  4fa1f0:	e3530000 	cmp	r3, #0	; 0x0
  4fa1f4:	0a000003 	beq	4fa208 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x144>
  4fa1f8:	e5932000 	ldr	r2, [r3]
  4fa1fc:	e512000c 	ldr	r0, [r2, #-12]
  4fa200:	e0830000 	add	r0, r3, r0
  4fa204:	ebfa3cf4 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fa208:	e5943134 	ldr	r3, [r4, #308]
  4fa20c:	e5933000 	ldr	r3, [r3]
  4fa210:	e1a00003 	mov	r0, r3
  4fa214:	e5933000 	ldr	r3, [r3]
  4fa218:	e1a0e00f 	mov	lr, pc
  4fa21c:	e593f044 	ldr	pc, [r3, #68]
  4fa220:	e59f20bc 	ldr	r2, [pc, #188]	; 4fa2e4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x220>
  4fa224:	e1a01005 	mov	r1, r5
  4fa228:	e08f2002 	add	r2, pc, r2
  4fa22c:	edd07a01 	flds	s15, [r0, #4]
  4fa230:	ed907a04 	flds	s14, [r0, #16]
  4fa234:	ee377a67 	fsubs	s14, s14, s15
  4fa238:	e28d0004 	add	r0, sp, #4	; 0x4
  4fa23c:	eef67a00 	fconsts	s15, #96
  4fa240:	ee677a27 	fmuls	s15, s14, s15
  4fa244:	eefc7ae7 	ftouizs	s15, s15
  4fa248:	edc47a4e 	fsts	s15, [r4, #312]
  4fa24c:	eb0679db 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fa250:	e59d3004 	ldr	r3, [sp, #4]
  4fa254:	e3530000 	cmp	r3, #0	; 0x0
  4fa258:	0a000013 	beq	4fa2ac <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x1e8>
  4fa25c:	e1a00003 	mov	r0, r3
  4fa260:	e3a01000 	mov	r1, #0	; 0x0
  4fa264:	e5933000 	ldr	r3, [r3]
  4fa268:	e1a0e00f 	mov	lr, pc
  4fa26c:	e593f054 	ldr	pc, [r3, #84]
  4fa270:	e59d3004 	ldr	r3, [sp, #4]
  4fa274:	e3530000 	cmp	r3, #0	; 0x0
  4fa278:	0a000003 	beq	4fa28c <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x1c8>
  4fa27c:	e5932000 	ldr	r2, [r3]
  4fa280:	e512000c 	ldr	r0, [r2, #-12]
  4fa284:	e0830000 	add	r0, r3, r0
  4fa288:	ebfa3cd3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fa28c:	e5943008 	ldr	r3, [r4, #8]
  4fa290:	e3130001 	tst	r3, #1	; 0x1
  4fa294:	0affff96 	beq	4fa0f4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x30>
  4fa298:	e1a00004 	mov	r0, r4
  4fa29c:	e5943000 	ldr	r3, [r4]
  4fa2a0:	e1a0e00f 	mov	lr, pc
  4fa2a4:	e593f0c8 	ldr	pc, [r3, #200]
  4fa2a8:	eaffff91 	b	4fa0f4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x30>
  4fa2ac:	e59f0034 	ldr	r0, [pc, #52]	; 4fa2e8 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x224>
  4fa2b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4fa2b4:	e59f2030 	ldr	r2, [pc, #48]	; 4fa2ec <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x228>
  4fa2b8:	e59f3030 	ldr	r3, [pc, #48]	; 4fa2f0 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x22c>
  4fa2bc:	e08f0000 	add	r0, pc, r0
  4fa2c0:	e08f2002 	add	r2, pc, r2
  4fa2c4:	e08f3003 	add	r3, pc, r3
  4fa2c8:	ebf9dc2c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fa2cc:	e59d3004 	ldr	r3, [sp, #4]
  4fa2d0:	eaffffe1 	b	4fa25c <_ZN8TrainCar4LoadERKN7Structs8TrainCarE+0x198>
  4fa2d4:	00849310 	.word	0x00849310
  4fa2d8:	008492e0 	.word	0x008492e0
  4fa2dc:	008492bc 	.word	0x008492bc
  4fa2e0:	00849298 	.word	0x00849298
  4fa2e4:	008492b0 	.word	0x008492b0
  4fa2e8:	0082fad8 	.word	0x0082fad8
  4fa2ec:	0084a7c0 	.word	0x0084a7c0
  4fa2f0:	0082fb0c 	.word	0x0082fb0c
