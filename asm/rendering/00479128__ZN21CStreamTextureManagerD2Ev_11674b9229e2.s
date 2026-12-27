/* _ZN21CStreamTextureManagerD2Ev
 * CStreamTextureManager::~CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28773
 * Address: 0x00479128  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 28773
 * Status: analysis listing
 */

00479128 <_ZN21CStreamTextureManagerD2Ev>:
  479128:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47912c:	e59030c8 	ldr	r3, [r0, #200]
  479130:	e59050c4 	ldr	r5, [r0, #196]
  479134:	e1a07000 	mov	r7, r0
  479138:	e1530005 	cmp	r3, r5
  47913c:	0a000008 	beq	479164 <_ZN21CStreamTextureManagerD2Ev+0x3c>
  479140:	e4954004 	ldr	r4, [r5], #4
  479144:	e2540000 	subs	r0, r4, #0	; 0x0
  479148:	0afffffa 	beq	479138 <_ZN21CStreamTextureManagerD2Ev+0x10>
  47914c:	ebfff776 	bl	476f2c <_ZN14CStreamTextureD1Ev>
  479150:	e1a00004 	mov	r0, r4
  479154:	ebfc4d42 	bl	38c664 <_ZdlPv>
  479158:	e59730c8 	ldr	r3, [r7, #200]
  47915c:	e1530005 	cmp	r3, r5
  479160:	1afffff6 	bne	479140 <_ZN21CStreamTextureManagerD2Ev+0x18>
  479164:	e59700c4 	ldr	r0, [r7, #196]
  479168:	e3500000 	cmp	r0, #0	; 0x0
  47916c:	e58700c8 	str	r0, [r7, #200]
  479170:	0a000001 	beq	47917c <_ZN21CStreamTextureManagerD2Ev+0x54>
  479174:	e3a01000 	mov	r1, #0	; 0x0
  479178:	ebfc4c80 	bl	38c380 <_Z10CustomFreePvi>
  47917c:	e2870094 	add	r0, r7, #148	; 0x94
  479180:	e287808c 	add	r8, r7, #140	; 0x8c
  479184:	eb120828 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  479188:	e597408c 	ldr	r4, [r7, #140]
  47918c:	e1540008 	cmp	r4, r8
  479190:	1a00000e 	bne	4791d0 <_ZN21CStreamTextureManagerD2Ev+0xa8>
  479194:	ea000017 	b	4791f8 <_ZN21CStreamTextureManagerD2Ev+0xd0>
  479198:	e3a01001 	mov	r1, #1	; 0x1
  47919c:	e1a00005 	mov	r0, r5
  4791a0:	ebfc36b4 	bl	386c78 <__aeabi_uwrite8+0x648>
  4791a4:	e3500000 	cmp	r0, #0	; 0x0
  4791a8:	1a000003 	bne	4791bc <_ZN21CStreamTextureManagerD2Ev+0x94>
  4791ac:	e1a00005 	mov	r0, r5
  4791b0:	eb0b4883 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4791b4:	e1a00005 	mov	r0, r5
  4791b8:	ebfc4d29 	bl	38c664 <_ZdlPv>
  4791bc:	e1a00004 	mov	r0, r4
  4791c0:	e1a04006 	mov	r4, r6
  4791c4:	ebfc4d26 	bl	38c664 <_ZdlPv>
  4791c8:	e1560008 	cmp	r6, r8
  4791cc:	0a000009 	beq	4791f8 <_ZN21CStreamTextureManagerD2Ev+0xd0>
  4791d0:	e5945008 	ldr	r5, [r4, #8]
  4791d4:	e5946000 	ldr	r6, [r4]
  4791d8:	e3550000 	cmp	r5, #0	; 0x0
  4791dc:	0afffff6 	beq	4791bc <_ZN21CStreamTextureManagerD2Ev+0x94>
  4791e0:	e5953000 	ldr	r3, [r5]
  4791e4:	e3530002 	cmp	r3, #2	; 0x2
  4791e8:	1affffea 	bne	479198 <_ZN21CStreamTextureManagerD2Ev+0x70>
  4791ec:	e1a00005 	mov	r0, r5
  4791f0:	eb0b4efe 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4791f4:	eaffffe7 	b	479198 <_ZN21CStreamTextureManagerD2Ev+0x70>
  4791f8:	e5970084 	ldr	r0, [r7, #132]
  4791fc:	e2875084 	add	r5, r7, #132	; 0x84
  479200:	e1500005 	cmp	r0, r5
  479204:	0a000004 	beq	47921c <_ZN21CStreamTextureManagerD2Ev+0xf4>
  479208:	e5904000 	ldr	r4, [r0]
  47920c:	ebfc4d14 	bl	38c664 <_ZdlPv>
  479210:	e1540005 	cmp	r4, r5
  479214:	e1a00004 	mov	r0, r4
  479218:	1afffffa 	bne	479208 <_ZN21CStreamTextureManagerD2Ev+0xe0>
  47921c:	e2870054 	add	r0, r7, #84	; 0x54
  479220:	e287504c 	add	r5, r7, #76	; 0x4c
  479224:	eb120800 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  479228:	e597004c 	ldr	r0, [r7, #76]
  47922c:	e1500005 	cmp	r0, r5
  479230:	0a000004 	beq	479248 <_ZN21CStreamTextureManagerD2Ev+0x120>
  479234:	e5904000 	ldr	r4, [r0]
  479238:	ebfc4d09 	bl	38c664 <_ZdlPv>
  47923c:	e1540005 	cmp	r4, r5
  479240:	e1a00004 	mov	r0, r4
  479244:	1afffffa 	bne	479234 <_ZN21CStreamTextureManagerD2Ev+0x10c>
  479248:	e5970044 	ldr	r0, [r7, #68]
  47924c:	e2875044 	add	r5, r7, #68	; 0x44
  479250:	e1500005 	cmp	r0, r5
  479254:	0a000004 	beq	47926c <_ZN21CStreamTextureManagerD2Ev+0x144>
  479258:	e5904000 	ldr	r4, [r0]
  47925c:	ebfc4d00 	bl	38c664 <_ZdlPv>
  479260:	e1540005 	cmp	r4, r5
  479264:	e1a00004 	mov	r0, r4
  479268:	1afffffa 	bne	479258 <_ZN21CStreamTextureManagerD2Ev+0x130>
  47926c:	e597003c 	ldr	r0, [r7, #60]
  479270:	e287503c 	add	r5, r7, #60	; 0x3c
  479274:	e1500005 	cmp	r0, r5
  479278:	0a000004 	beq	479290 <_ZN21CStreamTextureManagerD2Ev+0x168>
  47927c:	e5904000 	ldr	r4, [r0]
  479280:	ebfc4cf7 	bl	38c664 <_ZdlPv>
  479284:	e1540005 	cmp	r4, r5
  479288:	e1a00004 	mov	r0, r4
  47928c:	1afffffa 	bne	47927c <_ZN21CStreamTextureManagerD2Ev+0x154>
  479290:	e287000c 	add	r0, r7, #12	; 0xc
  479294:	eb1207e4 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  479298:	e1a00007 	mov	r0, r7
  47929c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
