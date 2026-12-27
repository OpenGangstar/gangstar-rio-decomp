/* _ZN7VehicleD2Ev
 * Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18406
 * Address: 0x004a49f8  Size: 0x300
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18406
 * Status: analysis listing
 */

004a49f8 <_ZN7VehicleD2Ev>:
  4a49f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a49fc:	e59f42e8 	ldr	r4, [pc, #744]	; 4a4cec <_ZN7VehicleD2Ev+0x2f4>
  4a4a00:	e59f32e8 	ldr	r3, [pc, #744]	; 4a4cf0 <_ZN7VehicleD2Ev+0x2f8>
  4a4a04:	e1a05000 	mov	r5, r0
  4a4a08:	e08f4004 	add	r4, pc, r4
  4a4a0c:	e2800e79 	add	r0, r0, #1936	; 0x790
  4a4a10:	e2800008 	add	r0, r0, #8	; 0x8
  4a4a14:	e7943003 	ldr	r3, [r4, r3]
  4a4a18:	e2832e1e 	add	r2, r3, #480	; 0x1e0
  4a4a1c:	e2833008 	add	r3, r3, #8	; 0x8
  4a4a20:	e5852004 	str	r2, [r5, #4]
  4a4a24:	e5853000 	str	r3, [r5]
  4a4a28:	eb11cf72 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4a2c:	e59506ec 	ldr	r0, [r5, #1772]
  4a4a30:	e3500000 	cmp	r0, #0	; 0x0
  4a4a34:	0a000001 	beq	4a4a40 <_ZN7VehicleD2Ev+0x48>
  4a4a38:	e3a01000 	mov	r1, #0	; 0x0
  4a4a3c:	ebfb9e4f 	bl	38c380 <_Z10CustomFreePvi>
  4a4a40:	e59536b0 	ldr	r3, [r5, #1712]
  4a4a44:	e3530000 	cmp	r3, #0	; 0x0
  4a4a48:	0a000003 	beq	4a4a5c <_ZN7VehicleD2Ev+0x64>
  4a4a4c:	e5932000 	ldr	r2, [r3]
  4a4a50:	e512000c 	ldr	r0, [r2, #-12]
  4a4a54:	e0830000 	add	r0, r3, r0
  4a4a58:	ebfb92df 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a4a5c:	e2850e67 	add	r0, r5, #1648	; 0x670
  4a4a60:	eb11cf64 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4a64:	e2850d19 	add	r0, r5, #1600	; 0x640
  4a4a68:	e2800008 	add	r0, r0, #8	; 0x8
  4a4a6c:	eb11cf61 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4a70:	e2850e62 	add	r0, r5, #1568	; 0x620
  4a4a74:	eb11cf5f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4a78:	e2850e5f 	add	r0, r5, #1520	; 0x5f0
  4a4a7c:	e2800008 	add	r0, r0, #8	; 0x8
  4a4a80:	eb11cf5c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4a84:	e59504d8 	ldr	r0, [r5, #1240]
  4a4a88:	e3500000 	cmp	r0, #0	; 0x0
  4a4a8c:	0a000001 	beq	4a4a98 <_ZN7VehicleD2Ev+0xa0>
  4a4a90:	e3a01000 	mov	r1, #0	; 0x0
  4a4a94:	ebfb9e39 	bl	38c380 <_Z10CustomFreePvi>
  4a4a98:	e59504cc 	ldr	r0, [r5, #1228]
  4a4a9c:	e3500000 	cmp	r0, #0	; 0x0
  4a4aa0:	0a000001 	beq	4a4aac <_ZN7VehicleD2Ev+0xb4>
  4a4aa4:	e3a01000 	mov	r1, #0	; 0x0
  4a4aa8:	ebfb9e34 	bl	38c380 <_Z10CustomFreePvi>
  4a4aac:	e59504c0 	ldr	r0, [r5, #1216]
  4a4ab0:	e3500000 	cmp	r0, #0	; 0x0
  4a4ab4:	0a000001 	beq	4a4ac0 <_ZN7VehicleD2Ev+0xc8>
  4a4ab8:	e3a01000 	mov	r1, #0	; 0x0
  4a4abc:	ebfb9e2f 	bl	38c380 <_Z10CustomFreePvi>
  4a4ac0:	e59504b4 	ldr	r0, [r5, #1204]
  4a4ac4:	e3500000 	cmp	r0, #0	; 0x0
  4a4ac8:	0a000001 	beq	4a4ad4 <_ZN7VehicleD2Ev+0xdc>
  4a4acc:	e3a01000 	mov	r1, #0	; 0x0
  4a4ad0:	ebfb9e2a 	bl	38c380 <_Z10CustomFreePvi>
  4a4ad4:	e59504a8 	ldr	r0, [r5, #1192]
  4a4ad8:	e3500000 	cmp	r0, #0	; 0x0
  4a4adc:	0a000001 	beq	4a4ae8 <_ZN7VehicleD2Ev+0xf0>
  4a4ae0:	e3a01000 	mov	r1, #0	; 0x0
  4a4ae4:	ebfb9e25 	bl	38c380 <_Z10CustomFreePvi>
  4a4ae8:	e595049c 	ldr	r0, [r5, #1180]
  4a4aec:	e3500000 	cmp	r0, #0	; 0x0
  4a4af0:	0a000001 	beq	4a4afc <_ZN7VehicleD2Ev+0x104>
  4a4af4:	e3a01000 	mov	r1, #0	; 0x0
  4a4af8:	ebfb9e20 	bl	38c380 <_Z10CustomFreePvi>
  4a4afc:	e59f31f0 	ldr	r3, [pc, #496]	; 4a4cf4 <_ZN7VehicleD2Ev+0x2fc>
  4a4b00:	e595646c 	ldr	r6, [r5, #1132]
  4a4b04:	e7944003 	ldr	r4, [r4, r3]
  4a4b08:	e246600c 	sub	r6, r6, #12	; 0xc
  4a4b0c:	e1560004 	cmp	r6, r4
  4a4b10:	1a000048 	bne	4a4c38 <_ZN7VehicleD2Ev+0x240>
  4a4b14:	e5956468 	ldr	r6, [r5, #1128]
  4a4b18:	e246600c 	sub	r6, r6, #12	; 0xc
  4a4b1c:	e1560004 	cmp	r6, r4
  4a4b20:	1a000068 	bne	4a4cc8 <_ZN7VehicleD2Ev+0x2d0>
  4a4b24:	e5956464 	ldr	r6, [r5, #1124]
  4a4b28:	e246600c 	sub	r6, r6, #12	; 0xc
  4a4b2c:	e1560004 	cmp	r6, r4
  4a4b30:	1a00005b 	bne	4a4ca4 <_ZN7VehicleD2Ev+0x2ac>
  4a4b34:	e2850e43 	add	r0, r5, #1072	; 0x430
  4a4b38:	eb11cf2e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4b3c:	e2850b01 	add	r0, r5, #1024	; 0x400
  4a4b40:	e2800008 	add	r0, r0, #8	; 0x8
  4a4b44:	eb11cf2b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4b48:	e2850e3e 	add	r0, r5, #992	; 0x3e0
  4a4b4c:	eb11cf29 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4b50:	e2850fee 	add	r0, r5, #952	; 0x3b8
  4a4b54:	eb11cf27 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4b58:	e59563b4 	ldr	r6, [r5, #948]
  4a4b5c:	e246600c 	sub	r6, r6, #12	; 0xc
  4a4b60:	e1560004 	cmp	r6, r4
  4a4b64:	1a000045 	bne	4a4c80 <_ZN7VehicleD2Ev+0x288>
  4a4b68:	e59563b0 	ldr	r6, [r5, #944]
  4a4b6c:	e246600c 	sub	r6, r6, #12	; 0xc
  4a4b70:	e1560004 	cmp	r6, r4
  4a4b74:	1a000038 	bne	4a4c5c <_ZN7VehicleD2Ev+0x264>
  4a4b78:	e5950284 	ldr	r0, [r5, #644]
  4a4b7c:	e3500000 	cmp	r0, #0	; 0x0
  4a4b80:	0a000001 	beq	4a4b8c <_ZN7VehicleD2Ev+0x194>
  4a4b84:	e3a01000 	mov	r1, #0	; 0x0
  4a4b88:	ebfb9dfc 	bl	38c380 <_Z10CustomFreePvi>
  4a4b8c:	e2850d07 	add	r0, r5, #448	; 0x1c0
  4a4b90:	eb11cf18 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a4b94:	e28500a0 	add	r0, r5, #160	; 0xa0
  4a4b98:	ebfcfa9e 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a4b9c:	e5950078 	ldr	r0, [r5, #120]
  4a4ba0:	e3500000 	cmp	r0, #0	; 0x0
  4a4ba4:	0a000001 	beq	4a4bb0 <_ZN7VehicleD2Ev+0x1b8>
  4a4ba8:	e3a01000 	mov	r1, #0	; 0x0
  4a4bac:	ebfb9df3 	bl	38c380 <_Z10CustomFreePvi>
  4a4bb0:	e595606c 	ldr	r6, [r5, #108]
  4a4bb4:	e5957070 	ldr	r7, [r5, #112]
  4a4bb8:	e1560007 	cmp	r6, r7
  4a4bbc:	1a00000b 	bne	4a4bf0 <_ZN7VehicleD2Ev+0x1f8>
  4a4bc0:	ea000013 	b	4a4c14 <_ZN7VehicleD2Ev+0x21c>
  4a4bc4:	e3a01001 	mov	r1, #1	; 0x1
  4a4bc8:	e1a00004 	mov	r0, r4
  4a4bcc:	ebfb8829 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a4bd0:	e3500000 	cmp	r0, #0	; 0x0
  4a4bd4:	1a000003 	bne	4a4be8 <_ZN7VehicleD2Ev+0x1f0>
  4a4bd8:	e1a00004 	mov	r0, r4
  4a4bdc:	eb0a99f8 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a4be0:	e1a00004 	mov	r0, r4
  4a4be4:	ebfb9e9e 	bl	38c664 <_ZdlPv>
  4a4be8:	e1570006 	cmp	r7, r6
  4a4bec:	0a000008 	beq	4a4c14 <_ZN7VehicleD2Ev+0x21c>
  4a4bf0:	e4964004 	ldr	r4, [r6], #4
  4a4bf4:	e3540000 	cmp	r4, #0	; 0x0
  4a4bf8:	0afffffa 	beq	4a4be8 <_ZN7VehicleD2Ev+0x1f0>
  4a4bfc:	e5943000 	ldr	r3, [r4]
  4a4c00:	e3530002 	cmp	r3, #2	; 0x2
  4a4c04:	1affffee 	bne	4a4bc4 <_ZN7VehicleD2Ev+0x1cc>
  4a4c08:	e1a00004 	mov	r0, r4
  4a4c0c:	eb0aa077 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a4c10:	eaffffeb 	b	4a4bc4 <_ZN7VehicleD2Ev+0x1cc>
  4a4c14:	e595006c 	ldr	r0, [r5, #108]
  4a4c18:	e3500000 	cmp	r0, #0	; 0x0
  4a4c1c:	0a000001 	beq	4a4c28 <_ZN7VehicleD2Ev+0x230>
  4a4c20:	e3a01000 	mov	r1, #0	; 0x0
  4a4c24:	ebfb9dd5 	bl	38c380 <_Z10CustomFreePvi>
  4a4c28:	e1a00005 	mov	r0, r5
  4a4c2c:	ebfc974c 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a4c30:	e1a00005 	mov	r0, r5
  4a4c34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a4c38:	e2860008 	add	r0, r6, #8	; 0x8
  4a4c3c:	e3e01000 	mvn	r1, #0	; 0x0
  4a4c40:	eb1f7ca6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a4c44:	e3500000 	cmp	r0, #0	; 0x0
  4a4c48:	caffffb1 	bgt	4a4b14 <_ZN7VehicleD2Ev+0x11c>
  4a4c4c:	e1a00006 	mov	r0, r6
  4a4c50:	e3a01000 	mov	r1, #0	; 0x0
  4a4c54:	ebfb9dc9 	bl	38c380 <_Z10CustomFreePvi>
  4a4c58:	eaffffad 	b	4a4b14 <_ZN7VehicleD2Ev+0x11c>
  4a4c5c:	e2860008 	add	r0, r6, #8	; 0x8
  4a4c60:	e3e01000 	mvn	r1, #0	; 0x0
  4a4c64:	eb1f7c9d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a4c68:	e3500000 	cmp	r0, #0	; 0x0
  4a4c6c:	caffffc1 	bgt	4a4b78 <_ZN7VehicleD2Ev+0x180>
  4a4c70:	e1a00006 	mov	r0, r6
  4a4c74:	e3a01000 	mov	r1, #0	; 0x0
  4a4c78:	ebfb9dc0 	bl	38c380 <_Z10CustomFreePvi>
  4a4c7c:	eaffffbd 	b	4a4b78 <_ZN7VehicleD2Ev+0x180>
  4a4c80:	e2860008 	add	r0, r6, #8	; 0x8
  4a4c84:	e3e01000 	mvn	r1, #0	; 0x0
  4a4c88:	eb1f7c94 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a4c8c:	e3500000 	cmp	r0, #0	; 0x0
  4a4c90:	caffffb4 	bgt	4a4b68 <_ZN7VehicleD2Ev+0x170>
  4a4c94:	e1a00006 	mov	r0, r6
  4a4c98:	e3a01000 	mov	r1, #0	; 0x0
  4a4c9c:	ebfb9db7 	bl	38c380 <_Z10CustomFreePvi>
  4a4ca0:	eaffffb0 	b	4a4b68 <_ZN7VehicleD2Ev+0x170>
  4a4ca4:	e2860008 	add	r0, r6, #8	; 0x8
  4a4ca8:	e3e01000 	mvn	r1, #0	; 0x0
  4a4cac:	eb1f7c8b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a4cb0:	e3500000 	cmp	r0, #0	; 0x0
  4a4cb4:	caffff9e 	bgt	4a4b34 <_ZN7VehicleD2Ev+0x13c>
  4a4cb8:	e1a00006 	mov	r0, r6
  4a4cbc:	e3a01000 	mov	r1, #0	; 0x0
  4a4cc0:	ebfb9dae 	bl	38c380 <_Z10CustomFreePvi>
  4a4cc4:	eaffff9a 	b	4a4b34 <_ZN7VehicleD2Ev+0x13c>
  4a4cc8:	e2860008 	add	r0, r6, #8	; 0x8
  4a4ccc:	e3e01000 	mvn	r1, #0	; 0x0
  4a4cd0:	eb1f7c82 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a4cd4:	e3500000 	cmp	r0, #0	; 0x0
  4a4cd8:	caffff91 	bgt	4a4b24 <_ZN7VehicleD2Ev+0x12c>
  4a4cdc:	e1a00006 	mov	r0, r6
  4a4ce0:	e3a01000 	mov	r1, #0	; 0x0
  4a4ce4:	ebfb9da5 	bl	38c380 <_Z10CustomFreePvi>
  4a4ce8:	eaffff8d 	b	4a4b24 <_ZN7VehicleD2Ev+0x12c>
  4a4cec:	009e0a9c 	.word	0x009e0a9c
  4a4cf0:	00002aac 	.word	0x00002aac
  4a4cf4:	000041b8 	.word	0x000041b8
