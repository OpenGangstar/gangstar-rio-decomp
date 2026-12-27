/* _ZN12SoundManager4initEv
 * SoundManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21780
 * Address: 0x00540aa0  Size: 0x3d8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 21780
 * Status: analysis listing
 */

00540aa0 <_ZN12SoundManager4initEv>:
  540aa0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  540aa4:	e59030c4 	ldr	r3, [r0, #196]
  540aa8:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  540aac:	e1a04000 	mov	r4, r0
  540ab0:	e2135002 	ands	r5, r3, #2	; 0x2
  540ab4:	0a000001 	beq	540ac0 <_ZN12SoundManager4initEv+0x20>
  540ab8:	e28dd07c 	add	sp, sp, #124	; 0x7c
  540abc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  540ac0:	e3833002 	orr	r3, r3, #2	; 0x2
  540ac4:	e3a01002 	mov	r1, #2	; 0x2
  540ac8:	e58030c4 	str	r3, [r0, #196]
  540acc:	e3a02004 	mov	r2, #4	; 0x4
  540ad0:	e59000cc 	ldr	r0, [r0, #204]
  540ad4:	eb0f42f7 	bl	9116b8 <_ZN3vox9VoxEngine22Set3DGeneralParameteriEii>
  540ad8:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  540adc:	e1a01005 	mov	r1, r5
  540ae0:	e59400cc 	ldr	r0, [r4, #204]
  540ae4:	e3432f8c 	movt	r2, #16268	; 0x3f8c
  540ae8:	eb0f42eb 	bl	91169c <_ZN3vox9VoxEngine22Set3DGeneralParameterfEif>
  540aec:	e5943064 	ldr	r3, [r4, #100]
  540af0:	e3530000 	cmp	r3, #0	; 0x0
  540af4:	0a000010 	beq	540b3c <_ZN12SoundManager4initEv+0x9c>
  540af8:	e59f5348 	ldr	r5, [pc, #840]	; 540e48 <_ZN12SoundManager4initEv+0x3a8>
  540afc:	e2846004 	add	r6, r4, #4	; 0x4
  540b00:	e08f5005 	add	r5, pc, r5
  540b04:	e1a00005 	mov	r0, r5
  540b08:	ebf8bf2e 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  540b0c:	e59f0338 	ldr	r0, [pc, #824]	; 540e4c <_ZN12SoundManager4initEv+0x3ac>
  540b10:	e08f0000 	add	r0, pc, r0
  540b14:	ebf8bf2b 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  540b18:	e1a00005 	mov	r0, r5
  540b1c:	ebf8bf29 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  540b20:	e59f3328 	ldr	r3, [pc, #808]	; 540e50 <_ZN12SoundManager4initEv+0x3b0>
  540b24:	e1a00006 	mov	r0, r6
  540b28:	e28d2054 	add	r2, sp, #84	; 0x54
  540b2c:	e79f3003 	ldr	r3, [pc, r3]
  540b30:	e5931000 	ldr	r1, [r3]
  540b34:	eb100b0a 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  540b38:	eaffffde 	b	540ab8 <_ZN12SoundManager4initEv+0x18>
  540b3c:	e59f3310 	ldr	r3, [pc, #784]	; 540e54 <_ZN12SoundManager4initEv+0x3b4>
  540b40:	e2846004 	add	r6, r4, #4	; 0x4
  540b44:	e1a00006 	mov	r0, r6
  540b48:	e79f1003 	ldr	r1, [pc, r3]
  540b4c:	eb0ffb84 	bl	93f964 <_ZN3vox15VoxSoundPackXML7LoadXMLEPKc>
  540b50:	e3500000 	cmp	r0, #0	; 0x0
  540b54:	0afffff1 	beq	540b20 <_ZN12SoundManager4initEv+0x80>
  540b58:	e5942020 	ldr	r2, [r4, #32]
  540b5c:	e594301c 	ldr	r3, [r4, #28]
  540b60:	e0633002 	rsb	r3, r3, r2
  540b64:	e1a03143 	asr	r3, r3, #2
  540b68:	e0837083 	add	r7, r3, r3, lsl #1
  540b6c:	e0877207 	add	r7, r7, r7, lsl #4
  540b70:	e0877407 	add	r7, r7, r7, lsl #8
  540b74:	e0877807 	add	r7, r7, r7, lsl #16
  540b78:	e0837107 	add	r7, r3, r7, lsl #2
  540b7c:	e3570001 	cmp	r7, #1	; 0x1
  540b80:	da0000a5 	ble	540e1c <_ZN12SoundManager4initEv+0x37c>
  540b84:	e59f92cc 	ldr	r9, [pc, #716]	; 540e58 <_ZN12SoundManager4initEv+0x3b8>
  540b88:	e3a05001 	mov	r5, #1	; 0x1
  540b8c:	e28d8074 	add	r8, sp, #116	; 0x74
  540b90:	e28da070 	add	sl, sp, #112	; 0x70
  540b94:	e08f9009 	add	r9, pc, r9
  540b98:	e28db06c 	add	fp, sp, #108	; 0x6c
  540b9c:	ea000008 	b	540bc4 <_ZN12SoundManager4initEv+0x124>
  540ba0:	e59dc06c 	ldr	ip, [sp, #108]
  540ba4:	e59400cc 	ldr	r0, [r4, #204]
  540ba8:	e59d2074 	ldr	r2, [sp, #116]
  540bac:	e59d3070 	ldr	r3, [sp, #112]
  540bb0:	e58dc000 	str	ip, [sp]
  540bb4:	eb0f3ff9 	bl	910ba0 <_ZN3vox9VoxEngine15SetPriorityBankEiiiNS_20PriorityBankBehaviorE>
  540bb8:	e2855001 	add	r5, r5, #1	; 0x1
  540bbc:	e1550007 	cmp	r5, r7
  540bc0:	0a00000b 	beq	540bf4 <_ZN12SoundManager4initEv+0x154>
  540bc4:	e1a01005 	mov	r1, r5
  540bc8:	e1a02008 	mov	r2, r8
  540bcc:	e1a0300a 	mov	r3, sl
  540bd0:	e1a00006 	mov	r0, r6
  540bd4:	e58db000 	str	fp, [sp]
  540bd8:	eb100a1c 	bl	943450 <_ZNK3vox15VoxSoundPackXML11GetBankInfoEiRiS1_RNS_20PriorityBankBehaviorE>
  540bdc:	e1a01005 	mov	r1, r5
  540be0:	e3500000 	cmp	r0, #0	; 0x0
  540be4:	e1a00009 	mov	r0, r9
  540be8:	1affffec 	bne	540ba0 <_ZN12SoundManager4initEv+0x100>
  540bec:	ebf8be65 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  540bf0:	eafffff0 	b	540bb8 <_ZN12SoundManager4initEv+0x118>
  540bf4:	e59f1260 	ldr	r1, [pc, #608]	; 540e5c <_ZN12SoundManager4initEv+0x3bc>
  540bf8:	e1a00007 	mov	r0, r7
  540bfc:	e30021aa 	movw	r2, #426	; 0x1aa
  540c00:	e3a03002 	mov	r3, #2	; 0x2
  540c04:	e08f1001 	add	r1, pc, r1
  540c08:	ebf92da7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  540c0c:	e1a05000 	mov	r5, r0
  540c10:	e5840068 	str	r0, [r4, #104]
  540c14:	e3a03000 	mov	r3, #0	; 0x0
  540c18:	e3a02001 	mov	r2, #1	; 0x1
  540c1c:	ea000000 	b	540c24 <_ZN12SoundManager4initEv+0x184>
  540c20:	e5945068 	ldr	r5, [r4, #104]
  540c24:	e7c52003 	strb	r2, [r5, r3]
  540c28:	e2833001 	add	r3, r3, #1	; 0x1
  540c2c:	e1530007 	cmp	r3, r7
  540c30:	1afffffa 	bne	540c20 <_ZN12SoundManager4initEv+0x180>
  540c34:	e5945068 	ldr	r5, [r4, #104]
  540c38:	e59f1220 	ldr	r1, [pc, #544]	; 540e60 <_ZN12SoundManager4initEv+0x3c0>
  540c3c:	e1a00006 	mov	r0, r6
  540c40:	e3a07000 	mov	r7, #0	; 0x0
  540c44:	e08f1001 	add	r1, pc, r1
  540c48:	eb1009ca 	bl	943378 <_ZNK3vox15VoxSoundPackXML10GetBankUidEPKc>
  540c4c:	e59f1210 	ldr	r1, [pc, #528]	; 540e64 <_ZN12SoundManager4initEv+0x3c4>
  540c50:	e08f1001 	add	r1, pc, r1
  540c54:	e1a03000 	mov	r3, r0
  540c58:	e1a00006 	mov	r0, r6
  540c5c:	e7c57003 	strb	r7, [r5, r3]
  540c60:	e5945068 	ldr	r5, [r4, #104]
  540c64:	eb1009c3 	bl	943378 <_ZNK3vox15VoxSoundPackXML10GetBankUidEPKc>
  540c68:	e3a03002 	mov	r3, #2	; 0x2
  540c6c:	e59f11f4 	ldr	r1, [pc, #500]	; 540e68 <_ZN12SoundManager4initEv+0x3c8>
  540c70:	e30021b3 	movw	r2, #435	; 0x1b3
  540c74:	e08f1001 	add	r1, pc, r1
  540c78:	e7c57000 	strb	r7, [r5, r0]
  540c7c:	e9940021 	ldmib	r4, {r0, r5}
  540c80:	e0605005 	rsb	r5, r0, r5
  540c84:	e1a05355 	asr	r5, r5, r3
  540c88:	e0255395 	mla	r5, r5, r3, r5
  540c8c:	e0855185 	add	r5, r5, r5, lsl #3
  540c90:	e0655485 	rsb	r5, r5, r5, lsl #9
  540c94:	e0855905 	add	r5, r5, r5, lsl #18
  540c98:	e2655000 	rsb	r5, r5, #0	; 0x0
  540c9c:	e58450e4 	str	r5, [r4, #228]
  540ca0:	e0850105 	add	r0, r5, r5, lsl #2
  540ca4:	e2800001 	add	r0, r0, #1	; 0x1
  540ca8:	e1a00180 	lsl	r0, r0, #3
  540cac:	ebf92d7e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  540cb0:	e1550007 	cmp	r5, r7
  540cb4:	e3a03028 	mov	r3, #40	; 0x28
  540cb8:	e2801008 	add	r1, r0, #8	; 0x8
  540cbc:	e8800028 	stm	r0, {r3, r5}
  540cc0:	0a000010 	beq	540d08 <_ZN12SoundManager4initEv+0x268>
  540cc4:	e59f21a0 	ldr	r2, [pc, #416]	; 540e6c <_ZN12SoundManager4initEv+0x3cc>
  540cc8:	e3e08000 	mvn	r8, #0	; 0x0
  540ccc:	e3e09000 	mvn	r9, #0	; 0x0
  540cd0:	e1a03007 	mov	r3, r7
  540cd4:	e79f2002 	ldr	r2, [pc, r2]
  540cd8:	e2822008 	add	r2, r2, #8	; 0x8
  540cdc:	e2877001 	add	r7, r7, #1	; 0x1
  540ce0:	e1c081f0 	strd	r8, [r0, #16]
  540ce4:	e1550007 	cmp	r5, r7
  540ce8:	e5803018 	str	r3, [r0, #24]
  540cec:	e580301c 	str	r3, [r0, #28]
  540cf0:	e5803020 	str	r3, [r0, #32]
  540cf4:	e5803024 	str	r3, [r0, #36]
  540cf8:	e5803028 	str	r3, [r0, #40]
  540cfc:	e5802008 	str	r2, [r0, #8]
  540d00:	e2800028 	add	r0, r0, #40	; 0x28
  540d04:	1afffff4 	bne	540cdc <_ZN12SoundManager4initEv+0x23c>
  540d08:	e28d3048 	add	r3, sp, #72	; 0x48
  540d0c:	e58d301c 	str	r3, [sp, #28]
  540d10:	e5841064 	str	r1, [r4, #100]
  540d14:	e3a02001 	mov	r2, #1	; 0x1
  540d18:	e59f1150 	ldr	r1, [pc, #336]	; 540e70 <_ZN12SoundManager4initEv+0x3d0>
  540d1c:	e59d001c 	ldr	r0, [sp, #28]
  540d20:	e08f1001 	add	r1, pc, r1
  540d24:	ebf941cd 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  540d28:	e59430e4 	ldr	r3, [r4, #228]
  540d2c:	e3530000 	cmp	r3, #0	; 0x0
  540d30:	da000036 	ble	540e10 <_ZN12SoundManager4initEv+0x370>
  540d34:	e3a07000 	mov	r7, #0	; 0x0
  540d38:	e28d8058 	add	r8, sp, #88	; 0x58
  540d3c:	e1a05007 	mov	r5, r7
  540d40:	e28da060 	add	sl, sp, #96	; 0x60
  540d44:	e28d9068 	add	r9, sp, #104	; 0x68
  540d48:	e28db064 	add	fp, sp, #100	; 0x64
  540d4c:	e28dc05c 	add	ip, sp, #92	; 0x5c
  540d50:	e28d3020 	add	r3, sp, #32	; 0x20
  540d54:	e58dc014 	str	ip, [sp, #20]
  540d58:	e58d3018 	str	r3, [sp, #24]
  540d5c:	e59dc014 	ldr	ip, [sp, #20]
  540d60:	e1a01005 	mov	r1, r5
  540d64:	e1a02008 	mov	r2, r8
  540d68:	e1a0300a 	mov	r3, sl
  540d6c:	e1a00006 	mov	r0, r6
  540d70:	e88d1a00 	stm	sp, {r9, fp, ip}
  540d74:	eb100b23 	bl	943a08 <_ZNK3vox15VoxSoundPackXML17GetDataSourceInfoEiRPKcRNS_11FormatTypesERiS6_RNS_21VoxSourceLoadingFlagsE>
  540d78:	e3500000 	cmp	r0, #0	; 0x0
  540d7c:	0a00001e 	beq	540dfc <_ZN12SoundManager4initEv+0x35c>
  540d80:	e5942068 	ldr	r2, [r4, #104]
  540d84:	e59d3064 	ldr	r3, [sp, #100]
  540d88:	e59d0018 	ldr	r0, [sp, #24]
  540d8c:	e7d23003 	ldrb	r3, [r2, r3]
  540d90:	e3530000 	cmp	r3, #0	; 0x0
  540d94:	0a000018 	beq	540dfc <_ZN12SoundManager4initEv+0x35c>
  540d98:	e59de068 	ldr	lr, [sp, #104]
  540d9c:	e594c064 	ldr	ip, [r4, #100]
  540da0:	e59d2060 	ldr	r2, [sp, #96]
  540da4:	e59d305c 	ldr	r3, [sp, #92]
  540da8:	e08cc007 	add	ip, ip, r7
  540dac:	e59d1058 	ldr	r1, [sp, #88]
  540db0:	e58de000 	str	lr, [sp]
  540db4:	e58dc010 	str	ip, [sp, #16]
  540db8:	eb0f7775 	bl	91eb94 <_ZN3vox8VoxUtils24LoadDataSourceFromFileExEPKciNS_21VoxSourceLoadingFlagsEi>
  540dbc:	e59dc010 	ldr	ip, [sp, #16]
  540dc0:	e59d1018 	ldr	r1, [sp, #24]
  540dc4:	e1a0000c 	mov	r0, ip
  540dc8:	eb0f5e0a 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  540dcc:	e59d0018 	ldr	r0, [sp, #24]
  540dd0:	eb0f5da5 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  540dd4:	e5941064 	ldr	r1, [r4, #100]
  540dd8:	e59400cc 	ldr	r0, [r4, #204]
  540ddc:	e0811007 	add	r1, r1, r7
  540de0:	e59d2064 	ldr	r2, [sp, #100]
  540de4:	eb0f401f 	bl	910e68 <_ZN3vox9VoxEngine17SetPriorityBankIdERNS_10DataHandleEi>
  540de8:	e5941064 	ldr	r1, [r4, #100]
  540dec:	e1a02005 	mov	r2, r5
  540df0:	e59400cc 	ldr	r0, [r4, #204]
  540df4:	e0811007 	add	r1, r1, r7
  540df8:	eb0f4021 	bl	910e84 <_ZN3vox9VoxEngine6SetUidERNS_10DataHandleEi>
  540dfc:	e59430e4 	ldr	r3, [r4, #228]
  540e00:	e2855001 	add	r5, r5, #1	; 0x1
  540e04:	e2877028 	add	r7, r7, #40	; 0x28
  540e08:	e1530005 	cmp	r3, r5
  540e0c:	caffffd2 	bgt	540d5c <_ZN12SoundManager4initEv+0x2bc>
  540e10:	e59d001c 	ldr	r0, [sp, #28]
  540e14:	ebf941af 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  540e18:	eaffff40 	b	540b20 <_ZN12SoundManager4initEv+0x80>
  540e1c:	e59f1050 	ldr	r1, [pc, #80]	; 540e74 <_ZN12SoundManager4initEv+0x3d4>
  540e20:	e1a00007 	mov	r0, r7
  540e24:	e30021aa 	movw	r2, #426	; 0x1aa
  540e28:	e3a03002 	mov	r3, #2	; 0x2
  540e2c:	e08f1001 	add	r1, pc, r1
  540e30:	ebf92d1d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  540e34:	e3570000 	cmp	r7, #0	; 0x0
  540e38:	e1a05000 	mov	r5, r0
  540e3c:	e5840068 	str	r0, [r4, #104]
  540e40:	daffff7c 	ble	540c38 <_ZN12SoundManager4initEv+0x198>
  540e44:	eaffff72 	b	540c14 <_ZN12SoundManager4initEv+0x174>
  540e48:	00805cc8 	.word	0x00805cc8
  540e4c:	00805cdc 	.word	0x00805cdc
  540e50:	009487d0 	.word	0x009487d0
  540e54:	008e8c7c 	.word	0x008e8c7c
  540e58:	00805be4 	.word	0x00805be4
  540e5c:	00805abc 	.word	0x00805abc
  540e60:	00805b54 	.word	0x00805b54
  540e64:	00805b58 	.word	0x00805b58
  540e68:	00805a4c 	.word	0x00805a4c
  540e6c:	00946120 	.word	0x00946120
  540e70:	00805a94 	.word	0x00805a94
  540e74:	00805894 	.word	0x00805894
