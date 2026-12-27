/* _ZN11ApplicationC2Ev
 * Application::Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19828
 * Address: 0x00391968  Size: 0x490
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 19828
 * Status: analysis listing
 */

00391968 <_ZN11ApplicationC2Ev>:
  391968:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  39196c:	e3a01000 	mov	r1, #0	; 0x0
  391970:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  391974:	e1a04000 	mov	r4, r0
  391978:	ebff8b23 	bl	37460c <_ZN3glf3AppC2ENS0_12CreationFlagE>
  39197c:	e3073abc 	movw	r3, #31420	; 0x7abc
  391980:	e3403001 	movt	r3, #1	; 0x1
  391984:	e3072ad0 	movw	r2, #31440	; 0x7ad0
  391988:	e58d3004 	str	r3, [sp, #4]
  39198c:	e3073ad4 	movw	r3, #31444	; 0x7ad4
  391990:	e3402001 	movt	r2, #1	; 0x1
  391994:	e3403001 	movt	r3, #1	; 0x1
  391998:	e58d2008 	str	r2, [sp, #8]
  39199c:	e3072ad8 	movw	r2, #31448	; 0x7ad8
  3919a0:	e58d300c 	str	r3, [sp, #12]
  3919a4:	e3073ae0 	movw	r3, #31456	; 0x7ae0
  3919a8:	e3402001 	movt	r2, #1	; 0x1
  3919ac:	e3403001 	movt	r3, #1	; 0x1
  3919b0:	e58d2010 	str	r2, [sp, #16]
  3919b4:	e3072ae4 	movw	r2, #31460	; 0x7ae4
  3919b8:	e58d3014 	str	r3, [sp, #20]
  3919bc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3919c0:	e3402001 	movt	r2, #1	; 0x1
  3919c4:	e3403001 	movt	r3, #1	; 0x1
  3919c8:	e58d2018 	str	r2, [sp, #24]
  3919cc:	e3072aec 	movw	r2, #31468	; 0x7aec
  3919d0:	e58d301c 	str	r3, [sp, #28]
  3919d4:	e3073af0 	movw	r3, #31472	; 0x7af0
  3919d8:	e3402001 	movt	r2, #1	; 0x1
  3919dc:	e3403001 	movt	r3, #1	; 0x1
  3919e0:	e58d2020 	str	r2, [sp, #32]
  3919e4:	e3072af4 	movw	r2, #31476	; 0x7af4
  3919e8:	e58d3024 	str	r3, [sp, #36]
  3919ec:	e3073af8 	movw	r3, #31480	; 0x7af8
  3919f0:	e3402001 	movt	r2, #1	; 0x1
  3919f4:	e3403001 	movt	r3, #1	; 0x1
  3919f8:	e58d2028 	str	r2, [sp, #40]
  3919fc:	e3072af9 	movw	r2, #31481	; 0x7af9
  391a00:	e58d302c 	str	r3, [sp, #44]
  391a04:	e3073afc 	movw	r3, #31484	; 0x7afc
  391a08:	e59f63d0 	ldr	r6, [pc, #976]	; 391de0 <_ZN11ApplicationC2Ev+0x478>
  391a0c:	e3402001 	movt	r2, #1	; 0x1
  391a10:	e3403001 	movt	r3, #1	; 0x1
  391a14:	e58d2030 	str	r2, [sp, #48]
  391a18:	e58d3034 	str	r3, [sp, #52]
  391a1c:	e3072b0c 	movw	r2, #31500	; 0x7b0c
  391a20:	e59f53bc 	ldr	r5, [pc, #956]	; 391de4 <_ZN11ApplicationC2Ev+0x47c>
  391a24:	e3073b10 	movw	r3, #31504	; 0x7b10
  391a28:	e08f6006 	add	r6, pc, r6
  391a2c:	e3402001 	movt	r2, #1	; 0x1
  391a30:	e3403001 	movt	r3, #1	; 0x1
  391a34:	e58d2038 	str	r2, [sp, #56]
  391a38:	e58d303c 	str	r3, [sp, #60]
  391a3c:	e3072b14 	movw	r2, #31508	; 0x7b14
  391a40:	e3073b15 	movw	r3, #31509	; 0x7b15
  391a44:	e3402001 	movt	r2, #1	; 0x1
  391a48:	e3403001 	movt	r3, #1	; 0x1
  391a4c:	e58d2040 	str	r2, [sp, #64]
  391a50:	e58d3044 	str	r3, [sp, #68]
  391a54:	e3072b16 	movw	r2, #31510	; 0x7b16
  391a58:	e3073b18 	movw	r3, #31512	; 0x7b18
  391a5c:	e7965005 	ldr	r5, [r6, r5]
  391a60:	e3402001 	movt	r2, #1	; 0x1
  391a64:	e3403001 	movt	r3, #1	; 0x1
  391a68:	e58d2048 	str	r2, [sp, #72]
  391a6c:	e3072b1c 	movw	r2, #31516	; 0x7b1c
  391a70:	e58d304c 	str	r3, [sp, #76]
  391a74:	e3073b20 	movw	r3, #31520	; 0x7b20
  391a78:	e3402001 	movt	r2, #1	; 0x1
  391a7c:	e3403001 	movt	r3, #1	; 0x1
  391a80:	e58d2050 	str	r2, [sp, #80]
  391a84:	e3072b24 	movw	r2, #31524	; 0x7b24
  391a88:	e58d3054 	str	r3, [sp, #84]
  391a8c:	e3073b28 	movw	r3, #31528	; 0x7b28
  391a90:	e3402001 	movt	r2, #1	; 0x1
  391a94:	e3403001 	movt	r3, #1	; 0x1
  391a98:	e58d2058 	str	r2, [sp, #88]
  391a9c:	e2855008 	add	r5, r5, #8	; 0x8
  391aa0:	e58d305c 	str	r3, [sp, #92]
  391aa4:	e3072b2c 	movw	r2, #31532	; 0x7b2c
  391aa8:	e58d2060 	str	r2, [sp, #96]
  391aac:	e3072b30 	movw	r2, #31536	; 0x7b30
  391ab0:	e58d2064 	str	r2, [sp, #100]
  391ab4:	e3072b34 	movw	r2, #31540	; 0x7b34
  391ab8:	e58d2068 	str	r2, [sp, #104]
  391abc:	e3072b38 	movw	r2, #31544	; 0x7b38
  391ac0:	e58d206c 	str	r2, [sp, #108]
  391ac4:	e3072b3c 	movw	r2, #31548	; 0x7b3c
  391ac8:	e58d2070 	str	r2, [sp, #112]
  391acc:	e3072b40 	movw	r2, #31552	; 0x7b40
  391ad0:	e58d2074 	str	r2, [sp, #116]
  391ad4:	e3072b44 	movw	r2, #31556	; 0x7b44
  391ad8:	e58d2078 	str	r2, [sp, #120]
  391adc:	e3072b48 	movw	r2, #31560	; 0x7b48
  391ae0:	e58d207c 	str	r2, [sp, #124]
  391ae4:	e3072b49 	movw	r2, #31561	; 0x7b49
  391ae8:	e58d2080 	str	r2, [sp, #128]
  391aec:	e3072b50 	movw	r2, #31568	; 0x7b50
  391af0:	e58d2084 	str	r2, [sp, #132]
  391af4:	e3072b54 	movw	r2, #31572	; 0x7b54
  391af8:	e58d2088 	str	r2, [sp, #136]
  391afc:	e3072b58 	movw	r2, #31576	; 0x7b58
  391b00:	e58d208c 	str	r2, [sp, #140]
  391b04:	e3072b5c 	movw	r2, #31580	; 0x7b5c
  391b08:	e58d2090 	str	r2, [sp, #144]
  391b0c:	e3072b60 	movw	r2, #31584	; 0x7b60
  391b10:	e58d2094 	str	r2, [sp, #148]
  391b14:	e307ba98 	movw	fp, #31384	; 0x7a98
  391b18:	e5845000 	str	r5, [r4]
  391b1c:	e3079a9c 	movw	r9, #31388	; 0x7a9c
  391b20:	e59d2060 	ldr	r2, [sp, #96]
  391b24:	e307aaa0 	movw	sl, #31392	; 0x7aa0
  391b28:	e3078aa4 	movw	r8, #31396	; 0x7aa4
  391b2c:	e3077aa8 	movw	r7, #31400	; 0x7aa8
  391b30:	e3402001 	movt	r2, #1	; 0x1
  391b34:	e58d2060 	str	r2, [sp, #96]
  391b38:	e59d2064 	ldr	r2, [sp, #100]
  391b3c:	e307eaac 	movw	lr, #31404	; 0x7aac
  391b40:	e307cab0 	movw	ip, #31408	; 0x7ab0
  391b44:	e3070ab4 	movw	r0, #31412	; 0x7ab4
  391b48:	e3402001 	movt	r2, #1	; 0x1
  391b4c:	e58d2064 	str	r2, [sp, #100]
  391b50:	e59d2068 	ldr	r2, [sp, #104]
  391b54:	e3071ab8 	movw	r1, #31416	; 0x7ab8
  391b58:	e340e001 	movt	lr, #1	; 0x1
  391b5c:	e340c001 	movt	ip, #1	; 0x1
  391b60:	e3402001 	movt	r2, #1	; 0x1
  391b64:	e58d2068 	str	r2, [sp, #104]
  391b68:	e59d206c 	ldr	r2, [sp, #108]
  391b6c:	e340b001 	movt	fp, #1	; 0x1
  391b70:	e3409001 	movt	r9, #1	; 0x1
  391b74:	e340a001 	movt	sl, #1	; 0x1
  391b78:	e3402001 	movt	r2, #1	; 0x1
  391b7c:	e58d206c 	str	r2, [sp, #108]
  391b80:	e59d2070 	ldr	r2, [sp, #112]
  391b84:	e3408001 	movt	r8, #1	; 0x1
  391b88:	e3407001 	movt	r7, #1	; 0x1
  391b8c:	e3400001 	movt	r0, #1	; 0x1
  391b90:	e3402001 	movt	r2, #1	; 0x1
  391b94:	e58d2070 	str	r2, [sp, #112]
  391b98:	e59d2074 	ldr	r2, [sp, #116]
  391b9c:	e3401001 	movt	r1, #1	; 0x1
  391ba0:	e2843b5e 	add	r3, r4, #96256	; 0x17800
  391ba4:	e3a05000 	mov	r5, #0	; 0x0
  391ba8:	e3402001 	movt	r2, #1	; 0x1
  391bac:	e58d2074 	str	r2, [sp, #116]
  391bb0:	e59d2078 	ldr	r2, [sp, #120]
  391bb4:	ed9f7a88 	flds	s14, [pc, #544]
  391bb8:	eef77a00 	fconsts	s15, #112
  391bbc:	e3402001 	movt	r2, #1	; 0x1
  391bc0:	e58d2078 	str	r2, [sp, #120]
  391bc4:	e59d207c 	ldr	r2, [sp, #124]
  391bc8:	e3402001 	movt	r2, #1	; 0x1
  391bcc:	e58d207c 	str	r2, [sp, #124]
  391bd0:	e59d2080 	ldr	r2, [sp, #128]
  391bd4:	e3402001 	movt	r2, #1	; 0x1
  391bd8:	e58d2080 	str	r2, [sp, #128]
  391bdc:	e59d2084 	ldr	r2, [sp, #132]
  391be0:	e3402001 	movt	r2, #1	; 0x1
  391be4:	e58d2084 	str	r2, [sp, #132]
  391be8:	e59d2088 	ldr	r2, [sp, #136]
  391bec:	e3402001 	movt	r2, #1	; 0x1
  391bf0:	e58d2088 	str	r2, [sp, #136]
  391bf4:	e59d208c 	ldr	r2, [sp, #140]
  391bf8:	e3402001 	movt	r2, #1	; 0x1
  391bfc:	e58d208c 	str	r2, [sp, #140]
  391c00:	e59d2090 	ldr	r2, [sp, #144]
  391c04:	e3402001 	movt	r2, #1	; 0x1
  391c08:	e58d2090 	str	r2, [sp, #144]
  391c0c:	e59d2094 	ldr	r2, [sp, #148]
  391c10:	e3402001 	movt	r2, #1	; 0x1
  391c14:	e58d2094 	str	r2, [sp, #148]
  391c18:	e7c4500b 	strb	r5, [r4, fp]
  391c1c:	e283bfa7 	add	fp, r3, #668	; 0x29c
  391c20:	e784b009 	str	fp, [r4, r9]
  391c24:	e784b00a 	str	fp, [r4, sl]
  391c28:	e283afa9 	add	sl, r3, #676	; 0x2a4
  391c2c:	e784a008 	str	sl, [r4, r8]
  391c30:	e2838fab 	add	r8, r3, #684	; 0x2ac
  391c34:	e784a007 	str	sl, [r4, r7]
  391c38:	e2837fad 	add	r7, r3, #692	; 0x2b4
  391c3c:	e784800e 	str	r8, [r4, lr]
  391c40:	e784800c 	str	r8, [r4, ip]
  391c44:	e7847000 	str	r7, [r4, r0]
  391c48:	e2830fd5 	add	r0, r3, #852	; 0x354
  391c4c:	e7847001 	str	r7, [r4, r1]
  391c50:	e59d3004 	ldr	r3, [sp, #4]
  391c54:	e7845003 	str	r5, [r4, r3]
  391c58:	e59d1008 	ldr	r1, [sp, #8]
  391c5c:	e7845001 	str	r5, [r4, r1]
  391c60:	e59d200c 	ldr	r2, [sp, #12]
  391c64:	e7845002 	str	r5, [r4, r2]
  391c68:	e59d3010 	ldr	r3, [sp, #16]
  391c6c:	e7845003 	str	r5, [r4, r3]
  391c70:	e59d1014 	ldr	r1, [sp, #20]
  391c74:	e7845001 	str	r5, [r4, r1]
  391c78:	e59d2018 	ldr	r2, [sp, #24]
  391c7c:	e7845002 	str	r5, [r4, r2]
  391c80:	e59d301c 	ldr	r3, [sp, #28]
  391c84:	e7845003 	str	r5, [r4, r3]
  391c88:	e59d1020 	ldr	r1, [sp, #32]
  391c8c:	e7845001 	str	r5, [r4, r1]
  391c90:	e59d2024 	ldr	r2, [sp, #36]
  391c94:	e7845002 	str	r5, [r4, r2]
  391c98:	e59d3028 	ldr	r3, [sp, #40]
  391c9c:	e7845003 	str	r5, [r4, r3]
  391ca0:	e59d102c 	ldr	r1, [sp, #44]
  391ca4:	e7c45001 	strb	r5, [r4, r1]
  391ca8:	e59d2030 	ldr	r2, [sp, #48]
  391cac:	e7c45002 	strb	r5, [r4, r2]
  391cb0:	ee172a10 	fmrs	r2, s14
  391cb4:	e59d3034 	ldr	r3, [sp, #52]
  391cb8:	e7845003 	str	r5, [r4, r3]
  391cbc:	e59d1038 	ldr	r1, [sp, #56]
  391cc0:	e7842001 	str	r2, [r4, r1]
  391cc4:	e59d303c 	ldr	r3, [sp, #60]
  391cc8:	e7845003 	str	r5, [r4, r3]
  391ccc:	e3a03001 	mov	r3, #1	; 0x1
  391cd0:	e59d1040 	ldr	r1, [sp, #64]
  391cd4:	e7c45001 	strb	r5, [r4, r1]
  391cd8:	e59d2044 	ldr	r2, [sp, #68]
  391cdc:	e7c43002 	strb	r3, [r4, r2]
  391ce0:	e59d3048 	ldr	r3, [sp, #72]
  391ce4:	e7c45003 	strb	r5, [r4, r3]
  391ce8:	e59d104c 	ldr	r1, [sp, #76]
  391cec:	e7845001 	str	r5, [r4, r1]
  391cf0:	e59d2050 	ldr	r2, [sp, #80]
  391cf4:	e7845002 	str	r5, [r4, r2]
  391cf8:	e59d3054 	ldr	r3, [sp, #84]
  391cfc:	e7c45003 	strb	r5, [r4, r3]
  391d00:	e59d1058 	ldr	r1, [sp, #88]
  391d04:	e59f30dc 	ldr	r3, [pc, #220]	; 391de8 <_ZN11ApplicationC2Ev+0x480>
  391d08:	e7845001 	str	r5, [r4, r1]
  391d0c:	e59d205c 	ldr	r2, [sp, #92]
  391d10:	e7963003 	ldr	r3, [r6, r3]
  391d14:	e7845002 	str	r5, [r4, r2]
  391d18:	e59d1060 	ldr	r1, [sp, #96]
  391d1c:	e7845001 	str	r5, [r4, r1]
  391d20:	e59d2064 	ldr	r2, [sp, #100]
  391d24:	e7845002 	str	r5, [r4, r2]
  391d28:	ee172a90 	fmrs	r2, s15
  391d2c:	e59d1068 	ldr	r1, [sp, #104]
  391d30:	e7842001 	str	r2, [r4, r1]
  391d34:	e59d106c 	ldr	r1, [sp, #108]
  391d38:	e7842001 	str	r2, [r4, r1]
  391d3c:	e59d2070 	ldr	r2, [sp, #112]
  391d40:	e7c45002 	strb	r5, [r4, r2]
  391d44:	e59d1074 	ldr	r1, [sp, #116]
  391d48:	e7845001 	str	r5, [r4, r1]
  391d4c:	e59d2078 	ldr	r2, [sp, #120]
  391d50:	e7845002 	str	r5, [r4, r2]
  391d54:	e59d107c 	ldr	r1, [sp, #124]
  391d58:	e7c45001 	strb	r5, [r4, r1]
  391d5c:	e59d2080 	ldr	r2, [sp, #128]
  391d60:	e7c45002 	strb	r5, [r4, r2]
  391d64:	e59d1084 	ldr	r1, [sp, #132]
  391d68:	e7845001 	str	r5, [r4, r1]
  391d6c:	e59d2088 	ldr	r2, [sp, #136]
  391d70:	e7840002 	str	r0, [r4, r2]
  391d74:	e59d108c 	ldr	r1, [sp, #140]
  391d78:	e7840001 	str	r0, [r4, r1]
  391d7c:	e59d2090 	ldr	r2, [sp, #144]
  391d80:	e7c45002 	strb	r5, [r4, r2]
  391d84:	e59d1094 	ldr	r1, [sp, #148]
  391d88:	e7845001 	str	r5, [r4, r1]
  391d8c:	e5834000 	str	r4, [r3]
  391d90:	ebff8d69 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  391d94:	e59f3050 	ldr	r3, [pc, #80]	; 391dec <_ZN11ApplicationC2Ev+0x484>
  391d98:	e7963003 	ldr	r3, [r6, r3]
  391d9c:	e5c35000 	strb	r5, [r3]
  391da0:	ebff8d65 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  391da4:	e59f3044 	ldr	r3, [pc, #68]	; 391df0 <_ZN11ApplicationC2Ev+0x488>
  391da8:	e7963003 	ldr	r3, [r6, r3]
  391dac:	e5c35000 	strb	r5, [r3]
  391db0:	ebff8d61 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  391db4:	e59f3038 	ldr	r3, [pc, #56]	; 391df4 <_ZN11ApplicationC2Ev+0x48c>
  391db8:	e1a00004 	mov	r0, r4
  391dbc:	e7963003 	ldr	r3, [r6, r3]
  391dc0:	e5c35000 	strb	r5, [r3]
  391dc4:	ebfffe21 	bl	391650 <_ZN11Application26cleanAllPressedGamePadBtnsEv>
  391dc8:	e1a00004 	mov	r0, r4
  391dcc:	ebfffe28 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  391dd0:	e1a00004 	mov	r0, r4
  391dd4:	e28dd09c 	add	sp, sp, #156	; 0x9c
  391dd8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  391ddc:	00000000 	.word	0x00000000
  391de0:	00af3a7c 	.word	0x00af3a7c
  391de4:	00000dd0 	.word	0x00000dd0
  391de8:	000047e0 	.word	0x000047e0
  391dec:	000009c0 	.word	0x000009c0
  391df0:	00003790 	.word	0x00003790
  391df4:	00003c28 	.word	0x00003c28
