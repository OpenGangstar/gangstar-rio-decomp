/* _ZN3Car8PostLoadEb
 * Car::PostLoad(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10953
 * Address: 0x004de140  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 10953
 * Status: analysis listing
 */

004de140 <_ZN3Car8PostLoadEb>:
  4de140:	e3510000 	cmp	r1, #0	; 0x0
  4de144:	e92d4070 	push	{r4, r5, r6, lr}
  4de148:	e1a04000 	mov	r4, r0
  4de14c:	e24dd010 	sub	sp, sp, #16	; 0x10
  4de150:	1a000029 	bne	4de1fc <_ZN3Car8PostLoadEb+0xbc>
  4de154:	e594381c 	ldr	r3, [r4, #2076]
  4de158:	e3730001 	cmn	r3, #1	; 0x1
  4de15c:	0a000024 	beq	4de1f4 <_ZN3Car8PostLoadEb+0xb4>
  4de160:	e3a05000 	mov	r5, #0	; 0x0
  4de164:	ebfc1d9f 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4de168:	e594181c 	ldr	r1, [r4, #2076]
  4de16c:	e1a02005 	mov	r2, r5
  4de170:	e1a03005 	mov	r3, r5
  4de174:	e58d5000 	str	r5, [sp]
  4de178:	e3a06001 	mov	r6, #1	; 0x1
  4de17c:	e58d6004 	str	r6, [sp, #4]
  4de180:	ebfc20a1 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4de184:	e1a01005 	mov	r1, r5
  4de188:	e58401a4 	str	r0, [r4, #420]
  4de18c:	e5903000 	ldr	r3, [r0]
  4de190:	e1a0e00f 	mov	lr, pc
  4de194:	e593f054 	ldr	pc, [r3, #84]
  4de198:	e59450dc 	ldr	r5, [r4, #220]
  4de19c:	e59431a4 	ldr	r3, [r4, #420]
  4de1a0:	e5952000 	ldr	r2, [r5]
  4de1a4:	e3530000 	cmp	r3, #0	; 0x0
  4de1a8:	e5924070 	ldr	r4, [r2, #112]
  4de1ac:	e58d300c 	str	r3, [sp, #12]
  4de1b0:	0a000005 	beq	4de1cc <_ZN3Car8PostLoadEb+0x8c>
  4de1b4:	e5932000 	ldr	r2, [r3]
  4de1b8:	e1a01006 	mov	r1, r6
  4de1bc:	e512000c 	ldr	r0, [r2, #-12]
  4de1c0:	e2800004 	add	r0, r0, #4	; 0x4
  4de1c4:	e0830000 	add	r0, r3, r0
  4de1c8:	ebfaa29c 	bl	386c40 <__aeabi_uwrite8+0x610>
  4de1cc:	e1a00005 	mov	r0, r5
  4de1d0:	e28d100c 	add	r1, sp, #12	; 0xc
  4de1d4:	e12fff34 	blx	r4
  4de1d8:	e59d300c 	ldr	r3, [sp, #12]
  4de1dc:	e3530000 	cmp	r3, #0	; 0x0
  4de1e0:	0a000003 	beq	4de1f4 <_ZN3Car8PostLoadEb+0xb4>
  4de1e4:	e5932000 	ldr	r2, [r3]
  4de1e8:	e512000c 	ldr	r0, [r2, #-12]
  4de1ec:	e0830000 	add	r0, r3, r0
  4de1f0:	ebfaacf9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de1f4:	e28dd010 	add	sp, sp, #16	; 0x10
  4de1f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4de1fc:	e3a01001 	mov	r1, #1	; 0x1
  4de200:	eb04f7c5 	bl	61c11c <_ZN7Vehicle8PostLoadEb>
  4de204:	eaffffd2 	b	4de154 <_ZN3Car8PostLoadEb+0x14>
