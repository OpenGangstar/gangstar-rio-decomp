/* _ZN22RandomEncounterManager4loadEPKc
 * RandomEncounterManager::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1547
 * Address: 0x0048194c  Size: 0x4b0
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 1547
 * Status: analysis listing
 */

0048194c <_ZN22RandomEncounterManager4loadEPKc>:
  48194c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  481950:	e59f9478 	ldr	r9, [pc, #1144]	; 481dd0 <_ZN22RandomEncounterManager4loadEPKc+0x484>
  481954:	e59f2478 	ldr	r2, [pc, #1144]	; 481dd4 <_ZN22RandomEncounterManager4loadEPKc+0x488>
  481958:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  48195c:	e08f9009 	add	r9, pc, r9
  481960:	e1a07000 	mov	r7, r0
  481964:	e7993002 	ldr	r3, [r9, r2]
  481968:	e58d2014 	str	r2, [sp, #20]
  48196c:	e5933000 	ldr	r3, [r3]
  481970:	e1a00003 	mov	r0, r3
  481974:	e5933000 	ldr	r3, [r3]
  481978:	e1a0e00f 	mov	lr, pc
  48197c:	e593f01c 	ldr	pc, [r3, #28]
  481980:	e3a02004 	mov	r2, #4	; 0x4
  481984:	e3a03000 	mov	r3, #0	; 0x0
  481988:	e2871008 	add	r1, r7, #8	; 0x8
  48198c:	e58d0044 	str	r0, [sp, #68]
  481990:	e590c000 	ldr	ip, [r0]
  481994:	e1a0e00f 	mov	lr, pc
  481998:	e59cf014 	ldr	pc, [ip, #20]
  48199c:	e5971018 	ldr	r1, [r7, #24]
  4819a0:	e597e014 	ldr	lr, [r7, #20]
  4819a4:	e5970008 	ldr	r0, [r7, #8]
  4819a8:	e59f3428 	ldr	r3, [pc, #1064]	; 481dd8 <_ZN22RandomEncounterManager4loadEPKc+0x48c>
  4819ac:	e06ec001 	rsb	ip, lr, r1
  4819b0:	e2402001 	sub	r2, r0, #1	; 0x1
  4819b4:	e1a0c2cc 	asr	ip, ip, #5
  4819b8:	e7993003 	ldr	r3, [r9, r3]
  4819bc:	e152000c 	cmp	r2, ip
  4819c0:	e2833008 	add	r3, r3, #8	; 0x8
  4819c4:	e58d3024 	str	r3, [sp, #36]
  4819c8:	2a0000fa 	bcs	481db8 <_ZN22RandomEncounterManager4loadEPKc+0x46c>
  4819cc:	e08e2282 	add	r2, lr, r2, lsl #5
  4819d0:	e5872018 	str	r2, [r7, #24]
  4819d4:	e3500000 	cmp	r0, #0	; 0x0
  4819d8:	da0000cb 	ble	481d0c <_ZN22RandomEncounterManager4loadEPKc+0x3c0>
  4819dc:	e59f33f8 	ldr	r3, [pc, #1016]	; 481ddc <_ZN22RandomEncounterManager4loadEPKc+0x490>
  4819e0:	e3a08000 	mov	r8, #0	; 0x0
  4819e4:	e59f23f4 	ldr	r2, [pc, #1012]	; 481de0 <_ZN22RandomEncounterManager4loadEPKc+0x494>
  4819e8:	e1a0a008 	mov	sl, r8
  4819ec:	e59fb3f0 	ldr	fp, [pc, #1008]	; 481de4 <_ZN22RandomEncounterManager4loadEPKc+0x498>
  4819f0:	e3a06001 	mov	r6, #1	; 0x1
  4819f4:	e58d3008 	str	r3, [sp, #8]
  4819f8:	e59f33e8 	ldr	r3, [pc, #1000]	; 481de8 <_ZN22RandomEncounterManager4loadEPKc+0x49c>
  4819fc:	e58d200c 	str	r2, [sp, #12]
  481a00:	e08f3003 	add	r3, pc, r3
  481a04:	e59f23e0 	ldr	r2, [pc, #992]	; 481dec <_ZN22RandomEncounterManager4loadEPKc+0x4a0>
  481a08:	e58d3010 	str	r3, [sp, #16]
  481a0c:	e59f33dc 	ldr	r3, [pc, #988]	; 481df0 <_ZN22RandomEncounterManager4loadEPKc+0x4a4>
  481a10:	e58d201c 	str	r2, [sp, #28]
  481a14:	e58d3018 	str	r3, [sp, #24]
  481a18:	e59d5044 	ldr	r5, [sp, #68]
  481a1c:	e3a02004 	mov	r2, #4	; 0x4
  481a20:	e5974014 	ldr	r4, [r7, #20]
  481a24:	e3a03000 	mov	r3, #0	; 0x0
  481a28:	e1a00005 	mov	r0, r5
  481a2c:	e084428a 	add	r4, r4, sl, lsl #5
  481a30:	e595c000 	ldr	ip, [r5]
  481a34:	e2841008 	add	r1, r4, #8	; 0x8
  481a38:	e1a0e00f 	mov	lr, pc
  481a3c:	e59cf014 	ldr	pc, [ip, #20]
  481a40:	e3560000 	cmp	r6, #0	; 0x0
  481a44:	e58d6040 	str	r6, [sp, #64]
  481a48:	1a00000f 	bne	481a8c <_ZN22RandomEncounterManager4loadEPKc+0x140>
  481a4c:	e2843009 	add	r3, r4, #9	; 0x9
  481a50:	e284200a 	add	r2, r4, #10	; 0xa
  481a54:	e5d20001 	ldrb	r0, [r2, #1]
  481a58:	e1530002 	cmp	r3, r2
  481a5c:	e5531001 	ldrb	r1, [r3, #-1]
  481a60:	e0201001 	eor	r1, r0, r1
  481a64:	e5431001 	strb	r1, [r3, #-1]
  481a68:	e5d20001 	ldrb	r0, [r2, #1]
  481a6c:	e0211000 	eor	r1, r1, r0
  481a70:	e5c21001 	strb	r1, [r2, #1]
  481a74:	e5530001 	ldrb	r0, [r3, #-1]
  481a78:	e2422001 	sub	r2, r2, #1	; 0x1
  481a7c:	e0211000 	eor	r1, r1, r0
  481a80:	e5431001 	strb	r1, [r3, #-1]
  481a84:	e2833001 	add	r3, r3, #1	; 0x1
  481a88:	3afffff1 	bcc	481a54 <_ZN22RandomEncounterManager4loadEPKc+0x108>
  481a8c:	e595c000 	ldr	ip, [r5]
  481a90:	e1a00005 	mov	r0, r5
  481a94:	e284100c 	add	r1, r4, #12	; 0xc
  481a98:	e3a02004 	mov	r2, #4	; 0x4
  481a9c:	e3a03000 	mov	r3, #0	; 0x0
  481aa0:	e1a0e00f 	mov	lr, pc
  481aa4:	e59cf014 	ldr	pc, [ip, #20]
  481aa8:	e3560000 	cmp	r6, #0	; 0x0
  481aac:	e58d6040 	str	r6, [sp, #64]
  481ab0:	1a00000f 	bne	481af4 <_ZN22RandomEncounterManager4loadEPKc+0x1a8>
  481ab4:	e284300d 	add	r3, r4, #13	; 0xd
  481ab8:	e284200e 	add	r2, r4, #14	; 0xe
  481abc:	e5d20001 	ldrb	r0, [r2, #1]
  481ac0:	e1530002 	cmp	r3, r2
  481ac4:	e5531001 	ldrb	r1, [r3, #-1]
  481ac8:	e0201001 	eor	r1, r0, r1
  481acc:	e5431001 	strb	r1, [r3, #-1]
  481ad0:	e5d20001 	ldrb	r0, [r2, #1]
  481ad4:	e0211000 	eor	r1, r1, r0
  481ad8:	e5c21001 	strb	r1, [r2, #1]
  481adc:	e5530001 	ldrb	r0, [r3, #-1]
  481ae0:	e2422001 	sub	r2, r2, #1	; 0x1
  481ae4:	e0211000 	eor	r1, r1, r0
  481ae8:	e5431001 	strb	r1, [r3, #-1]
  481aec:	e2833001 	add	r3, r3, #1	; 0x1
  481af0:	3afffff1 	bcc	481abc <_ZN22RandomEncounterManager4loadEPKc+0x170>
  481af4:	e595c000 	ldr	ip, [r5]
  481af8:	e1a00005 	mov	r0, r5
  481afc:	e2841010 	add	r1, r4, #16	; 0x10
  481b00:	e3a02004 	mov	r2, #4	; 0x4
  481b04:	e3a03000 	mov	r3, #0	; 0x0
  481b08:	e1a0e00f 	mov	lr, pc
  481b0c:	e59cf014 	ldr	pc, [ip, #20]
  481b10:	e3560000 	cmp	r6, #0	; 0x0
  481b14:	e58d6040 	str	r6, [sp, #64]
  481b18:	1a00000f 	bne	481b5c <_ZN22RandomEncounterManager4loadEPKc+0x210>
  481b1c:	e2843011 	add	r3, r4, #17	; 0x11
  481b20:	e2842012 	add	r2, r4, #18	; 0x12
  481b24:	e5d20001 	ldrb	r0, [r2, #1]
  481b28:	e1530002 	cmp	r3, r2
  481b2c:	e5531001 	ldrb	r1, [r3, #-1]
  481b30:	e0201001 	eor	r1, r0, r1
  481b34:	e5431001 	strb	r1, [r3, #-1]
  481b38:	e5d20001 	ldrb	r0, [r2, #1]
  481b3c:	e0211000 	eor	r1, r1, r0
  481b40:	e5c21001 	strb	r1, [r2, #1]
  481b44:	e5530001 	ldrb	r0, [r3, #-1]
  481b48:	e2422001 	sub	r2, r2, #1	; 0x1
  481b4c:	e0211000 	eor	r1, r1, r0
  481b50:	e5431001 	strb	r1, [r3, #-1]
  481b54:	e2833001 	add	r3, r3, #1	; 0x1
  481b58:	3afffff1 	bcc	481b24 <_ZN22RandomEncounterManager4loadEPKc+0x1d8>
  481b5c:	e595c000 	ldr	ip, [r5]
  481b60:	e1a00005 	mov	r0, r5
  481b64:	e2841014 	add	r1, r4, #20	; 0x14
  481b68:	e3a02004 	mov	r2, #4	; 0x4
  481b6c:	e3a03000 	mov	r3, #0	; 0x0
  481b70:	e1a0e00f 	mov	lr, pc
  481b74:	e59cf014 	ldr	pc, [ip, #20]
  481b78:	e3560000 	cmp	r6, #0	; 0x0
  481b7c:	e58d6040 	str	r6, [sp, #64]
  481b80:	1a00000f 	bne	481bc4 <_ZN22RandomEncounterManager4loadEPKc+0x278>
  481b84:	e2843015 	add	r3, r4, #21	; 0x15
  481b88:	e2842016 	add	r2, r4, #22	; 0x16
  481b8c:	e5d20001 	ldrb	r0, [r2, #1]
  481b90:	e1530002 	cmp	r3, r2
  481b94:	e5531001 	ldrb	r1, [r3, #-1]
  481b98:	e0201001 	eor	r1, r0, r1
  481b9c:	e5431001 	strb	r1, [r3, #-1]
  481ba0:	e5d20001 	ldrb	r0, [r2, #1]
  481ba4:	e0211000 	eor	r1, r1, r0
  481ba8:	e5c21001 	strb	r1, [r2, #1]
  481bac:	e5530001 	ldrb	r0, [r3, #-1]
  481bb0:	e2422001 	sub	r2, r2, #1	; 0x1
  481bb4:	e0211000 	eor	r1, r1, r0
  481bb8:	e5431001 	strb	r1, [r3, #-1]
  481bbc:	e2833001 	add	r3, r3, #1	; 0x1
  481bc0:	3afffff1 	bcc	481b8c <_ZN22RandomEncounterManager4loadEPKc+0x240>
  481bc4:	e595c000 	ldr	ip, [r5]
  481bc8:	e1a00005 	mov	r0, r5
  481bcc:	e2841018 	add	r1, r4, #24	; 0x18
  481bd0:	e3a02004 	mov	r2, #4	; 0x4
  481bd4:	e3a03000 	mov	r3, #0	; 0x0
  481bd8:	e1a0e00f 	mov	lr, pc
  481bdc:	e59cf014 	ldr	pc, [ip, #20]
  481be0:	e3560000 	cmp	r6, #0	; 0x0
  481be4:	e58d6040 	str	r6, [sp, #64]
  481be8:	1a00000f 	bne	481c2c <_ZN22RandomEncounterManager4loadEPKc+0x2e0>
  481bec:	e2843019 	add	r3, r4, #25	; 0x19
  481bf0:	e284201a 	add	r2, r4, #26	; 0x1a
  481bf4:	e5d20001 	ldrb	r0, [r2, #1]
  481bf8:	e1530002 	cmp	r3, r2
  481bfc:	e5531001 	ldrb	r1, [r3, #-1]
  481c00:	e0201001 	eor	r1, r0, r1
  481c04:	e5431001 	strb	r1, [r3, #-1]
  481c08:	e5d20001 	ldrb	r0, [r2, #1]
  481c0c:	e0211000 	eor	r1, r1, r0
  481c10:	e5c21001 	strb	r1, [r2, #1]
  481c14:	e5530001 	ldrb	r0, [r3, #-1]
  481c18:	e2422001 	sub	r2, r2, #1	; 0x1
  481c1c:	e0211000 	eor	r1, r1, r0
  481c20:	e5431001 	strb	r1, [r3, #-1]
  481c24:	e2833001 	add	r3, r3, #1	; 0x1
  481c28:	3afffff1 	bcc	481bf4 <_ZN22RandomEncounterManager4loadEPKc+0x2a8>
  481c2c:	e1a00005 	mov	r0, r5
  481c30:	e595c000 	ldr	ip, [r5]
  481c34:	e284101c 	add	r1, r4, #28	; 0x1c
  481c38:	e3a02004 	mov	r2, #4	; 0x4
  481c3c:	e3a03000 	mov	r3, #0	; 0x0
  481c40:	e1a0e00f 	mov	lr, pc
  481c44:	e59cf014 	ldr	pc, [ip, #20]
  481c48:	e3560000 	cmp	r6, #0	; 0x0
  481c4c:	e58d6040 	str	r6, [sp, #64]
  481c50:	1a00000f 	bne	481c94 <_ZN22RandomEncounterManager4loadEPKc+0x348>
  481c54:	e284301d 	add	r3, r4, #29	; 0x1d
  481c58:	e284201e 	add	r2, r4, #30	; 0x1e
  481c5c:	e5d20001 	ldrb	r0, [r2, #1]
  481c60:	e1530002 	cmp	r3, r2
  481c64:	e5531001 	ldrb	r1, [r3, #-1]
  481c68:	e0201001 	eor	r1, r0, r1
  481c6c:	e5431001 	strb	r1, [r3, #-1]
  481c70:	e5d20001 	ldrb	r0, [r2, #1]
  481c74:	e0211000 	eor	r1, r1, r0
  481c78:	e5c21001 	strb	r1, [r2, #1]
  481c7c:	e5530001 	ldrb	r0, [r3, #-1]
  481c80:	e2422001 	sub	r2, r2, #1	; 0x1
  481c84:	e0211000 	eor	r1, r1, r0
  481c88:	e5431001 	strb	r1, [r3, #-1]
  481c8c:	e2833001 	add	r3, r3, #1	; 0x1
  481c90:	3afffff1 	bcc	481c5c <_ZN22RandomEncounterManager4loadEPKc+0x310>
  481c94:	e5943014 	ldr	r3, [r4, #20]
  481c98:	e3730001 	cmn	r3, #1	; 0x1
  481c9c:	0a000013 	beq	481cf0 <_ZN22RandomEncounterManager4loadEPKc+0x3a4>
  481ca0:	e799200b 	ldr	r2, [r9, fp]
  481ca4:	e1a01303 	lsl	r1, r3, #6
  481ca8:	e0413183 	sub	r3, r1, r3, lsl #3
  481cac:	e5921010 	ldr	r1, [r2, #16]
  481cb0:	e0813003 	add	r3, r1, r3
  481cb4:	e5933010 	ldr	r3, [r3, #16]
  481cb8:	e353001c 	cmp	r3, #28	; 0x1c
  481cbc:	0a00000b 	beq	481cf0 <_ZN22RandomEncounterManager4loadEPKc+0x3a4>
  481cc0:	e59d3008 	ldr	r3, [sp, #8]
  481cc4:	e7995003 	ldr	r5, [r9, r3]
  481cc8:	e5953000 	ldr	r3, [r5]
  481ccc:	e3130001 	tst	r3, #1	; 0x1
  481cd0:	0a000025 	beq	481d6c <_ZN22RandomEncounterManager4loadEPKc+0x420>
  481cd4:	e59d200c 	ldr	r2, [sp, #12]
  481cd8:	e594101c 	ldr	r1, [r4, #28]
  481cdc:	e7990002 	ldr	r0, [r9, r2]
  481ce0:	eb0364ca 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  481ce4:	e1a01000 	mov	r1, r0
  481ce8:	e59d0010 	ldr	r0, [sp, #16]
  481cec:	eb120c85 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  481cf0:	e594301c 	ldr	r3, [r4, #28]
  481cf4:	e2888001 	add	r8, r8, #1	; 0x1
  481cf8:	e3730001 	cmn	r3, #1	; 0x1
  481cfc:	e5973008 	ldr	r3, [r7, #8]
  481d00:	128aa001 	addne	sl, sl, #1	; 0x1
  481d04:	e1530008 	cmp	r3, r8
  481d08:	caffff42 	bgt	481a18 <_ZN22RandomEncounterManager4loadEPKc+0xcc>
  481d0c:	e59d2014 	ldr	r2, [sp, #20]
  481d10:	e28d1044 	add	r1, sp, #68	; 0x44
  481d14:	e7993002 	ldr	r3, [r9, r2]
  481d18:	e5933000 	ldr	r3, [r3]
  481d1c:	e1a00003 	mov	r0, r3
  481d20:	e5933000 	ldr	r3, [r3]
  481d24:	e1a0e00f 	mov	lr, pc
  481d28:	e593f014 	ldr	pc, [r3, #20]
  481d2c:	e5973008 	ldr	r3, [r7, #8]
  481d30:	e59f10bc 	ldr	r1, [pc, #188]	; 481df4 <_ZN22RandomEncounterManager4loadEPKc+0x4a8>
  481d34:	e300211a 	movw	r2, #282	; 0x11a
  481d38:	e2433001 	sub	r3, r3, #1	; 0x1
  481d3c:	e3a00080 	mov	r0, #128	; 0x80
  481d40:	e5873008 	str	r3, [r7, #8]
  481d44:	e08f1001 	add	r1, pc, r1
  481d48:	e3a03001 	mov	r3, #1	; 0x1
  481d4c:	ebfc2956 	bl	38c2ac <_Z11CustomAllocjPKcii>
  481d50:	e1a04000 	mov	r4, r0
  481d54:	ebfffbb2 	bl	480c24 <_ZN22RandomEncountersTweaksC1Ev>
  481d58:	e59f3098 	ldr	r3, [pc, #152]	; 481df8 <_ZN22RandomEncounterManager4loadEPKc+0x4ac>
  481d5c:	e7993003 	ldr	r3, [r9, r3]
  481d60:	e5834000 	str	r4, [r3]
  481d64:	e28dd04c 	add	sp, sp, #76	; 0x4c
  481d68:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  481d6c:	e1a00005 	mov	r0, r5
  481d70:	ebfbbc50 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  481d74:	e3500000 	cmp	r0, #0	; 0x0
  481d78:	0affffd5 	beq	481cd4 <_ZN22RandomEncounterManager4loadEPKc+0x388>
  481d7c:	e59d200c 	ldr	r2, [sp, #12]
  481d80:	e7993002 	ldr	r3, [r9, r2]
  481d84:	e1a00003 	mov	r0, r3
  481d88:	e58d3004 	str	r3, [sp, #4]
  481d8c:	eb033d13 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  481d90:	e1a00005 	mov	r0, r5
  481d94:	ebfbbcf5 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  481d98:	e59d3004 	ldr	r3, [sp, #4]
  481d9c:	e1a00003 	mov	r0, r3
  481da0:	e59d3018 	ldr	r3, [sp, #24]
  481da4:	e7991003 	ldr	r1, [r9, r3]
  481da8:	e59d301c 	ldr	r3, [sp, #28]
  481dac:	e7992003 	ldr	r2, [r9, r3]
  481db0:	ebfbbb1a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  481db4:	eaffffc6 	b	481cd4 <_ZN22RandomEncounterManager4loadEPKc+0x388>
  481db8:	e2870014 	add	r0, r7, #20	; 0x14
  481dbc:	e06c2002 	rsb	r2, ip, r2
  481dc0:	e28d3020 	add	r3, sp, #32	; 0x20
  481dc4:	eb004858 	bl	493f2c <_ZNSt6vectorIN22RandomEncounterManager15RandomEncounterE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  481dc8:	e5970008 	ldr	r0, [r7, #8]
  481dcc:	eaffff00 	b	4819d4 <_ZN22RandomEncounterManager4loadEPKc+0x88>
  481dd0:	00a03b48 	.word	0x00a03b48
  481dd4:	00000dcc 	.word	0x00000dcc
  481dd8:	000010f8 	.word	0x000010f8
  481ddc:	00001684 	.word	0x00001684
  481de0:	00000e9c 	.word	0x00000e9c
  481de4:	00003600 	.word	0x00003600
  481de8:	008b70f8 	.word	0x008b70f8
  481dec:	00001838 	.word	0x00001838
  481df0:	00004830 	.word	0x00004830
  481df4:	008b6de8 	.word	0x008b6de8
  481df8:	00003444 	.word	0x00003444
