/* _ZN22RadioStationController18selectRandomJingleEi
 * RadioStationController::selectRandomJingle(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29301
 * Address: 0x0053f06c  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 29301
 * Status: analysis listing
 */

0053f06c <_ZN22RadioStationController18selectRandomJingleEi>:
  53f06c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  53f070:	e0814081 	add	r4, r1, r1, lsl #1
  53f074:	e5906020 	ldr	r6, [r0, #32]
  53f078:	e1a0a001 	mov	sl, r1
  53f07c:	e1a04184 	lsl	r4, r4, #3
  53f080:	e1a07000 	mov	r7, r0
  53f084:	e0866004 	add	r6, r6, r4
  53f088:	e286500c 	add	r5, r6, #12	; 0xc
  53f08c:	e5969010 	ldr	r9, [r6, #16]
  53f090:	e596300c 	ldr	r3, [r6, #12]
  53f094:	e0639009 	rsb	r9, r3, r9
  53f098:	e1b09149 	asrs	r9, r9, #2
  53f09c:	11a08281 	lslne	r8, r1, #5
  53f0a0:	0a000028 	beq	53f148 <_ZN22RadioStationController18selectRandomJingleEi+0xdc>
  53f0a4:	eb0b71b6 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  53f0a8:	e596400c 	ldr	r4, [r6, #12]
  53f0ac:	e596a010 	ldr	sl, [r6, #16]
  53f0b0:	e064a00a 	rsb	sl, r4, sl
  53f0b4:	e1a0a14a 	asr	sl, sl, #2
  53f0b8:	e1a0100a 	mov	r1, sl
  53f0bc:	e24aa001 	sub	sl, sl, #1	; 0x1
  53f0c0:	ebf90914 	bl	381518 <__aeabi_uidivmod>
  53f0c4:	e597302c 	ldr	r3, [r7, #44]
  53f0c8:	e7933008 	ldr	r3, [r3, r8]
  53f0cc:	e7942101 	ldr	r2, [r4, r1, lsl #2]
  53f0d0:	e151000a 	cmp	r1, sl
  53f0d4:	e7937102 	ldr	r7, [r3, r2, lsl #2]
  53f0d8:	2a000015 	bcs	53f134 <_ZN22RadioStationController18selectRandomJingleEi+0xc8>
  53f0dc:	e2812001 	add	r2, r1, #1	; 0x1
  53f0e0:	e1a03001 	mov	r3, r1
  53f0e4:	e1a02102 	lsl	r2, r2, #2
  53f0e8:	ea000000 	b	53f0f0 <_ZN22RadioStationController18selectRandomJingleEi+0x84>
  53f0ec:	e596400c 	ldr	r4, [r6, #12]
  53f0f0:	e794c002 	ldr	ip, [r4, r2]
  53f0f4:	e1a00101 	lsl	r0, r1, #2
  53f0f8:	e2833001 	add	r3, r3, #1	; 0x1
  53f0fc:	e2822004 	add	r2, r2, #4	; 0x4
  53f100:	e1a01003 	mov	r1, r3
  53f104:	e784c000 	str	ip, [r4, r0]
  53f108:	e8951001 	ldm	r5, {r0, ip}
  53f10c:	e060000c 	rsb	r0, r0, ip
  53f110:	e1a00140 	asr	r0, r0, #2
  53f114:	e2400001 	sub	r0, r0, #1	; 0x1
  53f118:	e1500003 	cmp	r0, r3
  53f11c:	8afffff2 	bhi	53f0ec <_ZN22RadioStationController18selectRandomJingleEi+0x80>
  53f120:	e596a010 	ldr	sl, [r6, #16]
  53f124:	e596300c 	ldr	r3, [r6, #12]
  53f128:	e063a00a 	rsb	sl, r3, sl
  53f12c:	e1a0a14a 	asr	sl, sl, #2
  53f130:	e24aa001 	sub	sl, sl, #1	; 0x1
  53f134:	e1a00005 	mov	r0, r5
  53f138:	e1a0100a 	mov	r1, sl
  53f13c:	eb003d6f 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f140:	e1a00007 	mov	r0, r7
  53f144:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  53f148:	e590302c 	ldr	r3, [r0, #44]
  53f14c:	e1a08281 	lsl	r8, r1, #5
  53f150:	e1a00005 	mov	r0, r5
  53f154:	e0832008 	add	r2, r3, r8
  53f158:	e7933281 	ldr	r3, [r3, r1, lsl #5]
  53f15c:	e5921004 	ldr	r1, [r2, #4]
  53f160:	e0631001 	rsb	r1, r3, r1
  53f164:	e1a01141 	asr	r1, r1, #2
  53f168:	eb003d64 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f16c:	e597302c 	ldr	r3, [r7, #44]
  53f170:	e0832008 	add	r2, r3, r8
  53f174:	e793328a 	ldr	r3, [r3, sl, lsl #5]
  53f178:	e5922004 	ldr	r2, [r2, #4]
  53f17c:	e0633002 	rsb	r3, r3, r2
  53f180:	e1b03123 	lsrs	r3, r3, #2
  53f184:	0affffc6 	beq	53f0a4 <_ZN22RadioStationController18selectRandomJingleEi+0x38>
  53f188:	e1a03009 	mov	r3, r9
  53f18c:	e5972020 	ldr	r2, [r7, #32]
  53f190:	e0822004 	add	r2, r2, r4
  53f194:	e592200c 	ldr	r2, [r2, #12]
  53f198:	e7823109 	str	r3, [r2, r9, lsl #2]
  53f19c:	e2833001 	add	r3, r3, #1	; 0x1
  53f1a0:	e597202c 	ldr	r2, [r7, #44]
  53f1a4:	e1a09003 	mov	r9, r3
  53f1a8:	e0821008 	add	r1, r2, r8
  53f1ac:	e7922008 	ldr	r2, [r2, r8]
  53f1b0:	e5911004 	ldr	r1, [r1, #4]
  53f1b4:	e0622001 	rsb	r2, r2, r1
  53f1b8:	e1530142 	cmp	r3, r2, asr #2
  53f1bc:	3afffff2 	bcc	53f18c <_ZN22RadioStationController18selectRandomJingleEi+0x120>
  53f1c0:	eaffffb7 	b	53f0a4 <_ZN22RadioStationController18selectRandomJingleEi+0x38>
