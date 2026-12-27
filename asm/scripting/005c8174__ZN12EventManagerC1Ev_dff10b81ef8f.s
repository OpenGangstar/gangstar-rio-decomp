/* _ZN12EventManagerC1Ev
 * EventManager::EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24576
 * Address: 0x005c8174  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24576
 * Status: analysis listing
 */

005c8174 <_ZN12EventManagerC1Ev>:
  5c8174:	e59f1054 	ldr	r1, [pc, #84]	; 5c81d0 <_ZN12EventManagerC1Ev+0x5c>
  5c8178:	e3a02000 	mov	r2, #0	; 0x0
  5c817c:	e59fc050 	ldr	ip, [pc, #80]	; 5c81d4 <_ZN12EventManagerC1Ev+0x60>
  5c8180:	e08f1001 	add	r1, pc, r1
  5c8184:	e580202c 	str	r2, [r0, #44]
  5c8188:	e92d0030 	push	{r4, r5}
  5c818c:	e791c00c 	ldr	ip, [r1, ip]
  5c8190:	e2805008 	add	r5, r0, #8	; 0x8
  5c8194:	e280401c 	add	r4, r0, #28	; 0x1c
  5c8198:	e2801024 	add	r1, r0, #36	; 0x24
  5c819c:	e28cc008 	add	ip, ip, #8	; 0x8
  5c81a0:	e5802008 	str	r2, [r0, #8]
  5c81a4:	e5805014 	str	r5, [r0, #20]
  5c81a8:	e5804020 	str	r4, [r0, #32]
  5c81ac:	e5801028 	str	r1, [r0, #40]
  5c81b0:	e580c000 	str	ip, [r0]
  5c81b4:	e580200c 	str	r2, [r0, #12]
  5c81b8:	e5802018 	str	r2, [r0, #24]
  5c81bc:	e5805010 	str	r5, [r0, #16]
  5c81c0:	e580401c 	str	r4, [r0, #28]
  5c81c4:	e5801024 	str	r1, [r0, #36]
  5c81c8:	e8bd0030 	pop	{r4, r5}
  5c81cc:	e12fff1e 	bx	lr
  5c81d0:	008bd324 	.word	0x008bd324
  5c81d4:	00004904 	.word	0x00004904
