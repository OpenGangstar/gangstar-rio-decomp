/* _ZN7Jetpack4LoadERKN7Structs7JetpackE
 * Jetpack::Load(Structs::Jetpack const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27232
 * Address: 0x004ece54  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 27232
 * Status: analysis listing
 */

004ece54 <_ZN7Jetpack4LoadERKN7Structs7JetpackE>:
  4ece54:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4ece58:	e1a04000 	mov	r4, r0
  4ece5c:	e1a05001 	mov	r5, r1
  4ece60:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4ece64:	eb04c2c9 	bl	61d990 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  4ece68:	e5947844 	ldr	r7, [r4, #2116]
  4ece6c:	e595516c 	ldr	r5, [r5, #364]
  4ece70:	e1570005 	cmp	r7, r5
  4ece74:	0a00000c 	beq	4eceac <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x58>
  4ece78:	e245500c 	sub	r5, r5, #12	; 0xc
  4ece7c:	e5953008 	ldr	r3, [r5, #8]
  4ece80:	e3530000 	cmp	r3, #0	; 0x0
  4ece84:	ba00000a 	blt	4eceb4 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x60>
  4ece88:	e59f3080 	ldr	r3, [pc, #128]	; 4ecf10 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0xbc>
  4ece8c:	e79f6003 	ldr	r6, [pc, r3]
  4ece90:	e1550006 	cmp	r5, r6
  4ece94:	1a000018 	bne	4ecefc <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0xa8>
  4ece98:	e285500c 	add	r5, r5, #12	; 0xc
  4ece9c:	e247700c 	sub	r7, r7, #12	; 0xc
  4ecea0:	e1570006 	cmp	r7, r6
  4ecea4:	1a00000b 	bne	4eced8 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x84>
  4ecea8:	e5845844 	str	r5, [r4, #2116]
  4eceac:	e28dd00c 	add	sp, sp, #12	; 0xc
  4eceb0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4eceb4:	e1a00005 	mov	r0, r5
  4eceb8:	e28d1004 	add	r1, sp, #4	; 0x4
  4ecebc:	e3a02000 	mov	r2, #0	; 0x0
  4ecec0:	ebfc75be 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4ecec4:	e59f3048 	ldr	r3, [pc, #72]	; 4ecf14 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0xc0>
  4ecec8:	e5947844 	ldr	r7, [r4, #2116]
  4ececc:	e79f6003 	ldr	r6, [pc, r3]
  4eced0:	e1a05000 	mov	r5, r0
  4eced4:	eafffff0 	b	4ece9c <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x48>
  4eced8:	e2870008 	add	r0, r7, #8	; 0x8
  4ecedc:	e3e01000 	mvn	r1, #0	; 0x0
  4ecee0:	eb1e5bfe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ecee4:	e3500000 	cmp	r0, #0	; 0x0
  4ecee8:	caffffee 	bgt	4ecea8 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x54>
  4eceec:	e1a00007 	mov	r0, r7
  4ecef0:	e3a01000 	mov	r1, #0	; 0x0
  4ecef4:	ebfa7d21 	bl	38c380 <_Z10CustomFreePvi>
  4ecef8:	eaffffea 	b	4ecea8 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x54>
  4ecefc:	e2850008 	add	r0, r5, #8	; 0x8
  4ecf00:	e3a01001 	mov	r1, #1	; 0x1
  4ecf04:	eb1e5c3e 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4ecf08:	e5947844 	ldr	r7, [r4, #2116]
  4ecf0c:	eaffffe1 	b	4ece98 <_ZN7Jetpack4LoadERKN7Structs7JetpackE+0x44>
  4ecf10:	0099c7d0 	.word	0x0099c7d0
  4ecf14:	0099c790 	.word	0x0099c790
