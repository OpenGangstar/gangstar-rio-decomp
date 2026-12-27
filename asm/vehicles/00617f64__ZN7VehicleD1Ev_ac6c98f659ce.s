/* _ZN7VehicleD1Ev
 * Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30038
 * Address: 0x00617f64  Size: 0x334
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30038
 * Status: analysis listing
 */

00617f64 <_ZN7VehicleD1Ev>:
  617f64:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  617f68:	e59f431c 	ldr	r4, [pc, #796]	; 61828c <_ZN7VehicleD1Ev+0x328>
  617f6c:	e59f331c 	ldr	r3, [pc, #796]	; 618290 <_ZN7VehicleD1Ev+0x32c>
  617f70:	e1a05000 	mov	r5, r0
  617f74:	e08f4004 	add	r4, pc, r4
  617f78:	e2800e79 	add	r0, r0, #1936	; 0x790
  617f7c:	e2800008 	add	r0, r0, #8	; 0x8
  617f80:	e7943003 	ldr	r3, [r4, r3]
  617f84:	e2832e1e 	add	r2, r3, #480	; 0x1e0
  617f88:	e2833008 	add	r3, r3, #8	; 0x8
  617f8c:	e5852004 	str	r2, [r5, #4]
  617f90:	e5853000 	str	r3, [r5]
  617f94:	eb0c0217 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  617f98:	e59506ec 	ldr	r0, [r5, #1772]
  617f9c:	e3500000 	cmp	r0, #0	; 0x0
  617fa0:	0a000001 	beq	617fac <_ZN7VehicleD1Ev+0x48>
  617fa4:	e3a01000 	mov	r1, #0	; 0x0
  617fa8:	ebf5d0f4 	bl	38c380 <_Z10CustomFreePvi>
  617fac:	e59566b0 	ldr	r6, [r5, #1712]
  617fb0:	e3560000 	cmp	r6, #0	; 0x0
  617fb4:	0a000007 	beq	617fd8 <_ZN7VehicleD1Ev+0x74>
  617fb8:	e5963000 	ldr	r3, [r6]
  617fbc:	e3a01001 	mov	r1, #1	; 0x1
  617fc0:	e513800c 	ldr	r8, [r3, #-12]
  617fc4:	e0867008 	add	r7, r6, r8
  617fc8:	e2870004 	add	r0, r7, #4	; 0x4
  617fcc:	ebf5bb29 	bl	386c78 <__aeabi_uwrite8+0x648>
  617fd0:	e3500000 	cmp	r0, #0	; 0x0
  617fd4:	0a000076 	beq	6181b4 <_ZN7VehicleD1Ev+0x250>
  617fd8:	e2850e67 	add	r0, r5, #1648	; 0x670
  617fdc:	eb0c0205 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  617fe0:	e2850d19 	add	r0, r5, #1600	; 0x640
  617fe4:	e2800008 	add	r0, r0, #8	; 0x8
  617fe8:	eb0c0202 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  617fec:	e2850e62 	add	r0, r5, #1568	; 0x620
  617ff0:	eb0c0200 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  617ff4:	e2850e5f 	add	r0, r5, #1520	; 0x5f0
  617ff8:	e2800008 	add	r0, r0, #8	; 0x8
  617ffc:	eb0c01fd 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  618000:	e59504d8 	ldr	r0, [r5, #1240]
  618004:	e3500000 	cmp	r0, #0	; 0x0
  618008:	0a000001 	beq	618014 <_ZN7VehicleD1Ev+0xb0>
  61800c:	e3a01000 	mov	r1, #0	; 0x0
  618010:	ebf5d0da 	bl	38c380 <_Z10CustomFreePvi>
  618014:	e59504cc 	ldr	r0, [r5, #1228]
  618018:	e3500000 	cmp	r0, #0	; 0x0
  61801c:	0a000001 	beq	618028 <_ZN7VehicleD1Ev+0xc4>
  618020:	e3a01000 	mov	r1, #0	; 0x0
  618024:	ebf5d0d5 	bl	38c380 <_Z10CustomFreePvi>
  618028:	e59504c0 	ldr	r0, [r5, #1216]
  61802c:	e3500000 	cmp	r0, #0	; 0x0
  618030:	0a000001 	beq	61803c <_ZN7VehicleD1Ev+0xd8>
  618034:	e3a01000 	mov	r1, #0	; 0x0
  618038:	ebf5d0d0 	bl	38c380 <_Z10CustomFreePvi>
  61803c:	e59504b4 	ldr	r0, [r5, #1204]
  618040:	e3500000 	cmp	r0, #0	; 0x0
  618044:	0a000001 	beq	618050 <_ZN7VehicleD1Ev+0xec>
  618048:	e3a01000 	mov	r1, #0	; 0x0
  61804c:	ebf5d0cb 	bl	38c380 <_Z10CustomFreePvi>
  618050:	e59504a8 	ldr	r0, [r5, #1192]
  618054:	e3500000 	cmp	r0, #0	; 0x0
  618058:	0a000001 	beq	618064 <_ZN7VehicleD1Ev+0x100>
  61805c:	e3a01000 	mov	r1, #0	; 0x0
  618060:	ebf5d0c6 	bl	38c380 <_Z10CustomFreePvi>
  618064:	e595049c 	ldr	r0, [r5, #1180]
  618068:	e3500000 	cmp	r0, #0	; 0x0
  61806c:	0a000001 	beq	618078 <_ZN7VehicleD1Ev+0x114>
  618070:	e3a01000 	mov	r1, #0	; 0x0
  618074:	ebf5d0c1 	bl	38c380 <_Z10CustomFreePvi>
  618078:	e59f3214 	ldr	r3, [pc, #532]	; 618294 <_ZN7VehicleD1Ev+0x330>
  61807c:	e595646c 	ldr	r6, [r5, #1132]
  618080:	e7944003 	ldr	r4, [r4, r3]
  618084:	e246600c 	sub	r6, r6, #12	; 0xc
  618088:	e1560004 	cmp	r6, r4
  61808c:	1a000075 	bne	618268 <_ZN7VehicleD1Ev+0x304>
  618090:	e5956468 	ldr	r6, [r5, #1128]
  618094:	e246600c 	sub	r6, r6, #12	; 0xc
  618098:	e1560004 	cmp	r6, r4
  61809c:	1a000068 	bne	618244 <_ZN7VehicleD1Ev+0x2e0>
  6180a0:	e5956464 	ldr	r6, [r5, #1124]
  6180a4:	e246600c 	sub	r6, r6, #12	; 0xc
  6180a8:	e1560004 	cmp	r6, r4
  6180ac:	1a00005b 	bne	618220 <_ZN7VehicleD1Ev+0x2bc>
  6180b0:	e2850e43 	add	r0, r5, #1072	; 0x430
  6180b4:	eb0c01cf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  6180b8:	e2850b01 	add	r0, r5, #1024	; 0x400
  6180bc:	e2800008 	add	r0, r0, #8	; 0x8
  6180c0:	eb0c01cc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  6180c4:	e2850e3e 	add	r0, r5, #992	; 0x3e0
  6180c8:	eb0c01ca 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  6180cc:	e2850fee 	add	r0, r5, #952	; 0x3b8
  6180d0:	eb0c01c8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  6180d4:	e59563b4 	ldr	r6, [r5, #948]
  6180d8:	e246600c 	sub	r6, r6, #12	; 0xc
  6180dc:	e1560004 	cmp	r6, r4
  6180e0:	1a000045 	bne	6181fc <_ZN7VehicleD1Ev+0x298>
  6180e4:	e59563b0 	ldr	r6, [r5, #944]
  6180e8:	e246600c 	sub	r6, r6, #12	; 0xc
  6180ec:	e1560004 	cmp	r6, r4
  6180f0:	1a000038 	bne	6181d8 <_ZN7VehicleD1Ev+0x274>
  6180f4:	e5950284 	ldr	r0, [r5, #644]
  6180f8:	e3500000 	cmp	r0, #0	; 0x0
  6180fc:	0a000001 	beq	618108 <_ZN7VehicleD1Ev+0x1a4>
  618100:	e3a01000 	mov	r1, #0	; 0x0
  618104:	ebf5d09d 	bl	38c380 <_Z10CustomFreePvi>
  618108:	e2850d07 	add	r0, r5, #448	; 0x1c0
  61810c:	eb0c01b9 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  618110:	e28500a0 	add	r0, r5, #160	; 0xa0
  618114:	ebf72d3f 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  618118:	e5950078 	ldr	r0, [r5, #120]
  61811c:	e3500000 	cmp	r0, #0	; 0x0
  618120:	0a000001 	beq	61812c <_ZN7VehicleD1Ev+0x1c8>
  618124:	e3a01000 	mov	r1, #0	; 0x0
  618128:	ebf5d094 	bl	38c380 <_Z10CustomFreePvi>
  61812c:	e595606c 	ldr	r6, [r5, #108]
  618130:	e5957070 	ldr	r7, [r5, #112]
  618134:	e1560007 	cmp	r6, r7
  618138:	1a00000b 	bne	61816c <_ZN7VehicleD1Ev+0x208>
  61813c:	ea000013 	b	618190 <_ZN7VehicleD1Ev+0x22c>
  618140:	e3a01001 	mov	r1, #1	; 0x1
  618144:	e1a00004 	mov	r0, r4
  618148:	ebf5baca 	bl	386c78 <__aeabi_uwrite8+0x648>
  61814c:	e3500000 	cmp	r0, #0	; 0x0
  618150:	1a000003 	bne	618164 <_ZN7VehicleD1Ev+0x200>
  618154:	e1a00004 	mov	r0, r4
  618158:	eb04cc99 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  61815c:	e1a00004 	mov	r0, r4
  618160:	ebf5d13f 	bl	38c664 <_ZdlPv>
  618164:	e1570006 	cmp	r7, r6
  618168:	0a000008 	beq	618190 <_ZN7VehicleD1Ev+0x22c>
  61816c:	e4964004 	ldr	r4, [r6], #4
  618170:	e3540000 	cmp	r4, #0	; 0x0
  618174:	0afffffa 	beq	618164 <_ZN7VehicleD1Ev+0x200>
  618178:	e5943000 	ldr	r3, [r4]
  61817c:	e3530002 	cmp	r3, #2	; 0x2
  618180:	1affffee 	bne	618140 <_ZN7VehicleD1Ev+0x1dc>
  618184:	e1a00004 	mov	r0, r4
  618188:	eb04d318 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  61818c:	eaffffeb 	b	618140 <_ZN7VehicleD1Ev+0x1dc>
  618190:	e595006c 	ldr	r0, [r5, #108]
  618194:	e3500000 	cmp	r0, #0	; 0x0
  618198:	0a000001 	beq	6181a4 <_ZN7VehicleD1Ev+0x240>
  61819c:	e3a01000 	mov	r1, #0	; 0x0
  6181a0:	ebf5d076 	bl	38c380 <_Z10CustomFreePvi>
  6181a4:	e1a00005 	mov	r0, r5
  6181a8:	ebf6c9ed 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  6181ac:	e1a00005 	mov	r0, r5
  6181b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6181b4:	e1a00007 	mov	r0, r7
  6181b8:	e7963008 	ldr	r3, [r6, r8]
  6181bc:	e1a0e00f 	mov	lr, pc
  6181c0:	e593f008 	ldr	pc, [r3, #8]
  6181c4:	e7963008 	ldr	r3, [r6, r8]
  6181c8:	e1a00007 	mov	r0, r7
  6181cc:	e1a0e00f 	mov	lr, pc
  6181d0:	e593f004 	ldr	pc, [r3, #4]
  6181d4:	eaffff7f 	b	617fd8 <_ZN7VehicleD1Ev+0x74>
  6181d8:	e2860008 	add	r0, r6, #8	; 0x8
  6181dc:	e3e01000 	mvn	r1, #0	; 0x0
  6181e0:	eb19af3e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6181e4:	e3500000 	cmp	r0, #0	; 0x0
  6181e8:	caffffc1 	bgt	6180f4 <_ZN7VehicleD1Ev+0x190>
  6181ec:	e1a00006 	mov	r0, r6
  6181f0:	e3a01000 	mov	r1, #0	; 0x0
  6181f4:	ebf5d061 	bl	38c380 <_Z10CustomFreePvi>
  6181f8:	eaffffbd 	b	6180f4 <_ZN7VehicleD1Ev+0x190>
  6181fc:	e2860008 	add	r0, r6, #8	; 0x8
  618200:	e3e01000 	mvn	r1, #0	; 0x0
  618204:	eb19af35 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618208:	e3500000 	cmp	r0, #0	; 0x0
  61820c:	caffffb4 	bgt	6180e4 <_ZN7VehicleD1Ev+0x180>
  618210:	e1a00006 	mov	r0, r6
  618214:	e3a01000 	mov	r1, #0	; 0x0
  618218:	ebf5d058 	bl	38c380 <_Z10CustomFreePvi>
  61821c:	eaffffb0 	b	6180e4 <_ZN7VehicleD1Ev+0x180>
  618220:	e2860008 	add	r0, r6, #8	; 0x8
  618224:	e3e01000 	mvn	r1, #0	; 0x0
  618228:	eb19af2c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61822c:	e3500000 	cmp	r0, #0	; 0x0
  618230:	caffff9e 	bgt	6180b0 <_ZN7VehicleD1Ev+0x14c>
  618234:	e1a00006 	mov	r0, r6
  618238:	e3a01000 	mov	r1, #0	; 0x0
  61823c:	ebf5d04f 	bl	38c380 <_Z10CustomFreePvi>
  618240:	eaffff9a 	b	6180b0 <_ZN7VehicleD1Ev+0x14c>
  618244:	e2860008 	add	r0, r6, #8	; 0x8
  618248:	e3e01000 	mvn	r1, #0	; 0x0
  61824c:	eb19af23 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618250:	e3500000 	cmp	r0, #0	; 0x0
  618254:	caffff91 	bgt	6180a0 <_ZN7VehicleD1Ev+0x13c>
  618258:	e1a00006 	mov	r0, r6
  61825c:	e3a01000 	mov	r1, #0	; 0x0
  618260:	ebf5d046 	bl	38c380 <_Z10CustomFreePvi>
  618264:	eaffff8d 	b	6180a0 <_ZN7VehicleD1Ev+0x13c>
  618268:	e2860008 	add	r0, r6, #8	; 0x8
  61826c:	e3e01000 	mvn	r1, #0	; 0x0
  618270:	eb19af1a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  618274:	e3500000 	cmp	r0, #0	; 0x0
  618278:	caffff84 	bgt	618090 <_ZN7VehicleD1Ev+0x12c>
  61827c:	e1a00006 	mov	r0, r6
  618280:	e3a01000 	mov	r1, #0	; 0x0
  618284:	ebf5d03d 	bl	38c380 <_Z10CustomFreePvi>
  618288:	eaffff80 	b	618090 <_ZN7VehicleD1Ev+0x12c>
  61828c:	0086d530 	.word	0x0086d530
  618290:	00002aac 	.word	0x00002aac
  618294:	000041b8 	.word	0x000041b8
