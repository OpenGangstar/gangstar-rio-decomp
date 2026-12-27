/* _ZNK6Player18hasRoomForFollowerEi
 * Player::hasRoomForFollower(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18967
 * Address: 0x004b8174  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18967
 * Status: analysis listing
 */

004b8174 <_ZNK6Player18hasRoomForFollowerEi>:
  4b8174:	e081c081 	add	ip, r1, r1, lsl #1
  4b8178:	e0803101 	add	r3, r0, r1, lsl #2
  4b817c:	e92d0030 	push	{r4, r5}
  4b8180:	e1a0c10c 	lsl	ip, ip, #2
  4b8184:	e5932cbc 	ldr	r2, [r3, #3260]
  4b8188:	e080300c 	add	r3, r0, ip
  4b818c:	e5934c98 	ldr	r4, [r3, #3224]
  4b8190:	e5933c9c 	ldr	r3, [r3, #3228]
  4b8194:	e0643003 	rsb	r3, r4, r3
  4b8198:	e1520143 	cmp	r2, r3, asr #2
  4b819c:	8a000024 	bhi	4b8234 <_ZNK6Player18hasRoomForFollowerEi+0xc0>
  4b81a0:	e3520000 	cmp	r2, #0	; 0x0
  4b81a4:	da000020 	ble	4b822c <_ZNK6Player18hasRoomForFollowerEi+0xb8>
  4b81a8:	e5902ccc 	ldr	r2, [r0, #3276]
  4b81ac:	e5903cc8 	ldr	r3, [r0, #3272]
  4b81b0:	e1520003 	cmp	r2, r3
  4b81b4:	aa00001c 	bge	4b822c <_ZNK6Player18hasRoomForFollowerEi+0xb8>
  4b81b8:	e2813001 	add	r3, r1, #1	; 0x1
  4b81bc:	e3530002 	cmp	r3, #2	; 0x2
  4b81c0:	ca000019 	bgt	4b822c <_ZNK6Player18hasRoomForFollowerEi+0xb8>
  4b81c4:	e0832083 	add	r2, r3, r3, lsl #1
  4b81c8:	e2833fcb 	add	r3, r3, #812	; 0x32c
  4b81cc:	e2833002 	add	r3, r3, #2	; 0x2
  4b81d0:	e0802102 	add	r2, r0, r2, lsl #2
  4b81d4:	e0803103 	add	r3, r0, r3, lsl #2
  4b81d8:	e5924c98 	ldr	r4, [r2, #3224]
  4b81dc:	e5925c9c 	ldr	r5, [r2, #3228]
  4b81e0:	e5932004 	ldr	r2, [r3, #4]
  4b81e4:	e0644005 	rsb	r4, r4, r5
  4b81e8:	e1520144 	cmp	r2, r4, asr #2
  4b81ec:	8a000010 	bhi	4b8234 <_ZNK6Player18hasRoomForFollowerEi+0xc0>
  4b81f0:	e28ccec9 	add	ip, ip, #3216	; 0xc90
  4b81f4:	e2833004 	add	r3, r3, #4	; 0x4
  4b81f8:	e28cc008 	add	ip, ip, #8	; 0x8
  4b81fc:	e080000c 	add	r0, r0, ip
  4b8200:	ea000006 	b	4b8220 <_ZNK6Player18hasRoomForFollowerEi+0xac>
  4b8204:	e590401c 	ldr	r4, [r0, #28]
  4b8208:	e590c018 	ldr	ip, [r0, #24]
  4b820c:	e280000c 	add	r0, r0, #12	; 0xc
  4b8210:	e5b32004 	ldr	r2, [r3, #4]!
  4b8214:	e06cc004 	rsb	ip, ip, r4
  4b8218:	e152014c 	cmp	r2, ip, asr #2
  4b821c:	8a000004 	bhi	4b8234 <_ZNK6Player18hasRoomForFollowerEi+0xc0>
  4b8220:	e3510001 	cmp	r1, #1	; 0x1
  4b8224:	e2811001 	add	r1, r1, #1	; 0x1
  4b8228:	1afffff5 	bne	4b8204 <_ZNK6Player18hasRoomForFollowerEi+0x90>
  4b822c:	e3a00000 	mov	r0, #0	; 0x0
  4b8230:	ea000000 	b	4b8238 <_ZNK6Player18hasRoomForFollowerEi+0xc4>
  4b8234:	e3a00001 	mov	r0, #1	; 0x1
  4b8238:	e8bd0030 	pop	{r4, r5}
  4b823c:	e12fff1e 	bx	lr
