/* _Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE
 * NativeSelectWeaponEquipItem(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9985
 * Address: 0x005ac0e0  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9985
 * Status: analysis listing
 */

005ac0e0 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE>:
  5ac0e0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5ac0e4:	e5903014 	ldr	r3, [r0, #20]
  5ac0e8:	e590200c 	ldr	r2, [r0, #12]
  5ac0ec:	e59f411c 	ldr	r4, [pc, #284]	; 5ac210 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x130>
  5ac0f0:	e0833083 	add	r3, r3, r3, lsl #1
  5ac0f4:	e5922000 	ldr	r2, [r2]
  5ac0f8:	e08f4004 	add	r4, pc, r4
  5ac0fc:	e0820103 	add	r0, r2, r3, lsl #2
  5ac100:	eb11b06c 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5ac104:	e59f3108 	ldr	r3, [pc, #264]	; 5ac214 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x134>
  5ac108:	e7943003 	ldr	r3, [r4, r3]
  5ac10c:	e5936000 	ldr	r6, [r3]
  5ac110:	ec410b17 	vmov	d7, r0, r1
  5ac114:	eefd7bc7 	ftosizd	s15, d7
  5ac118:	ee175a90 	fmrs	r5, s15
  5ac11c:	ebf7923a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ac120:	e59f30f0 	ldr	r3, [pc, #240]	; 5ac218 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x138>
  5ac124:	e3550000 	cmp	r5, #0	; 0x0
  5ac128:	03a05001 	moveq	r5, #1	; 0x1
  5ac12c:	e794a003 	ldr	sl, [r4, r3]
  5ac130:	e59a3000 	ldr	r3, [sl]
  5ac134:	e3130001 	tst	r3, #1	; 0x1
  5ac138:	e590301c 	ldr	r3, [r0, #28]
  5ac13c:	e593800c 	ldr	r8, [r3, #12]
  5ac140:	0a000019 	beq	5ac1ac <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0xcc>
  5ac144:	e59f70d0 	ldr	r7, [pc, #208]	; 5ac21c <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x13c>
  5ac148:	e1a01005 	mov	r1, r5
  5ac14c:	e5962700 	ldr	r2, [r6, #1792]
  5ac150:	e7940007 	ldr	r0, [r4, r7]
  5ac154:	ebfa7fc3 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  5ac158:	e2504000 	subs	r4, r0, #0	; 0x0
  5ac15c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5ac160:	ebfa7714 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  5ac164:	e3500000 	cmp	r0, #0	; 0x0
  5ac168:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5ac16c:	e5942050 	ldr	r2, [r4, #80]
  5ac170:	e3003146 	movw	r3, #326	; 0x146
  5ac174:	e1520003 	cmp	r2, r3
  5ac178:	0a000022 	beq	5ac208 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x128>
  5ac17c:	e3520f43 	cmp	r2, #268	; 0x10c
  5ac180:	0a000020 	beq	5ac208 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x128>
  5ac184:	e25220f8 	subs	r2, r2, #248	; 0xf8
  5ac188:	13a02001 	movne	r2, #1	; 0x1
  5ac18c:	e1a00006 	mov	r0, r6
  5ac190:	e1a01005 	mov	r1, r5
  5ac194:	ebfc2089 	bl	4b43c0 <_ZN6Player9addWeaponEib>
  5ac198:	e1a00008 	mov	r0, r8
  5ac19c:	e1a01005 	mov	r1, r5
  5ac1a0:	e3a02001 	mov	r2, #1	; 0x1
  5ac1a4:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  5ac1a8:	eafc2084 	b	4b43c0 <_ZN6Player9addWeaponEib>
  5ac1ac:	e1a0000a 	mov	r0, sl
  5ac1b0:	ebf71340 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5ac1b4:	e3500000 	cmp	r0, #0	; 0x0
  5ac1b8:	0affffe1 	beq	5ac144 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x64>
  5ac1bc:	e59f7058 	ldr	r7, [pc, #88]	; 5ac21c <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x13c>
  5ac1c0:	e7949007 	ldr	r9, [r4, r7]
  5ac1c4:	e1a00009 	mov	r0, r9
  5ac1c8:	ebfa7b8d 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  5ac1cc:	e1a0000a 	mov	r0, sl
  5ac1d0:	ebf713e6 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5ac1d4:	e59f3044 	ldr	r3, [pc, #68]	; 5ac220 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x140>
  5ac1d8:	e1a00009 	mov	r0, r9
  5ac1dc:	e7941003 	ldr	r1, [r4, r3]
  5ac1e0:	e59f303c 	ldr	r3, [pc, #60]	; 5ac224 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x144>
  5ac1e4:	e7942003 	ldr	r2, [r4, r3]
  5ac1e8:	ebf7120c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5ac1ec:	e7940007 	ldr	r0, [r4, r7]
  5ac1f0:	e1a01005 	mov	r1, r5
  5ac1f4:	e5962700 	ldr	r2, [r6, #1792]
  5ac1f8:	ebfa7f9a 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  5ac1fc:	e2504000 	subs	r4, r0, #0	; 0x0
  5ac200:	1affffd6 	bne	5ac160 <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0x80>
  5ac204:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5ac208:	e3a02000 	mov	r2, #0	; 0x0
  5ac20c:	eaffffde 	b	5ac18c <_Z27NativeSelectWeaponEquipItemRKN7gameswf12FunctionCallE+0xac>
  5ac210:	008d93ac 	.word	0x008d93ac
  5ac214:	00003748 	.word	0x00003748
  5ac218:	000021d8 	.word	0x000021d8
  5ac21c:	000020f0 	.word	0x000020f0
  5ac220:	00001e00 	.word	0x00001e00
  5ac224:	00001838 	.word	0x00001838
