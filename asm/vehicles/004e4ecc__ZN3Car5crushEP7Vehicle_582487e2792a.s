/* _ZN3Car5crushEP7Vehicle
 * Car::crush(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7734
 * Address: 0x004e4ecc  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 7734
 * Status: analysis listing
 */

004e4ecc <_ZN3Car5crushEP7Vehicle>:
  4e4ecc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4e4ed0:	e1a04000 	mov	r4, r0
  4e4ed4:	e24dd014 	sub	sp, sp, #20	; 0x14
  4e4ed8:	eb050a27 	bl	62777c <_ZN7Vehicle5crushEPS_>
  4e4edc:	e5942824 	ldr	r2, [r4, #2084]
  4e4ee0:	e3520000 	cmp	r2, #0	; 0x0
  4e4ee4:	0a000001 	beq	4e4ef0 <_ZN3Car5crushEP7Vehicle+0x24>
  4e4ee8:	e28dd014 	add	sp, sp, #20	; 0x14
  4e4eec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4e4ef0:	e59f1168 	ldr	r1, [pc, #360]	; 4e5060 <_ZN3Car5crushEP7Vehicle+0x194>
  4e4ef4:	e28d700c 	add	r7, sp, #12	; 0xc
  4e4ef8:	e2845e82 	add	r5, r4, #2080	; 0x820
  4e4efc:	e1a00007 	mov	r0, r7
  4e4f00:	e08f1001 	add	r1, pc, r1
  4e4f04:	e2856004 	add	r6, r5, #4	; 0x4
  4e4f08:	eb0b43c0 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  4e4f0c:	e1a00006 	mov	r0, r6
  4e4f10:	e1a01007 	mov	r1, r7
  4e4f14:	eb00bed1 	bl	514a60 <_ZN5boost13intrusive_ptrIN6glitch5scene18ISceneNodeAnimatorEEaSINS1_7collada21CSceneNodeAnimatorSetEEERS4_RKNS0_IT_EE>
  4e4f18:	e59d300c 	ldr	r3, [sp, #12]
  4e4f1c:	e3530000 	cmp	r3, #0	; 0x0
  4e4f20:	0a000003 	beq	4e4f34 <_ZN3Car5crushEP7Vehicle+0x68>
  4e4f24:	e5932000 	ldr	r2, [r3]
  4e4f28:	e512000c 	ldr	r0, [r2, #-12]
  4e4f2c:	e0830000 	add	r0, r3, r0
  4e4f30:	ebfa91a9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e4f34:	e5943024 	ldr	r3, [r4, #36]
  4e4f38:	e1a01006 	mov	r1, r6
  4e4f3c:	e28d6008 	add	r6, sp, #8	; 0x8
  4e4f40:	e1a00003 	mov	r0, r3
  4e4f44:	e5933000 	ldr	r3, [r3]
  4e4f48:	e1a0e00f 	mov	lr, pc
  4e4f4c:	e593f080 	ldr	pc, [r3, #128]
  4e4f50:	e59f110c 	ldr	r1, [pc, #268]	; 4e5064 <_ZN3Car5crushEP7Vehicle+0x198>
  4e4f54:	e3a02000 	mov	r2, #0	; 0x0
  4e4f58:	e1a00006 	mov	r0, r6
  4e4f5c:	e08f1001 	add	r1, pc, r1
  4e4f60:	eb0b43aa 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  4e4f64:	e1a00005 	mov	r0, r5
  4e4f68:	e1a01006 	mov	r1, r6
  4e4f6c:	eb00bebb 	bl	514a60 <_ZN5boost13intrusive_ptrIN6glitch5scene18ISceneNodeAnimatorEEaSINS1_7collada21CSceneNodeAnimatorSetEEERS4_RKNS0_IT_EE>
  4e4f70:	e59d3008 	ldr	r3, [sp, #8]
  4e4f74:	e3530000 	cmp	r3, #0	; 0x0
  4e4f78:	0a000003 	beq	4e4f8c <_ZN3Car5crushEP7Vehicle+0xc0>
  4e4f7c:	e5932000 	ldr	r2, [r3]
  4e4f80:	e512000c 	ldr	r0, [r2, #-12]
  4e4f84:	e0830000 	add	r0, r3, r0
  4e4f88:	ebfa9193 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e4f8c:	e5943024 	ldr	r3, [r4, #36]
  4e4f90:	e1a01005 	mov	r1, r5
  4e4f94:	e28d7004 	add	r7, sp, #4	; 0x4
  4e4f98:	e2856008 	add	r6, r5, #8	; 0x8
  4e4f9c:	e1a00003 	mov	r0, r3
  4e4fa0:	e5933000 	ldr	r3, [r3]
  4e4fa4:	e1a0e00f 	mov	lr, pc
  4e4fa8:	e593f080 	ldr	pc, [r3, #128]
  4e4fac:	e59f10b4 	ldr	r1, [pc, #180]	; 4e5068 <_ZN3Car5crushEP7Vehicle+0x19c>
  4e4fb0:	e3a02000 	mov	r2, #0	; 0x0
  4e4fb4:	e1a00007 	mov	r0, r7
  4e4fb8:	e08f1001 	add	r1, pc, r1
  4e4fbc:	eb0b4393 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  4e4fc0:	e1a00006 	mov	r0, r6
  4e4fc4:	e1a01007 	mov	r1, r7
  4e4fc8:	eb00bea4 	bl	514a60 <_ZN5boost13intrusive_ptrIN6glitch5scene18ISceneNodeAnimatorEEaSINS1_7collada21CSceneNodeAnimatorSetEEERS4_RKNS0_IT_EE>
  4e4fcc:	e59d3004 	ldr	r3, [sp, #4]
  4e4fd0:	e3530000 	cmp	r3, #0	; 0x0
  4e4fd4:	0a000003 	beq	4e4fe8 <_ZN3Car5crushEP7Vehicle+0x11c>
  4e4fd8:	e5932000 	ldr	r2, [r3]
  4e4fdc:	e512000c 	ldr	r0, [r2, #-12]
  4e4fe0:	e0830000 	add	r0, r3, r0
  4e4fe4:	ebfa917c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e4fe8:	e5943024 	ldr	r3, [r4, #36]
  4e4fec:	e1a01006 	mov	r1, r6
  4e4ff0:	e285500c 	add	r5, r5, #12	; 0xc
  4e4ff4:	e1a0600d 	mov	r6, sp
  4e4ff8:	e1a00003 	mov	r0, r3
  4e4ffc:	e5933000 	ldr	r3, [r3]
  4e5000:	e1a0e00f 	mov	lr, pc
  4e5004:	e593f080 	ldr	pc, [r3, #128]
  4e5008:	e59f105c 	ldr	r1, [pc, #92]	; 4e506c <_ZN3Car5crushEP7Vehicle+0x1a0>
  4e500c:	e3a02000 	mov	r2, #0	; 0x0
  4e5010:	e1a0000d 	mov	r0, sp
  4e5014:	e08f1001 	add	r1, pc, r1
  4e5018:	eb0b437c 	bl	7b5e10 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  4e501c:	e1a00005 	mov	r0, r5
  4e5020:	e1a0100d 	mov	r1, sp
  4e5024:	eb00be8d 	bl	514a60 <_ZN5boost13intrusive_ptrIN6glitch5scene18ISceneNodeAnimatorEEaSINS1_7collada21CSceneNodeAnimatorSetEEERS4_RKNS0_IT_EE>
  4e5028:	e59d3000 	ldr	r3, [sp]
  4e502c:	e3530000 	cmp	r3, #0	; 0x0
  4e5030:	0a000003 	beq	4e5044 <_ZN3Car5crushEP7Vehicle+0x178>
  4e5034:	e5932000 	ldr	r2, [r3]
  4e5038:	e512000c 	ldr	r0, [r2, #-12]
  4e503c:	e0830000 	add	r0, r3, r0
  4e5040:	ebfa9165 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e5044:	e5943024 	ldr	r3, [r4, #36]
  4e5048:	e1a01005 	mov	r1, r5
  4e504c:	e1a00003 	mov	r0, r3
  4e5050:	e5933000 	ldr	r3, [r3]
  4e5054:	e1a0e00f 	mov	lr, pc
  4e5058:	e593f080 	ldr	pc, [r3, #128]
  4e505c:	eaffffa1 	b	4e4ee8 <_ZN3Car5crushEP7Vehicle+0x1c>
  4e5060:	0085ea10 	.word	0x0085ea10
  4e5064:	0085e9d0 	.word	0x0085e9d0
  4e5068:	0085e990 	.word	0x0085e990
  4e506c:	0085e950 	.word	0x0085e950
