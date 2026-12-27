/* _ZN18AchievementManager6DeleteEv
 * AchievementManager::Delete()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21026
 * Address: 0x0045fdcc  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21026
 * Status: analysis listing
 */

0045fdcc <_ZN18AchievementManager6DeleteEv>:
  45fdcc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45fdd0:	e59f413c 	ldr	r4, [pc, #316]	; 45ff14 <_ZN18AchievementManager6DeleteEv+0x148>
  45fdd4:	e59f313c 	ldr	r3, [pc, #316]	; 45ff18 <_ZN18AchievementManager6DeleteEv+0x14c>
  45fdd8:	e08f4004 	add	r4, pc, r4
  45fddc:	e7943003 	ldr	r3, [r4, r3]
  45fde0:	e5d33000 	ldrb	r3, [r3]
  45fde4:	e3530000 	cmp	r3, #0	; 0x0
  45fde8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  45fdec:	e59f7128 	ldr	r7, [pc, #296]	; 45ff1c <_ZN18AchievementManager6DeleteEv+0x150>
  45fdf0:	e7943007 	ldr	r3, [r4, r7]
  45fdf4:	e5933000 	ldr	r3, [r3]
  45fdf8:	e3530000 	cmp	r3, #0	; 0x0
  45fdfc:	da00000d 	ble	45fe38 <_ZN18AchievementManager6DeleteEv+0x6c>
  45fe00:	e59f3118 	ldr	r3, [pc, #280]	; 45ff20 <_ZN18AchievementManager6DeleteEv+0x154>
  45fe04:	e3a05000 	mov	r5, #0	; 0x0
  45fe08:	e1a06005 	mov	r6, r5
  45fe0c:	e7948003 	ldr	r8, [r4, r3]
  45fe10:	e5980000 	ldr	r0, [r8]
  45fe14:	e3a01000 	mov	r1, #0	; 0x0
  45fe18:	e2866001 	add	r6, r6, #1	; 0x1
  45fe1c:	e0800005 	add	r0, r0, r5
  45fe20:	e2855024 	add	r5, r5, #36	; 0x24
  45fe24:	ebfff6f0 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  45fe28:	e7943007 	ldr	r3, [r4, r7]
  45fe2c:	e5933000 	ldr	r3, [r3]
  45fe30:	e1530006 	cmp	r3, r6
  45fe34:	cafffff5 	bgt	45fe10 <_ZN18AchievementManager6DeleteEv+0x44>
  45fe38:	e59f30e4 	ldr	r3, [pc, #228]	; 45ff24 <_ZN18AchievementManager6DeleteEv+0x158>
  45fe3c:	e7945003 	ldr	r5, [r4, r3]
  45fe40:	e5953000 	ldr	r3, [r5]
  45fe44:	e3530000 	cmp	r3, #0	; 0x0
  45fe48:	da00000d 	ble	45fe84 <_ZN18AchievementManager6DeleteEv+0xb8>
  45fe4c:	e59f10d4 	ldr	r1, [pc, #212]	; 45ff28 <_ZN18AchievementManager6DeleteEv+0x15c>
  45fe50:	e3a03000 	mov	r3, #0	; 0x0
  45fe54:	e1a02003 	mov	r2, r3
  45fe58:	e794c001 	ldr	ip, [r4, r1]
  45fe5c:	e59c1000 	ldr	r1, [ip]
  45fe60:	e2822001 	add	r2, r2, #1	; 0x1
  45fe64:	e0811003 	add	r1, r1, r3
  45fe68:	e283301c 	add	r3, r3, #28	; 0x1c
  45fe6c:	e591000c 	ldr	r0, [r1, #12]
  45fe70:	e3c00002 	bic	r0, r0, #2	; 0x2
  45fe74:	e581000c 	str	r0, [r1, #12]
  45fe78:	e5951000 	ldr	r1, [r5]
  45fe7c:	e1510002 	cmp	r1, r2
  45fe80:	cafffff5 	bgt	45fe5c <_ZN18AchievementManager6DeleteEv+0x90>
  45fe84:	e59f30a0 	ldr	r3, [pc, #160]	; 45ff2c <_ZN18AchievementManager6DeleteEv+0x160>
  45fe88:	e7945003 	ldr	r5, [r4, r3]
  45fe8c:	e5953000 	ldr	r3, [r5]
  45fe90:	e3530000 	cmp	r3, #0	; 0x0
  45fe94:	da00000d 	ble	45fed0 <_ZN18AchievementManager6DeleteEv+0x104>
  45fe98:	e59f1090 	ldr	r1, [pc, #144]	; 45ff30 <_ZN18AchievementManager6DeleteEv+0x164>
  45fe9c:	e3a03000 	mov	r3, #0	; 0x0
  45fea0:	e1a02003 	mov	r2, r3
  45fea4:	e794c001 	ldr	ip, [r4, r1]
  45fea8:	e59c1000 	ldr	r1, [ip]
  45feac:	e2822001 	add	r2, r2, #1	; 0x1
  45feb0:	e0811003 	add	r1, r1, r3
  45feb4:	e2833028 	add	r3, r3, #40	; 0x28
  45feb8:	e5910024 	ldr	r0, [r1, #36]
  45febc:	e3c00002 	bic	r0, r0, #2	; 0x2
  45fec0:	e5810024 	str	r0, [r1, #36]
  45fec4:	e5951000 	ldr	r1, [r5]
  45fec8:	e1510002 	cmp	r1, r2
  45fecc:	cafffff5 	bgt	45fea8 <_ZN18AchievementManager6DeleteEv+0xdc>
  45fed0:	e59f605c 	ldr	r6, [pc, #92]	; 45ff34 <_ZN18AchievementManager6DeleteEv+0x168>
  45fed4:	e7942006 	ldr	r2, [r4, r6]
  45fed8:	e5923000 	ldr	r3, [r2]
  45fedc:	e1530002 	cmp	r3, r2
  45fee0:	0a000007 	beq	45ff04 <_ZN18AchievementManager6DeleteEv+0x138>
  45fee4:	e1a00003 	mov	r0, r3
  45fee8:	e3a01000 	mov	r1, #0	; 0x0
  45feec:	e5935000 	ldr	r5, [r3]
  45fef0:	ebfcb122 	bl	38c380 <_Z10CustomFreePvi>
  45fef4:	e7942006 	ldr	r2, [r4, r6]
  45fef8:	e1a03005 	mov	r3, r5
  45fefc:	e1550002 	cmp	r5, r2
  45ff00:	1afffff7 	bne	45fee4 <_ZN18AchievementManager6DeleteEv+0x118>
  45ff04:	e7943006 	ldr	r3, [r4, r6]
  45ff08:	e5833004 	str	r3, [r3, #4]
  45ff0c:	e5833000 	str	r3, [r3]
  45ff10:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  45ff14:	00a256cc 	.word	0x00a256cc
  45ff18:	00003ba0 	.word	0x00003ba0
  45ff1c:	000048f4 	.word	0x000048f4
  45ff20:	00002504 	.word	0x00002504
  45ff24:	00001a60 	.word	0x00001a60
  45ff28:	00002620 	.word	0x00002620
  45ff2c:	000024b8 	.word	0x000024b8
  45ff30:	00003c14 	.word	0x00003c14
  45ff34:	00003bbc 	.word	0x00003bbc
