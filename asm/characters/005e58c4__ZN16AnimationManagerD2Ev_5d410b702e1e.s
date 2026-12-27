/* _ZN16AnimationManagerD2Ev
 * AnimationManager::~AnimationManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27524
 * Address: 0x005e58c4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27524
 * Status: analysis listing
 */

005e58c4 <_ZN16AnimationManagerD2Ev>:
  5e58c4:	e59f3080 	ldr	r3, [pc, #128]	; 5e594c <_ZN16AnimationManagerD2Ev+0x88>
  5e58c8:	e92d0070 	push	{r4, r5, r6}
  5e58cc:	e59f607c 	ldr	r6, [pc, #124]	; 5e5950 <_ZN16AnimationManagerD2Ev+0x8c>
  5e58d0:	e08f3003 	add	r3, pc, r3
  5e58d4:	e7932006 	ldr	r2, [r3, r6]
  5e58d8:	e5921004 	ldr	r1, [r2, #4]
  5e58dc:	e5924000 	ldr	r4, [r2]
  5e58e0:	e1540001 	cmp	r4, r1
  5e58e4:	0a000006 	beq	5e5904 <_ZN16AnimationManagerD2Ev+0x40>
  5e58e8:	e59fc064 	ldr	ip, [pc, #100]	; 5e5954 <_ZN16AnimationManagerD2Ev+0x90>
  5e58ec:	e1a02004 	mov	r2, r4
  5e58f0:	e793c00c 	ldr	ip, [r3, ip]
  5e58f4:	e28cc008 	add	ip, ip, #8	; 0x8
  5e58f8:	e482c3b4 	str	ip, [r2], #948
  5e58fc:	e1510002 	cmp	r1, r2
  5e5900:	1afffffc 	bne	5e58f8 <_ZN16AnimationManagerD2Ev+0x34>
  5e5904:	e59f504c 	ldr	r5, [pc, #76]	; 5e5958 <_ZN16AnimationManagerD2Ev+0x94>
  5e5908:	e7931006 	ldr	r1, [r3, r6]
  5e590c:	e7932005 	ldr	r2, [r3, r5]
  5e5910:	e5814004 	str	r4, [r1, #4]
  5e5914:	e8921004 	ldm	r2, {r2, ip}
  5e5918:	e152000c 	cmp	r2, ip
  5e591c:	0a000006 	beq	5e593c <_ZN16AnimationManagerD2Ev+0x78>
  5e5920:	e59f4034 	ldr	r4, [pc, #52]	; 5e595c <_ZN16AnimationManagerD2Ev+0x98>
  5e5924:	e1a01002 	mov	r1, r2
  5e5928:	e7934004 	ldr	r4, [r3, r4]
  5e592c:	e2844008 	add	r4, r4, #8	; 0x8
  5e5930:	e481401c 	str	r4, [r1], #28
  5e5934:	e15c0001 	cmp	ip, r1
  5e5938:	1afffffc 	bne	5e5930 <_ZN16AnimationManagerD2Ev+0x6c>
  5e593c:	e7933005 	ldr	r3, [r3, r5]
  5e5940:	e5832004 	str	r2, [r3, #4]
  5e5944:	e8bd0070 	pop	{r4, r5, r6}
  5e5948:	e12fff1e 	bx	lr
  5e594c:	0089fbd4 	.word	0x0089fbd4
  5e5950:	00004254 	.word	0x00004254
  5e5954:	00002a0c 	.word	0x00002a0c
  5e5958:	00003f10 	.word	0x00003f10
  5e595c:	0000232c 	.word	0x0000232c
