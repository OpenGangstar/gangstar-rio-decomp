/* _ZN13LightsManager9serializeEv
 * LightsManager::serialize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29597
 * Address: 0x0051106c  Size: 0x23c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 29597
 * Status: analysis listing
 */

0051106c <_ZN13LightsManager9serializeEv>:
  51106c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  511070:	e59f2218 	ldr	r2, [pc, #536]	; 511290 <_ZN13LightsManager9serializeEv+0x224>
  511074:	e24dde5a 	sub	sp, sp, #1440	; 0x5a0
  511078:	e59f1214 	ldr	r1, [pc, #532]	; 511294 <_ZN13LightsManager9serializeEv+0x228>
  51107c:	e24dd004 	sub	sp, sp, #4	; 0x4
  511080:	e1a05000 	mov	r5, r0
  511084:	e08f1001 	add	r1, pc, r1
  511088:	e28da020 	add	sl, sp, #32	; 0x20
  51108c:	e58d2010 	str	r2, [sp, #16]
  511090:	e1a0000a 	mov	r0, sl
  511094:	e59dc010 	ldr	ip, [sp, #16]
  511098:	e3a02032 	mov	r2, #50	; 0x32
  51109c:	e58d1008 	str	r1, [sp, #8]
  5110a0:	e791300c 	ldr	r3, [r1, ip]
  5110a4:	e59f11ec 	ldr	r1, [pc, #492]	; 511298 <_ZN13LightsManager9serializeEv+0x22c>
  5110a8:	e5933000 	ldr	r3, [r3]
  5110ac:	e08f1001 	add	r1, pc, r1
  5110b0:	e58d359c 	str	r3, [sp, #1436]
  5110b4:	eb0092a1 	bl	535b40 <_ZN10FileStreamC1EPKci>
  5110b8:	e5953000 	ldr	r3, [r5]
  5110bc:	e5951004 	ldr	r1, [r5, #4]
  5110c0:	e59f21d4 	ldr	r2, [pc, #468]	; 51129c <_ZN13LightsManager9serializeEv+0x230>
  5110c4:	e0631001 	rsb	r1, r3, r1
  5110c8:	e59d3008 	ldr	r3, [sp, #8]
  5110cc:	e1a011c1 	asr	r1, r1, #3
  5110d0:	e7932002 	ldr	r2, [r3, r2]
  5110d4:	e0810081 	add	r0, r1, r1, lsl #1
  5110d8:	e282300c 	add	r3, r2, #12	; 0xc
  5110dc:	e58d301c 	str	r3, [sp, #28]
  5110e0:	e0800200 	add	r0, r0, r0, lsl #4
  5110e4:	e0800400 	add	r0, r0, r0, lsl #8
  5110e8:	e0800800 	add	r0, r0, r0, lsl #16
  5110ec:	e0811100 	add	r1, r1, r0, lsl #2
  5110f0:	e3510000 	cmp	r1, #0	; 0x0
  5110f4:	058d2014 	streq	r2, [sp, #20]
  5110f8:	01a01002 	moveq	r1, r2
  5110fc:	0a00003e 	beq	5111fc <_ZN13LightsManager9serializeEv+0x190>
  511100:	e58d2014 	str	r2, [sp, #20]
  511104:	e3a09000 	mov	r9, #0	; 0x0
  511108:	e59f6190 	ldr	r6, [pc, #400]	; 5112a0 <_ZN13LightsManager9serializeEv+0x234>
  51110c:	e28d8020 	add	r8, sp, #32	; 0x20
  511110:	e59f218c 	ldr	r2, [pc, #396]	; 5112a4 <_ZN13LightsManager9serializeEv+0x238>
  511114:	e2488004 	sub	r8, r8, #4	; 0x4
  511118:	e08f6006 	add	r6, pc, r6
  51111c:	e1a04009 	mov	r4, r9
  511120:	e08f2002 	add	r2, pc, r2
  511124:	e1a07009 	mov	r7, r9
  511128:	e58d200c 	str	r2, [sp, #12]
  51112c:	ea000000 	b	511134 <_ZN13LightsManager9serializeEv+0xc8>
  511130:	e59d301c 	ldr	r3, [sp, #28]
  511134:	e243200c 	sub	r2, r3, #12	; 0xc
  511138:	e5923008 	ldr	r3, [r2, #8]
  51113c:	e3530000 	cmp	r3, #0	; 0x0
  511140:	da00000c 	ble	511178 <_ZN13LightsManager9serializeEv+0x10c>
  511144:	e3a0000d 	mov	r0, #13	; 0xd
  511148:	ebf9ec86 	bl	38c368 <_Z11CustomAllocj>
  51114c:	e5807004 	str	r7, [r0, #4]
  511150:	e1a03000 	mov	r3, r0
  511154:	e5807008 	str	r7, [r0, #8]
  511158:	e59db01c 	ldr	fp, [sp, #28]
  51115c:	e59dc014 	ldr	ip, [sp, #20]
  511160:	e24bb00c 	sub	fp, fp, #12	; 0xc
  511164:	e15c000b 	cmp	ip, fp
  511168:	1a00003c 	bne	511260 <_ZN13LightsManager9serializeEv+0x1f4>
  51116c:	e1a02003 	mov	r2, r3
  511170:	e283300c 	add	r3, r3, #12	; 0xc
  511174:	e58d301c 	str	r3, [sp, #28]
  511178:	e5c2700c 	strb	r7, [r2, #12]
  51117c:	e0899109 	add	r9, r9, r9, lsl #2
  511180:	e5827008 	str	r7, [r2, #8]
  511184:	e1a01008 	mov	r1, r8
  511188:	e5827000 	str	r7, [r2]
  51118c:	e5953000 	ldr	r3, [r5]
  511190:	e0830189 	add	r0, r3, r9, lsl #3
  511194:	ebfff38b 	bl	50dfc8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  511198:	e3500000 	cmp	r0, #0	; 0x0
  51119c:	0a000007 	beq	5111c0 <_ZN13LightsManager9serializeEv+0x154>
  5111a0:	e59d101c 	ldr	r1, [sp, #28]
  5111a4:	e1a0000a 	mov	r0, sl
  5111a8:	e511200c 	ldr	r2, [r1, #-12]
  5111ac:	eb009315 	bl	535e08 <_ZN10FileStream5WriteEPKvi>
  5111b0:	e1a0000a 	mov	r0, sl
  5111b4:	e59d100c 	ldr	r1, [sp, #12]
  5111b8:	e3a02001 	mov	r2, #1	; 0x1
  5111bc:	eb009311 	bl	535e08 <_ZN10FileStream5WriteEPKvi>
  5111c0:	e5952004 	ldr	r2, [r5, #4]
  5111c4:	e2844001 	add	r4, r4, #1	; 0x1
  5111c8:	e5953000 	ldr	r3, [r5]
  5111cc:	e1a09004 	mov	r9, r4
  5111d0:	e0633002 	rsb	r3, r3, r2
  5111d4:	e1a031c3 	asr	r3, r3, #3
  5111d8:	e0832083 	add	r2, r3, r3, lsl #1
  5111dc:	e0822202 	add	r2, r2, r2, lsl #4
  5111e0:	e0822402 	add	r2, r2, r2, lsl #8
  5111e4:	e0822802 	add	r2, r2, r2, lsl #16
  5111e8:	e0833102 	add	r3, r3, r2, lsl #2
  5111ec:	e1540003 	cmp	r4, r3
  5111f0:	3affffce 	bcc	511130 <_ZN13LightsManager9serializeEv+0xc4>
  5111f4:	e59d301c 	ldr	r3, [sp, #28]
  5111f8:	e59d1014 	ldr	r1, [sp, #20]
  5111fc:	e243400c 	sub	r4, r3, #12	; 0xc
  511200:	e1540001 	cmp	r4, r1
  511204:	1a00000c 	bne	51123c <_ZN13LightsManager9serializeEv+0x1d0>
  511208:	e1a0000a 	mov	r0, sl
  51120c:	eb009275 	bl	535be8 <_ZN10FileStreamD1Ev>
  511210:	e59d2010 	ldr	r2, [sp, #16]
  511214:	e59dc008 	ldr	ip, [sp, #8]
  511218:	e79c3002 	ldr	r3, [ip, r2]
  51121c:	e59d259c 	ldr	r2, [sp, #1436]
  511220:	e5933000 	ldr	r3, [r3]
  511224:	e1520003 	cmp	r2, r3
  511228:	1a000002 	bne	511238 <_ZN13LightsManager9serializeEv+0x1cc>
  51122c:	e28ddf69 	add	sp, sp, #420	; 0x1a4
  511230:	e28ddb01 	add	sp, sp, #1024	; 0x400
  511234:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  511238:	ebf97dfb 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  51123c:	e2840008 	add	r0, r4, #8	; 0x8
  511240:	e3e01000 	mvn	r1, #0	; 0x0
  511244:	eb1dcb25 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511248:	e3500000 	cmp	r0, #0	; 0x0
  51124c:	caffffed 	bgt	511208 <_ZN13LightsManager9serializeEv+0x19c>
  511250:	e1a00004 	mov	r0, r4
  511254:	e3a01000 	mov	r1, #0	; 0x0
  511258:	ebf9ec48 	bl	38c380 <_Z10CustomFreePvi>
  51125c:	eaffffe9 	b	511208 <_ZN13LightsManager9serializeEv+0x19c>
  511260:	e28b0008 	add	r0, fp, #8	; 0x8
  511264:	e3e01000 	mvn	r1, #0	; 0x0
  511268:	e58d3004 	str	r3, [sp, #4]
  51126c:	eb1dcb1b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511270:	e59d3004 	ldr	r3, [sp, #4]
  511274:	e3500000 	cmp	r0, #0	; 0x0
  511278:	caffffbb 	bgt	51116c <_ZN13LightsManager9serializeEv+0x100>
  51127c:	e1a0000b 	mov	r0, fp
  511280:	e1a01007 	mov	r1, r7
  511284:	ebf9ec3d 	bl	38c380 <_Z10CustomFreePvi>
  511288:	e59d3004 	ldr	r3, [sp, #4]
  51128c:	eaffffb6 	b	51116c <_ZN13LightsManager9serializeEv+0x100>
  511290:	00004038 	.word	0x00004038
  511294:	00974420 	.word	0x00974420
  511298:	00833254 	.word	0x00833254
  51129c:	000041b8 	.word	0x000041b8
  5112a0:	008633cc 	.word	0x008633cc
  5112a4:	00884be4 	.word	0x00884be4
