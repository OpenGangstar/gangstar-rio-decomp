/* _ZN11Preferences20LoadBasicPreferencesEv
 * Preferences::LoadBasicPreferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25173
 * Address: 0x00456cf0  Size: 0x5d8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25173
 * Status: analysis listing
 */

00456cf0 <_ZN11Preferences20LoadBasicPreferencesEv>:
  456cf0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  456cf4:	ed2d8b02 	vstmdb	sp!, {d8}
  456cf8:	e59f4548 	ldr	r4, [pc, #1352]	; 457248 <_ZN11Preferences20LoadBasicPreferencesEv+0x558>
  456cfc:	e59f1548 	ldr	r1, [pc, #1352]	; 45724c <_ZN11Preferences20LoadBasicPreferencesEv+0x55c>
  456d00:	e24dde5f 	sub	sp, sp, #1520	; 0x5f0
  456d04:	e08f4004 	add	r4, pc, r4
  456d08:	e24dd00c 	sub	sp, sp, #12	; 0xc
  456d0c:	e1a06000 	mov	r6, r0
  456d10:	e28da078 	add	sl, sp, #120	; 0x78
  456d14:	e7943001 	ldr	r3, [r4, r1]
  456d18:	e58d1008 	str	r1, [sp, #8]
  456d1c:	e5933000 	ldr	r3, [r3]
  456d20:	e58d35f4 	str	r3, [sp, #1524]
  456d24:	eb000167 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  456d28:	e3a02081 	mov	r2, #129	; 0x81
  456d2c:	e1a01000 	mov	r1, r0
  456d30:	e1a0000a 	mov	r0, sl
  456d34:	eb037b81 	bl	535b40 <_ZN10FileStreamC1EPKci>
  456d38:	e1a0000a 	mov	r0, sl
  456d3c:	eb037c58 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  456d40:	e2505000 	subs	r5, r0, #0	; 0x0
  456d44:	1a000010 	bne	456d8c <_ZN11Preferences20LoadBasicPreferencesEv+0x9c>
  456d48:	e59f3500 	ldr	r3, [pc, #1280]	; 457250 <_ZN11Preferences20LoadBasicPreferencesEv+0x560>
  456d4c:	e3a02001 	mov	r2, #1	; 0x1
  456d50:	e7943003 	ldr	r3, [r4, r3]
  456d54:	e5832000 	str	r2, [r3]
  456d58:	e1a0000a 	mov	r0, sl
  456d5c:	eb037ba1 	bl	535be8 <_ZN10FileStreamD1Ev>
  456d60:	e59d2008 	ldr	r2, [sp, #8]
  456d64:	e1a00005 	mov	r0, r5
  456d68:	e7943002 	ldr	r3, [r4, r2]
  456d6c:	e59d25f4 	ldr	r2, [sp, #1524]
  456d70:	e5933000 	ldr	r3, [r3]
  456d74:	e1520003 	cmp	r2, r3
  456d78:	1a00012e 	bne	457238 <_ZN11Preferences20LoadBasicPreferencesEv+0x548>
  456d7c:	e28ddf7f 	add	sp, sp, #508	; 0x1fc
  456d80:	e28ddb01 	add	sp, sp, #1024	; 0x400
  456d84:	ecbd8b02 	vldmia	sp!, {d8}
  456d88:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  456d8c:	e28d5068 	add	r5, sp, #104	; 0x68
  456d90:	e3a02000 	mov	r2, #0	; 0x0
  456d94:	e245500c 	sub	r5, r5, #12	; 0xc
  456d98:	e1a0100a 	mov	r1, sl
  456d9c:	e1a00005 	mov	r0, r5
  456da0:	eb037931 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  456da4:	e1a01005 	mov	r1, r5
  456da8:	e1a00006 	mov	r0, r6
  456dac:	ebffedc3 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  456db0:	e59f049c 	ldr	r0, [pc, #1180]	; 457254 <_ZN11Preferences20LoadBasicPreferencesEv+0x564>
  456db4:	e08f0000 	add	r0, pc, r0
  456db8:	eb12b852 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456dbc:	e1a0000a 	mov	r0, sl
  456dc0:	eb037c82 	bl	535fd0 <_ZN10FileStream4SizeEv>
  456dc4:	e3500000 	cmp	r0, #0	; 0x0
  456dc8:	d3a05000 	movle	r5, #0	; 0x0
  456dcc:	da000042 	ble	456edc <_ZN11Preferences20LoadBasicPreferencesEv+0x1ec>
  456dd0:	e59f2480 	ldr	r2, [pc, #1152]	; 457258 <_ZN11Preferences20LoadBasicPreferencesEv+0x568>
  456dd4:	e28d8048 	add	r8, sp, #72	; 0x48
  456dd8:	e59f747c 	ldr	r7, [pc, #1148]	; 45725c <_ZN11Preferences20LoadBasicPreferencesEv+0x56c>
  456ddc:	e28d3078 	add	r3, sp, #120	; 0x78
  456de0:	e243300c 	sub	r3, r3, #12	; 0xc
  456de4:	e248800c 	sub	r8, r8, #12	; 0xc
  456de8:	e58d2010 	str	r2, [sp, #16]
  456dec:	e1a00008 	mov	r0, r8
  456df0:	e59d1010 	ldr	r1, [sp, #16]
  456df4:	e3a05001 	mov	r5, #1	; 0x1
  456df8:	e7942007 	ldr	r2, [r4, r7]
  456dfc:	e58d300c 	str	r3, [sp, #12]
  456e00:	e7943001 	ldr	r3, [r4, r1]
  456e04:	e2822008 	add	r2, r2, #8	; 0x8
  456e08:	e58d206c 	str	r2, [sp, #108]
  456e0c:	e2833008 	add	r3, r3, #8	; 0x8
  456e10:	e58d304c 	str	r3, [sp, #76]
  456e14:	ebffece3 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  456e18:	e59f3440 	ldr	r3, [pc, #1088]	; 457260 <_ZN11Preferences20LoadBasicPreferencesEv+0x570>
  456e1c:	e59f2440 	ldr	r2, [pc, #1088]	; 457264 <_ZN11Preferences20LoadBasicPreferencesEv+0x574>
  456e20:	e08f3003 	add	r3, pc, r3
  456e24:	e58d3014 	str	r3, [sp, #20]
  456e28:	e59f3438 	ldr	r3, [pc, #1080]	; 457268 <_ZN11Preferences20LoadBasicPreferencesEv+0x578>
  456e2c:	e58d201c 	str	r2, [sp, #28]
  456e30:	e08f3003 	add	r3, pc, r3
  456e34:	e58d3018 	str	r3, [sp, #24]
  456e38:	e59f342c 	ldr	r3, [pc, #1068]	; 45726c <_ZN11Preferences20LoadBasicPreferencesEv+0x57c>
  456e3c:	e08f3003 	add	r3, pc, r3
  456e40:	e58d3024 	str	r3, [sp, #36]
  456e44:	e59f3424 	ldr	r3, [pc, #1060]	; 457270 <_ZN11Preferences20LoadBasicPreferencesEv+0x580>
  456e48:	e08f3003 	add	r3, pc, r3
  456e4c:	e58d3020 	str	r3, [sp, #32]
  456e50:	e1a00006 	mov	r0, r6
  456e54:	e59d100c 	ldr	r1, [sp, #12]
  456e58:	ebffedbe 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  456e5c:	e3500000 	cmp	r0, #0	; 0x0
  456e60:	0a000017 	beq	456ec4 <_ZN11Preferences20LoadBasicPreferencesEv+0x1d4>
  456e64:	e59d3070 	ldr	r3, [sp, #112]
  456e68:	e2833001 	add	r3, r3, #1	; 0x1
  456e6c:	e3530006 	cmp	r3, #6	; 0x6
  456e70:	908ff103 	addls	pc, pc, r3, lsl #2
  456e74:	eafffff5 	b	456e50 <_ZN11Preferences20LoadBasicPreferencesEv+0x160>
  456e78:	ea000081 	b	457084 <_ZN11Preferences20LoadBasicPreferencesEv+0x394>
  456e7c:	ea000048 	b	456fa4 <_ZN11Preferences20LoadBasicPreferencesEv+0x2b4>
  456e80:	ea00003a 	b	456f70 <_ZN11Preferences20LoadBasicPreferencesEv+0x280>
  456e84:	ea00002c 	b	456f3c <_ZN11Preferences20LoadBasicPreferencesEv+0x24c>
  456e88:	ea00001d 	b	456f04 <_ZN11Preferences20LoadBasicPreferencesEv+0x214>
  456e8c:	ea000067 	b	457030 <_ZN11Preferences20LoadBasicPreferencesEv+0x340>
  456e90:	eaffffff 	b	456e94 <_ZN11Preferences20LoadBasicPreferencesEv+0x1a4>
  456e94:	e59f03d8 	ldr	r0, [pc, #984]	; 457274 <_ZN11Preferences20LoadBasicPreferencesEv+0x584>
  456e98:	e08f0000 	add	r0, pc, r0
  456e9c:	eb12b819 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456ea0:	e28d1058 	add	r1, sp, #88	; 0x58
  456ea4:	e241100c 	sub	r1, r1, #12	; 0xc
  456ea8:	e1a00006 	mov	r0, r6
  456eac:	ebffedd4 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456eb0:	e2505000 	subs	r5, r0, #0	; 0x0
  456eb4:	1a0000b2 	bne	457184 <_ZN11Preferences20LoadBasicPreferencesEv+0x494>
  456eb8:	e59f03b8 	ldr	r0, [pc, #952]	; 457278 <_ZN11Preferences20LoadBasicPreferencesEv+0x588>
  456ebc:	e08f0000 	add	r0, pc, r0
  456ec0:	eb12b810 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456ec4:	e1a00008 	mov	r0, r8
  456ec8:	ebffece0 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  456ecc:	e7943007 	ldr	r3, [r4, r7]
  456ed0:	e2833008 	add	r3, r3, #8	; 0x8
  456ed4:	e58d306c 	str	r3, [sp, #108]
  456ed8:	e58d304c 	str	r3, [sp, #76]
  456edc:	e1a00006 	mov	r0, r6
  456ee0:	e3a01000 	mov	r1, #0	; 0x0
  456ee4:	ebffed75 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  456ee8:	e1a0000a 	mov	r0, sl
  456eec:	eb037ba9 	bl	535d98 <_ZN10FileStream5CloseEv>
  456ef0:	e59f3384 	ldr	r3, [pc, #900]	; 45727c <_ZN11Preferences20LoadBasicPreferencesEv+0x58c>
  456ef4:	e7943003 	ldr	r3, [r4, r3]
  456ef8:	e2833008 	add	r3, r3, #8	; 0x8
  456efc:	e58d305c 	str	r3, [sp, #92]
  456f00:	eaffff94 	b	456d58 <_ZN11Preferences20LoadBasicPreferencesEv+0x68>
  456f04:	e59d0020 	ldr	r0, [sp, #32]
  456f08:	eb12b7fe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456f0c:	e28d1058 	add	r1, sp, #88	; 0x58
  456f10:	e241100c 	sub	r1, r1, #12	; 0xc
  456f14:	e1a00006 	mov	r0, r6
  456f18:	ebffedb9 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456f1c:	e2505000 	subs	r5, r0, #0	; 0x0
  456f20:	1a000081 	bne	45712c <_ZN11Preferences20LoadBasicPreferencesEv+0x43c>
  456f24:	e59f0354 	ldr	r0, [pc, #852]	; 457280 <_ZN11Preferences20LoadBasicPreferencesEv+0x590>
  456f28:	e08f0000 	add	r0, pc, r0
  456f2c:	eb12b7f5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456f30:	e3550000 	cmp	r5, #0	; 0x0
  456f34:	0affffe2 	beq	456ec4 <_ZN11Preferences20LoadBasicPreferencesEv+0x1d4>
  456f38:	eaffffc4 	b	456e50 <_ZN11Preferences20LoadBasicPreferencesEv+0x160>
  456f3c:	e59f0340 	ldr	r0, [pc, #832]	; 457284 <_ZN11Preferences20LoadBasicPreferencesEv+0x594>
  456f40:	e08f0000 	add	r0, pc, r0
  456f44:	eb12b7ef 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456f48:	e28d1058 	add	r1, sp, #88	; 0x58
  456f4c:	e241100c 	sub	r1, r1, #12	; 0xc
  456f50:	e1a00006 	mov	r0, r6
  456f54:	ebffedaa 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456f58:	e2505000 	subs	r5, r0, #0	; 0x0
  456f5c:	1a00005c 	bne	4570d4 <_ZN11Preferences20LoadBasicPreferencesEv+0x3e4>
  456f60:	e59f0320 	ldr	r0, [pc, #800]	; 457288 <_ZN11Preferences20LoadBasicPreferencesEv+0x598>
  456f64:	e08f0000 	add	r0, pc, r0
  456f68:	eb12b7e6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456f6c:	eaffffef 	b	456f30 <_ZN11Preferences20LoadBasicPreferencesEv+0x240>
  456f70:	e59f0314 	ldr	r0, [pc, #788]	; 45728c <_ZN11Preferences20LoadBasicPreferencesEv+0x59c>
  456f74:	e08f0000 	add	r0, pc, r0
  456f78:	eb12b7e2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456f7c:	e28d1058 	add	r1, sp, #88	; 0x58
  456f80:	e241100c 	sub	r1, r1, #12	; 0xc
  456f84:	e1a00006 	mov	r0, r6
  456f88:	ebffed9d 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456f8c:	e2505000 	subs	r5, r0, #0	; 0x0
  456f90:	1a000080 	bne	457198 <_ZN11Preferences20LoadBasicPreferencesEv+0x4a8>
  456f94:	e59f02f4 	ldr	r0, [pc, #756]	; 457290 <_ZN11Preferences20LoadBasicPreferencesEv+0x5a0>
  456f98:	e08f0000 	add	r0, pc, r0
  456f9c:	eb12b7d9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456fa0:	eaffffe2 	b	456f30 <_ZN11Preferences20LoadBasicPreferencesEv+0x240>
  456fa4:	e59f02e8 	ldr	r0, [pc, #744]	; 457294 <_ZN11Preferences20LoadBasicPreferencesEv+0x5a4>
  456fa8:	e08f0000 	add	r0, pc, r0
  456fac:	eb12b7d5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  456fb0:	e28d1058 	add	r1, sp, #88	; 0x58
  456fb4:	e241100c 	sub	r1, r1, #12	; 0xc
  456fb8:	e1a00006 	mov	r0, r6
  456fbc:	ebffed90 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  456fc0:	e2505000 	subs	r5, r0, #0	; 0x0
  456fc4:	0a000015 	beq	457020 <_ZN11Preferences20LoadBasicPreferencesEv+0x330>
  456fc8:	e59f32c8 	ldr	r3, [pc, #712]	; 457298 <_ZN11Preferences20LoadBasicPreferencesEv+0x5a8>
  456fcc:	e3079ae8 	movw	r9, #31464	; 0x7ae8
  456fd0:	e59d201c 	ldr	r2, [sp, #28]
  456fd4:	e3409001 	movt	r9, #1	; 0x1
  456fd8:	e7943003 	ldr	r3, [r4, r3]
  456fdc:	e5930000 	ldr	r0, [r3]
  456fe0:	e7943002 	ldr	r3, [r4, r2]
  456fe4:	e350000a 	cmp	r0, #10	; 0xa
  456fe8:	158d0058 	strne	r0, [sp, #88]
  456fec:	e593b000 	ldr	fp, [r3]
  456ff0:	059d0058 	ldreq	r0, [sp, #88]
  456ff4:	ebfc6c71 	bl	3721c0 <_ZN3glf20AndroidgetLangIngameEi>
  456ff8:	e59d1058 	ldr	r1, [sp, #88]
  456ffc:	e79b0009 	ldr	r0, [fp, r9]
  457000:	eb033362 	bl	523d90 <_ZN13StringManager8loadPackEj>
  457004:	e59d1058 	ldr	r1, [sp, #88]
  457008:	e79b0009 	ldr	r0, [fp, r9]
  45700c:	eb0333f5 	bl	523fe8 <_ZN13StringManager10switchPackEj>
  457010:	e59f0284 	ldr	r0, [pc, #644]	; 45729c <_ZN11Preferences20LoadBasicPreferencesEv+0x5ac>
  457014:	e59d1058 	ldr	r1, [sp, #88]
  457018:	e08f0000 	add	r0, pc, r0
  45701c:	eb12b7b9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457020:	e59f0278 	ldr	r0, [pc, #632]	; 4572a0 <_ZN11Preferences20LoadBasicPreferencesEv+0x5b0>
  457024:	e08f0000 	add	r0, pc, r0
  457028:	eb12b7b6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  45702c:	eaffffbf 	b	456f30 <_ZN11Preferences20LoadBasicPreferencesEv+0x240>
  457030:	e59d0014 	ldr	r0, [sp, #20]
  457034:	eb12b7b3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457038:	e28d1058 	add	r1, sp, #88	; 0x58
  45703c:	e241100c 	sub	r1, r1, #12	; 0xc
  457040:	e1a00006 	mov	r0, r6
  457044:	ebffed6e 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  457048:	e2505000 	subs	r5, r0, #0	; 0x0
  45704c:	0a000009 	beq	457078 <_ZN11Preferences20LoadBasicPreferencesEv+0x388>
  457050:	e59d101c 	ldr	r1, [sp, #28]
  457054:	e7943001 	ldr	r3, [r4, r1]
  457058:	e59d1058 	ldr	r1, [sp, #88]
  45705c:	e3510002 	cmp	r1, #2	; 0x2
  457060:	e5930000 	ldr	r0, [r3]
  457064:	83a01001 	movhi	r1, #1	; 0x1
  457068:	ebfd2268 	bl	39fa10 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE>
  45706c:	e59d0024 	ldr	r0, [sp, #36]
  457070:	e59d1058 	ldr	r1, [sp, #88]
  457074:	eb12b7a3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457078:	e59d0018 	ldr	r0, [sp, #24]
  45707c:	eb12b7a1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457080:	eaffffaa 	b	456f30 <_ZN11Preferences20LoadBasicPreferencesEv+0x240>
  457084:	e59f0218 	ldr	r0, [pc, #536]	; 4572a4 <_ZN11Preferences20LoadBasicPreferencesEv+0x5b4>
  457088:	e08f0000 	add	r0, pc, r0
  45708c:	eb12b79d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457090:	e59d1010 	ldr	r1, [sp, #16]
  457094:	e1a00006 	mov	r0, r6
  457098:	e7943001 	ldr	r3, [r4, r1]
  45709c:	e28d1038 	add	r1, sp, #56	; 0x38
  4570a0:	e241100c 	sub	r1, r1, #12	; 0xc
  4570a4:	e2833008 	add	r3, r3, #8	; 0x8
  4570a8:	e58d302c 	str	r3, [sp, #44]
  4570ac:	ebffed54 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4570b0:	e2505000 	subs	r5, r0, #0	; 0x0
  4570b4:	1a00004d 	bne	4571f0 <_ZN11Preferences20LoadBasicPreferencesEv+0x500>
  4570b8:	e59f01e8 	ldr	r0, [pc, #488]	; 4572a8 <_ZN11Preferences20LoadBasicPreferencesEv+0x5b8>
  4570bc:	e08f0000 	add	r0, pc, r0
  4570c0:	eb12b790 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4570c4:	e7943007 	ldr	r3, [r4, r7]
  4570c8:	e2833008 	add	r3, r3, #8	; 0x8
  4570cc:	e58d302c 	str	r3, [sp, #44]
  4570d0:	eaffff96 	b	456f30 <_ZN11Preferences20LoadBasicPreferencesEv+0x240>
  4570d4:	ebfce715 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4570d8:	ed9d7a16 	flds	s14, [sp, #88]
  4570dc:	eeb87ac7 	fsitos	s14, s14
  4570e0:	ed9f8b56 	vldr	d8, [pc, #344]	; 457240 <_ZN11Preferences20LoadBasicPreferencesEv+0x550>
  4570e4:	eeb77ac7 	fcvtds	d7, s14
  4570e8:	ee277b08 	fmuld	d7, d7, d8
  4570ec:	eef76bc7 	fcvtsd	s13, d7
  4570f0:	ee161a90 	fmrs	r1, s13
  4570f4:	eb03ad5a 	bl	542664 <_ZN12SoundManager12setVfxVolumeEf>
  4570f8:	ebfce70c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4570fc:	ed9d7a16 	flds	s14, [sp, #88]
  457100:	eeb87ac7 	fsitos	s14, s14
  457104:	eeb77ac7 	fcvtds	d7, s14
  457108:	ee277b08 	fmuld	d7, d7, d8
  45710c:	eef76bc7 	fcvtsd	s13, d7
  457110:	ee161a90 	fmrs	r1, s13
  457114:	eb03ad0c 	bl	54254c <_ZN12SoundManager18setVfxOptionVolumeEf>
  457118:	e59f018c 	ldr	r0, [pc, #396]	; 4572ac <_ZN11Preferences20LoadBasicPreferencesEv+0x5bc>
  45711c:	e59d1058 	ldr	r1, [sp, #88]
  457120:	e08f0000 	add	r0, pc, r0
  457124:	eb12b777 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457128:	eaffff8c 	b	456f60 <_ZN11Preferences20LoadBasicPreferencesEv+0x270>
  45712c:	ebfce6ff 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  457130:	ed9d7a16 	flds	s14, [sp, #88]
  457134:	eeb87ac7 	fsitos	s14, s14
  457138:	ed9f8b40 	vldr	d8, [pc, #256]	; 457240 <_ZN11Preferences20LoadBasicPreferencesEv+0x550>
  45713c:	eeb77ac7 	fcvtds	d7, s14
  457140:	ee277b08 	fmuld	d7, d7, d8
  457144:	eef76bc7 	fcvtsd	s13, d7
  457148:	ee161a90 	fmrs	r1, s13
  45714c:	eb03accc 	bl	542484 <_ZN12SoundManager14setMusicVolumeEf>
  457150:	ebfce6f6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  457154:	ed9d7a16 	flds	s14, [sp, #88]
  457158:	eeb87ac7 	fsitos	s14, s14
  45715c:	eeb77ac7 	fcvtds	d7, s14
  457160:	ee277b08 	fmuld	d7, d7, d8
  457164:	eef76bc7 	fcvtsd	s13, d7
  457168:	ee161a90 	fmrs	r1, s13
  45716c:	eb03acfc 	bl	542564 <_ZN12SoundManager20setMusicOptionVolumeEf>
  457170:	e59f0138 	ldr	r0, [pc, #312]	; 4572b0 <_ZN11Preferences20LoadBasicPreferencesEv+0x5c0>
  457174:	e59d1058 	ldr	r1, [sp, #88]
  457178:	e08f0000 	add	r0, pc, r0
  45717c:	eb12b761 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457180:	eaffff67 	b	456f24 <_ZN11Preferences20LoadBasicPreferencesEv+0x234>
  457184:	e59f0128 	ldr	r0, [pc, #296]	; 4572b4 <_ZN11Preferences20LoadBasicPreferencesEv+0x5c4>
  457188:	e59d1058 	ldr	r1, [sp, #88]
  45718c:	e08f0000 	add	r0, pc, r0
  457190:	eb12b75c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457194:	eaffff47 	b	456eb8 <_ZN11Preferences20LoadBasicPreferencesEv+0x1c8>
  457198:	ebfce6e4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  45719c:	ed9d7a16 	flds	s14, [sp, #88]
  4571a0:	eeb87ac7 	fsitos	s14, s14
  4571a4:	ed9f8b25 	vldr	d8, [pc, #148]	; 457240 <_ZN11Preferences20LoadBasicPreferencesEv+0x550>
  4571a8:	eeb77ac7 	fcvtds	d7, s14
  4571ac:	ee277b08 	fmuld	d7, d7, d8
  4571b0:	eef76bc7 	fcvtsd	s13, d7
  4571b4:	ee161a90 	fmrs	r1, s13
  4571b8:	eb03acfe 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  4571bc:	ebfce6db 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4571c0:	ed9d7a16 	flds	s14, [sp, #88]
  4571c4:	eeb87ac7 	fsitos	s14, s14
  4571c8:	eeb77ac7 	fcvtds	d7, s14
  4571cc:	ee277b08 	fmuld	d7, d7, d8
  4571d0:	eef76bc7 	fcvtsd	s13, d7
  4571d4:	ee161a90 	fmrs	r1, s13
  4571d8:	eb03acd5 	bl	542534 <_ZN12SoundManager18setSfxOptionVolumeEf>
  4571dc:	e59f00d4 	ldr	r0, [pc, #212]	; 4572b8 <_ZN11Preferences20LoadBasicPreferencesEv+0x5c8>
  4571e0:	e59d1058 	ldr	r1, [sp, #88]
  4571e4:	e08f0000 	add	r0, pc, r0
  4571e8:	eb12b746 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4571ec:	eaffff68 	b	456f94 <_ZN11Preferences20LoadBasicPreferencesEv+0x2a4>
  4571f0:	e59f30c4 	ldr	r3, [pc, #196]	; 4572bc <_ZN11Preferences20LoadBasicPreferencesEv+0x5cc>
  4571f4:	e59dc038 	ldr	ip, [sp, #56]
  4571f8:	e59f00c0 	ldr	r0, [pc, #192]	; 4572c0 <_ZN11Preferences20LoadBasicPreferencesEv+0x5d0>
  4571fc:	e7949003 	ldr	r9, [r4, r3]
  457200:	e7e7e85c 	ubfx	lr, ip, #16, #8
  457204:	e7e7345c 	ubfx	r3, ip, #8, #8
  457208:	e1a01c2c 	lsr	r1, ip, #24
  45720c:	e08f0000 	add	r0, pc, r0
  457210:	e1a0200e 	mov	r2, lr
  457214:	e589e000 	str	lr, [r9]
  457218:	e6efc07c 	uxtb	ip, ip
  45721c:	e58dc000 	str	ip, [sp]
  457220:	eb12b738 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457224:	e59f0098 	ldr	r0, [pc, #152]	; 4572c4 <_ZN11Preferences20LoadBasicPreferencesEv+0x5d4>
  457228:	e59d1038 	ldr	r1, [sp, #56]
  45722c:	e08f0000 	add	r0, pc, r0
  457230:	eb12b734 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  457234:	eaffff9f 	b	4570b8 <_ZN11Preferences20LoadBasicPreferencesEv+0x3c8>
  457238:	ebfc65fb 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45723c:	e320f000 	nop	{0}
  457240:	47ae147b 	.word	0x47ae147b
  457244:	3f847ae1 	.word	0x3f847ae1
  457248:	00a2e7a0 	.word	0x00a2e7a0
  45724c:	00004038 	.word	0x00004038
  457250:	00002fb4 	.word	0x00002fb4
  457254:	008e0abc 	.word	0x008e0abc
  457258:	000009d8 	.word	0x000009d8
  45725c:	00003e40 	.word	0x00003e40
  457260:	008e09fc 	.word	0x008e09fc
  457264:	000047e0 	.word	0x000047e0
  457268:	008ee8d4 	.word	0x008ee8d4
  45726c:	008e0a6c 	.word	0x008e0a6c
  457270:	008e09d4 	.word	0x008e09d4
  457274:	008e09a4 	.word	0x008e09a4
  457278:	008ee848 	.word	0x008ee848
  45727c:	00003058 	.word	0x00003058
  457280:	008ee7dc 	.word	0x008ee7dc
  457284:	008e08cc 	.word	0x008e08cc
  457288:	008ee7a0 	.word	0x008ee7a0
  45728c:	008e0888 	.word	0x008e0888
  457290:	008ee76c 	.word	0x008ee76c
  457294:	008e0844 	.word	0x008e0844
  457298:	00002ea0 	.word	0x00002ea0
  45729c:	008e0890 	.word	0x008e0890
  4572a0:	008ee6e0 	.word	0x008ee6e0
  4572a4:	008e0740 	.word	0x008e0740
  4572a8:	008ee648 	.word	0x008ee648
  4572ac:	008e0788 	.word	0x008e0788
  4572b0:	008e0730 	.word	0x008e0730
  4572b4:	008f8c84 	.word	0x008f8c84
  4572b8:	008e06c4 	.word	0x008e06c4
  4572bc:	00001e28 	.word	0x00001e28
  4572c0:	008e0688 	.word	0x008e0688
  4572c4:	008e067c 	.word	0x008e067c
