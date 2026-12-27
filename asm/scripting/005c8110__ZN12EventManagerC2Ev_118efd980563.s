/* _ZN12EventManagerC2Ev
 * EventManager::EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29074
 * Address: 0x005c8110  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29074
 * Status: analysis listing
 */

005c8110 <_ZN12EventManagerC2Ev>:
  5c8110:	e59f1054 	ldr	r1, [pc, #84]	; 5c816c <_ZN12EventManagerC2Ev+0x5c>
  5c8114:	e3a02000 	mov	r2, #0	; 0x0
  5c8118:	e59fc050 	ldr	ip, [pc, #80]	; 5c8170 <_ZN12EventManagerC2Ev+0x60>
  5c811c:	e08f1001 	add	r1, pc, r1
  5c8120:	e580202c 	str	r2, [r0, #44]
  5c8124:	e92d0030 	push	{r4, r5}
  5c8128:	e791c00c 	ldr	ip, [r1, ip]
  5c812c:	e2805008 	add	r5, r0, #8	; 0x8
  5c8130:	e280401c 	add	r4, r0, #28	; 0x1c
  5c8134:	e2801024 	add	r1, r0, #36	; 0x24
  5c8138:	e28cc008 	add	ip, ip, #8	; 0x8
  5c813c:	e5802008 	str	r2, [r0, #8]
  5c8140:	e5805014 	str	r5, [r0, #20]
  5c8144:	e5804020 	str	r4, [r0, #32]
  5c8148:	e5801028 	str	r1, [r0, #40]
  5c814c:	e580c000 	str	ip, [r0]
  5c8150:	e580200c 	str	r2, [r0, #12]
  5c8154:	e5802018 	str	r2, [r0, #24]
  5c8158:	e5805010 	str	r5, [r0, #16]
  5c815c:	e580401c 	str	r4, [r0, #28]
  5c8160:	e5801024 	str	r1, [r0, #36]
  5c8164:	e8bd0030 	pop	{r4, r5}
  5c8168:	e12fff1e 	bx	lr
  5c816c:	008bd388 	.word	0x008bd388
  5c8170:	00004904 	.word	0x00004904
