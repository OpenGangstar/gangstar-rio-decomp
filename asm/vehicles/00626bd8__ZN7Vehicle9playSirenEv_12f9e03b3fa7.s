/* _ZN7Vehicle9playSirenEv
 * Vehicle::playSiren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1410
 * Address: 0x00626bd8  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 1410
 * Status: analysis listing
 */

00626bd8 <_ZN7Vehicle9playSirenEv>:
  626bd8:	e59f3158 	ldr	r3, [pc, #344]	; 626d38 <_ZN7Vehicle9playSirenEv+0x160>
  626bdc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  626be0:	e08f3003 	add	r3, pc, r3
  626be4:	e2808e5f 	add	r8, r0, #1520	; 0x5f0
  626be8:	e1a05000 	mov	r5, r0
  626bec:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  626bf0:	e24dd064 	sub	sp, sp, #100	; 0x64
  626bf4:	e28dc044 	add	ip, sp, #68	; 0x44
  626bf8:	e59f413c 	ldr	r4, [pc, #316]	; 626d3c <_ZN7Vehicle9playSirenEv+0x164>
  626bfc:	e2888008 	add	r8, r8, #8	; 0x8
  626c00:	e08f4004 	add	r4, pc, r4
  626c04:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  626c08:	ebf52a36 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  626c0c:	e59f212c 	ldr	r2, [pc, #300]	; 626d40 <_ZN7Vehicle9playSirenEv+0x168>
  626c10:	e7947002 	ldr	r7, [r4, r2]
  626c14:	e5976000 	ldr	r6, [r7]
  626c18:	e3560000 	cmp	r6, #0	; 0x0
  626c1c:	e1a03fc0 	asr	r3, r0, #31
  626c20:	e1a03f23 	lsr	r3, r3, #30
  626c24:	e080a003 	add	sl, r0, r3
  626c28:	e20aa003 	and	sl, sl, #3	; 0x3
  626c2c:	e063a00a 	rsb	sl, r3, sl
  626c30:	0a000033 	beq	626d04 <_ZN7Vehicle9playSirenEv+0x12c>
  626c34:	e28d3060 	add	r3, sp, #96	; 0x60
  626c38:	e1a01005 	mov	r1, r5
  626c3c:	e083210a 	add	r2, r3, sl, lsl #2
  626c40:	e28da054 	add	sl, sp, #84	; 0x54
  626c44:	e1a0000a 	mov	r0, sl
  626c48:	e5953000 	ldr	r3, [r5]
  626c4c:	e512b01c 	ldr	fp, [r2, #-28]
  626c50:	e1a0e00f 	mov	lr, pc
  626c54:	e593f06c 	ldr	pc, [r3, #108]
  626c58:	ebfc6e9e 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  626c5c:	e2509000 	subs	r9, r0, #0	; 0x0
  626c60:	1a000018 	bne	626cc8 <_ZN7Vehicle9playSirenEv+0xf0>
  626c64:	eef77a00 	fconsts	s15, #112
  626c68:	e28d7018 	add	r7, sp, #24	; 0x18
  626c6c:	e3a0c001 	mov	ip, #1	; 0x1
  626c70:	e1a0200b 	mov	r2, fp
  626c74:	e5c6c13c 	strb	ip, [r6, #316]
  626c78:	e1a0300a 	mov	r3, sl
  626c7c:	e1a00007 	mov	r0, r7
  626c80:	e1a01006 	mov	r1, r6
  626c84:	e58dc00c 	str	ip, [sp, #12]
  626c88:	e58dc000 	str	ip, [sp]
  626c8c:	e58d9014 	str	r9, [sp, #20]
  626c90:	edcd7a04 	fsts	s15, [sp, #16]
  626c94:	edcd7a01 	fsts	s15, [sp, #4]
  626c98:	edcd7a02 	fsts	s15, [sp, #8]
  626c9c:	ebfc68e6 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  626ca0:	e5c6913c 	strb	r9, [r6, #316]
  626ca4:	e1a01007 	mov	r1, r7
  626ca8:	e1a00008 	mov	r0, r8
  626cac:	eb0bc734 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  626cb0:	e1a00007 	mov	r0, r7
  626cb4:	eb0bc6cf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  626cb8:	e3a03001 	mov	r3, #1	; 0x1
  626cbc:	e5c53794 	strb	r3, [r5, #1940]
  626cc0:	e28dd064 	add	sp, sp, #100	; 0x64
  626cc4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  626cc8:	e59f2074 	ldr	r2, [pc, #116]	; 626d44 <_ZN7Vehicle9playSirenEv+0x16c>
  626ccc:	e28d7060 	add	r7, sp, #96	; 0x60
  626cd0:	e3a03000 	mov	r3, #0	; 0x0
  626cd4:	e3e00000 	mvn	r0, #0	; 0x0
  626cd8:	e3e01000 	mvn	r1, #0	; 0x0
  626cdc:	e58d3038 	str	r3, [sp, #56]
  626ce0:	e7942002 	ldr	r2, [r4, r2]
  626ce4:	e58d3028 	str	r3, [sp, #40]
  626ce8:	e2822008 	add	r2, r2, #8	; 0x8
  626cec:	e1cd02f0 	strd	r0, [sp, #32]
  626cf0:	e5272048 	str	r2, [r7, #-72]!
  626cf4:	e58d302c 	str	r3, [sp, #44]
  626cf8:	e58d3030 	str	r3, [sp, #48]
  626cfc:	e58d3034 	str	r3, [sp, #52]
  626d00:	eaffffe7 	b	626ca4 <_ZN7Vehicle9playSirenEv+0xcc>
  626d04:	eb0ba673 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  626d08:	e59f1038 	ldr	r1, [pc, #56]	; 626d48 <_ZN7Vehicle9playSirenEv+0x170>
  626d0c:	e30021df 	movw	r2, #479	; 0x1df
  626d10:	e3a03001 	mov	r3, #1	; 0x1
  626d14:	e08f1001 	add	r1, pc, r1
  626d18:	e1a09000 	mov	r9, r0
  626d1c:	e3a00f56 	mov	r0, #344	; 0x158
  626d20:	ebf59561 	bl	38c2ac <_Z11CustomAllocjPKcii>
  626d24:	e1a01009 	mov	r1, r9
  626d28:	e1a06000 	mov	r6, r0
  626d2c:	ebfc6637 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  626d30:	e5876000 	str	r6, [r7]
  626d34:	eaffffbe 	b	626c34 <_ZN7Vehicle9playSirenEv+0x5c>
  626d38:	00802c0c 	.word	0x00802c0c
  626d3c:	0085e8a4 	.word	0x0085e8a4
  626d40:	00001ad4 	.word	0x00001ad4
  626d44:	00002e28 	.word	0x00002e28
  626d48:	00703224 	.word	0x00703224
