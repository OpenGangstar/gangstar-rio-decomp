/* _ZN18AchievementManager5resetEv
 * AchievementManager::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8574
 * Address: 0x0045fd10  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8574
 * Status: analysis listing
 */

0045fd10 <_ZN18AchievementManager5resetEv>:
  45fd10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45fd14:	e59f609c 	ldr	r6, [pc, #156]	; 45fdb8 <_ZN18AchievementManager5resetEv+0xa8>
  45fd18:	e59f709c 	ldr	r7, [pc, #156]	; 45fdbc <_ZN18AchievementManager5resetEv+0xac>
  45fd1c:	e08f6006 	add	r6, pc, r6
  45fd20:	e7963007 	ldr	r3, [r6, r7]
  45fd24:	e5933000 	ldr	r3, [r3]
  45fd28:	e3530000 	cmp	r3, #0	; 0x0
  45fd2c:	da00000d 	ble	45fd68 <_ZN18AchievementManager5resetEv+0x58>
  45fd30:	e59f3088 	ldr	r3, [pc, #136]	; 45fdc0 <_ZN18AchievementManager5resetEv+0xb0>
  45fd34:	e3a04000 	mov	r4, #0	; 0x0
  45fd38:	e1a05004 	mov	r5, r4
  45fd3c:	e7968003 	ldr	r8, [r6, r3]
  45fd40:	e5980000 	ldr	r0, [r8]
  45fd44:	e3a01000 	mov	r1, #0	; 0x0
  45fd48:	e2855001 	add	r5, r5, #1	; 0x1
  45fd4c:	e0800004 	add	r0, r0, r4
  45fd50:	e2844024 	add	r4, r4, #36	; 0x24
  45fd54:	ebfff724 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  45fd58:	e7963007 	ldr	r3, [r6, r7]
  45fd5c:	e5933000 	ldr	r3, [r3]
  45fd60:	e1530005 	cmp	r3, r5
  45fd64:	cafffff5 	bgt	45fd40 <_ZN18AchievementManager5resetEv+0x30>
  45fd68:	e59f3054 	ldr	r3, [pc, #84]	; 45fdc4 <_ZN18AchievementManager5resetEv+0xb4>
  45fd6c:	e7964003 	ldr	r4, [r6, r3]
  45fd70:	e5943000 	ldr	r3, [r4]
  45fd74:	e3530000 	cmp	r3, #0	; 0x0
  45fd78:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  45fd7c:	e59f1044 	ldr	r1, [pc, #68]	; 45fdc8 <_ZN18AchievementManager5resetEv+0xb8>
  45fd80:	e3a03000 	mov	r3, #0	; 0x0
  45fd84:	e1a02003 	mov	r2, r3
  45fd88:	e796c001 	ldr	ip, [r6, r1]
  45fd8c:	e59c1000 	ldr	r1, [ip]
  45fd90:	e2822001 	add	r2, r2, #1	; 0x1
  45fd94:	e0811003 	add	r1, r1, r3
  45fd98:	e283301c 	add	r3, r3, #28	; 0x1c
  45fd9c:	e591000c 	ldr	r0, [r1, #12]
  45fda0:	e3c00002 	bic	r0, r0, #2	; 0x2
  45fda4:	e581000c 	str	r0, [r1, #12]
  45fda8:	e5941000 	ldr	r1, [r4]
  45fdac:	e1510002 	cmp	r1, r2
  45fdb0:	cafffff5 	bgt	45fd8c <_ZN18AchievementManager5resetEv+0x7c>
  45fdb4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  45fdb8:	00a25788 	.word	0x00a25788
  45fdbc:	000048f4 	.word	0x000048f4
  45fdc0:	00002504 	.word	0x00002504
  45fdc4:	00001a60 	.word	0x00001a60
  45fdc8:	00002620 	.word	0x00002620
