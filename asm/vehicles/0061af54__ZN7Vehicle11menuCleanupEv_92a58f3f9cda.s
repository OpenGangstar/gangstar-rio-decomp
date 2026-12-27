/* _ZN7Vehicle11menuCleanupEv
 * Vehicle::menuCleanup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32362
 * Address: 0x0061af54  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 32362
 * Status: analysis listing
 */

0061af54 <_ZN7Vehicle11menuCleanupEv>:
  61af54:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  61af58:	e59f50e0 	ldr	r5, [pc, #224]	; 61b040 <_ZN7Vehicle11menuCleanupEv+0xec>
  61af5c:	e59f60e0 	ldr	r6, [pc, #224]	; 61b044 <_ZN7Vehicle11menuCleanupEv+0xf0>
  61af60:	e1a04000 	mov	r4, r0
  61af64:	e08f5005 	add	r5, pc, r5
  61af68:	e7957006 	ldr	r7, [r5, r6]
  61af6c:	e597a000 	ldr	sl, [r7]
  61af70:	e35a0000 	cmp	sl, #0	; 0x0
  61af74:	0a000017 	beq	61afd8 <_ZN7Vehicle11menuCleanupEv+0x84>
  61af78:	e2841b01 	add	r1, r4, #1024	; 0x400
  61af7c:	e1a0000a 	mov	r0, sl
  61af80:	e2811008 	add	r1, r1, #8	; 0x8
  61af84:	e3a02000 	mov	r2, #0	; 0x0
  61af88:	ebfc994d 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  61af8c:	e7955006 	ldr	r5, [r5, r6]
  61af90:	e5957000 	ldr	r7, [r5]
  61af94:	e3570000 	cmp	r7, #0	; 0x0
  61af98:	0a00001b 	beq	61b00c <_ZN7Vehicle11menuCleanupEv+0xb8>
  61af9c:	e3a05000 	mov	r5, #0	; 0x0
  61afa0:	e1a00007 	mov	r0, r7
  61afa4:	e2841e43 	add	r1, r4, #1072	; 0x430
  61afa8:	e1a02005 	mov	r2, r5
  61afac:	ebfc9944 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  61afb0:	e5943518 	ldr	r3, [r4, #1304]
  61afb4:	e5845100 	str	r5, [r4, #256]
  61afb8:	e1a00004 	mov	r0, r4
  61afbc:	e3c33003 	bic	r3, r3, #3	; 0x3
  61afc0:	e58455a4 	str	r5, [r4, #1444]
  61afc4:	e5843518 	str	r3, [r4, #1304]
  61afc8:	e5943000 	ldr	r3, [r4]
  61afcc:	e1a0e00f 	mov	lr, pc
  61afd0:	e593f104 	ldr	pc, [r3, #260]
  61afd4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  61afd8:	eb0bd5be 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  61afdc:	e59f1064 	ldr	r1, [pc, #100]	; 61b048 <_ZN7Vehicle11menuCleanupEv+0xf4>
  61afe0:	e30021df 	movw	r2, #479	; 0x1df
  61afe4:	e3a03001 	mov	r3, #1	; 0x1
  61afe8:	e08f1001 	add	r1, pc, r1
  61afec:	e1a08000 	mov	r8, r0
  61aff0:	e3a00f56 	mov	r0, #344	; 0x158
  61aff4:	ebf5c4ac 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61aff8:	e1a01008 	mov	r1, r8
  61affc:	e1a0a000 	mov	sl, r0
  61b000:	ebfc9582 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  61b004:	e587a000 	str	sl, [r7]
  61b008:	eaffffda 	b	61af78 <_ZN7Vehicle11menuCleanupEv+0x24>
  61b00c:	eb0bd5b1 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  61b010:	e59f1034 	ldr	r1, [pc, #52]	; 61b04c <_ZN7Vehicle11menuCleanupEv+0xf8>
  61b014:	e30021df 	movw	r2, #479	; 0x1df
  61b018:	e3a03001 	mov	r3, #1	; 0x1
  61b01c:	e08f1001 	add	r1, pc, r1
  61b020:	e1a06000 	mov	r6, r0
  61b024:	e3a00f56 	mov	r0, #344	; 0x158
  61b028:	ebf5c49f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61b02c:	e1a01006 	mov	r1, r6
  61b030:	e1a07000 	mov	r7, r0
  61b034:	ebfc9575 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  61b038:	e5857000 	str	r7, [r5]
  61b03c:	eaffffd6 	b	61af9c <_ZN7Vehicle11menuCleanupEv+0x48>
  61b040:	0086a540 	.word	0x0086a540
  61b044:	00001ad4 	.word	0x00001ad4
  61b048:	0070ef50 	.word	0x0070ef50
  61b04c:	0070ef1c 	.word	0x0070ef1c
