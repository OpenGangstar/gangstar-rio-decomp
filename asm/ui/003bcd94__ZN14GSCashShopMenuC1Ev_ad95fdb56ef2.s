/* _ZN14GSCashShopMenuC1Ev
 * GSCashShopMenu::GSCashShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9975
 * Address: 0x003bcd94  Size: 0x1bf4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9975
 * Status: analysis listing
 */

003bcd94 <_ZN14GSCashShopMenuC1Ev>:
  3bcd94:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3bcd98:	e59f5fcc 	ldr	r5, [pc, #4044]	; 3bdd6c <_ZN14GSCashShopMenuC1Ev+0xfd8>
  3bcd9c:	e59f3fcc 	ldr	r3, [pc, #4044]	; 3bdd70 <_ZN14GSCashShopMenuC1Ev+0xfdc>
  3bcda0:	e1a07000 	mov	r7, r0
  3bcda4:	e08f5005 	add	r5, pc, r5
  3bcda8:	e59f1fc4 	ldr	r1, [pc, #4036]	; 3bdd74 <_ZN14GSCashShopMenuC1Ev+0xfe0>
  3bcdac:	e24dde41 	sub	sp, sp, #1040	; 0x410
  3bcdb0:	e3a08000 	mov	r8, #0	; 0x0
  3bcdb4:	e795c003 	ldr	ip, [r5, r3]
  3bcdb8:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bcdbc:	e59f3fb4 	ldr	r3, [pc, #4020]	; 3bdd78 <_ZN14GSCashShopMenuC1Ev+0xfe4>
  3bcdc0:	e3a04001 	mov	r4, #1	; 0x1
  3bcdc4:	e7951001 	ldr	r1, [r5, r1]
  3bcdc8:	e282200c 	add	r2, r2, #12	; 0xc
  3bcdcc:	e5878004 	str	r8, [r7, #4]
  3bcdd0:	e28d0f8b 	add	r0, sp, #556	; 0x22c
  3bcdd4:	e7953003 	ldr	r3, [r5, r3]
  3bcdd8:	e2811008 	add	r1, r1, #8	; 0x8
  3bcddc:	e5871000 	str	r1, [r7]
  3bcde0:	e2876004 	add	r6, r7, #4	; 0x4
  3bcde4:	e59f1f90 	ldr	r1, [pc, #3984]	; 3bdd7c <_ZN14GSCashShopMenuC1Ev+0xfe8>
  3bcde8:	e5878008 	str	r8, [r7, #8]
  3bcdec:	e587800c 	str	r8, [r7, #12]
  3bcdf0:	e08f1001 	add	r1, pc, r1
  3bcdf4:	e5c78010 	strb	r8, [r7, #16]
  3bcdf8:	e5c78011 	strb	r8, [r7, #17]
  3bcdfc:	e5c78012 	strb	r8, [r7, #18]
  3bce00:	e5878014 	str	r8, [r7, #20]
  3bce04:	e5878018 	str	r8, [r7, #24]
  3bce08:	e587801c 	str	r8, [r7, #28]
  3bce0c:	e5cc4000 	strb	r4, [ip]
  3bce10:	e5c34000 	strb	r4, [r3]
  3bce14:	eb00e08b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bce18:	e59f1f60 	ldr	r1, [pc, #3936]	; 3bdd80 <_ZN14GSCashShopMenuC1Ev+0xfec>
  3bce1c:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bce20:	e28d0f8a 	add	r0, sp, #552	; 0x228
  3bce24:	e2822008 	add	r2, r2, #8	; 0x8
  3bce28:	e08f1001 	add	r1, pc, r1
  3bce2c:	eb00e085 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bce30:	e59d022c 	ldr	r0, [sp, #556]
  3bce34:	e28d1fda 	add	r1, sp, #872	; 0x368
  3bce38:	e28d2fdb 	add	r2, sp, #876	; 0x36c
  3bce3c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bce40:	e58d817c 	str	r8, [sp, #380]
  3bce44:	eb012095 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bce48:	e28d1e36 	add	r1, sp, #864	; 0x360
  3bce4c:	e28d2fd9 	add	r2, sp, #868	; 0x364
  3bce50:	e58d0180 	str	r0, [sp, #384]
  3bce54:	e59d0228 	ldr	r0, [sp, #552]
  3bce58:	e240000c 	sub	r0, r0, #12	; 0xc
  3bce5c:	eb01208f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bce60:	e59f3f1c 	ldr	r3, [pc, #3868]	; 3bdd84 <_ZN14GSCashShopMenuC1Ev+0xff0>
  3bce64:	e28d1f5f 	add	r1, sp, #380	; 0x17c
  3bce68:	e5cd4188 	strb	r4, [sp, #392]
  3bce6c:	e5cd8189 	strb	r8, [sp, #393]
  3bce70:	e7953003 	ldr	r3, [r5, r3]
  3bce74:	e58d318c 	str	r3, [sp, #396]
  3bce78:	e58d0184 	str	r0, [sp, #388]
  3bce7c:	e1a00006 	mov	r0, r6
  3bce80:	eb00e8dc 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bce84:	e59f3efc 	ldr	r3, [pc, #3836]	; 3bdd88 <_ZN14GSCashShopMenuC1Ev+0xff4>
  3bce88:	e59da184 	ldr	sl, [sp, #388]
  3bce8c:	e7954003 	ldr	r4, [r5, r3]
  3bce90:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bce94:	e15a0004 	cmp	sl, r4
  3bce98:	1a0003ea 	bne	3bde48 <_ZN14GSCashShopMenuC1Ev+0x10b4>
  3bce9c:	e59d8180 	ldr	r8, [sp, #384]
  3bcea0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bcea4:	e1540008 	cmp	r4, r8
  3bcea8:	1a0006ad 	bne	3be964 <_ZN14GSCashShopMenuC1Ev+0x1bd0>
  3bceac:	e59d8228 	ldr	r8, [sp, #552]
  3bceb0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bceb4:	e1540008 	cmp	r4, r8
  3bceb8:	1a0006a0 	bne	3be940 <_ZN14GSCashShopMenuC1Ev+0x1bac>
  3bcebc:	e59d822c 	ldr	r8, [sp, #556]
  3bcec0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bcec4:	e1540008 	cmp	r4, r8
  3bcec8:	1a000693 	bne	3be91c <_ZN14GSCashShopMenuC1Ev+0x1b88>
  3bcecc:	e59f8eb8 	ldr	r8, [pc, #3768]	; 3bdd8c <_ZN14GSCashShopMenuC1Ev+0xff8>
  3bced0:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bced4:	e2822004 	add	r2, r2, #4	; 0x4
  3bced8:	e28d0f89 	add	r0, sp, #548	; 0x224
  3bcedc:	e08f8008 	add	r8, pc, r8
  3bcee0:	e3a0a001 	mov	sl, #1	; 0x1
  3bcee4:	e1a01008 	mov	r1, r8
  3bcee8:	e3a09000 	mov	r9, #0	; 0x0
  3bceec:	eb00e055 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bcef0:	e1a01008 	mov	r1, r8
  3bcef4:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bcef8:	e28d0e22 	add	r0, sp, #544	; 0x220
  3bcefc:	eb00e051 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bcf00:	e59d0224 	ldr	r0, [sp, #548]
  3bcf04:	e28d1fd6 	add	r1, sp, #856	; 0x358
  3bcf08:	e28d2fd7 	add	r2, sp, #860	; 0x35c
  3bcf0c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bcf10:	e58da168 	str	sl, [sp, #360]
  3bcf14:	eb012061 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bcf18:	e28d1e35 	add	r1, sp, #848	; 0x350
  3bcf1c:	e28d2fd5 	add	r2, sp, #852	; 0x354
  3bcf20:	e58d016c 	str	r0, [sp, #364]
  3bcf24:	e59d0220 	ldr	r0, [sp, #544]
  3bcf28:	e240000c 	sub	r0, r0, #12	; 0xc
  3bcf2c:	eb01205b 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bcf30:	e59f3e58 	ldr	r3, [pc, #3672]	; 3bdd90 <_ZN14GSCashShopMenuC1Ev+0xffc>
  3bcf34:	e28d1f5a 	add	r1, sp, #360	; 0x168
  3bcf38:	e5cda174 	strb	sl, [sp, #372]
  3bcf3c:	e5cd9175 	strb	r9, [sp, #373]
  3bcf40:	e7953003 	ldr	r3, [r5, r3]
  3bcf44:	e58d3178 	str	r3, [sp, #376]
  3bcf48:	e58d0170 	str	r0, [sp, #368]
  3bcf4c:	e1a00006 	mov	r0, r6
  3bcf50:	eb00e8a8 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bcf54:	e59d8170 	ldr	r8, [sp, #368]
  3bcf58:	e248800c 	sub	r8, r8, #12	; 0xc
  3bcf5c:	e1540008 	cmp	r4, r8
  3bcf60:	1a000664 	bne	3be8f8 <_ZN14GSCashShopMenuC1Ev+0x1b64>
  3bcf64:	e59d816c 	ldr	r8, [sp, #364]
  3bcf68:	e248800c 	sub	r8, r8, #12	; 0xc
  3bcf6c:	e1540008 	cmp	r4, r8
  3bcf70:	1a000657 	bne	3be8d4 <_ZN14GSCashShopMenuC1Ev+0x1b40>
  3bcf74:	e59d8220 	ldr	r8, [sp, #544]
  3bcf78:	e248800c 	sub	r8, r8, #12	; 0xc
  3bcf7c:	e1540008 	cmp	r4, r8
  3bcf80:	1a00064a 	bne	3be8b0 <_ZN14GSCashShopMenuC1Ev+0x1b1c>
  3bcf84:	e59d8224 	ldr	r8, [sp, #548]
  3bcf88:	e248800c 	sub	r8, r8, #12	; 0xc
  3bcf8c:	e1540008 	cmp	r4, r8
  3bcf90:	1a00063d 	bne	3be88c <_ZN14GSCashShopMenuC1Ev+0x1af8>
  3bcf94:	e59f8df8 	ldr	r8, [pc, #3576]	; 3bdd94 <_ZN14GSCashShopMenuC1Ev+0x1000>
  3bcf98:	e28d2fff 	add	r2, sp, #1020	; 0x3fc
  3bcf9c:	e28d0f87 	add	r0, sp, #540	; 0x21c
  3bcfa0:	e3a0a000 	mov	sl, #0	; 0x0
  3bcfa4:	e08f8008 	add	r8, pc, r8
  3bcfa8:	e1a01008 	mov	r1, r8
  3bcfac:	eb00e025 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bcfb0:	e1a01008 	mov	r1, r8
  3bcfb4:	e28d2ffe 	add	r2, sp, #1016	; 0x3f8
  3bcfb8:	e28d0f86 	add	r0, sp, #536	; 0x218
  3bcfbc:	eb00e021 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bcfc0:	e59d021c 	ldr	r0, [sp, #540]
  3bcfc4:	e28d1fd2 	add	r1, sp, #840	; 0x348
  3bcfc8:	e28d2fd3 	add	r2, sp, #844	; 0x34c
  3bcfcc:	e240000c 	sub	r0, r0, #12	; 0xc
  3bcfd0:	e3a03002 	mov	r3, #2	; 0x2
  3bcfd4:	e58d3154 	str	r3, [sp, #340]
  3bcfd8:	eb012030 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bcfdc:	e28d1d0d 	add	r1, sp, #832	; 0x340
  3bcfe0:	e28d2fd1 	add	r2, sp, #836	; 0x344
  3bcfe4:	e58d0158 	str	r0, [sp, #344]
  3bcfe8:	e59d0218 	ldr	r0, [sp, #536]
  3bcfec:	e240000c 	sub	r0, r0, #12	; 0xc
  3bcff0:	eb01202a 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bcff4:	e3a03001 	mov	r3, #1	; 0x1
  3bcff8:	e5cd3160 	strb	r3, [sp, #352]
  3bcffc:	e28d1f55 	add	r1, sp, #340	; 0x154
  3bd000:	e59f3d90 	ldr	r3, [pc, #3472]	; 3bdd98 <_ZN14GSCashShopMenuC1Ev+0x1004>
  3bd004:	e5cda161 	strb	sl, [sp, #353]
  3bd008:	e7953003 	ldr	r3, [r5, r3]
  3bd00c:	e58d3164 	str	r3, [sp, #356]
  3bd010:	e58d015c 	str	r0, [sp, #348]
  3bd014:	e1a00006 	mov	r0, r6
  3bd018:	eb00e876 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd01c:	e59d815c 	ldr	r8, [sp, #348]
  3bd020:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd024:	e1540008 	cmp	r4, r8
  3bd028:	1a00060e 	bne	3be868 <_ZN14GSCashShopMenuC1Ev+0x1ad4>
  3bd02c:	e59d8158 	ldr	r8, [sp, #344]
  3bd030:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd034:	e1540008 	cmp	r4, r8
  3bd038:	1a000601 	bne	3be844 <_ZN14GSCashShopMenuC1Ev+0x1ab0>
  3bd03c:	e59d8218 	ldr	r8, [sp, #536]
  3bd040:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd044:	e1540008 	cmp	r4, r8
  3bd048:	1a0005f4 	bne	3be820 <_ZN14GSCashShopMenuC1Ev+0x1a8c>
  3bd04c:	e59d821c 	ldr	r8, [sp, #540]
  3bd050:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd054:	e1540008 	cmp	r4, r8
  3bd058:	1a0005e7 	bne	3be7fc <_ZN14GSCashShopMenuC1Ev+0x1a68>
  3bd05c:	e59f1d38 	ldr	r1, [pc, #3384]	; 3bdd9c <_ZN14GSCashShopMenuC1Ev+0x1008>
  3bd060:	e28d2ffd 	add	r2, sp, #1012	; 0x3f4
  3bd064:	e28d0f85 	add	r0, sp, #532	; 0x214
  3bd068:	e3a08000 	mov	r8, #0	; 0x0
  3bd06c:	e08f1001 	add	r1, pc, r1
  3bd070:	eb00dff4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd074:	e59f1d24 	ldr	r1, [pc, #3364]	; 3bdda0 <_ZN14GSCashShopMenuC1Ev+0x100c>
  3bd078:	e28d2e3f 	add	r2, sp, #1008	; 0x3f0
  3bd07c:	e28d0e21 	add	r0, sp, #528	; 0x210
  3bd080:	e08f1001 	add	r1, pc, r1
  3bd084:	eb00dfef 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd088:	e59d0214 	ldr	r0, [sp, #532]
  3bd08c:	e28d1fce 	add	r1, sp, #824	; 0x338
  3bd090:	e28d2fcf 	add	r2, sp, #828	; 0x33c
  3bd094:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd098:	e3a03004 	mov	r3, #4	; 0x4
  3bd09c:	e58d3140 	str	r3, [sp, #320]
  3bd0a0:	eb011ffe 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd0a4:	e28d1e33 	add	r1, sp, #816	; 0x330
  3bd0a8:	e28d2fcd 	add	r2, sp, #820	; 0x334
  3bd0ac:	e58d0144 	str	r0, [sp, #324]
  3bd0b0:	e59d0210 	ldr	r0, [sp, #528]
  3bd0b4:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd0b8:	eb011ff8 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd0bc:	e59f3ce0 	ldr	r3, [pc, #3296]	; 3bdda4 <_ZN14GSCashShopMenuC1Ev+0x1010>
  3bd0c0:	e28d1d05 	add	r1, sp, #320	; 0x140
  3bd0c4:	e5cd814c 	strb	r8, [sp, #332]
  3bd0c8:	e5cd814d 	strb	r8, [sp, #333]
  3bd0cc:	e7953003 	ldr	r3, [r5, r3]
  3bd0d0:	e58d3150 	str	r3, [sp, #336]
  3bd0d4:	e58d0148 	str	r0, [sp, #328]
  3bd0d8:	e1a00006 	mov	r0, r6
  3bd0dc:	eb00e845 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd0e0:	e59da148 	ldr	sl, [sp, #328]
  3bd0e4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bd0e8:	e154000a 	cmp	r4, sl
  3bd0ec:	1a0005b9 	bne	3be7d8 <_ZN14GSCashShopMenuC1Ev+0x1a44>
  3bd0f0:	e59d8144 	ldr	r8, [sp, #324]
  3bd0f4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd0f8:	e1540008 	cmp	r4, r8
  3bd0fc:	1a0005ac 	bne	3be7b4 <_ZN14GSCashShopMenuC1Ev+0x1a20>
  3bd100:	e59d8210 	ldr	r8, [sp, #528]
  3bd104:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd108:	e1540008 	cmp	r4, r8
  3bd10c:	1a00059f 	bne	3be790 <_ZN14GSCashShopMenuC1Ev+0x19fc>
  3bd110:	e59d8214 	ldr	r8, [sp, #532]
  3bd114:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd118:	e1540008 	cmp	r4, r8
  3bd11c:	1a000592 	bne	3be76c <_ZN14GSCashShopMenuC1Ev+0x19d8>
  3bd120:	e59f1c80 	ldr	r1, [pc, #3200]	; 3bdda8 <_ZN14GSCashShopMenuC1Ev+0x1014>
  3bd124:	e28d2ffb 	add	r2, sp, #1004	; 0x3ec
  3bd128:	e28d0f83 	add	r0, sp, #524	; 0x20c
  3bd12c:	e3a08000 	mov	r8, #0	; 0x0
  3bd130:	e08f1001 	add	r1, pc, r1
  3bd134:	eb00dfc3 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd138:	e59f1c6c 	ldr	r1, [pc, #3180]	; 3bddac <_ZN14GSCashShopMenuC1Ev+0x1018>
  3bd13c:	e28d2ffa 	add	r2, sp, #1000	; 0x3e8
  3bd140:	e28d0f82 	add	r0, sp, #520	; 0x208
  3bd144:	e08f1001 	add	r1, pc, r1
  3bd148:	eb00dfbe 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd14c:	e59d020c 	ldr	r0, [sp, #524]
  3bd150:	e28d1fca 	add	r1, sp, #808	; 0x328
  3bd154:	e28d2fcb 	add	r2, sp, #812	; 0x32c
  3bd158:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd15c:	e3a03005 	mov	r3, #5	; 0x5
  3bd160:	e58d312c 	str	r3, [sp, #300]
  3bd164:	eb011fcd 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd168:	e28d1e32 	add	r1, sp, #800	; 0x320
  3bd16c:	e28d2fc9 	add	r2, sp, #804	; 0x324
  3bd170:	e58d0130 	str	r0, [sp, #304]
  3bd174:	e59d0208 	ldr	r0, [sp, #520]
  3bd178:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd17c:	eb011fc7 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd180:	e59f3c28 	ldr	r3, [pc, #3112]	; 3bddb0 <_ZN14GSCashShopMenuC1Ev+0x101c>
  3bd184:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  3bd188:	e5cd8138 	strb	r8, [sp, #312]
  3bd18c:	e5cd8139 	strb	r8, [sp, #313]
  3bd190:	e7953003 	ldr	r3, [r5, r3]
  3bd194:	e58d313c 	str	r3, [sp, #316]
  3bd198:	e58d0134 	str	r0, [sp, #308]
  3bd19c:	e1a00006 	mov	r0, r6
  3bd1a0:	eb00e814 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd1a4:	e59da134 	ldr	sl, [sp, #308]
  3bd1a8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bd1ac:	e154000a 	cmp	r4, sl
  3bd1b0:	1a000564 	bne	3be748 <_ZN14GSCashShopMenuC1Ev+0x19b4>
  3bd1b4:	e59d8130 	ldr	r8, [sp, #304]
  3bd1b8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd1bc:	e1540008 	cmp	r4, r8
  3bd1c0:	1a000557 	bne	3be724 <_ZN14GSCashShopMenuC1Ev+0x1990>
  3bd1c4:	e59d8208 	ldr	r8, [sp, #520]
  3bd1c8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd1cc:	e1540008 	cmp	r4, r8
  3bd1d0:	1a00054a 	bne	3be700 <_ZN14GSCashShopMenuC1Ev+0x196c>
  3bd1d4:	e59d820c 	ldr	r8, [sp, #524]
  3bd1d8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd1dc:	e1540008 	cmp	r4, r8
  3bd1e0:	1a00053d 	bne	3be6dc <_ZN14GSCashShopMenuC1Ev+0x1948>
  3bd1e4:	e59f8bc8 	ldr	r8, [pc, #3016]	; 3bddb4 <_ZN14GSCashShopMenuC1Ev+0x1020>
  3bd1e8:	e28d2ff9 	add	r2, sp, #996	; 0x3e4
  3bd1ec:	e28d0f81 	add	r0, sp, #516	; 0x204
  3bd1f0:	e3a0a000 	mov	sl, #0	; 0x0
  3bd1f4:	e08f8008 	add	r8, pc, r8
  3bd1f8:	e1a01008 	mov	r1, r8
  3bd1fc:	eb00df91 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd200:	e1a01008 	mov	r1, r8
  3bd204:	e28d2e3e 	add	r2, sp, #992	; 0x3e0
  3bd208:	e28d0c02 	add	r0, sp, #512	; 0x200
  3bd20c:	eb00df8d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd210:	e59d0204 	ldr	r0, [sp, #516]
  3bd214:	e28d1fc6 	add	r1, sp, #792	; 0x318
  3bd218:	e28d2fc7 	add	r2, sp, #796	; 0x31c
  3bd21c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd220:	e3a03008 	mov	r3, #8	; 0x8
  3bd224:	e58d3118 	str	r3, [sp, #280]
  3bd228:	eb011f9c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd22c:	e28d1e31 	add	r1, sp, #784	; 0x310
  3bd230:	e28d2fc5 	add	r2, sp, #788	; 0x314
  3bd234:	e58d011c 	str	r0, [sp, #284]
  3bd238:	e59d0200 	ldr	r0, [sp, #512]
  3bd23c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd240:	eb011f96 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd244:	e59f3b6c 	ldr	r3, [pc, #2924]	; 3bddb8 <_ZN14GSCashShopMenuC1Ev+0x1024>
  3bd248:	e28d1f46 	add	r1, sp, #280	; 0x118
  3bd24c:	e5cda124 	strb	sl, [sp, #292]
  3bd250:	e5cda125 	strb	sl, [sp, #293]
  3bd254:	e7953003 	ldr	r3, [r5, r3]
  3bd258:	e58d3128 	str	r3, [sp, #296]
  3bd25c:	e58d0120 	str	r0, [sp, #288]
  3bd260:	e1a00006 	mov	r0, r6
  3bd264:	eb00e7e3 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd268:	e59d8120 	ldr	r8, [sp, #288]
  3bd26c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd270:	e1540008 	cmp	r4, r8
  3bd274:	1a00050f 	bne	3be6b8 <_ZN14GSCashShopMenuC1Ev+0x1924>
  3bd278:	e59d811c 	ldr	r8, [sp, #284]
  3bd27c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd280:	e1540008 	cmp	r4, r8
  3bd284:	1a000502 	bne	3be694 <_ZN14GSCashShopMenuC1Ev+0x1900>
  3bd288:	e59d8200 	ldr	r8, [sp, #512]
  3bd28c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd290:	e1540008 	cmp	r4, r8
  3bd294:	1a0004f5 	bne	3be670 <_ZN14GSCashShopMenuC1Ev+0x18dc>
  3bd298:	e59d8204 	ldr	r8, [sp, #516]
  3bd29c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd2a0:	e1540008 	cmp	r4, r8
  3bd2a4:	1a0004e8 	bne	3be64c <_ZN14GSCashShopMenuC1Ev+0x18b8>
  3bd2a8:	e59f8b0c 	ldr	r8, [pc, #2828]	; 3bddbc <_ZN14GSCashShopMenuC1Ev+0x1028>
  3bd2ac:	e28d2ff7 	add	r2, sp, #988	; 0x3dc
  3bd2b0:	e28d0f7f 	add	r0, sp, #508	; 0x1fc
  3bd2b4:	e3a0a000 	mov	sl, #0	; 0x0
  3bd2b8:	e08f8008 	add	r8, pc, r8
  3bd2bc:	e1a01008 	mov	r1, r8
  3bd2c0:	eb00df60 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd2c4:	e1a01008 	mov	r1, r8
  3bd2c8:	e28d2ff6 	add	r2, sp, #984	; 0x3d8
  3bd2cc:	e28d0f7e 	add	r0, sp, #504	; 0x1f8
  3bd2d0:	eb00df5c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd2d4:	e59d01fc 	ldr	r0, [sp, #508]
  3bd2d8:	e28d1fc2 	add	r1, sp, #776	; 0x308
  3bd2dc:	e28d2fc3 	add	r2, sp, #780	; 0x30c
  3bd2e0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd2e4:	e3a03009 	mov	r3, #9	; 0x9
  3bd2e8:	e58d3104 	str	r3, [sp, #260]
  3bd2ec:	eb011f6b 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd2f0:	e28d1c03 	add	r1, sp, #768	; 0x300
  3bd2f4:	e28d2fc1 	add	r2, sp, #772	; 0x304
  3bd2f8:	e58d0108 	str	r0, [sp, #264]
  3bd2fc:	e59d01f8 	ldr	r0, [sp, #504]
  3bd300:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd304:	eb011f65 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd308:	e59f3ab0 	ldr	r3, [pc, #2736]	; 3bddc0 <_ZN14GSCashShopMenuC1Ev+0x102c>
  3bd30c:	e28d1f41 	add	r1, sp, #260	; 0x104
  3bd310:	e5cda110 	strb	sl, [sp, #272]
  3bd314:	e5cda111 	strb	sl, [sp, #273]
  3bd318:	e7953003 	ldr	r3, [r5, r3]
  3bd31c:	e58d3114 	str	r3, [sp, #276]
  3bd320:	e58d010c 	str	r0, [sp, #268]
  3bd324:	e1a00006 	mov	r0, r6
  3bd328:	eb00e7b2 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd32c:	e59d810c 	ldr	r8, [sp, #268]
  3bd330:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd334:	e1540008 	cmp	r4, r8
  3bd338:	1a0004ba 	bne	3be628 <_ZN14GSCashShopMenuC1Ev+0x1894>
  3bd33c:	e59d8108 	ldr	r8, [sp, #264]
  3bd340:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd344:	e1540008 	cmp	r4, r8
  3bd348:	1a0004ad 	bne	3be604 <_ZN14GSCashShopMenuC1Ev+0x1870>
  3bd34c:	e59d81f8 	ldr	r8, [sp, #504]
  3bd350:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd354:	e1540008 	cmp	r4, r8
  3bd358:	1a0004a0 	bne	3be5e0 <_ZN14GSCashShopMenuC1Ev+0x184c>
  3bd35c:	e59d81fc 	ldr	r8, [sp, #508]
  3bd360:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd364:	e1540008 	cmp	r4, r8
  3bd368:	1a000493 	bne	3be5bc <_ZN14GSCashShopMenuC1Ev+0x1828>
  3bd36c:	e59f8a50 	ldr	r8, [pc, #2640]	; 3bddc4 <_ZN14GSCashShopMenuC1Ev+0x1030>
  3bd370:	e28d2ff5 	add	r2, sp, #980	; 0x3d4
  3bd374:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  3bd378:	e3a0a000 	mov	sl, #0	; 0x0
  3bd37c:	e08f8008 	add	r8, pc, r8
  3bd380:	e1a01008 	mov	r1, r8
  3bd384:	eb00df2f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd388:	e1a01008 	mov	r1, r8
  3bd38c:	e28d2e3d 	add	r2, sp, #976	; 0x3d0
  3bd390:	e28d0e1f 	add	r0, sp, #496	; 0x1f0
  3bd394:	eb00df2b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd398:	e59d01f4 	ldr	r0, [sp, #500]
  3bd39c:	e28d1fbe 	add	r1, sp, #760	; 0x2f8
  3bd3a0:	e28d2fbf 	add	r2, sp, #764	; 0x2fc
  3bd3a4:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd3a8:	e3a0300c 	mov	r3, #12	; 0xc
  3bd3ac:	e58d30f0 	str	r3, [sp, #240]
  3bd3b0:	eb011f3a 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd3b4:	e28d1e2f 	add	r1, sp, #752	; 0x2f0
  3bd3b8:	e28d2fbd 	add	r2, sp, #756	; 0x2f4
  3bd3bc:	e58d00f4 	str	r0, [sp, #244]
  3bd3c0:	e59d01f0 	ldr	r0, [sp, #496]
  3bd3c4:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd3c8:	eb011f34 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd3cc:	e59f39f4 	ldr	r3, [pc, #2548]	; 3bddc8 <_ZN14GSCashShopMenuC1Ev+0x1034>
  3bd3d0:	e28d10f0 	add	r1, sp, #240	; 0xf0
  3bd3d4:	e5cda0fc 	strb	sl, [sp, #252]
  3bd3d8:	e5cda0fd 	strb	sl, [sp, #253]
  3bd3dc:	e7953003 	ldr	r3, [r5, r3]
  3bd3e0:	e58d3100 	str	r3, [sp, #256]
  3bd3e4:	e58d00f8 	str	r0, [sp, #248]
  3bd3e8:	e1a00006 	mov	r0, r6
  3bd3ec:	eb00e781 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd3f0:	e59d80f8 	ldr	r8, [sp, #248]
  3bd3f4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd3f8:	e1540008 	cmp	r4, r8
  3bd3fc:	1a000465 	bne	3be598 <_ZN14GSCashShopMenuC1Ev+0x1804>
  3bd400:	e59d80f4 	ldr	r8, [sp, #244]
  3bd404:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd408:	e1540008 	cmp	r4, r8
  3bd40c:	1a000458 	bne	3be574 <_ZN14GSCashShopMenuC1Ev+0x17e0>
  3bd410:	e59d81f0 	ldr	r8, [sp, #496]
  3bd414:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd418:	e1540008 	cmp	r4, r8
  3bd41c:	1a00044b 	bne	3be550 <_ZN14GSCashShopMenuC1Ev+0x17bc>
  3bd420:	e59d81f4 	ldr	r8, [sp, #500]
  3bd424:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd428:	e1540008 	cmp	r4, r8
  3bd42c:	1a00043e 	bne	3be52c <_ZN14GSCashShopMenuC1Ev+0x1798>
  3bd430:	e59f1994 	ldr	r1, [pc, #2452]	; 3bddcc <_ZN14GSCashShopMenuC1Ev+0x1038>
  3bd434:	e28d2ff3 	add	r2, sp, #972	; 0x3cc
  3bd438:	e28d0f7b 	add	r0, sp, #492	; 0x1ec
  3bd43c:	e3a08000 	mov	r8, #0	; 0x0
  3bd440:	e08f1001 	add	r1, pc, r1
  3bd444:	eb00deff 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd448:	e59f1980 	ldr	r1, [pc, #2432]	; 3bddd0 <_ZN14GSCashShopMenuC1Ev+0x103c>
  3bd44c:	e28d2ff2 	add	r2, sp, #968	; 0x3c8
  3bd450:	e28d0f7a 	add	r0, sp, #488	; 0x1e8
  3bd454:	e08f1001 	add	r1, pc, r1
  3bd458:	eb00defa 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd45c:	e59d01ec 	ldr	r0, [sp, #492]
  3bd460:	e28d1fba 	add	r1, sp, #744	; 0x2e8
  3bd464:	e28d2fbb 	add	r2, sp, #748	; 0x2ec
  3bd468:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd46c:	e3a0300d 	mov	r3, #13	; 0xd
  3bd470:	e58d30dc 	str	r3, [sp, #220]
  3bd474:	eb011f09 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd478:	e28d1e2e 	add	r1, sp, #736	; 0x2e0
  3bd47c:	e28d2fb9 	add	r2, sp, #740	; 0x2e4
  3bd480:	e58d00e0 	str	r0, [sp, #224]
  3bd484:	e59d01e8 	ldr	r0, [sp, #488]
  3bd488:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd48c:	eb011f03 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd490:	e59f393c 	ldr	r3, [pc, #2364]	; 3bddd4 <_ZN14GSCashShopMenuC1Ev+0x1040>
  3bd494:	e28d10dc 	add	r1, sp, #220	; 0xdc
  3bd498:	e5cd80e8 	strb	r8, [sp, #232]
  3bd49c:	e5cd80e9 	strb	r8, [sp, #233]
  3bd4a0:	e7953003 	ldr	r3, [r5, r3]
  3bd4a4:	e58d30ec 	str	r3, [sp, #236]
  3bd4a8:	e58d00e4 	str	r0, [sp, #228]
  3bd4ac:	e1a00006 	mov	r0, r6
  3bd4b0:	eb00e750 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd4b4:	e59da0e4 	ldr	sl, [sp, #228]
  3bd4b8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bd4bc:	e154000a 	cmp	r4, sl
  3bd4c0:	1a000410 	bne	3be508 <_ZN14GSCashShopMenuC1Ev+0x1774>
  3bd4c4:	e59d80e0 	ldr	r8, [sp, #224]
  3bd4c8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd4cc:	e1540008 	cmp	r4, r8
  3bd4d0:	1a000403 	bne	3be4e4 <_ZN14GSCashShopMenuC1Ev+0x1750>
  3bd4d4:	e59d81e8 	ldr	r8, [sp, #488]
  3bd4d8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd4dc:	e1540008 	cmp	r4, r8
  3bd4e0:	1a0003f6 	bne	3be4c0 <_ZN14GSCashShopMenuC1Ev+0x172c>
  3bd4e4:	e59d81ec 	ldr	r8, [sp, #492]
  3bd4e8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd4ec:	e1540008 	cmp	r4, r8
  3bd4f0:	1a0003e9 	bne	3be49c <_ZN14GSCashShopMenuC1Ev+0x1708>
  3bd4f4:	e59f18dc 	ldr	r1, [pc, #2268]	; 3bddd8 <_ZN14GSCashShopMenuC1Ev+0x1044>
  3bd4f8:	e28d2ff1 	add	r2, sp, #964	; 0x3c4
  3bd4fc:	e28d0f79 	add	r0, sp, #484	; 0x1e4
  3bd500:	e3a08000 	mov	r8, #0	; 0x0
  3bd504:	e08f1001 	add	r1, pc, r1
  3bd508:	eb00dece 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd50c:	e59f18c8 	ldr	r1, [pc, #2248]	; 3bdddc <_ZN14GSCashShopMenuC1Ev+0x1048>
  3bd510:	e28d2d0f 	add	r2, sp, #960	; 0x3c0
  3bd514:	e28d0e1e 	add	r0, sp, #480	; 0x1e0
  3bd518:	e08f1001 	add	r1, pc, r1
  3bd51c:	eb00dec9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd520:	e59d01e4 	ldr	r0, [sp, #484]
  3bd524:	e28d1fb6 	add	r1, sp, #728	; 0x2d8
  3bd528:	e28d2fb7 	add	r2, sp, #732	; 0x2dc
  3bd52c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd530:	e3a0300e 	mov	r3, #14	; 0xe
  3bd534:	e58d30c8 	str	r3, [sp, #200]
  3bd538:	eb011ed8 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd53c:	e28d1e2d 	add	r1, sp, #720	; 0x2d0
  3bd540:	e28d2fb5 	add	r2, sp, #724	; 0x2d4
  3bd544:	e58d00cc 	str	r0, [sp, #204]
  3bd548:	e59d01e0 	ldr	r0, [sp, #480]
  3bd54c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd550:	eb011ed2 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd554:	e59f3884 	ldr	r3, [pc, #2180]	; 3bdde0 <_ZN14GSCashShopMenuC1Ev+0x104c>
  3bd558:	e28d10c8 	add	r1, sp, #200	; 0xc8
  3bd55c:	e5cd80d4 	strb	r8, [sp, #212]
  3bd560:	e5cd80d5 	strb	r8, [sp, #213]
  3bd564:	e7953003 	ldr	r3, [r5, r3]
  3bd568:	e58d30d8 	str	r3, [sp, #216]
  3bd56c:	e58d00d0 	str	r0, [sp, #208]
  3bd570:	e1a00006 	mov	r0, r6
  3bd574:	eb00e71f 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd578:	e59da0d0 	ldr	sl, [sp, #208]
  3bd57c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bd580:	e154000a 	cmp	r4, sl
  3bd584:	1a0003bb 	bne	3be478 <_ZN14GSCashShopMenuC1Ev+0x16e4>
  3bd588:	e59d80cc 	ldr	r8, [sp, #204]
  3bd58c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd590:	e1540008 	cmp	r4, r8
  3bd594:	1a0003ae 	bne	3be454 <_ZN14GSCashShopMenuC1Ev+0x16c0>
  3bd598:	e59d81e0 	ldr	r8, [sp, #480]
  3bd59c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd5a0:	e1540008 	cmp	r4, r8
  3bd5a4:	1a0003a1 	bne	3be430 <_ZN14GSCashShopMenuC1Ev+0x169c>
  3bd5a8:	e59d81e4 	ldr	r8, [sp, #484]
  3bd5ac:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd5b0:	e1540008 	cmp	r4, r8
  3bd5b4:	1a000394 	bne	3be40c <_ZN14GSCashShopMenuC1Ev+0x1678>
  3bd5b8:	e59f8824 	ldr	r8, [pc, #2084]	; 3bdde4 <_ZN14GSCashShopMenuC1Ev+0x1050>
  3bd5bc:	e28d2fef 	add	r2, sp, #956	; 0x3bc
  3bd5c0:	e28d0f77 	add	r0, sp, #476	; 0x1dc
  3bd5c4:	e3a0a000 	mov	sl, #0	; 0x0
  3bd5c8:	e08f8008 	add	r8, pc, r8
  3bd5cc:	e1a01008 	mov	r1, r8
  3bd5d0:	eb00de9c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd5d4:	e1a01008 	mov	r1, r8
  3bd5d8:	e28d2fee 	add	r2, sp, #952	; 0x3b8
  3bd5dc:	e28d0f76 	add	r0, sp, #472	; 0x1d8
  3bd5e0:	eb00de98 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd5e4:	e59d01dc 	ldr	r0, [sp, #476]
  3bd5e8:	e28d1fb2 	add	r1, sp, #712	; 0x2c8
  3bd5ec:	e28d2fb3 	add	r2, sp, #716	; 0x2cc
  3bd5f0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd5f4:	e3a03010 	mov	r3, #16	; 0x10
  3bd5f8:	e58d30b4 	str	r3, [sp, #180]
  3bd5fc:	eb011ea7 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd600:	e28d1d0b 	add	r1, sp, #704	; 0x2c0
  3bd604:	e28d2fb1 	add	r2, sp, #708	; 0x2c4
  3bd608:	e58d00b8 	str	r0, [sp, #184]
  3bd60c:	e59d01d8 	ldr	r0, [sp, #472]
  3bd610:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd614:	eb011ea1 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd618:	e59f37c8 	ldr	r3, [pc, #1992]	; 3bdde8 <_ZN14GSCashShopMenuC1Ev+0x1054>
  3bd61c:	e28d10b4 	add	r1, sp, #180	; 0xb4
  3bd620:	e5cda0c0 	strb	sl, [sp, #192]
  3bd624:	e5cda0c1 	strb	sl, [sp, #193]
  3bd628:	e7953003 	ldr	r3, [r5, r3]
  3bd62c:	e58d30c4 	str	r3, [sp, #196]
  3bd630:	e58d00bc 	str	r0, [sp, #188]
  3bd634:	e1a00006 	mov	r0, r6
  3bd638:	eb00e6ee 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd63c:	e59d80bc 	ldr	r8, [sp, #188]
  3bd640:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd644:	e1540008 	cmp	r4, r8
  3bd648:	1a000366 	bne	3be3e8 <_ZN14GSCashShopMenuC1Ev+0x1654>
  3bd64c:	e59d80b8 	ldr	r8, [sp, #184]
  3bd650:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd654:	e1540008 	cmp	r4, r8
  3bd658:	1a000359 	bne	3be3c4 <_ZN14GSCashShopMenuC1Ev+0x1630>
  3bd65c:	e59d81d8 	ldr	r8, [sp, #472]
  3bd660:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd664:	e1540008 	cmp	r4, r8
  3bd668:	1a00034c 	bne	3be3a0 <_ZN14GSCashShopMenuC1Ev+0x160c>
  3bd66c:	e59d81dc 	ldr	r8, [sp, #476]
  3bd670:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd674:	e1540008 	cmp	r4, r8
  3bd678:	1a00033f 	bne	3be37c <_ZN14GSCashShopMenuC1Ev+0x15e8>
  3bd67c:	e59f8768 	ldr	r8, [pc, #1896]	; 3bddec <_ZN14GSCashShopMenuC1Ev+0x1058>
  3bd680:	e28d2fed 	add	r2, sp, #948	; 0x3b4
  3bd684:	e28d0f75 	add	r0, sp, #468	; 0x1d4
  3bd688:	e3a0a000 	mov	sl, #0	; 0x0
  3bd68c:	e08f8008 	add	r8, pc, r8
  3bd690:	e1a01008 	mov	r1, r8
  3bd694:	eb00de6b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd698:	e1a01008 	mov	r1, r8
  3bd69c:	e28d2e3b 	add	r2, sp, #944	; 0x3b0
  3bd6a0:	e28d0e1d 	add	r0, sp, #464	; 0x1d0
  3bd6a4:	eb00de67 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd6a8:	e59d01d4 	ldr	r0, [sp, #468]
  3bd6ac:	e28d1fae 	add	r1, sp, #696	; 0x2b8
  3bd6b0:	e28d2faf 	add	r2, sp, #700	; 0x2bc
  3bd6b4:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd6b8:	e3a03011 	mov	r3, #17	; 0x11
  3bd6bc:	e58d30a0 	str	r3, [sp, #160]
  3bd6c0:	eb011e76 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd6c4:	e28d1e2b 	add	r1, sp, #688	; 0x2b0
  3bd6c8:	e28d2fad 	add	r2, sp, #692	; 0x2b4
  3bd6cc:	e58d00a4 	str	r0, [sp, #164]
  3bd6d0:	e59d01d0 	ldr	r0, [sp, #464]
  3bd6d4:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd6d8:	eb011e70 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd6dc:	e59f370c 	ldr	r3, [pc, #1804]	; 3bddf0 <_ZN14GSCashShopMenuC1Ev+0x105c>
  3bd6e0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  3bd6e4:	e5cda0ac 	strb	sl, [sp, #172]
  3bd6e8:	e5cda0ad 	strb	sl, [sp, #173]
  3bd6ec:	e7953003 	ldr	r3, [r5, r3]
  3bd6f0:	e58d30b0 	str	r3, [sp, #176]
  3bd6f4:	e58d00a8 	str	r0, [sp, #168]
  3bd6f8:	e1a00006 	mov	r0, r6
  3bd6fc:	eb00e6bd 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd700:	e59d80a8 	ldr	r8, [sp, #168]
  3bd704:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd708:	e1540008 	cmp	r4, r8
  3bd70c:	1a000311 	bne	3be358 <_ZN14GSCashShopMenuC1Ev+0x15c4>
  3bd710:	e59d80a4 	ldr	r8, [sp, #164]
  3bd714:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd718:	e1540008 	cmp	r4, r8
  3bd71c:	1a000304 	bne	3be334 <_ZN14GSCashShopMenuC1Ev+0x15a0>
  3bd720:	e59d81d0 	ldr	r8, [sp, #464]
  3bd724:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd728:	e1540008 	cmp	r4, r8
  3bd72c:	1a0002f7 	bne	3be310 <_ZN14GSCashShopMenuC1Ev+0x157c>
  3bd730:	e59d81d4 	ldr	r8, [sp, #468]
  3bd734:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd738:	e1540008 	cmp	r4, r8
  3bd73c:	1a0002ea 	bne	3be2ec <_ZN14GSCashShopMenuC1Ev+0x1558>
  3bd740:	e59f86ac 	ldr	r8, [pc, #1708]	; 3bddf4 <_ZN14GSCashShopMenuC1Ev+0x1060>
  3bd744:	e28d2feb 	add	r2, sp, #940	; 0x3ac
  3bd748:	e28d0f73 	add	r0, sp, #460	; 0x1cc
  3bd74c:	e3a0a000 	mov	sl, #0	; 0x0
  3bd750:	e08f8008 	add	r8, pc, r8
  3bd754:	e1a01008 	mov	r1, r8
  3bd758:	eb00de3a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd75c:	e1a01008 	mov	r1, r8
  3bd760:	e28d2fea 	add	r2, sp, #936	; 0x3a8
  3bd764:	e28d0f72 	add	r0, sp, #456	; 0x1c8
  3bd768:	eb00de36 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd76c:	e59d01cc 	ldr	r0, [sp, #460]
  3bd770:	e28d1faa 	add	r1, sp, #680	; 0x2a8
  3bd774:	e28d2fab 	add	r2, sp, #684	; 0x2ac
  3bd778:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd77c:	e3a03012 	mov	r3, #18	; 0x12
  3bd780:	e58d308c 	str	r3, [sp, #140]
  3bd784:	eb011e45 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd788:	e28d1e2a 	add	r1, sp, #672	; 0x2a0
  3bd78c:	e28d2fa9 	add	r2, sp, #676	; 0x2a4
  3bd790:	e58d0090 	str	r0, [sp, #144]
  3bd794:	e59d01c8 	ldr	r0, [sp, #456]
  3bd798:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd79c:	eb011e3f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd7a0:	e59f3650 	ldr	r3, [pc, #1616]	; 3bddf8 <_ZN14GSCashShopMenuC1Ev+0x1064>
  3bd7a4:	e28d108c 	add	r1, sp, #140	; 0x8c
  3bd7a8:	e5cda098 	strb	sl, [sp, #152]
  3bd7ac:	e5cda099 	strb	sl, [sp, #153]
  3bd7b0:	e7953003 	ldr	r3, [r5, r3]
  3bd7b4:	e58d309c 	str	r3, [sp, #156]
  3bd7b8:	e58d0094 	str	r0, [sp, #148]
  3bd7bc:	e1a00006 	mov	r0, r6
  3bd7c0:	eb00e68c 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd7c4:	e59d8094 	ldr	r8, [sp, #148]
  3bd7c8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd7cc:	e1540008 	cmp	r4, r8
  3bd7d0:	1a0002bc 	bne	3be2c8 <_ZN14GSCashShopMenuC1Ev+0x1534>
  3bd7d4:	e59d8090 	ldr	r8, [sp, #144]
  3bd7d8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd7dc:	e1540008 	cmp	r4, r8
  3bd7e0:	1a0002af 	bne	3be2a4 <_ZN14GSCashShopMenuC1Ev+0x1510>
  3bd7e4:	e59d81c8 	ldr	r8, [sp, #456]
  3bd7e8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd7ec:	e1540008 	cmp	r4, r8
  3bd7f0:	1a0002a2 	bne	3be280 <_ZN14GSCashShopMenuC1Ev+0x14ec>
  3bd7f4:	e59d81cc 	ldr	r8, [sp, #460]
  3bd7f8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd7fc:	e1540008 	cmp	r4, r8
  3bd800:	1a000295 	bne	3be25c <_ZN14GSCashShopMenuC1Ev+0x14c8>
  3bd804:	e59f85f0 	ldr	r8, [pc, #1520]	; 3bddfc <_ZN14GSCashShopMenuC1Ev+0x1068>
  3bd808:	e28d2fe9 	add	r2, sp, #932	; 0x3a4
  3bd80c:	e28d0f71 	add	r0, sp, #452	; 0x1c4
  3bd810:	e3a0a000 	mov	sl, #0	; 0x0
  3bd814:	e08f8008 	add	r8, pc, r8
  3bd818:	e1a01008 	mov	r1, r8
  3bd81c:	eb00de09 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd820:	e1a01008 	mov	r1, r8
  3bd824:	e28d2e3a 	add	r2, sp, #928	; 0x3a0
  3bd828:	e28d0d07 	add	r0, sp, #448	; 0x1c0
  3bd82c:	eb00de05 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd830:	e59d01c4 	ldr	r0, [sp, #452]
  3bd834:	e28d1fa6 	add	r1, sp, #664	; 0x298
  3bd838:	e28d2fa7 	add	r2, sp, #668	; 0x29c
  3bd83c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd840:	e3a03006 	mov	r3, #6	; 0x6
  3bd844:	e58d3078 	str	r3, [sp, #120]
  3bd848:	eb011e14 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd84c:	e28d1e29 	add	r1, sp, #656	; 0x290
  3bd850:	e28d2fa5 	add	r2, sp, #660	; 0x294
  3bd854:	e58d007c 	str	r0, [sp, #124]
  3bd858:	e59d01c0 	ldr	r0, [sp, #448]
  3bd85c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd860:	eb011e0e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd864:	e3a03001 	mov	r3, #1	; 0x1
  3bd868:	e5cd3084 	strb	r3, [sp, #132]
  3bd86c:	e28d1078 	add	r1, sp, #120	; 0x78
  3bd870:	e59f3588 	ldr	r3, [pc, #1416]	; 3bde00 <_ZN14GSCashShopMenuC1Ev+0x106c>
  3bd874:	e5cda085 	strb	sl, [sp, #133]
  3bd878:	e7953003 	ldr	r3, [r5, r3]
  3bd87c:	e58d3088 	str	r3, [sp, #136]
  3bd880:	e58d0080 	str	r0, [sp, #128]
  3bd884:	e1a00006 	mov	r0, r6
  3bd888:	eb00e65a 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd88c:	e59d8080 	ldr	r8, [sp, #128]
  3bd890:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd894:	e1540008 	cmp	r4, r8
  3bd898:	1a000266 	bne	3be238 <_ZN14GSCashShopMenuC1Ev+0x14a4>
  3bd89c:	e59d807c 	ldr	r8, [sp, #124]
  3bd8a0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd8a4:	e1540008 	cmp	r4, r8
  3bd8a8:	1a000259 	bne	3be214 <_ZN14GSCashShopMenuC1Ev+0x1480>
  3bd8ac:	e59d81c0 	ldr	r8, [sp, #448]
  3bd8b0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd8b4:	e1540008 	cmp	r4, r8
  3bd8b8:	1a00024c 	bne	3be1f0 <_ZN14GSCashShopMenuC1Ev+0x145c>
  3bd8bc:	e59d81c4 	ldr	r8, [sp, #452]
  3bd8c0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd8c4:	e1540008 	cmp	r4, r8
  3bd8c8:	1a00023f 	bne	3be1cc <_ZN14GSCashShopMenuC1Ev+0x1438>
  3bd8cc:	e59f1530 	ldr	r1, [pc, #1328]	; 3bde04 <_ZN14GSCashShopMenuC1Ev+0x1070>
  3bd8d0:	e28d2fe7 	add	r2, sp, #924	; 0x39c
  3bd8d4:	e28d0f6f 	add	r0, sp, #444	; 0x1bc
  3bd8d8:	e3a08000 	mov	r8, #0	; 0x0
  3bd8dc:	e08f1001 	add	r1, pc, r1
  3bd8e0:	eb00ddd8 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd8e4:	e59f151c 	ldr	r1, [pc, #1308]	; 3bde08 <_ZN14GSCashShopMenuC1Ev+0x1074>
  3bd8e8:	e28d2fe6 	add	r2, sp, #920	; 0x398
  3bd8ec:	e28d0f6e 	add	r0, sp, #440	; 0x1b8
  3bd8f0:	e08f1001 	add	r1, pc, r1
  3bd8f4:	eb00ddd3 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd8f8:	e59d01bc 	ldr	r0, [sp, #444]
  3bd8fc:	e28d1fa2 	add	r1, sp, #648	; 0x288
  3bd900:	e28d2fa3 	add	r2, sp, #652	; 0x28c
  3bd904:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd908:	e3a03007 	mov	r3, #7	; 0x7
  3bd90c:	e58d3064 	str	r3, [sp, #100]
  3bd910:	eb011de2 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd914:	e28d1d0a 	add	r1, sp, #640	; 0x280
  3bd918:	e28d2fa1 	add	r2, sp, #644	; 0x284
  3bd91c:	e58d0068 	str	r0, [sp, #104]
  3bd920:	e59d01b8 	ldr	r0, [sp, #440]
  3bd924:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd928:	eb011ddc 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd92c:	e3a03001 	mov	r3, #1	; 0x1
  3bd930:	e5cd3070 	strb	r3, [sp, #112]
  3bd934:	e28d1064 	add	r1, sp, #100	; 0x64
  3bd938:	e59f34cc 	ldr	r3, [pc, #1228]	; 3bde0c <_ZN14GSCashShopMenuC1Ev+0x1078>
  3bd93c:	e5cd8071 	strb	r8, [sp, #113]
  3bd940:	e7953003 	ldr	r3, [r5, r3]
  3bd944:	e58d3074 	str	r3, [sp, #116]
  3bd948:	e58d006c 	str	r0, [sp, #108]
  3bd94c:	e1a00006 	mov	r0, r6
  3bd950:	eb00e628 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bd954:	e59da06c 	ldr	sl, [sp, #108]
  3bd958:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bd95c:	e154000a 	cmp	r4, sl
  3bd960:	1a000210 	bne	3be1a8 <_ZN14GSCashShopMenuC1Ev+0x1414>
  3bd964:	e59d8068 	ldr	r8, [sp, #104]
  3bd968:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd96c:	e1540008 	cmp	r4, r8
  3bd970:	1a000203 	bne	3be184 <_ZN14GSCashShopMenuC1Ev+0x13f0>
  3bd974:	e59d81b8 	ldr	r8, [sp, #440]
  3bd978:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd97c:	e1540008 	cmp	r4, r8
  3bd980:	1a0001f6 	bne	3be160 <_ZN14GSCashShopMenuC1Ev+0x13cc>
  3bd984:	e59d81bc 	ldr	r8, [sp, #444]
  3bd988:	e248800c 	sub	r8, r8, #12	; 0xc
  3bd98c:	e1540008 	cmp	r4, r8
  3bd990:	1a0001e9 	bne	3be13c <_ZN14GSCashShopMenuC1Ev+0x13a8>
  3bd994:	e59f8474 	ldr	r8, [pc, #1140]	; 3bde10 <_ZN14GSCashShopMenuC1Ev+0x107c>
  3bd998:	e28d2fe5 	add	r2, sp, #916	; 0x394
  3bd99c:	e28d0f6d 	add	r0, sp, #436	; 0x1b4
  3bd9a0:	e3a0a000 	mov	sl, #0	; 0x0
  3bd9a4:	e08f8008 	add	r8, pc, r8
  3bd9a8:	e1a01008 	mov	r1, r8
  3bd9ac:	eb00dda5 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd9b0:	e1a01008 	mov	r1, r8
  3bd9b4:	e28d2e39 	add	r2, sp, #912	; 0x390
  3bd9b8:	e28d0e1b 	add	r0, sp, #432	; 0x1b0
  3bd9bc:	eb00dda1 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bd9c0:	e59d01b4 	ldr	r0, [sp, #436]
  3bd9c4:	e28d1f9e 	add	r1, sp, #632	; 0x278
  3bd9c8:	e28d2f9f 	add	r2, sp, #636	; 0x27c
  3bd9cc:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd9d0:	e3a0300a 	mov	r3, #10	; 0xa
  3bd9d4:	e58d3050 	str	r3, [sp, #80]
  3bd9d8:	eb011db0 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd9dc:	e28d1e27 	add	r1, sp, #624	; 0x270
  3bd9e0:	e28d2f9d 	add	r2, sp, #628	; 0x274
  3bd9e4:	e58d0054 	str	r0, [sp, #84]
  3bd9e8:	e59d01b0 	ldr	r0, [sp, #432]
  3bd9ec:	e240000c 	sub	r0, r0, #12	; 0xc
  3bd9f0:	eb011daa 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bd9f4:	e59f3418 	ldr	r3, [pc, #1048]	; 3bde14 <_ZN14GSCashShopMenuC1Ev+0x1080>
  3bd9f8:	e28d1050 	add	r1, sp, #80	; 0x50
  3bd9fc:	e5cda05c 	strb	sl, [sp, #92]
  3bda00:	e5cda05d 	strb	sl, [sp, #93]
  3bda04:	e7953003 	ldr	r3, [r5, r3]
  3bda08:	e58d3060 	str	r3, [sp, #96]
  3bda0c:	e58d0058 	str	r0, [sp, #88]
  3bda10:	e1a00006 	mov	r0, r6
  3bda14:	eb00e5f7 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bda18:	e59d8058 	ldr	r8, [sp, #88]
  3bda1c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bda20:	e1540008 	cmp	r4, r8
  3bda24:	1a0001bb 	bne	3be118 <_ZN14GSCashShopMenuC1Ev+0x1384>
  3bda28:	e59d8054 	ldr	r8, [sp, #84]
  3bda2c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bda30:	e1540008 	cmp	r4, r8
  3bda34:	1a0001ae 	bne	3be0f4 <_ZN14GSCashShopMenuC1Ev+0x1360>
  3bda38:	e59d81b0 	ldr	r8, [sp, #432]
  3bda3c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bda40:	e1540008 	cmp	r4, r8
  3bda44:	1a0001a1 	bne	3be0d0 <_ZN14GSCashShopMenuC1Ev+0x133c>
  3bda48:	e59d81b4 	ldr	r8, [sp, #436]
  3bda4c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bda50:	e1540008 	cmp	r4, r8
  3bda54:	1a000194 	bne	3be0ac <_ZN14GSCashShopMenuC1Ev+0x1318>
  3bda58:	e59f83b8 	ldr	r8, [pc, #952]	; 3bde18 <_ZN14GSCashShopMenuC1Ev+0x1084>
  3bda5c:	e28d2fe3 	add	r2, sp, #908	; 0x38c
  3bda60:	e28d0f6b 	add	r0, sp, #428	; 0x1ac
  3bda64:	e3a0a000 	mov	sl, #0	; 0x0
  3bda68:	e08f8008 	add	r8, pc, r8
  3bda6c:	e1a01008 	mov	r1, r8
  3bda70:	eb00dd74 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bda74:	e1a01008 	mov	r1, r8
  3bda78:	e28d2fe2 	add	r2, sp, #904	; 0x388
  3bda7c:	e28d0f6a 	add	r0, sp, #424	; 0x1a8
  3bda80:	eb00dd70 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bda84:	e59d01ac 	ldr	r0, [sp, #428]
  3bda88:	e28d1f9a 	add	r1, sp, #616	; 0x268
  3bda8c:	e28d2f9b 	add	r2, sp, #620	; 0x26c
  3bda90:	e240000c 	sub	r0, r0, #12	; 0xc
  3bda94:	e3a0300b 	mov	r3, #11	; 0xb
  3bda98:	e58d303c 	str	r3, [sp, #60]
  3bda9c:	eb011d7f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdaa0:	e28d1e26 	add	r1, sp, #608	; 0x260
  3bdaa4:	e28d2f99 	add	r2, sp, #612	; 0x264
  3bdaa8:	e58d0040 	str	r0, [sp, #64]
  3bdaac:	e59d01a8 	ldr	r0, [sp, #424]
  3bdab0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdab4:	eb011d79 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdab8:	e59f335c 	ldr	r3, [pc, #860]	; 3bde1c <_ZN14GSCashShopMenuC1Ev+0x1088>
  3bdabc:	e28d103c 	add	r1, sp, #60	; 0x3c
  3bdac0:	e5cda048 	strb	sl, [sp, #72]
  3bdac4:	e5cda049 	strb	sl, [sp, #73]
  3bdac8:	e7953003 	ldr	r3, [r5, r3]
  3bdacc:	e58d304c 	str	r3, [sp, #76]
  3bdad0:	e58d0044 	str	r0, [sp, #68]
  3bdad4:	e1a00006 	mov	r0, r6
  3bdad8:	eb00e5c6 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bdadc:	e59d8044 	ldr	r8, [sp, #68]
  3bdae0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdae4:	e1540008 	cmp	r4, r8
  3bdae8:	1a000166 	bne	3be088 <_ZN14GSCashShopMenuC1Ev+0x12f4>
  3bdaec:	e59d8040 	ldr	r8, [sp, #64]
  3bdaf0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdaf4:	e1540008 	cmp	r4, r8
  3bdaf8:	1a000159 	bne	3be064 <_ZN14GSCashShopMenuC1Ev+0x12d0>
  3bdafc:	e59d81a8 	ldr	r8, [sp, #424]
  3bdb00:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdb04:	e1540008 	cmp	r4, r8
  3bdb08:	1a00014c 	bne	3be040 <_ZN14GSCashShopMenuC1Ev+0x12ac>
  3bdb0c:	e59d81ac 	ldr	r8, [sp, #428]
  3bdb10:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdb14:	e1540008 	cmp	r4, r8
  3bdb18:	1a00013f 	bne	3be01c <_ZN14GSCashShopMenuC1Ev+0x1288>
  3bdb1c:	e59f12fc 	ldr	r1, [pc, #764]	; 3bde20 <_ZN14GSCashShopMenuC1Ev+0x108c>
  3bdb20:	e28d2fe1 	add	r2, sp, #900	; 0x384
  3bdb24:	e28d0f69 	add	r0, sp, #420	; 0x1a4
  3bdb28:	e3a08000 	mov	r8, #0	; 0x0
  3bdb2c:	e08f1001 	add	r1, pc, r1
  3bdb30:	eb00dd44 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bdb34:	e59f12e8 	ldr	r1, [pc, #744]	; 3bde24 <_ZN14GSCashShopMenuC1Ev+0x1090>
  3bdb38:	e28d2d0e 	add	r2, sp, #896	; 0x380
  3bdb3c:	e28d0e1a 	add	r0, sp, #416	; 0x1a0
  3bdb40:	e08f1001 	add	r1, pc, r1
  3bdb44:	eb00dd3f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bdb48:	e59d01a4 	ldr	r0, [sp, #420]
  3bdb4c:	e28d1f96 	add	r1, sp, #600	; 0x258
  3bdb50:	e28d2f97 	add	r2, sp, #604	; 0x25c
  3bdb54:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdb58:	e3a0300f 	mov	r3, #15	; 0xf
  3bdb5c:	e58d3028 	str	r3, [sp, #40]
  3bdb60:	eb011d4e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdb64:	e28d1e25 	add	r1, sp, #592	; 0x250
  3bdb68:	e28d2f95 	add	r2, sp, #596	; 0x254
  3bdb6c:	e58d002c 	str	r0, [sp, #44]
  3bdb70:	e59d01a0 	ldr	r0, [sp, #416]
  3bdb74:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdb78:	eb011d48 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdb7c:	e59f32a4 	ldr	r3, [pc, #676]	; 3bde28 <_ZN14GSCashShopMenuC1Ev+0x1094>
  3bdb80:	e28d1028 	add	r1, sp, #40	; 0x28
  3bdb84:	e5cd8034 	strb	r8, [sp, #52]
  3bdb88:	e5cd8035 	strb	r8, [sp, #53]
  3bdb8c:	e7953003 	ldr	r3, [r5, r3]
  3bdb90:	e58d3038 	str	r3, [sp, #56]
  3bdb94:	e58d0030 	str	r0, [sp, #48]
  3bdb98:	e1a00006 	mov	r0, r6
  3bdb9c:	eb00e595 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bdba0:	e59da030 	ldr	sl, [sp, #48]
  3bdba4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bdba8:	e154000a 	cmp	r4, sl
  3bdbac:	1a000111 	bne	3bdff8 <_ZN14GSCashShopMenuC1Ev+0x1264>
  3bdbb0:	e59d802c 	ldr	r8, [sp, #44]
  3bdbb4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdbb8:	e1540008 	cmp	r4, r8
  3bdbbc:	1a000104 	bne	3bdfd4 <_ZN14GSCashShopMenuC1Ev+0x1240>
  3bdbc0:	e59d81a0 	ldr	r8, [sp, #416]
  3bdbc4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdbc8:	e1540008 	cmp	r4, r8
  3bdbcc:	1a0000f7 	bne	3bdfb0 <_ZN14GSCashShopMenuC1Ev+0x121c>
  3bdbd0:	e59d81a4 	ldr	r8, [sp, #420]
  3bdbd4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdbd8:	e1540008 	cmp	r4, r8
  3bdbdc:	1a0000ea 	bne	3bdf8c <_ZN14GSCashShopMenuC1Ev+0x11f8>
  3bdbe0:	e59f8244 	ldr	r8, [pc, #580]	; 3bde2c <_ZN14GSCashShopMenuC1Ev+0x1098>
  3bdbe4:	e28d2fdf 	add	r2, sp, #892	; 0x37c
  3bdbe8:	e28d0f67 	add	r0, sp, #412	; 0x19c
  3bdbec:	e3a0a000 	mov	sl, #0	; 0x0
  3bdbf0:	e08f8008 	add	r8, pc, r8
  3bdbf4:	e1a01008 	mov	r1, r8
  3bdbf8:	eb00dd12 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bdbfc:	e1a01008 	mov	r1, r8
  3bdc00:	e28d2fde 	add	r2, sp, #888	; 0x378
  3bdc04:	e28d0f66 	add	r0, sp, #408	; 0x198
  3bdc08:	eb00dd0e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bdc0c:	e59d019c 	ldr	r0, [sp, #412]
  3bdc10:	e28d1f92 	add	r1, sp, #584	; 0x248
  3bdc14:	e28d2f93 	add	r2, sp, #588	; 0x24c
  3bdc18:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdc1c:	e3a03013 	mov	r3, #19	; 0x13
  3bdc20:	e58d3014 	str	r3, [sp, #20]
  3bdc24:	eb011d1d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdc28:	e28d1d09 	add	r1, sp, #576	; 0x240
  3bdc2c:	e28d2f91 	add	r2, sp, #580	; 0x244
  3bdc30:	e58d0018 	str	r0, [sp, #24]
  3bdc34:	e59d0198 	ldr	r0, [sp, #408]
  3bdc38:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdc3c:	eb011d17 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdc40:	e59f31e8 	ldr	r3, [pc, #488]	; 3bde30 <_ZN14GSCashShopMenuC1Ev+0x109c>
  3bdc44:	e28d1014 	add	r1, sp, #20	; 0x14
  3bdc48:	e5cda020 	strb	sl, [sp, #32]
  3bdc4c:	e5cda021 	strb	sl, [sp, #33]
  3bdc50:	e7953003 	ldr	r3, [r5, r3]
  3bdc54:	e58d3024 	str	r3, [sp, #36]
  3bdc58:	e58d001c 	str	r0, [sp, #28]
  3bdc5c:	e1a00006 	mov	r0, r6
  3bdc60:	eb00e564 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bdc64:	e59d801c 	ldr	r8, [sp, #28]
  3bdc68:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdc6c:	e1540008 	cmp	r4, r8
  3bdc70:	1a0000bc 	bne	3bdf68 <_ZN14GSCashShopMenuC1Ev+0x11d4>
  3bdc74:	e59d8018 	ldr	r8, [sp, #24]
  3bdc78:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdc7c:	e1540008 	cmp	r4, r8
  3bdc80:	1a0000af 	bne	3bdf44 <_ZN14GSCashShopMenuC1Ev+0x11b0>
  3bdc84:	e59d8198 	ldr	r8, [sp, #408]
  3bdc88:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdc8c:	e1540008 	cmp	r4, r8
  3bdc90:	1a0000a2 	bne	3bdf20 <_ZN14GSCashShopMenuC1Ev+0x118c>
  3bdc94:	e59d819c 	ldr	r8, [sp, #412]
  3bdc98:	e248800c 	sub	r8, r8, #12	; 0xc
  3bdc9c:	e1540008 	cmp	r4, r8
  3bdca0:	1a000095 	bne	3bdefc <_ZN14GSCashShopMenuC1Ev+0x1168>
  3bdca4:	e59f8188 	ldr	r8, [pc, #392]	; 3bde34 <_ZN14GSCashShopMenuC1Ev+0x10a0>
  3bdca8:	e28d2fdd 	add	r2, sp, #884	; 0x374
  3bdcac:	e28d0f65 	add	r0, sp, #404	; 0x194
  3bdcb0:	e3a0a000 	mov	sl, #0	; 0x0
  3bdcb4:	e08f8008 	add	r8, pc, r8
  3bdcb8:	e1a01008 	mov	r1, r8
  3bdcbc:	eb00dce1 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bdcc0:	e1a01008 	mov	r1, r8
  3bdcc4:	e28d2e37 	add	r2, sp, #880	; 0x370
  3bdcc8:	e28d0e19 	add	r0, sp, #400	; 0x190
  3bdccc:	eb00dcdd 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bdcd0:	e59d0194 	ldr	r0, [sp, #404]
  3bdcd4:	e28d1f8e 	add	r1, sp, #568	; 0x238
  3bdcd8:	e28d2f8f 	add	r2, sp, #572	; 0x23c
  3bdcdc:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdce0:	e3a03014 	mov	r3, #20	; 0x14
  3bdce4:	e58d3000 	str	r3, [sp]
  3bdce8:	eb011cec 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdcec:	e28d1e23 	add	r1, sp, #560	; 0x230
  3bdcf0:	e28d2f8d 	add	r2, sp, #564	; 0x234
  3bdcf4:	e58d0004 	str	r0, [sp, #4]
  3bdcf8:	e59d0190 	ldr	r0, [sp, #400]
  3bdcfc:	e240000c 	sub	r0, r0, #12	; 0xc
  3bdd00:	eb011ce6 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bdd04:	e59f312c 	ldr	r3, [pc, #300]	; 3bde38 <_ZN14GSCashShopMenuC1Ev+0x10a4>
  3bdd08:	e1a0100d 	mov	r1, sp
  3bdd0c:	e5cda00c 	strb	sl, [sp, #12]
  3bdd10:	e5cda00d 	strb	sl, [sp, #13]
  3bdd14:	e7953003 	ldr	r3, [r5, r3]
  3bdd18:	e58d3010 	str	r3, [sp, #16]
  3bdd1c:	e58d0008 	str	r0, [sp, #8]
  3bdd20:	e1a00006 	mov	r0, r6
  3bdd24:	eb00e533 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bdd28:	e59d5008 	ldr	r5, [sp, #8]
  3bdd2c:	e245500c 	sub	r5, r5, #12	; 0xc
  3bdd30:	e1540005 	cmp	r4, r5
  3bdd34:	1a000067 	bne	3bded8 <_ZN14GSCashShopMenuC1Ev+0x1144>
  3bdd38:	e59d5004 	ldr	r5, [sp, #4]
  3bdd3c:	e245500c 	sub	r5, r5, #12	; 0xc
  3bdd40:	e1540005 	cmp	r4, r5
  3bdd44:	1a00005a 	bne	3bdeb4 <_ZN14GSCashShopMenuC1Ev+0x1120>
  3bdd48:	e59d5190 	ldr	r5, [sp, #400]
  3bdd4c:	e245500c 	sub	r5, r5, #12	; 0xc
  3bdd50:	e1540005 	cmp	r4, r5
  3bdd54:	1a00004d 	bne	3bde90 <_ZN14GSCashShopMenuC1Ev+0x10fc>
  3bdd58:	e59d5194 	ldr	r5, [sp, #404]
  3bdd5c:	e245500c 	sub	r5, r5, #12	; 0xc
  3bdd60:	e1540005 	cmp	r4, r5
  3bdd64:	1a000040 	bne	3bde6c <_ZN14GSCashShopMenuC1Ev+0x10d8>
  3bdd68:	ea000033 	b	3bde3c <_ZN14GSCashShopMenuC1Ev+0x10a8>
  3bdd6c:	00ac8700 	.word	0x00ac8700
  3bdd70:	00003e4c 	.word	0x00003e4c
  3bdd74:	00001cbc 	.word	0x00001cbc
  3bdd78:	00003ee8 	.word	0x00003ee8
  3bdd7c:	009705a8 	.word	0x009705a8
  3bdd80:	00970578 	.word	0x00970578
  3bdd84:	00001278 	.word	0x00001278
  3bdd88:	000041b8 	.word	0x000041b8
  3bdd8c:	009704d4 	.word	0x009704d4
  3bdd90:	00003b10 	.word	0x00003b10
  3bdd94:	0097041c 	.word	0x0097041c
  3bdd98:	00003244 	.word	0x00003244
  3bdd9c:	00970364 	.word	0x00970364
  3bdda0:	0097035c 	.word	0x0097035c
  3bdda4:	000018bc 	.word	0x000018bc
  3bdda8:	009702c0 	.word	0x009702c0
  3bddac:	009702b8 	.word	0x009702b8
  3bddb0:	00001e10 	.word	0x00001e10
  3bddb4:	0097021c 	.word	0x0097021c
  3bddb8:	00002be0 	.word	0x00002be0
  3bddbc:	00970170 	.word	0x00970170
  3bddc0:	00004708 	.word	0x00004708
  3bddc4:	009700c4 	.word	0x009700c4
  3bddc8:	000018b0 	.word	0x000018b0
  3bddcc:	00970018 	.word	0x00970018
  3bddd0:	00970010 	.word	0x00970010
  3bddd4:	000022ac 	.word	0x000022ac
  3bddd8:	0096ff78 	.word	0x0096ff78
  3bdddc:	0096ff70 	.word	0x0096ff70
  3bdde0:	00003fbc 	.word	0x00003fbc
  3bdde4:	0096fed4 	.word	0x0096fed4
  3bdde8:	00002c44 	.word	0x00002c44
  3bddec:	0096fe28 	.word	0x0096fe28
  3bddf0:	00003000 	.word	0x00003000
  3bddf4:	0096fd78 	.word	0x0096fd78
  3bddf8:	000041f4 	.word	0x000041f4
  3bddfc:	0096fcc4 	.word	0x0096fcc4
  3bde00:	00000b7c 	.word	0x00000b7c
  3bde04:	0096fc0c 	.word	0x0096fc0c
  3bde08:	0096fc08 	.word	0x0096fc08
  3bde0c:	00003918 	.word	0x00003918
  3bde10:	0096fb74 	.word	0x0096fb74
  3bde14:	00003dc0 	.word	0x00003dc0
  3bde18:	0096fac8 	.word	0x0096fac8
  3bde1c:	00001368 	.word	0x00001368
  3bde20:	0096fa1c 	.word	0x0096fa1c
  3bde24:	0096fa1c 	.word	0x0096fa1c
  3bde28:	00001e68 	.word	0x00001e68
  3bde2c:	0096f990 	.word	0x0096f990
  3bde30:	00002cfc 	.word	0x00002cfc
  3bde34:	0096f8dc 	.word	0x0096f8dc
  3bde38:	00003ca4 	.word	0x00003ca4
  3bde3c:	e1a00007 	mov	r0, r7
  3bde40:	e28dde41 	add	sp, sp, #1040	; 0x410
  3bde44:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3bde48:	e28a0008 	add	r0, sl, #8	; 0x8
  3bde4c:	e3e01000 	mvn	r1, #0	; 0x0
  3bde50:	eb231822 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bde54:	e1500008 	cmp	r0, r8
  3bde58:	cafffc0f 	bgt	3bce9c <_ZN14GSCashShopMenuC1Ev+0x108>
  3bde5c:	e1a0000a 	mov	r0, sl
  3bde60:	e1a01008 	mov	r1, r8
  3bde64:	ebff3945 	bl	38c380 <_Z10CustomFreePvi>
  3bde68:	eafffc0b 	b	3bce9c <_ZN14GSCashShopMenuC1Ev+0x108>
  3bde6c:	e2850008 	add	r0, r5, #8	; 0x8
  3bde70:	e3e01000 	mvn	r1, #0	; 0x0
  3bde74:	eb231819 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bde78:	e3500000 	cmp	r0, #0	; 0x0
  3bde7c:	caffffee 	bgt	3bde3c <_ZN14GSCashShopMenuC1Ev+0x10a8>
  3bde80:	e1a00005 	mov	r0, r5
  3bde84:	e3a01000 	mov	r1, #0	; 0x0
  3bde88:	ebff393c 	bl	38c380 <_Z10CustomFreePvi>
  3bde8c:	eaffffea 	b	3bde3c <_ZN14GSCashShopMenuC1Ev+0x10a8>
  3bde90:	e2850008 	add	r0, r5, #8	; 0x8
  3bde94:	e3e01000 	mvn	r1, #0	; 0x0
  3bde98:	eb231810 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bde9c:	e3500000 	cmp	r0, #0	; 0x0
  3bdea0:	caffffac 	bgt	3bdd58 <_ZN14GSCashShopMenuC1Ev+0xfc4>
  3bdea4:	e1a00005 	mov	r0, r5
  3bdea8:	e3a01000 	mov	r1, #0	; 0x0
  3bdeac:	ebff3933 	bl	38c380 <_Z10CustomFreePvi>
  3bdeb0:	eaffffa8 	b	3bdd58 <_ZN14GSCashShopMenuC1Ev+0xfc4>
  3bdeb4:	e2850008 	add	r0, r5, #8	; 0x8
  3bdeb8:	e3e01000 	mvn	r1, #0	; 0x0
  3bdebc:	eb231807 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdec0:	e3500000 	cmp	r0, #0	; 0x0
  3bdec4:	caffff9f 	bgt	3bdd48 <_ZN14GSCashShopMenuC1Ev+0xfb4>
  3bdec8:	e1a00005 	mov	r0, r5
  3bdecc:	e3a01000 	mov	r1, #0	; 0x0
  3bded0:	ebff392a 	bl	38c380 <_Z10CustomFreePvi>
  3bded4:	eaffff9b 	b	3bdd48 <_ZN14GSCashShopMenuC1Ev+0xfb4>
  3bded8:	e2850008 	add	r0, r5, #8	; 0x8
  3bdedc:	e3e01000 	mvn	r1, #0	; 0x0
  3bdee0:	eb2317fe 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdee4:	e150000a 	cmp	r0, sl
  3bdee8:	caffff92 	bgt	3bdd38 <_ZN14GSCashShopMenuC1Ev+0xfa4>
  3bdeec:	e1a00005 	mov	r0, r5
  3bdef0:	e1a0100a 	mov	r1, sl
  3bdef4:	ebff3921 	bl	38c380 <_Z10CustomFreePvi>
  3bdef8:	eaffff8e 	b	3bdd38 <_ZN14GSCashShopMenuC1Ev+0xfa4>
  3bdefc:	e2880008 	add	r0, r8, #8	; 0x8
  3bdf00:	e3e01000 	mvn	r1, #0	; 0x0
  3bdf04:	eb2317f5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdf08:	e3500000 	cmp	r0, #0	; 0x0
  3bdf0c:	caffff64 	bgt	3bdca4 <_ZN14GSCashShopMenuC1Ev+0xf10>
  3bdf10:	e1a00008 	mov	r0, r8
  3bdf14:	e3a01000 	mov	r1, #0	; 0x0
  3bdf18:	ebff3918 	bl	38c380 <_Z10CustomFreePvi>
  3bdf1c:	eaffff60 	b	3bdca4 <_ZN14GSCashShopMenuC1Ev+0xf10>
  3bdf20:	e2880008 	add	r0, r8, #8	; 0x8
  3bdf24:	e3e01000 	mvn	r1, #0	; 0x0
  3bdf28:	eb2317ec 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdf2c:	e3500000 	cmp	r0, #0	; 0x0
  3bdf30:	caffff57 	bgt	3bdc94 <_ZN14GSCashShopMenuC1Ev+0xf00>
  3bdf34:	e1a00008 	mov	r0, r8
  3bdf38:	e3a01000 	mov	r1, #0	; 0x0
  3bdf3c:	ebff390f 	bl	38c380 <_Z10CustomFreePvi>
  3bdf40:	eaffff53 	b	3bdc94 <_ZN14GSCashShopMenuC1Ev+0xf00>
  3bdf44:	e2880008 	add	r0, r8, #8	; 0x8
  3bdf48:	e3e01000 	mvn	r1, #0	; 0x0
  3bdf4c:	eb2317e3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdf50:	e3500000 	cmp	r0, #0	; 0x0
  3bdf54:	caffff4a 	bgt	3bdc84 <_ZN14GSCashShopMenuC1Ev+0xef0>
  3bdf58:	e1a00008 	mov	r0, r8
  3bdf5c:	e3a01000 	mov	r1, #0	; 0x0
  3bdf60:	ebff3906 	bl	38c380 <_Z10CustomFreePvi>
  3bdf64:	eaffff46 	b	3bdc84 <_ZN14GSCashShopMenuC1Ev+0xef0>
  3bdf68:	e2880008 	add	r0, r8, #8	; 0x8
  3bdf6c:	e3e01000 	mvn	r1, #0	; 0x0
  3bdf70:	eb2317da 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdf74:	e150000a 	cmp	r0, sl
  3bdf78:	caffff3d 	bgt	3bdc74 <_ZN14GSCashShopMenuC1Ev+0xee0>
  3bdf7c:	e1a00008 	mov	r0, r8
  3bdf80:	e1a0100a 	mov	r1, sl
  3bdf84:	ebff38fd 	bl	38c380 <_Z10CustomFreePvi>
  3bdf88:	eaffff39 	b	3bdc74 <_ZN14GSCashShopMenuC1Ev+0xee0>
  3bdf8c:	e2880008 	add	r0, r8, #8	; 0x8
  3bdf90:	e3e01000 	mvn	r1, #0	; 0x0
  3bdf94:	eb2317d1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdf98:	e3500000 	cmp	r0, #0	; 0x0
  3bdf9c:	caffff0f 	bgt	3bdbe0 <_ZN14GSCashShopMenuC1Ev+0xe4c>
  3bdfa0:	e1a00008 	mov	r0, r8
  3bdfa4:	e3a01000 	mov	r1, #0	; 0x0
  3bdfa8:	ebff38f4 	bl	38c380 <_Z10CustomFreePvi>
  3bdfac:	eaffff0b 	b	3bdbe0 <_ZN14GSCashShopMenuC1Ev+0xe4c>
  3bdfb0:	e2880008 	add	r0, r8, #8	; 0x8
  3bdfb4:	e3e01000 	mvn	r1, #0	; 0x0
  3bdfb8:	eb2317c8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdfbc:	e3500000 	cmp	r0, #0	; 0x0
  3bdfc0:	caffff02 	bgt	3bdbd0 <_ZN14GSCashShopMenuC1Ev+0xe3c>
  3bdfc4:	e1a00008 	mov	r0, r8
  3bdfc8:	e3a01000 	mov	r1, #0	; 0x0
  3bdfcc:	ebff38eb 	bl	38c380 <_Z10CustomFreePvi>
  3bdfd0:	eafffefe 	b	3bdbd0 <_ZN14GSCashShopMenuC1Ev+0xe3c>
  3bdfd4:	e2880008 	add	r0, r8, #8	; 0x8
  3bdfd8:	e3e01000 	mvn	r1, #0	; 0x0
  3bdfdc:	eb2317bf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bdfe0:	e3500000 	cmp	r0, #0	; 0x0
  3bdfe4:	cafffef5 	bgt	3bdbc0 <_ZN14GSCashShopMenuC1Ev+0xe2c>
  3bdfe8:	e1a00008 	mov	r0, r8
  3bdfec:	e3a01000 	mov	r1, #0	; 0x0
  3bdff0:	ebff38e2 	bl	38c380 <_Z10CustomFreePvi>
  3bdff4:	eafffef1 	b	3bdbc0 <_ZN14GSCashShopMenuC1Ev+0xe2c>
  3bdff8:	e28a0008 	add	r0, sl, #8	; 0x8
  3bdffc:	e3e01000 	mvn	r1, #0	; 0x0
  3be000:	eb2317b6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be004:	e1500008 	cmp	r0, r8
  3be008:	cafffee8 	bgt	3bdbb0 <_ZN14GSCashShopMenuC1Ev+0xe1c>
  3be00c:	e1a0000a 	mov	r0, sl
  3be010:	e1a01008 	mov	r1, r8
  3be014:	ebff38d9 	bl	38c380 <_Z10CustomFreePvi>
  3be018:	eafffee4 	b	3bdbb0 <_ZN14GSCashShopMenuC1Ev+0xe1c>
  3be01c:	e2880008 	add	r0, r8, #8	; 0x8
  3be020:	e3e01000 	mvn	r1, #0	; 0x0
  3be024:	eb2317ad 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be028:	e3500000 	cmp	r0, #0	; 0x0
  3be02c:	cafffeba 	bgt	3bdb1c <_ZN14GSCashShopMenuC1Ev+0xd88>
  3be030:	e1a00008 	mov	r0, r8
  3be034:	e3a01000 	mov	r1, #0	; 0x0
  3be038:	ebff38d0 	bl	38c380 <_Z10CustomFreePvi>
  3be03c:	eafffeb6 	b	3bdb1c <_ZN14GSCashShopMenuC1Ev+0xd88>
  3be040:	e2880008 	add	r0, r8, #8	; 0x8
  3be044:	e3e01000 	mvn	r1, #0	; 0x0
  3be048:	eb2317a4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be04c:	e3500000 	cmp	r0, #0	; 0x0
  3be050:	cafffead 	bgt	3bdb0c <_ZN14GSCashShopMenuC1Ev+0xd78>
  3be054:	e1a00008 	mov	r0, r8
  3be058:	e3a01000 	mov	r1, #0	; 0x0
  3be05c:	ebff38c7 	bl	38c380 <_Z10CustomFreePvi>
  3be060:	eafffea9 	b	3bdb0c <_ZN14GSCashShopMenuC1Ev+0xd78>
  3be064:	e2880008 	add	r0, r8, #8	; 0x8
  3be068:	e3e01000 	mvn	r1, #0	; 0x0
  3be06c:	eb23179b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be070:	e3500000 	cmp	r0, #0	; 0x0
  3be074:	cafffea0 	bgt	3bdafc <_ZN14GSCashShopMenuC1Ev+0xd68>
  3be078:	e1a00008 	mov	r0, r8
  3be07c:	e3a01000 	mov	r1, #0	; 0x0
  3be080:	ebff38be 	bl	38c380 <_Z10CustomFreePvi>
  3be084:	eafffe9c 	b	3bdafc <_ZN14GSCashShopMenuC1Ev+0xd68>
  3be088:	e2880008 	add	r0, r8, #8	; 0x8
  3be08c:	e3e01000 	mvn	r1, #0	; 0x0
  3be090:	eb231792 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be094:	e150000a 	cmp	r0, sl
  3be098:	cafffe93 	bgt	3bdaec <_ZN14GSCashShopMenuC1Ev+0xd58>
  3be09c:	e1a00008 	mov	r0, r8
  3be0a0:	e1a0100a 	mov	r1, sl
  3be0a4:	ebff38b5 	bl	38c380 <_Z10CustomFreePvi>
  3be0a8:	eafffe8f 	b	3bdaec <_ZN14GSCashShopMenuC1Ev+0xd58>
  3be0ac:	e2880008 	add	r0, r8, #8	; 0x8
  3be0b0:	e3e01000 	mvn	r1, #0	; 0x0
  3be0b4:	eb231789 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be0b8:	e3500000 	cmp	r0, #0	; 0x0
  3be0bc:	cafffe65 	bgt	3bda58 <_ZN14GSCashShopMenuC1Ev+0xcc4>
  3be0c0:	e1a00008 	mov	r0, r8
  3be0c4:	e3a01000 	mov	r1, #0	; 0x0
  3be0c8:	ebff38ac 	bl	38c380 <_Z10CustomFreePvi>
  3be0cc:	eafffe61 	b	3bda58 <_ZN14GSCashShopMenuC1Ev+0xcc4>
  3be0d0:	e2880008 	add	r0, r8, #8	; 0x8
  3be0d4:	e3e01000 	mvn	r1, #0	; 0x0
  3be0d8:	eb231780 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be0dc:	e3500000 	cmp	r0, #0	; 0x0
  3be0e0:	cafffe58 	bgt	3bda48 <_ZN14GSCashShopMenuC1Ev+0xcb4>
  3be0e4:	e1a00008 	mov	r0, r8
  3be0e8:	e3a01000 	mov	r1, #0	; 0x0
  3be0ec:	ebff38a3 	bl	38c380 <_Z10CustomFreePvi>
  3be0f0:	eafffe54 	b	3bda48 <_ZN14GSCashShopMenuC1Ev+0xcb4>
  3be0f4:	e2880008 	add	r0, r8, #8	; 0x8
  3be0f8:	e3e01000 	mvn	r1, #0	; 0x0
  3be0fc:	eb231777 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be100:	e3500000 	cmp	r0, #0	; 0x0
  3be104:	cafffe4b 	bgt	3bda38 <_ZN14GSCashShopMenuC1Ev+0xca4>
  3be108:	e1a00008 	mov	r0, r8
  3be10c:	e3a01000 	mov	r1, #0	; 0x0
  3be110:	ebff389a 	bl	38c380 <_Z10CustomFreePvi>
  3be114:	eafffe47 	b	3bda38 <_ZN14GSCashShopMenuC1Ev+0xca4>
  3be118:	e2880008 	add	r0, r8, #8	; 0x8
  3be11c:	e3e01000 	mvn	r1, #0	; 0x0
  3be120:	eb23176e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be124:	e150000a 	cmp	r0, sl
  3be128:	cafffe3e 	bgt	3bda28 <_ZN14GSCashShopMenuC1Ev+0xc94>
  3be12c:	e1a00008 	mov	r0, r8
  3be130:	e1a0100a 	mov	r1, sl
  3be134:	ebff3891 	bl	38c380 <_Z10CustomFreePvi>
  3be138:	eafffe3a 	b	3bda28 <_ZN14GSCashShopMenuC1Ev+0xc94>
  3be13c:	e2880008 	add	r0, r8, #8	; 0x8
  3be140:	e3e01000 	mvn	r1, #0	; 0x0
  3be144:	eb231765 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be148:	e3500000 	cmp	r0, #0	; 0x0
  3be14c:	cafffe10 	bgt	3bd994 <_ZN14GSCashShopMenuC1Ev+0xc00>
  3be150:	e1a00008 	mov	r0, r8
  3be154:	e3a01000 	mov	r1, #0	; 0x0
  3be158:	ebff3888 	bl	38c380 <_Z10CustomFreePvi>
  3be15c:	eafffe0c 	b	3bd994 <_ZN14GSCashShopMenuC1Ev+0xc00>
  3be160:	e2880008 	add	r0, r8, #8	; 0x8
  3be164:	e3e01000 	mvn	r1, #0	; 0x0
  3be168:	eb23175c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be16c:	e3500000 	cmp	r0, #0	; 0x0
  3be170:	cafffe03 	bgt	3bd984 <_ZN14GSCashShopMenuC1Ev+0xbf0>
  3be174:	e1a00008 	mov	r0, r8
  3be178:	e3a01000 	mov	r1, #0	; 0x0
  3be17c:	ebff387f 	bl	38c380 <_Z10CustomFreePvi>
  3be180:	eafffdff 	b	3bd984 <_ZN14GSCashShopMenuC1Ev+0xbf0>
  3be184:	e2880008 	add	r0, r8, #8	; 0x8
  3be188:	e3e01000 	mvn	r1, #0	; 0x0
  3be18c:	eb231753 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be190:	e3500000 	cmp	r0, #0	; 0x0
  3be194:	cafffdf6 	bgt	3bd974 <_ZN14GSCashShopMenuC1Ev+0xbe0>
  3be198:	e1a00008 	mov	r0, r8
  3be19c:	e3a01000 	mov	r1, #0	; 0x0
  3be1a0:	ebff3876 	bl	38c380 <_Z10CustomFreePvi>
  3be1a4:	eafffdf2 	b	3bd974 <_ZN14GSCashShopMenuC1Ev+0xbe0>
  3be1a8:	e28a0008 	add	r0, sl, #8	; 0x8
  3be1ac:	e3e01000 	mvn	r1, #0	; 0x0
  3be1b0:	eb23174a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be1b4:	e1500008 	cmp	r0, r8
  3be1b8:	cafffde9 	bgt	3bd964 <_ZN14GSCashShopMenuC1Ev+0xbd0>
  3be1bc:	e1a0000a 	mov	r0, sl
  3be1c0:	e1a01008 	mov	r1, r8
  3be1c4:	ebff386d 	bl	38c380 <_Z10CustomFreePvi>
  3be1c8:	eafffde5 	b	3bd964 <_ZN14GSCashShopMenuC1Ev+0xbd0>
  3be1cc:	e2880008 	add	r0, r8, #8	; 0x8
  3be1d0:	e3e01000 	mvn	r1, #0	; 0x0
  3be1d4:	eb231741 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be1d8:	e3500000 	cmp	r0, #0	; 0x0
  3be1dc:	cafffdba 	bgt	3bd8cc <_ZN14GSCashShopMenuC1Ev+0xb38>
  3be1e0:	e1a00008 	mov	r0, r8
  3be1e4:	e3a01000 	mov	r1, #0	; 0x0
  3be1e8:	ebff3864 	bl	38c380 <_Z10CustomFreePvi>
  3be1ec:	eafffdb6 	b	3bd8cc <_ZN14GSCashShopMenuC1Ev+0xb38>
  3be1f0:	e2880008 	add	r0, r8, #8	; 0x8
  3be1f4:	e3e01000 	mvn	r1, #0	; 0x0
  3be1f8:	eb231738 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be1fc:	e3500000 	cmp	r0, #0	; 0x0
  3be200:	cafffdad 	bgt	3bd8bc <_ZN14GSCashShopMenuC1Ev+0xb28>
  3be204:	e1a00008 	mov	r0, r8
  3be208:	e3a01000 	mov	r1, #0	; 0x0
  3be20c:	ebff385b 	bl	38c380 <_Z10CustomFreePvi>
  3be210:	eafffda9 	b	3bd8bc <_ZN14GSCashShopMenuC1Ev+0xb28>
  3be214:	e2880008 	add	r0, r8, #8	; 0x8
  3be218:	e3e01000 	mvn	r1, #0	; 0x0
  3be21c:	eb23172f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be220:	e3500000 	cmp	r0, #0	; 0x0
  3be224:	cafffda0 	bgt	3bd8ac <_ZN14GSCashShopMenuC1Ev+0xb18>
  3be228:	e1a00008 	mov	r0, r8
  3be22c:	e3a01000 	mov	r1, #0	; 0x0
  3be230:	ebff3852 	bl	38c380 <_Z10CustomFreePvi>
  3be234:	eafffd9c 	b	3bd8ac <_ZN14GSCashShopMenuC1Ev+0xb18>
  3be238:	e2880008 	add	r0, r8, #8	; 0x8
  3be23c:	e3e01000 	mvn	r1, #0	; 0x0
  3be240:	eb231726 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be244:	e150000a 	cmp	r0, sl
  3be248:	cafffd93 	bgt	3bd89c <_ZN14GSCashShopMenuC1Ev+0xb08>
  3be24c:	e1a00008 	mov	r0, r8
  3be250:	e1a0100a 	mov	r1, sl
  3be254:	ebff3849 	bl	38c380 <_Z10CustomFreePvi>
  3be258:	eafffd8f 	b	3bd89c <_ZN14GSCashShopMenuC1Ev+0xb08>
  3be25c:	e2880008 	add	r0, r8, #8	; 0x8
  3be260:	e3e01000 	mvn	r1, #0	; 0x0
  3be264:	eb23171d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be268:	e3500000 	cmp	r0, #0	; 0x0
  3be26c:	cafffd64 	bgt	3bd804 <_ZN14GSCashShopMenuC1Ev+0xa70>
  3be270:	e1a00008 	mov	r0, r8
  3be274:	e3a01000 	mov	r1, #0	; 0x0
  3be278:	ebff3840 	bl	38c380 <_Z10CustomFreePvi>
  3be27c:	eafffd60 	b	3bd804 <_ZN14GSCashShopMenuC1Ev+0xa70>
  3be280:	e2880008 	add	r0, r8, #8	; 0x8
  3be284:	e3e01000 	mvn	r1, #0	; 0x0
  3be288:	eb231714 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be28c:	e3500000 	cmp	r0, #0	; 0x0
  3be290:	cafffd57 	bgt	3bd7f4 <_ZN14GSCashShopMenuC1Ev+0xa60>
  3be294:	e1a00008 	mov	r0, r8
  3be298:	e3a01000 	mov	r1, #0	; 0x0
  3be29c:	ebff3837 	bl	38c380 <_Z10CustomFreePvi>
  3be2a0:	eafffd53 	b	3bd7f4 <_ZN14GSCashShopMenuC1Ev+0xa60>
  3be2a4:	e2880008 	add	r0, r8, #8	; 0x8
  3be2a8:	e3e01000 	mvn	r1, #0	; 0x0
  3be2ac:	eb23170b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be2b0:	e3500000 	cmp	r0, #0	; 0x0
  3be2b4:	cafffd4a 	bgt	3bd7e4 <_ZN14GSCashShopMenuC1Ev+0xa50>
  3be2b8:	e1a00008 	mov	r0, r8
  3be2bc:	e3a01000 	mov	r1, #0	; 0x0
  3be2c0:	ebff382e 	bl	38c380 <_Z10CustomFreePvi>
  3be2c4:	eafffd46 	b	3bd7e4 <_ZN14GSCashShopMenuC1Ev+0xa50>
  3be2c8:	e2880008 	add	r0, r8, #8	; 0x8
  3be2cc:	e3e01000 	mvn	r1, #0	; 0x0
  3be2d0:	eb231702 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be2d4:	e150000a 	cmp	r0, sl
  3be2d8:	cafffd3d 	bgt	3bd7d4 <_ZN14GSCashShopMenuC1Ev+0xa40>
  3be2dc:	e1a00008 	mov	r0, r8
  3be2e0:	e1a0100a 	mov	r1, sl
  3be2e4:	ebff3825 	bl	38c380 <_Z10CustomFreePvi>
  3be2e8:	eafffd39 	b	3bd7d4 <_ZN14GSCashShopMenuC1Ev+0xa40>
  3be2ec:	e2880008 	add	r0, r8, #8	; 0x8
  3be2f0:	e3e01000 	mvn	r1, #0	; 0x0
  3be2f4:	eb2316f9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be2f8:	e3500000 	cmp	r0, #0	; 0x0
  3be2fc:	cafffd0f 	bgt	3bd740 <_ZN14GSCashShopMenuC1Ev+0x9ac>
  3be300:	e1a00008 	mov	r0, r8
  3be304:	e3a01000 	mov	r1, #0	; 0x0
  3be308:	ebff381c 	bl	38c380 <_Z10CustomFreePvi>
  3be30c:	eafffd0b 	b	3bd740 <_ZN14GSCashShopMenuC1Ev+0x9ac>
  3be310:	e2880008 	add	r0, r8, #8	; 0x8
  3be314:	e3e01000 	mvn	r1, #0	; 0x0
  3be318:	eb2316f0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be31c:	e3500000 	cmp	r0, #0	; 0x0
  3be320:	cafffd02 	bgt	3bd730 <_ZN14GSCashShopMenuC1Ev+0x99c>
  3be324:	e1a00008 	mov	r0, r8
  3be328:	e3a01000 	mov	r1, #0	; 0x0
  3be32c:	ebff3813 	bl	38c380 <_Z10CustomFreePvi>
  3be330:	eafffcfe 	b	3bd730 <_ZN14GSCashShopMenuC1Ev+0x99c>
  3be334:	e2880008 	add	r0, r8, #8	; 0x8
  3be338:	e3e01000 	mvn	r1, #0	; 0x0
  3be33c:	eb2316e7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be340:	e3500000 	cmp	r0, #0	; 0x0
  3be344:	cafffcf5 	bgt	3bd720 <_ZN14GSCashShopMenuC1Ev+0x98c>
  3be348:	e1a00008 	mov	r0, r8
  3be34c:	e3a01000 	mov	r1, #0	; 0x0
  3be350:	ebff380a 	bl	38c380 <_Z10CustomFreePvi>
  3be354:	eafffcf1 	b	3bd720 <_ZN14GSCashShopMenuC1Ev+0x98c>
  3be358:	e2880008 	add	r0, r8, #8	; 0x8
  3be35c:	e3e01000 	mvn	r1, #0	; 0x0
  3be360:	eb2316de 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be364:	e150000a 	cmp	r0, sl
  3be368:	cafffce8 	bgt	3bd710 <_ZN14GSCashShopMenuC1Ev+0x97c>
  3be36c:	e1a00008 	mov	r0, r8
  3be370:	e1a0100a 	mov	r1, sl
  3be374:	ebff3801 	bl	38c380 <_Z10CustomFreePvi>
  3be378:	eafffce4 	b	3bd710 <_ZN14GSCashShopMenuC1Ev+0x97c>
  3be37c:	e2880008 	add	r0, r8, #8	; 0x8
  3be380:	e3e01000 	mvn	r1, #0	; 0x0
  3be384:	eb2316d5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be388:	e3500000 	cmp	r0, #0	; 0x0
  3be38c:	cafffcba 	bgt	3bd67c <_ZN14GSCashShopMenuC1Ev+0x8e8>
  3be390:	e1a00008 	mov	r0, r8
  3be394:	e3a01000 	mov	r1, #0	; 0x0
  3be398:	ebff37f8 	bl	38c380 <_Z10CustomFreePvi>
  3be39c:	eafffcb6 	b	3bd67c <_ZN14GSCashShopMenuC1Ev+0x8e8>
  3be3a0:	e2880008 	add	r0, r8, #8	; 0x8
  3be3a4:	e3e01000 	mvn	r1, #0	; 0x0
  3be3a8:	eb2316cc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be3ac:	e3500000 	cmp	r0, #0	; 0x0
  3be3b0:	cafffcad 	bgt	3bd66c <_ZN14GSCashShopMenuC1Ev+0x8d8>
  3be3b4:	e1a00008 	mov	r0, r8
  3be3b8:	e3a01000 	mov	r1, #0	; 0x0
  3be3bc:	ebff37ef 	bl	38c380 <_Z10CustomFreePvi>
  3be3c0:	eafffca9 	b	3bd66c <_ZN14GSCashShopMenuC1Ev+0x8d8>
  3be3c4:	e2880008 	add	r0, r8, #8	; 0x8
  3be3c8:	e3e01000 	mvn	r1, #0	; 0x0
  3be3cc:	eb2316c3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be3d0:	e3500000 	cmp	r0, #0	; 0x0
  3be3d4:	cafffca0 	bgt	3bd65c <_ZN14GSCashShopMenuC1Ev+0x8c8>
  3be3d8:	e1a00008 	mov	r0, r8
  3be3dc:	e3a01000 	mov	r1, #0	; 0x0
  3be3e0:	ebff37e6 	bl	38c380 <_Z10CustomFreePvi>
  3be3e4:	eafffc9c 	b	3bd65c <_ZN14GSCashShopMenuC1Ev+0x8c8>
  3be3e8:	e2880008 	add	r0, r8, #8	; 0x8
  3be3ec:	e3e01000 	mvn	r1, #0	; 0x0
  3be3f0:	eb2316ba 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be3f4:	e150000a 	cmp	r0, sl
  3be3f8:	cafffc93 	bgt	3bd64c <_ZN14GSCashShopMenuC1Ev+0x8b8>
  3be3fc:	e1a00008 	mov	r0, r8
  3be400:	e1a0100a 	mov	r1, sl
  3be404:	ebff37dd 	bl	38c380 <_Z10CustomFreePvi>
  3be408:	eafffc8f 	b	3bd64c <_ZN14GSCashShopMenuC1Ev+0x8b8>
  3be40c:	e2880008 	add	r0, r8, #8	; 0x8
  3be410:	e3e01000 	mvn	r1, #0	; 0x0
  3be414:	eb2316b1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be418:	e3500000 	cmp	r0, #0	; 0x0
  3be41c:	cafffc65 	bgt	3bd5b8 <_ZN14GSCashShopMenuC1Ev+0x824>
  3be420:	e1a00008 	mov	r0, r8
  3be424:	e3a01000 	mov	r1, #0	; 0x0
  3be428:	ebff37d4 	bl	38c380 <_Z10CustomFreePvi>
  3be42c:	eafffc61 	b	3bd5b8 <_ZN14GSCashShopMenuC1Ev+0x824>
  3be430:	e2880008 	add	r0, r8, #8	; 0x8
  3be434:	e3e01000 	mvn	r1, #0	; 0x0
  3be438:	eb2316a8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be43c:	e3500000 	cmp	r0, #0	; 0x0
  3be440:	cafffc58 	bgt	3bd5a8 <_ZN14GSCashShopMenuC1Ev+0x814>
  3be444:	e1a00008 	mov	r0, r8
  3be448:	e3a01000 	mov	r1, #0	; 0x0
  3be44c:	ebff37cb 	bl	38c380 <_Z10CustomFreePvi>
  3be450:	eafffc54 	b	3bd5a8 <_ZN14GSCashShopMenuC1Ev+0x814>
  3be454:	e2880008 	add	r0, r8, #8	; 0x8
  3be458:	e3e01000 	mvn	r1, #0	; 0x0
  3be45c:	eb23169f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be460:	e3500000 	cmp	r0, #0	; 0x0
  3be464:	cafffc4b 	bgt	3bd598 <_ZN14GSCashShopMenuC1Ev+0x804>
  3be468:	e1a00008 	mov	r0, r8
  3be46c:	e3a01000 	mov	r1, #0	; 0x0
  3be470:	ebff37c2 	bl	38c380 <_Z10CustomFreePvi>
  3be474:	eafffc47 	b	3bd598 <_ZN14GSCashShopMenuC1Ev+0x804>
  3be478:	e28a0008 	add	r0, sl, #8	; 0x8
  3be47c:	e3e01000 	mvn	r1, #0	; 0x0
  3be480:	eb231696 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be484:	e1500008 	cmp	r0, r8
  3be488:	cafffc3e 	bgt	3bd588 <_ZN14GSCashShopMenuC1Ev+0x7f4>
  3be48c:	e1a0000a 	mov	r0, sl
  3be490:	e1a01008 	mov	r1, r8
  3be494:	ebff37b9 	bl	38c380 <_Z10CustomFreePvi>
  3be498:	eafffc3a 	b	3bd588 <_ZN14GSCashShopMenuC1Ev+0x7f4>
  3be49c:	e2880008 	add	r0, r8, #8	; 0x8
  3be4a0:	e3e01000 	mvn	r1, #0	; 0x0
  3be4a4:	eb23168d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be4a8:	e3500000 	cmp	r0, #0	; 0x0
  3be4ac:	cafffc10 	bgt	3bd4f4 <_ZN14GSCashShopMenuC1Ev+0x760>
  3be4b0:	e1a00008 	mov	r0, r8
  3be4b4:	e3a01000 	mov	r1, #0	; 0x0
  3be4b8:	ebff37b0 	bl	38c380 <_Z10CustomFreePvi>
  3be4bc:	eafffc0c 	b	3bd4f4 <_ZN14GSCashShopMenuC1Ev+0x760>
  3be4c0:	e2880008 	add	r0, r8, #8	; 0x8
  3be4c4:	e3e01000 	mvn	r1, #0	; 0x0
  3be4c8:	eb231684 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be4cc:	e3500000 	cmp	r0, #0	; 0x0
  3be4d0:	cafffc03 	bgt	3bd4e4 <_ZN14GSCashShopMenuC1Ev+0x750>
  3be4d4:	e1a00008 	mov	r0, r8
  3be4d8:	e3a01000 	mov	r1, #0	; 0x0
  3be4dc:	ebff37a7 	bl	38c380 <_Z10CustomFreePvi>
  3be4e0:	eafffbff 	b	3bd4e4 <_ZN14GSCashShopMenuC1Ev+0x750>
  3be4e4:	e2880008 	add	r0, r8, #8	; 0x8
  3be4e8:	e3e01000 	mvn	r1, #0	; 0x0
  3be4ec:	eb23167b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be4f0:	e3500000 	cmp	r0, #0	; 0x0
  3be4f4:	cafffbf6 	bgt	3bd4d4 <_ZN14GSCashShopMenuC1Ev+0x740>
  3be4f8:	e1a00008 	mov	r0, r8
  3be4fc:	e3a01000 	mov	r1, #0	; 0x0
  3be500:	ebff379e 	bl	38c380 <_Z10CustomFreePvi>
  3be504:	eafffbf2 	b	3bd4d4 <_ZN14GSCashShopMenuC1Ev+0x740>
  3be508:	e28a0008 	add	r0, sl, #8	; 0x8
  3be50c:	e3e01000 	mvn	r1, #0	; 0x0
  3be510:	eb231672 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be514:	e1500008 	cmp	r0, r8
  3be518:	cafffbe9 	bgt	3bd4c4 <_ZN14GSCashShopMenuC1Ev+0x730>
  3be51c:	e1a0000a 	mov	r0, sl
  3be520:	e1a01008 	mov	r1, r8
  3be524:	ebff3795 	bl	38c380 <_Z10CustomFreePvi>
  3be528:	eafffbe5 	b	3bd4c4 <_ZN14GSCashShopMenuC1Ev+0x730>
  3be52c:	e2880008 	add	r0, r8, #8	; 0x8
  3be530:	e3e01000 	mvn	r1, #0	; 0x0
  3be534:	eb231669 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be538:	e3500000 	cmp	r0, #0	; 0x0
  3be53c:	cafffbbb 	bgt	3bd430 <_ZN14GSCashShopMenuC1Ev+0x69c>
  3be540:	e1a00008 	mov	r0, r8
  3be544:	e3a01000 	mov	r1, #0	; 0x0
  3be548:	ebff378c 	bl	38c380 <_Z10CustomFreePvi>
  3be54c:	eafffbb7 	b	3bd430 <_ZN14GSCashShopMenuC1Ev+0x69c>
  3be550:	e2880008 	add	r0, r8, #8	; 0x8
  3be554:	e3e01000 	mvn	r1, #0	; 0x0
  3be558:	eb231660 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be55c:	e3500000 	cmp	r0, #0	; 0x0
  3be560:	cafffbae 	bgt	3bd420 <_ZN14GSCashShopMenuC1Ev+0x68c>
  3be564:	e1a00008 	mov	r0, r8
  3be568:	e3a01000 	mov	r1, #0	; 0x0
  3be56c:	ebff3783 	bl	38c380 <_Z10CustomFreePvi>
  3be570:	eafffbaa 	b	3bd420 <_ZN14GSCashShopMenuC1Ev+0x68c>
  3be574:	e2880008 	add	r0, r8, #8	; 0x8
  3be578:	e3e01000 	mvn	r1, #0	; 0x0
  3be57c:	eb231657 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be580:	e3500000 	cmp	r0, #0	; 0x0
  3be584:	cafffba1 	bgt	3bd410 <_ZN14GSCashShopMenuC1Ev+0x67c>
  3be588:	e1a00008 	mov	r0, r8
  3be58c:	e3a01000 	mov	r1, #0	; 0x0
  3be590:	ebff377a 	bl	38c380 <_Z10CustomFreePvi>
  3be594:	eafffb9d 	b	3bd410 <_ZN14GSCashShopMenuC1Ev+0x67c>
  3be598:	e2880008 	add	r0, r8, #8	; 0x8
  3be59c:	e3e01000 	mvn	r1, #0	; 0x0
  3be5a0:	eb23164e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be5a4:	e150000a 	cmp	r0, sl
  3be5a8:	cafffb94 	bgt	3bd400 <_ZN14GSCashShopMenuC1Ev+0x66c>
  3be5ac:	e1a00008 	mov	r0, r8
  3be5b0:	e1a0100a 	mov	r1, sl
  3be5b4:	ebff3771 	bl	38c380 <_Z10CustomFreePvi>
  3be5b8:	eafffb90 	b	3bd400 <_ZN14GSCashShopMenuC1Ev+0x66c>
  3be5bc:	e2880008 	add	r0, r8, #8	; 0x8
  3be5c0:	e3e01000 	mvn	r1, #0	; 0x0
  3be5c4:	eb231645 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be5c8:	e3500000 	cmp	r0, #0	; 0x0
  3be5cc:	cafffb66 	bgt	3bd36c <_ZN14GSCashShopMenuC1Ev+0x5d8>
  3be5d0:	e1a00008 	mov	r0, r8
  3be5d4:	e3a01000 	mov	r1, #0	; 0x0
  3be5d8:	ebff3768 	bl	38c380 <_Z10CustomFreePvi>
  3be5dc:	eafffb62 	b	3bd36c <_ZN14GSCashShopMenuC1Ev+0x5d8>
  3be5e0:	e2880008 	add	r0, r8, #8	; 0x8
  3be5e4:	e3e01000 	mvn	r1, #0	; 0x0
  3be5e8:	eb23163c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be5ec:	e3500000 	cmp	r0, #0	; 0x0
  3be5f0:	cafffb59 	bgt	3bd35c <_ZN14GSCashShopMenuC1Ev+0x5c8>
  3be5f4:	e1a00008 	mov	r0, r8
  3be5f8:	e3a01000 	mov	r1, #0	; 0x0
  3be5fc:	ebff375f 	bl	38c380 <_Z10CustomFreePvi>
  3be600:	eafffb55 	b	3bd35c <_ZN14GSCashShopMenuC1Ev+0x5c8>
  3be604:	e2880008 	add	r0, r8, #8	; 0x8
  3be608:	e3e01000 	mvn	r1, #0	; 0x0
  3be60c:	eb231633 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be610:	e3500000 	cmp	r0, #0	; 0x0
  3be614:	cafffb4c 	bgt	3bd34c <_ZN14GSCashShopMenuC1Ev+0x5b8>
  3be618:	e1a00008 	mov	r0, r8
  3be61c:	e3a01000 	mov	r1, #0	; 0x0
  3be620:	ebff3756 	bl	38c380 <_Z10CustomFreePvi>
  3be624:	eafffb48 	b	3bd34c <_ZN14GSCashShopMenuC1Ev+0x5b8>
  3be628:	e2880008 	add	r0, r8, #8	; 0x8
  3be62c:	e3e01000 	mvn	r1, #0	; 0x0
  3be630:	eb23162a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be634:	e150000a 	cmp	r0, sl
  3be638:	cafffb3f 	bgt	3bd33c <_ZN14GSCashShopMenuC1Ev+0x5a8>
  3be63c:	e1a00008 	mov	r0, r8
  3be640:	e1a0100a 	mov	r1, sl
  3be644:	ebff374d 	bl	38c380 <_Z10CustomFreePvi>
  3be648:	eafffb3b 	b	3bd33c <_ZN14GSCashShopMenuC1Ev+0x5a8>
  3be64c:	e2880008 	add	r0, r8, #8	; 0x8
  3be650:	e3e01000 	mvn	r1, #0	; 0x0
  3be654:	eb231621 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be658:	e3500000 	cmp	r0, #0	; 0x0
  3be65c:	cafffb11 	bgt	3bd2a8 <_ZN14GSCashShopMenuC1Ev+0x514>
  3be660:	e1a00008 	mov	r0, r8
  3be664:	e3a01000 	mov	r1, #0	; 0x0
  3be668:	ebff3744 	bl	38c380 <_Z10CustomFreePvi>
  3be66c:	eafffb0d 	b	3bd2a8 <_ZN14GSCashShopMenuC1Ev+0x514>
  3be670:	e2880008 	add	r0, r8, #8	; 0x8
  3be674:	e3e01000 	mvn	r1, #0	; 0x0
  3be678:	eb231618 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be67c:	e3500000 	cmp	r0, #0	; 0x0
  3be680:	cafffb04 	bgt	3bd298 <_ZN14GSCashShopMenuC1Ev+0x504>
  3be684:	e1a00008 	mov	r0, r8
  3be688:	e3a01000 	mov	r1, #0	; 0x0
  3be68c:	ebff373b 	bl	38c380 <_Z10CustomFreePvi>
  3be690:	eafffb00 	b	3bd298 <_ZN14GSCashShopMenuC1Ev+0x504>
  3be694:	e2880008 	add	r0, r8, #8	; 0x8
  3be698:	e3e01000 	mvn	r1, #0	; 0x0
  3be69c:	eb23160f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be6a0:	e3500000 	cmp	r0, #0	; 0x0
  3be6a4:	cafffaf7 	bgt	3bd288 <_ZN14GSCashShopMenuC1Ev+0x4f4>
  3be6a8:	e1a00008 	mov	r0, r8
  3be6ac:	e3a01000 	mov	r1, #0	; 0x0
  3be6b0:	ebff3732 	bl	38c380 <_Z10CustomFreePvi>
  3be6b4:	eafffaf3 	b	3bd288 <_ZN14GSCashShopMenuC1Ev+0x4f4>
  3be6b8:	e2880008 	add	r0, r8, #8	; 0x8
  3be6bc:	e3e01000 	mvn	r1, #0	; 0x0
  3be6c0:	eb231606 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be6c4:	e150000a 	cmp	r0, sl
  3be6c8:	cafffaea 	bgt	3bd278 <_ZN14GSCashShopMenuC1Ev+0x4e4>
  3be6cc:	e1a00008 	mov	r0, r8
  3be6d0:	e1a0100a 	mov	r1, sl
  3be6d4:	ebff3729 	bl	38c380 <_Z10CustomFreePvi>
  3be6d8:	eafffae6 	b	3bd278 <_ZN14GSCashShopMenuC1Ev+0x4e4>
  3be6dc:	e2880008 	add	r0, r8, #8	; 0x8
  3be6e0:	e3e01000 	mvn	r1, #0	; 0x0
  3be6e4:	eb2315fd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be6e8:	e3500000 	cmp	r0, #0	; 0x0
  3be6ec:	cafffabc 	bgt	3bd1e4 <_ZN14GSCashShopMenuC1Ev+0x450>
  3be6f0:	e1a00008 	mov	r0, r8
  3be6f4:	e3a01000 	mov	r1, #0	; 0x0
  3be6f8:	ebff3720 	bl	38c380 <_Z10CustomFreePvi>
  3be6fc:	eafffab8 	b	3bd1e4 <_ZN14GSCashShopMenuC1Ev+0x450>
  3be700:	e2880008 	add	r0, r8, #8	; 0x8
  3be704:	e3e01000 	mvn	r1, #0	; 0x0
  3be708:	eb2315f4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be70c:	e3500000 	cmp	r0, #0	; 0x0
  3be710:	cafffaaf 	bgt	3bd1d4 <_ZN14GSCashShopMenuC1Ev+0x440>
  3be714:	e1a00008 	mov	r0, r8
  3be718:	e3a01000 	mov	r1, #0	; 0x0
  3be71c:	ebff3717 	bl	38c380 <_Z10CustomFreePvi>
  3be720:	eafffaab 	b	3bd1d4 <_ZN14GSCashShopMenuC1Ev+0x440>
  3be724:	e2880008 	add	r0, r8, #8	; 0x8
  3be728:	e3e01000 	mvn	r1, #0	; 0x0
  3be72c:	eb2315eb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be730:	e3500000 	cmp	r0, #0	; 0x0
  3be734:	cafffaa2 	bgt	3bd1c4 <_ZN14GSCashShopMenuC1Ev+0x430>
  3be738:	e1a00008 	mov	r0, r8
  3be73c:	e3a01000 	mov	r1, #0	; 0x0
  3be740:	ebff370e 	bl	38c380 <_Z10CustomFreePvi>
  3be744:	eafffa9e 	b	3bd1c4 <_ZN14GSCashShopMenuC1Ev+0x430>
  3be748:	e28a0008 	add	r0, sl, #8	; 0x8
  3be74c:	e3e01000 	mvn	r1, #0	; 0x0
  3be750:	eb2315e2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be754:	e1500008 	cmp	r0, r8
  3be758:	cafffa95 	bgt	3bd1b4 <_ZN14GSCashShopMenuC1Ev+0x420>
  3be75c:	e1a0000a 	mov	r0, sl
  3be760:	e1a01008 	mov	r1, r8
  3be764:	ebff3705 	bl	38c380 <_Z10CustomFreePvi>
  3be768:	eafffa91 	b	3bd1b4 <_ZN14GSCashShopMenuC1Ev+0x420>
  3be76c:	e2880008 	add	r0, r8, #8	; 0x8
  3be770:	e3e01000 	mvn	r1, #0	; 0x0
  3be774:	eb2315d9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be778:	e3500000 	cmp	r0, #0	; 0x0
  3be77c:	cafffa67 	bgt	3bd120 <_ZN14GSCashShopMenuC1Ev+0x38c>
  3be780:	e1a00008 	mov	r0, r8
  3be784:	e3a01000 	mov	r1, #0	; 0x0
  3be788:	ebff36fc 	bl	38c380 <_Z10CustomFreePvi>
  3be78c:	eafffa63 	b	3bd120 <_ZN14GSCashShopMenuC1Ev+0x38c>
  3be790:	e2880008 	add	r0, r8, #8	; 0x8
  3be794:	e3e01000 	mvn	r1, #0	; 0x0
  3be798:	eb2315d0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be79c:	e3500000 	cmp	r0, #0	; 0x0
  3be7a0:	cafffa5a 	bgt	3bd110 <_ZN14GSCashShopMenuC1Ev+0x37c>
  3be7a4:	e1a00008 	mov	r0, r8
  3be7a8:	e3a01000 	mov	r1, #0	; 0x0
  3be7ac:	ebff36f3 	bl	38c380 <_Z10CustomFreePvi>
  3be7b0:	eafffa56 	b	3bd110 <_ZN14GSCashShopMenuC1Ev+0x37c>
  3be7b4:	e2880008 	add	r0, r8, #8	; 0x8
  3be7b8:	e3e01000 	mvn	r1, #0	; 0x0
  3be7bc:	eb2315c7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be7c0:	e3500000 	cmp	r0, #0	; 0x0
  3be7c4:	cafffa4d 	bgt	3bd100 <_ZN14GSCashShopMenuC1Ev+0x36c>
  3be7c8:	e1a00008 	mov	r0, r8
  3be7cc:	e3a01000 	mov	r1, #0	; 0x0
  3be7d0:	ebff36ea 	bl	38c380 <_Z10CustomFreePvi>
  3be7d4:	eafffa49 	b	3bd100 <_ZN14GSCashShopMenuC1Ev+0x36c>
  3be7d8:	e28a0008 	add	r0, sl, #8	; 0x8
  3be7dc:	e3e01000 	mvn	r1, #0	; 0x0
  3be7e0:	eb2315be 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be7e4:	e1500008 	cmp	r0, r8
  3be7e8:	cafffa40 	bgt	3bd0f0 <_ZN14GSCashShopMenuC1Ev+0x35c>
  3be7ec:	e1a0000a 	mov	r0, sl
  3be7f0:	e1a01008 	mov	r1, r8
  3be7f4:	ebff36e1 	bl	38c380 <_Z10CustomFreePvi>
  3be7f8:	eafffa3c 	b	3bd0f0 <_ZN14GSCashShopMenuC1Ev+0x35c>
  3be7fc:	e2880008 	add	r0, r8, #8	; 0x8
  3be800:	e3e01000 	mvn	r1, #0	; 0x0
  3be804:	eb2315b5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be808:	e3500000 	cmp	r0, #0	; 0x0
  3be80c:	cafffa12 	bgt	3bd05c <_ZN14GSCashShopMenuC1Ev+0x2c8>
  3be810:	e1a00008 	mov	r0, r8
  3be814:	e3a01000 	mov	r1, #0	; 0x0
  3be818:	ebff36d8 	bl	38c380 <_Z10CustomFreePvi>
  3be81c:	eafffa0e 	b	3bd05c <_ZN14GSCashShopMenuC1Ev+0x2c8>
  3be820:	e2880008 	add	r0, r8, #8	; 0x8
  3be824:	e3e01000 	mvn	r1, #0	; 0x0
  3be828:	eb2315ac 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be82c:	e3500000 	cmp	r0, #0	; 0x0
  3be830:	cafffa05 	bgt	3bd04c <_ZN14GSCashShopMenuC1Ev+0x2b8>
  3be834:	e1a00008 	mov	r0, r8
  3be838:	e3a01000 	mov	r1, #0	; 0x0
  3be83c:	ebff36cf 	bl	38c380 <_Z10CustomFreePvi>
  3be840:	eafffa01 	b	3bd04c <_ZN14GSCashShopMenuC1Ev+0x2b8>
  3be844:	e2880008 	add	r0, r8, #8	; 0x8
  3be848:	e3e01000 	mvn	r1, #0	; 0x0
  3be84c:	eb2315a3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be850:	e3500000 	cmp	r0, #0	; 0x0
  3be854:	cafff9f8 	bgt	3bd03c <_ZN14GSCashShopMenuC1Ev+0x2a8>
  3be858:	e1a00008 	mov	r0, r8
  3be85c:	e3a01000 	mov	r1, #0	; 0x0
  3be860:	ebff36c6 	bl	38c380 <_Z10CustomFreePvi>
  3be864:	eafff9f4 	b	3bd03c <_ZN14GSCashShopMenuC1Ev+0x2a8>
  3be868:	e2880008 	add	r0, r8, #8	; 0x8
  3be86c:	e3e01000 	mvn	r1, #0	; 0x0
  3be870:	eb23159a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be874:	e150000a 	cmp	r0, sl
  3be878:	cafff9eb 	bgt	3bd02c <_ZN14GSCashShopMenuC1Ev+0x298>
  3be87c:	e1a00008 	mov	r0, r8
  3be880:	e1a0100a 	mov	r1, sl
  3be884:	ebff36bd 	bl	38c380 <_Z10CustomFreePvi>
  3be888:	eafff9e7 	b	3bd02c <_ZN14GSCashShopMenuC1Ev+0x298>
  3be88c:	e2880008 	add	r0, r8, #8	; 0x8
  3be890:	e3e01000 	mvn	r1, #0	; 0x0
  3be894:	eb231591 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be898:	e3500000 	cmp	r0, #0	; 0x0
  3be89c:	cafff9bc 	bgt	3bcf94 <_ZN14GSCashShopMenuC1Ev+0x200>
  3be8a0:	e1a00008 	mov	r0, r8
  3be8a4:	e3a01000 	mov	r1, #0	; 0x0
  3be8a8:	ebff36b4 	bl	38c380 <_Z10CustomFreePvi>
  3be8ac:	eafff9b8 	b	3bcf94 <_ZN14GSCashShopMenuC1Ev+0x200>
  3be8b0:	e2880008 	add	r0, r8, #8	; 0x8
  3be8b4:	e3e01000 	mvn	r1, #0	; 0x0
  3be8b8:	eb231588 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be8bc:	e3500000 	cmp	r0, #0	; 0x0
  3be8c0:	cafff9af 	bgt	3bcf84 <_ZN14GSCashShopMenuC1Ev+0x1f0>
  3be8c4:	e1a00008 	mov	r0, r8
  3be8c8:	e3a01000 	mov	r1, #0	; 0x0
  3be8cc:	ebff36ab 	bl	38c380 <_Z10CustomFreePvi>
  3be8d0:	eafff9ab 	b	3bcf84 <_ZN14GSCashShopMenuC1Ev+0x1f0>
  3be8d4:	e2880008 	add	r0, r8, #8	; 0x8
  3be8d8:	e3e01000 	mvn	r1, #0	; 0x0
  3be8dc:	eb23157f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be8e0:	e3500000 	cmp	r0, #0	; 0x0
  3be8e4:	cafff9a2 	bgt	3bcf74 <_ZN14GSCashShopMenuC1Ev+0x1e0>
  3be8e8:	e1a00008 	mov	r0, r8
  3be8ec:	e3a01000 	mov	r1, #0	; 0x0
  3be8f0:	ebff36a2 	bl	38c380 <_Z10CustomFreePvi>
  3be8f4:	eafff99e 	b	3bcf74 <_ZN14GSCashShopMenuC1Ev+0x1e0>
  3be8f8:	e2880008 	add	r0, r8, #8	; 0x8
  3be8fc:	e3e01000 	mvn	r1, #0	; 0x0
  3be900:	eb231576 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be904:	e1500009 	cmp	r0, r9
  3be908:	cafff995 	bgt	3bcf64 <_ZN14GSCashShopMenuC1Ev+0x1d0>
  3be90c:	e1a00008 	mov	r0, r8
  3be910:	e1a01009 	mov	r1, r9
  3be914:	ebff3699 	bl	38c380 <_Z10CustomFreePvi>
  3be918:	eafff991 	b	3bcf64 <_ZN14GSCashShopMenuC1Ev+0x1d0>
  3be91c:	e2880008 	add	r0, r8, #8	; 0x8
  3be920:	e3e01000 	mvn	r1, #0	; 0x0
  3be924:	eb23156d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be928:	e3500000 	cmp	r0, #0	; 0x0
  3be92c:	cafff966 	bgt	3bcecc <_ZN14GSCashShopMenuC1Ev+0x138>
  3be930:	e1a00008 	mov	r0, r8
  3be934:	e3a01000 	mov	r1, #0	; 0x0
  3be938:	ebff3690 	bl	38c380 <_Z10CustomFreePvi>
  3be93c:	eafff962 	b	3bcecc <_ZN14GSCashShopMenuC1Ev+0x138>
  3be940:	e2880008 	add	r0, r8, #8	; 0x8
  3be944:	e3e01000 	mvn	r1, #0	; 0x0
  3be948:	eb231564 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be94c:	e3500000 	cmp	r0, #0	; 0x0
  3be950:	cafff959 	bgt	3bcebc <_ZN14GSCashShopMenuC1Ev+0x128>
  3be954:	e1a00008 	mov	r0, r8
  3be958:	e3a01000 	mov	r1, #0	; 0x0
  3be95c:	ebff3687 	bl	38c380 <_Z10CustomFreePvi>
  3be960:	eafff955 	b	3bcebc <_ZN14GSCashShopMenuC1Ev+0x128>
  3be964:	e2880008 	add	r0, r8, #8	; 0x8
  3be968:	e3e01000 	mvn	r1, #0	; 0x0
  3be96c:	eb23155b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3be970:	e3500000 	cmp	r0, #0	; 0x0
  3be974:	cafff94c 	bgt	3bceac <_ZN14GSCashShopMenuC1Ev+0x118>
  3be978:	e1a00008 	mov	r0, r8
  3be97c:	e3a01000 	mov	r1, #0	; 0x0
  3be980:	ebff367e 	bl	38c380 <_Z10CustomFreePvi>
  3be984:	eafff948 	b	3bceac <_ZN14GSCashShopMenuC1Ev+0x118>
