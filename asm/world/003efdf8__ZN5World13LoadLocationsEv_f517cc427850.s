/* _ZN5World13LoadLocationsEv
 * World::LoadLocations()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5828
 * Address: 0x003efdf8  Size: 0x200
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 5828
 * Status: analysis listing
 */

003efdf8 <_ZN5World13LoadLocationsEv>:
  3efdf8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3efdfc:	e59f21e0 	ldr	r2, [pc, #480]	; 3effe4 <_ZN5World13LoadLocationsEv+0x1ec>
  3efe00:	e24dde47 	sub	sp, sp, #1136	; 0x470
  3efe04:	e59f11dc 	ldr	r1, [pc, #476]	; 3effe8 <_ZN5World13LoadLocationsEv+0x1f0>
  3efe08:	e24dd004 	sub	sp, sp, #4	; 0x4
  3efe0c:	e1a05000 	mov	r5, r0
  3efe10:	e08f1001 	add	r1, pc, r1
  3efe14:	e28d3050 	add	r3, sp, #80	; 0x50
  3efe18:	e58d2014 	str	r2, [sp, #20]
  3efe1c:	e2433004 	sub	r3, r3, #4	; 0x4
  3efe20:	e59d0014 	ldr	r0, [sp, #20]
  3efe24:	e28d4040 	add	r4, sp, #64	; 0x40
  3efe28:	e58d3010 	str	r3, [sp, #16]
  3efe2c:	e3a02001 	mov	r2, #1	; 0x1
  3efe30:	e58d100c 	str	r1, [sp, #12]
  3efe34:	e2444004 	sub	r4, r4, #4	; 0x4
  3efe38:	e7913000 	ldr	r3, [r1, r0]
  3efe3c:	e59f11a8 	ldr	r1, [pc, #424]	; 3effec <_ZN5World13LoadLocationsEv+0x1f4>
  3efe40:	e59d0010 	ldr	r0, [sp, #16]
  3efe44:	e5933000 	ldr	r3, [r3]
  3efe48:	e08f1001 	add	r1, pc, r1
  3efe4c:	e58d346c 	str	r3, [sp, #1132]
  3efe50:	eb0518f8 	bl	536238 <_ZN9ResStreamC1EPKci>
  3efe54:	e59d1010 	ldr	r1, [sp, #16]
  3efe58:	e3a02000 	mov	r2, #0	; 0x0
  3efe5c:	e1a00004 	mov	r0, r4
  3efe60:	eb051501 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3efe64:	e1a00004 	mov	r0, r4
  3efe68:	eb05155e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3efe6c:	e250b000 	subs	fp, r0, #0	; 0x0
  3efe70:	da000033 	ble	3eff44 <_ZN5World13LoadLocationsEv+0x14c>
  3efe74:	e59f3174 	ldr	r3, [pc, #372]	; 3efff0 <_ZN5World13LoadLocationsEv+0x1f8>
  3efe78:	e28d9020 	add	r9, sp, #32	; 0x20
  3efe7c:	e59d100c 	ldr	r1, [sp, #12]
  3efe80:	e2855024 	add	r5, r5, #36	; 0x24
  3efe84:	e249a004 	sub	sl, r9, #4	; 0x4
  3efe88:	e58d5004 	str	r5, [sp, #4]
  3efe8c:	e3a05000 	mov	r5, #0	; 0x0
  3efe90:	e2892018 	add	r2, r9, #24	; 0x18
  3efe94:	e7916003 	ldr	r6, [r1, r3]
  3efe98:	e58d2008 	str	r2, [sp, #8]
  3efe9c:	e1a07006 	mov	r7, r6
  3efea0:	e286600c 	add	r6, r6, #12	; 0xc
  3efea4:	e1a00004 	mov	r0, r4
  3efea8:	e58d6020 	str	r6, [sp, #32]
  3efeac:	e58d6038 	str	r6, [sp, #56]
  3efeb0:	eb051527 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3efeb4:	e1a01009 	mov	r1, r9
  3efeb8:	e5cd001c 	strb	r0, [sp, #28]
  3efebc:	e1a00004 	mov	r0, r4
  3efec0:	eb0515e3 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3efec4:	e1a00004 	mov	r0, r4
  3efec8:	eb051521 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3efecc:	e5cd0024 	strb	r0, [sp, #36]
  3efed0:	e1a00004 	mov	r0, r4
  3efed4:	eb051543 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3efed8:	e58d0028 	str	r0, [sp, #40]
  3efedc:	e1a00004 	mov	r0, r4
  3efee0:	eb051540 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3efee4:	e58d002c 	str	r0, [sp, #44]
  3efee8:	e1a00004 	mov	r0, r4
  3efeec:	eb05153d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3efef0:	e58d0030 	str	r0, [sp, #48]
  3efef4:	e1a00004 	mov	r0, r4
  3efef8:	eb05153a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3efefc:	e59d1008 	ldr	r1, [sp, #8]
  3eff00:	e58d0034 	str	r0, [sp, #52]
  3eff04:	e1a00004 	mov	r0, r4
  3eff08:	eb0515d1 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3eff0c:	e59d0004 	ldr	r0, [sp, #4]
  3eff10:	e1a0100a 	mov	r1, sl
  3eff14:	eb005319 	bl	404b80 <_ZNSt6vectorIN7Structs8LocationE13GameAllocatorIS1_EE9push_backERKS1_>
  3eff18:	e59d8038 	ldr	r8, [sp, #56]
  3eff1c:	e248800c 	sub	r8, r8, #12	; 0xc
  3eff20:	e1580007 	cmp	r8, r7
  3eff24:	1a00001b 	bne	3eff98 <_ZN5World13LoadLocationsEv+0x1a0>
  3eff28:	e59d8020 	ldr	r8, [sp, #32]
  3eff2c:	e248800c 	sub	r8, r8, #12	; 0xc
  3eff30:	e1580007 	cmp	r8, r7
  3eff34:	1a000020 	bne	3effbc <_ZN5World13LoadLocationsEv+0x1c4>
  3eff38:	e2855001 	add	r5, r5, #1	; 0x1
  3eff3c:	e155000b 	cmp	r5, fp
  3eff40:	1affffd7 	bne	3efea4 <_ZN5World13LoadLocationsEv+0xac>
  3eff44:	e1a00004 	mov	r0, r4
  3eff48:	eb05191d 	bl	5363c4 <_ZN6Stream5CloseEv>
  3eff4c:	e59d0010 	ldr	r0, [sp, #16]
  3eff50:	eb0509f9 	bl	53273c <_ZN12BufferStream5CloseEv>
  3eff54:	e59d100c 	ldr	r1, [sp, #12]
  3eff58:	e59f3094 	ldr	r3, [pc, #148]	; 3efff4 <_ZN5World13LoadLocationsEv+0x1fc>
  3eff5c:	e59d0010 	ldr	r0, [sp, #16]
  3eff60:	e7913003 	ldr	r3, [r1, r3]
  3eff64:	e2833008 	add	r3, r3, #8	; 0x8
  3eff68:	e58d303c 	str	r3, [sp, #60]
  3eff6c:	eb0518e4 	bl	536304 <_ZN9ResStreamD1Ev>
  3eff70:	e59d2014 	ldr	r2, [sp, #20]
  3eff74:	e59d000c 	ldr	r0, [sp, #12]
  3eff78:	e7903002 	ldr	r3, [r0, r2]
  3eff7c:	e59d246c 	ldr	r2, [sp, #1132]
  3eff80:	e5933000 	ldr	r3, [r3]
  3eff84:	e1520003 	cmp	r2, r3
  3eff88:	1a000014 	bne	3effe0 <_ZN5World13LoadLocationsEv+0x1e8>
  3eff8c:	e28dd074 	add	sp, sp, #116	; 0x74
  3eff90:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3eff94:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3eff98:	e2880008 	add	r0, r8, #8	; 0x8
  3eff9c:	e3e01000 	mvn	r1, #0	; 0x0
  3effa0:	eb224fce 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3effa4:	e3500000 	cmp	r0, #0	; 0x0
  3effa8:	caffffde 	bgt	3eff28 <_ZN5World13LoadLocationsEv+0x130>
  3effac:	e1a00008 	mov	r0, r8
  3effb0:	e3a01000 	mov	r1, #0	; 0x0
  3effb4:	ebfe70f1 	bl	38c380 <_Z10CustomFreePvi>
  3effb8:	eaffffda 	b	3eff28 <_ZN5World13LoadLocationsEv+0x130>
  3effbc:	e2880008 	add	r0, r8, #8	; 0x8
  3effc0:	e3e01000 	mvn	r1, #0	; 0x0
  3effc4:	eb224fc5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3effc8:	e3500000 	cmp	r0, #0	; 0x0
  3effcc:	caffffd9 	bgt	3eff38 <_ZN5World13LoadLocationsEv+0x140>
  3effd0:	e1a00008 	mov	r0, r8
  3effd4:	e3a01000 	mov	r1, #0	; 0x0
  3effd8:	ebfe70e8 	bl	38c380 <_Z10CustomFreePvi>
  3effdc:	eaffffd5 	b	3eff38 <_ZN5World13LoadLocationsEv+0x140>
  3effe0:	ebfe0291 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3effe4:	00004038 	.word	0x00004038
  3effe8:	00a95694 	.word	0x00a95694
  3effec:	0093e640 	.word	0x0093e640
  3efff0:	000041b8 	.word	0x000041b8
  3efff4:	00003058 	.word	0x00003058
