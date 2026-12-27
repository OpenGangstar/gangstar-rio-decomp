/* _ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii
 * FileManager::_GetResIdsFromDvdFolder(char const*, int*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3287
 * Address: 0x00390174  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 3287
 * Status: analysis listing
 */

00390174 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii>:
  390174:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  390178:	e24dd00c 	sub	sp, sp, #12	; 0xc
  39017c:	e1a07001 	mov	r7, r1
  390180:	e58d0004 	str	r0, [sp, #4]
  390184:	e1a00001 	mov	r0, r1
  390188:	e58d2000 	str	r2, [sp]
  39018c:	ebff80f4 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  390190:	e59d3004 	ldr	r3, [sp, #4]
  390194:	e5935000 	ldr	r5, [r3]
  390198:	e1a09005 	mov	r9, r5
  39019c:	e5956000 	ldr	r6, [r5]
  3901a0:	e3560000 	cmp	r6, #0	; 0x0
  3901a4:	d3a0b000 	movle	fp, #0	; 0x0
  3901a8:	e1a04000 	mov	r4, r0
  3901ac:	da00001d 	ble	390228 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0xb4>
  3901b0:	e59d3000 	ldr	r3, [sp]
  3901b4:	e3530000 	cmp	r3, #0	; 0x0
  3901b8:	13a08000 	movne	r8, #0	; 0x0
  3901bc:	11a0b008 	movne	fp, r8
  3901c0:	0a00001b 	beq	390234 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0xc0>
  3901c4:	e5953004 	ldr	r3, [r5, #4]
  3901c8:	e1a01007 	mov	r1, r7
  3901cc:	e1a02004 	mov	r2, r4
  3901d0:	e793a188 	ldr	sl, [r3, r8, lsl #3]
  3901d4:	e1a0000a 	mov	r0, sl
  3901d8:	ebff80c3 	bl	3704ec <_ZN3glf11GlobalsBaseD1Ev-0x105c>
  3901dc:	e3a0102f 	mov	r1, #47	; 0x2f
  3901e0:	e08a3004 	add	r3, sl, r4
  3901e4:	e3500000 	cmp	r0, #0	; 0x0
  3901e8:	1a00000b 	bne	39021c <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0xa8>
  3901ec:	e19a20d4 	ldrsb	r2, [sl, r4]
  3901f0:	e1520001 	cmp	r2, r1
  3901f4:	02833001 	addeq	r3, r3, #1	; 0x1
  3901f8:	e1a00003 	mov	r0, r3
  3901fc:	ebff8456 	bl	37135c <_ZN3glf11GlobalsBaseD1Ev-0x1ec>
  390200:	e3500000 	cmp	r0, #0	; 0x0
  390204:	059d3000 	ldreq	r3, [sp]
  390208:	0783810b 	streq	r8, [r3, fp, lsl #2]
  39020c:	028bb001 	addeq	fp, fp, #1	; 0x1
  390210:	059d3004 	ldreq	r3, [sp, #4]
  390214:	05935000 	ldreq	r5, [r3]
  390218:	e5956000 	ldr	r6, [r5]
  39021c:	e2888001 	add	r8, r8, #1	; 0x1
  390220:	e1580006 	cmp	r8, r6
  390224:	baffffe6 	blt	3901c4 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x50>
  390228:	e1a0000b 	mov	r0, fp
  39022c:	e28dd00c 	add	sp, sp, #12	; 0xc
  390230:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  390234:	e1a08003 	mov	r8, r3
  390238:	e1a03005 	mov	r3, r5
  39023c:	e1a0b008 	mov	fp, r8
  390240:	e5933004 	ldr	r3, [r3, #4]
  390244:	e1a02004 	mov	r2, r4
  390248:	e1a01007 	mov	r1, r7
  39024c:	e793a188 	ldr	sl, [r3, r8, lsl #3]
  390250:	e1a0000a 	mov	r0, sl
  390254:	ebff80a4 	bl	3704ec <_ZN3glf11GlobalsBaseD1Ev-0x105c>
  390258:	e1a03009 	mov	r3, r9
  39025c:	e08a2004 	add	r2, sl, r4
  390260:	e3500000 	cmp	r0, #0	; 0x0
  390264:	1a00000a 	bne	390294 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x120>
  390268:	e19a30d4 	ldrsb	r3, [sl, r4]
  39026c:	e3a0102f 	mov	r1, #47	; 0x2f
  390270:	e353002f 	cmp	r3, #47	; 0x2f
  390274:	02822001 	addeq	r2, r2, #1	; 0x1
  390278:	e1a00002 	mov	r0, r2
  39027c:	ebff8436 	bl	37135c <_ZN3glf11GlobalsBaseD1Ev-0x1ec>
  390280:	e5956000 	ldr	r6, [r5]
  390284:	e1a03005 	mov	r3, r5
  390288:	e3500000 	cmp	r0, #0	; 0x0
  39028c:	028bb001 	addeq	fp, fp, #1	; 0x1
  390290:	01a03005 	moveq	r3, r5
  390294:	e2888001 	add	r8, r8, #1	; 0x1
  390298:	e1a09003 	mov	r9, r3
  39029c:	e1560008 	cmp	r6, r8
  3902a0:	caffffe6 	bgt	390240 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0xcc>
  3902a4:	eaffffdf 	b	390228 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0xb4>
