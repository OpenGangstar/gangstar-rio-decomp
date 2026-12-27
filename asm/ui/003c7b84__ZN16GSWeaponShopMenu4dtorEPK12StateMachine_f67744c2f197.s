/* _ZN16GSWeaponShopMenu4dtorEPK12StateMachine
 * GSWeaponShopMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35500
 * Address: 0x003c7b84  Size: 0xf54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35500
 * Status: analysis listing
 */

003c7b84 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine>:
  3c7b84:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c7b88:	e59f3ecc 	ldr	r3, [pc, #3788]	; 3c8a5c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xed8>
  3c7b8c:	e24ddfdb 	sub	sp, sp, #876	; 0x36c
  3c7b90:	e59f1ec8 	ldr	r1, [pc, #3784]	; 3c8a60 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xedc>
  3c7b94:	e08f3003 	add	r3, pc, r3
  3c7b98:	e59f2ec4 	ldr	r2, [pc, #3780]	; 3c8a64 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xee0>
  3c7b9c:	e58d302c 	str	r3, [sp, #44]
  3c7ba0:	e59f3ec0 	ldr	r3, [pc, #3776]	; 3c8a68 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xee4>
  3c7ba4:	e59f6ec0 	ldr	r6, [pc, #3776]	; 3c8a6c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xee8>
  3c7ba8:	e08f3003 	add	r3, pc, r3
  3c7bac:	e58d3030 	str	r3, [sp, #48]
  3c7bb0:	e59f3eb8 	ldr	r3, [pc, #3768]	; 3c8a70 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xeec>
  3c7bb4:	e08f6006 	add	r6, pc, r6
  3c7bb8:	e58d003c 	str	r0, [sp, #60]
  3c7bbc:	e2800018 	add	r0, r0, #24	; 0x18
  3c7bc0:	e08f3003 	add	r3, pc, r3
  3c7bc4:	e58d3034 	str	r3, [sp, #52]
  3c7bc8:	e59f3ea4 	ldr	r3, [pc, #3748]	; 3c8a74 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xef0>
  3c7bcc:	e58d0018 	str	r0, [sp, #24]
  3c7bd0:	e08f3003 	add	r3, pc, r3
  3c7bd4:	e58d1020 	str	r1, [sp, #32]
  3c7bd8:	e58d3038 	str	r3, [sp, #56]
  3c7bdc:	e3a03000 	mov	r3, #0	; 0x0
  3c7be0:	e58d2028 	str	r2, [sp, #40]
  3c7be4:	e58d3008 	str	r3, [sp, #8]
  3c7be8:	e59d0020 	ldr	r0, [sp, #32]
  3c7bec:	e283102c 	add	r1, r3, #44	; 0x2c
  3c7bf0:	e7962000 	ldr	r2, [r6, r0]
  3c7bf4:	e59d0018 	ldr	r0, [sp, #24]
  3c7bf8:	e5922000 	ldr	r2, [r2]
  3c7bfc:	e5b03004 	ldr	r3, [r0, #4]!
  3c7c00:	e58d0018 	str	r0, [sp, #24]
  3c7c04:	e5922700 	ldr	r2, [r2, #1792]
  3c7c08:	e7924101 	ldr	r4, [r2, r1, lsl #2]
  3c7c0c:	e1530004 	cmp	r3, r4
  3c7c10:	0a0002ed 	beq	3c87cc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xc48>
  3c7c14:	eb21a401 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3c7c18:	e59d1028 	ldr	r1, [sp, #40]
  3c7c1c:	e3073aec 	movw	r3, #31468	; 0x7aec
  3c7c20:	e3403001 	movt	r3, #1	; 0x1
  3c7c24:	e7962001 	ldr	r2, [r6, r1]
  3c7c28:	e59f1e48 	ldr	r1, [pc, #3656]	; 3c8a78 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xef4>
  3c7c2c:	e796a001 	ldr	sl, [r6, r1]
  3c7c30:	e5921000 	ldr	r1, [r2]
  3c7c34:	e59a2000 	ldr	r2, [sl]
  3c7c38:	e7917003 	ldr	r7, [r1, r3]
  3c7c3c:	e3120001 	tst	r2, #1	; 0x1
  3c7c40:	e1a05000 	mov	r5, r0
  3c7c44:	0a000307 	beq	3c8868 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xce4>
  3c7c48:	e59f8e2c 	ldr	r8, [pc, #3628]	; 3c8a7c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xef8>
  3c7c4c:	e28d2044 	add	r2, sp, #68	; 0x44
  3c7c50:	e7960008 	ldr	r0, [r6, r8]
  3c7c54:	e58d200c 	str	r2, [sp, #12]
  3c7c58:	e5941050 	ldr	r1, [r4, #80]
  3c7c5c:	eb021618 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  3c7c60:	e1a01000 	mov	r1, r0
  3c7c64:	e1a00007 	mov	r0, r7
  3c7c68:	eb00812f 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3c7c6c:	e59d1020 	ldr	r1, [sp, #32]
  3c7c70:	e7963001 	ldr	r3, [r6, r1]
  3c7c74:	e5933000 	ldr	r3, [r3]
  3c7c78:	e593367c 	ldr	r3, [r3, #1660]
  3c7c7c:	e58d301c 	str	r3, [sp, #28]
  3c7c80:	e30531ef 	movw	r3, #20975	; 0x51ef
  3c7c84:	e5900018 	ldr	r0, [r0, #24]
  3c7c88:	e58d335c 	str	r3, [sp, #860]
  3c7c8c:	e58d0024 	str	r0, [sp, #36]
  3c7c90:	e59d000c 	ldr	r0, [sp, #12]
  3c7c94:	eb0149e0 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3c7c98:	e595305c 	ldr	r3, [r5, #92]
  3c7c9c:	e285c058 	add	ip, r5, #88	; 0x58
  3c7ca0:	e3530000 	cmp	r3, #0	; 0x0
  3c7ca4:	e1a0000c 	mov	r0, ip
  3c7ca8:	0a000007 	beq	3c7ccc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x148>
  3c7cac:	e59d135c 	ldr	r1, [sp, #860]
  3c7cb0:	e5932010 	ldr	r2, [r3, #16]
  3c7cb4:	e1520001 	cmp	r2, r1
  3c7cb8:	a1a00003 	movge	r0, r3
  3c7cbc:	b593300c 	ldrlt	r3, [r3, #12]
  3c7cc0:	a5933008 	ldrge	r3, [r3, #8]
  3c7cc4:	e3530000 	cmp	r3, #0	; 0x0
  3c7cc8:	1afffff8 	bne	3c7cb0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x12c>
  3c7ccc:	e15c0000 	cmp	ip, r0
  3c7cd0:	e1a03000 	mov	r3, r0
  3c7cd4:	0a000003 	beq	3c7ce8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x164>
  3c7cd8:	e5902010 	ldr	r2, [r0, #16]
  3c7cdc:	e59d135c 	ldr	r1, [sp, #860]
  3c7ce0:	e1510002 	cmp	r1, r2
  3c7ce4:	aa000000 	bge	3c7cec <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x168>
  3c7ce8:	e1a0300c 	mov	r3, ip
  3c7cec:	e15c0003 	cmp	ip, r3
  3c7cf0:	0a000352 	beq	3c8a40 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xebc>
  3c7cf4:	e28d1fd7 	add	r1, sp, #860	; 0x35c
  3c7cf8:	e2850054 	add	r0, r5, #84	; 0x54
  3c7cfc:	eb00f599 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  3c7d00:	e28d2fb6 	add	r2, sp, #728	; 0x2d8
  3c7d04:	e58d2010 	str	r2, [sp, #16]
  3c7d08:	e28d7fce 	add	r7, sp, #824	; 0x338
  3c7d0c:	e3a01007 	mov	r1, #7	; 0x7
  3c7d10:	e28dbfc2 	add	fp, sp, #776	; 0x308
  3c7d14:	e28d9fbe 	add	r9, sp, #760	; 0x2f8
  3c7d18:	e28dafba 	add	sl, sp, #744	; 0x2e8
  3c7d1c:	e28d4fca 	add	r4, sp, #808	; 0x328
  3c7d20:	e5900000 	ldr	r0, [r0]
  3c7d24:	e58d0014 	str	r0, [sp, #20]
  3c7d28:	e1a00007 	mov	r0, r7
  3c7d2c:	eb1b57c3 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c7d30:	e59d102c 	ldr	r1, [sp, #44]
  3c7d34:	e1a00007 	mov	r0, r7
  3c7d38:	e59d8014 	ldr	r8, [sp, #20]
  3c7d3c:	eb1b605c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7d40:	e59d135c 	ldr	r1, [sp, #860]
  3c7d44:	e1a03000 	mov	r3, r0
  3c7d48:	e1a0000b 	mov	r0, fp
  3c7d4c:	e58d3004 	str	r3, [sp, #4]
  3c7d50:	eb1b57ee 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7d54:	e59d3004 	ldr	r3, [sp, #4]
  3c7d58:	e1a0100b 	mov	r1, fp
  3c7d5c:	e1a00003 	mov	r0, r3
  3c7d60:	eb1b5be8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7d64:	e1a0000b 	mov	r0, fp
  3c7d68:	eb1b5b35 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7d6c:	e59d1030 	ldr	r1, [sp, #48]
  3c7d70:	e1a00007 	mov	r0, r7
  3c7d74:	eb1b604e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7d78:	e59d1034 	ldr	r1, [sp, #52]
  3c7d7c:	e1a0b000 	mov	fp, r0
  3c7d80:	e1a00009 	mov	r0, r9
  3c7d84:	eb1b5835 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3c7d88:	e1a01009 	mov	r1, r9
  3c7d8c:	e1a0000b 	mov	r0, fp
  3c7d90:	eb1b5bdc 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7d94:	e1a00009 	mov	r0, r9
  3c7d98:	eb1b5b29 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7d9c:	e59d1038 	ldr	r1, [sp, #56]
  3c7da0:	e1a00007 	mov	r0, r7
  3c7da4:	eb1b6042 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7da8:	e59f1cd0 	ldr	r1, [pc, #3280]	; 3c8a80 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xefc>
  3c7dac:	e08f1001 	add	r1, pc, r1
  3c7db0:	e1a09000 	mov	r9, r0
  3c7db4:	e1a0000a 	mov	r0, sl
  3c7db8:	eb1b5828 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3c7dbc:	e1a0100a 	mov	r1, sl
  3c7dc0:	e1a00009 	mov	r0, r9
  3c7dc4:	eb1b5bcf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7dc8:	e1a0000a 	mov	r0, sl
  3c7dcc:	eb1b5b1c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7dd0:	e3a01007 	mov	r1, #7	; 0x7
  3c7dd4:	e1a00004 	mov	r0, r4
  3c7dd8:	eb1b5798 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c7ddc:	e59f1ca0 	ldr	r1, [pc, #3232]	; 3c8a84 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf00>
  3c7de0:	e1a00004 	mov	r0, r4
  3c7de4:	e08f1001 	add	r1, pc, r1
  3c7de8:	eb1b6031 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7dec:	e2851098 	add	r1, r5, #152	; 0x98
  3c7df0:	e1a0a000 	mov	sl, r0
  3c7df4:	e59d0010 	ldr	r0, [sp, #16]
  3c7df8:	eb1b58f2 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  3c7dfc:	e1a0000a 	mov	r0, sl
  3c7e00:	e59d1010 	ldr	r1, [sp, #16]
  3c7e04:	eb1b5bbf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7e08:	e59d0010 	ldr	r0, [sp, #16]
  3c7e0c:	eb1b5b0c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7e10:	e5b8a01c 	ldr	sl, [r8, #28]!
  3c7e14:	e15a0008 	cmp	sl, r8
  3c7e18:	0a000026 	beq	3c7eb8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x334>
  3c7e1c:	e59a3008 	ldr	r3, [sl, #8]
  3c7e20:	e3530000 	cmp	r3, #0	; 0x0
  3c7e24:	0a00000c 	beq	3c7e5c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x2d8>
  3c7e28:	e5931004 	ldr	r1, [r3, #4]
  3c7e2c:	e1a00004 	mov	r0, r4
  3c7e30:	eb1b601f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7e34:	e28d9fb2 	add	r9, sp, #712	; 0x2c8
  3c7e38:	e59d1024 	ldr	r1, [sp, #36]
  3c7e3c:	e1a0b000 	mov	fp, r0
  3c7e40:	e1a00009 	mov	r0, r9
  3c7e44:	eb1b57b1 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7e48:	e1a0000b 	mov	r0, fp
  3c7e4c:	e1a01009 	mov	r1, r9
  3c7e50:	eb1b5bac 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7e54:	e1a00009 	mov	r0, r9
  3c7e58:	eb1b5af9 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7e5c:	e15a0008 	cmp	sl, r8
  3c7e60:	0a000014 	beq	3c7eb8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x334>
  3c7e64:	e59aa000 	ldr	sl, [sl]
  3c7e68:	e158000a 	cmp	r8, sl
  3c7e6c:	01a0a008 	moveq	sl, r8
  3c7e70:	0a000010 	beq	3c7eb8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x334>
  3c7e74:	e59a3008 	ldr	r3, [sl, #8]
  3c7e78:	e3530000 	cmp	r3, #0	; 0x0
  3c7e7c:	0a00000d 	beq	3c7eb8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x334>
  3c7e80:	e5931004 	ldr	r1, [r3, #4]
  3c7e84:	e1a00004 	mov	r0, r4
  3c7e88:	eb1b6009 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7e8c:	e59d301c 	ldr	r3, [sp, #28]
  3c7e90:	e28d9fae 	add	r9, sp, #696	; 0x2b8
  3c7e94:	e2831001 	add	r1, r3, #1	; 0x1
  3c7e98:	e1a0b000 	mov	fp, r0
  3c7e9c:	e1a00009 	mov	r0, r9
  3c7ea0:	eb1b579a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7ea4:	e1a0000b 	mov	r0, fp
  3c7ea8:	e1a01009 	mov	r1, r9
  3c7eac:	eb1b5b95 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7eb0:	e1a00009 	mov	r0, r9
  3c7eb4:	eb1b5ae2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7eb8:	e158000a 	cmp	r8, sl
  3c7ebc:	0a0002ad 	beq	3c8978 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xdf4>
  3c7ec0:	e59aa000 	ldr	sl, [sl]
  3c7ec4:	e158000a 	cmp	r8, sl
  3c7ec8:	0a0002aa 	beq	3c8978 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xdf4>
  3c7ecc:	e59a3008 	ldr	r3, [sl, #8]
  3c7ed0:	e3530000 	cmp	r3, #0	; 0x0
  3c7ed4:	0a00000c 	beq	3c7f0c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x388>
  3c7ed8:	e5931004 	ldr	r1, [r3, #4]
  3c7edc:	e1a00004 	mov	r0, r4
  3c7ee0:	eb1b5ff3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7ee4:	e28d9faa 	add	r9, sp, #680	; 0x2a8
  3c7ee8:	e3a01000 	mov	r1, #0	; 0x0
  3c7eec:	e1a0b000 	mov	fp, r0
  3c7ef0:	e1a00009 	mov	r0, r9
  3c7ef4:	eb1b5785 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7ef8:	e1a0000b 	mov	r0, fp
  3c7efc:	e1a01009 	mov	r1, r9
  3c7f00:	eb1b5b80 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7f04:	e1a00009 	mov	r0, r9
  3c7f08:	eb1b5acd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7f0c:	e158000a 	cmp	r8, sl
  3c7f10:	0a00029b 	beq	3c8984 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe00>
  3c7f14:	e59aa000 	ldr	sl, [sl]
  3c7f18:	e158000a 	cmp	r8, sl
  3c7f1c:	0a000298 	beq	3c8984 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe00>
  3c7f20:	e59a3008 	ldr	r3, [sl, #8]
  3c7f24:	e3530000 	cmp	r3, #0	; 0x0
  3c7f28:	0a00000c 	beq	3c7f60 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x3dc>
  3c7f2c:	e5931004 	ldr	r1, [r3, #4]
  3c7f30:	e1a00004 	mov	r0, r4
  3c7f34:	eb1b5fde 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7f38:	e28d9fa6 	add	r9, sp, #664	; 0x298
  3c7f3c:	e3a01000 	mov	r1, #0	; 0x0
  3c7f40:	e1a0b000 	mov	fp, r0
  3c7f44:	e1a00009 	mov	r0, r9
  3c7f48:	eb1b5770 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7f4c:	e1a0000b 	mov	r0, fp
  3c7f50:	e1a01009 	mov	r1, r9
  3c7f54:	eb1b5b6b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7f58:	e1a00009 	mov	r0, r9
  3c7f5c:	eb1b5ab8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7f60:	e158000a 	cmp	r8, sl
  3c7f64:	0a000289 	beq	3c8990 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe0c>
  3c7f68:	e59aa000 	ldr	sl, [sl]
  3c7f6c:	e158000a 	cmp	r8, sl
  3c7f70:	0a000286 	beq	3c8990 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe0c>
  3c7f74:	e59a3008 	ldr	r3, [sl, #8]
  3c7f78:	e3530000 	cmp	r3, #0	; 0x0
  3c7f7c:	0a00000c 	beq	3c7fb4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x430>
  3c7f80:	e5931004 	ldr	r1, [r3, #4]
  3c7f84:	e1a00004 	mov	r0, r4
  3c7f88:	eb1b5fc9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7f8c:	e28d9fa2 	add	r9, sp, #648	; 0x288
  3c7f90:	e3a01000 	mov	r1, #0	; 0x0
  3c7f94:	e1a0b000 	mov	fp, r0
  3c7f98:	e1a00009 	mov	r0, r9
  3c7f9c:	eb1b575b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7fa0:	e1a0000b 	mov	r0, fp
  3c7fa4:	e1a01009 	mov	r1, r9
  3c7fa8:	eb1b5b56 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c7fac:	e1a00009 	mov	r0, r9
  3c7fb0:	eb1b5aa3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c7fb4:	e158000a 	cmp	r8, sl
  3c7fb8:	0a000277 	beq	3c899c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe18>
  3c7fbc:	e59aa000 	ldr	sl, [sl]
  3c7fc0:	e158000a 	cmp	r8, sl
  3c7fc4:	0a000274 	beq	3c899c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe18>
  3c7fc8:	e59a3008 	ldr	r3, [sl, #8]
  3c7fcc:	e3530000 	cmp	r3, #0	; 0x0
  3c7fd0:	0a00000c 	beq	3c8008 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x484>
  3c7fd4:	e5931004 	ldr	r1, [r3, #4]
  3c7fd8:	e1a00004 	mov	r0, r4
  3c7fdc:	eb1b5fb4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c7fe0:	e28d9f9e 	add	r9, sp, #632	; 0x278
  3c7fe4:	e3a01000 	mov	r1, #0	; 0x0
  3c7fe8:	e1a0b000 	mov	fp, r0
  3c7fec:	e1a00009 	mov	r0, r9
  3c7ff0:	eb1b5746 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c7ff4:	e1a0000b 	mov	r0, fp
  3c7ff8:	e1a01009 	mov	r1, r9
  3c7ffc:	eb1b5b41 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8000:	e1a00009 	mov	r0, r9
  3c8004:	eb1b5a8e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8008:	e158000a 	cmp	r8, sl
  3c800c:	0a000265 	beq	3c89a8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe24>
  3c8010:	e59aa000 	ldr	sl, [sl]
  3c8014:	e158000a 	cmp	r8, sl
  3c8018:	0a000262 	beq	3c89a8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe24>
  3c801c:	e59a3008 	ldr	r3, [sl, #8]
  3c8020:	e3530000 	cmp	r3, #0	; 0x0
  3c8024:	0a00000c 	beq	3c805c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x4d8>
  3c8028:	e5931004 	ldr	r1, [r3, #4]
  3c802c:	e1a00004 	mov	r0, r4
  3c8030:	eb1b5f9f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8034:	e28d9f9a 	add	r9, sp, #616	; 0x268
  3c8038:	e3a01000 	mov	r1, #0	; 0x0
  3c803c:	e1a0b000 	mov	fp, r0
  3c8040:	e1a00009 	mov	r0, r9
  3c8044:	eb1b5731 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8048:	e1a0000b 	mov	r0, fp
  3c804c:	e1a01009 	mov	r1, r9
  3c8050:	eb1b5b2c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8054:	e1a00009 	mov	r0, r9
  3c8058:	eb1b5a79 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c805c:	e158000a 	cmp	r8, sl
  3c8060:	0a000253 	beq	3c89b4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe30>
  3c8064:	e59aa000 	ldr	sl, [sl]
  3c8068:	e158000a 	cmp	r8, sl
  3c806c:	0a000250 	beq	3c89b4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe30>
  3c8070:	e59a3008 	ldr	r3, [sl, #8]
  3c8074:	e3530000 	cmp	r3, #0	; 0x0
  3c8078:	0a00000c 	beq	3c80b0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x52c>
  3c807c:	e5931004 	ldr	r1, [r3, #4]
  3c8080:	e1a00004 	mov	r0, r4
  3c8084:	eb1b5f8a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8088:	e28d9f96 	add	r9, sp, #600	; 0x258
  3c808c:	e3a01000 	mov	r1, #0	; 0x0
  3c8090:	e1a0b000 	mov	fp, r0
  3c8094:	e1a00009 	mov	r0, r9
  3c8098:	eb1b571c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c809c:	e1a0000b 	mov	r0, fp
  3c80a0:	e1a01009 	mov	r1, r9
  3c80a4:	eb1b5b17 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c80a8:	e1a00009 	mov	r0, r9
  3c80ac:	eb1b5a64 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c80b0:	e158000a 	cmp	r8, sl
  3c80b4:	0a000241 	beq	3c89c0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe3c>
  3c80b8:	e59aa000 	ldr	sl, [sl]
  3c80bc:	e158000a 	cmp	r8, sl
  3c80c0:	0a00023e 	beq	3c89c0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe3c>
  3c80c4:	e59a3008 	ldr	r3, [sl, #8]
  3c80c8:	e3530000 	cmp	r3, #0	; 0x0
  3c80cc:	0a00000c 	beq	3c8104 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x580>
  3c80d0:	e5931004 	ldr	r1, [r3, #4]
  3c80d4:	e1a00004 	mov	r0, r4
  3c80d8:	eb1b5f75 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c80dc:	e28d9f92 	add	r9, sp, #584	; 0x248
  3c80e0:	e3a01000 	mov	r1, #0	; 0x0
  3c80e4:	e1a0b000 	mov	fp, r0
  3c80e8:	e1a00009 	mov	r0, r9
  3c80ec:	eb1b5707 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c80f0:	e1a0000b 	mov	r0, fp
  3c80f4:	e1a01009 	mov	r1, r9
  3c80f8:	eb1b5b02 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c80fc:	e1a00009 	mov	r0, r9
  3c8100:	eb1b5a4f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8104:	e158000a 	cmp	r8, sl
  3c8108:	0a00022f 	beq	3c89cc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe48>
  3c810c:	e59aa000 	ldr	sl, [sl]
  3c8110:	e158000a 	cmp	r8, sl
  3c8114:	0a00022c 	beq	3c89cc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe48>
  3c8118:	e59a3008 	ldr	r3, [sl, #8]
  3c811c:	e3530000 	cmp	r3, #0	; 0x0
  3c8120:	0a00000c 	beq	3c8158 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x5d4>
  3c8124:	e5931004 	ldr	r1, [r3, #4]
  3c8128:	e1a00004 	mov	r0, r4
  3c812c:	eb1b5f60 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8130:	e28d9f8e 	add	r9, sp, #568	; 0x238
  3c8134:	e3a01000 	mov	r1, #0	; 0x0
  3c8138:	e1a0b000 	mov	fp, r0
  3c813c:	e1a00009 	mov	r0, r9
  3c8140:	eb1b56f2 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8144:	e1a0000b 	mov	r0, fp
  3c8148:	e1a01009 	mov	r1, r9
  3c814c:	eb1b5aed 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8150:	e1a00009 	mov	r0, r9
  3c8154:	eb1b5a3a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8158:	e158000a 	cmp	r8, sl
  3c815c:	0a00021d 	beq	3c89d8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe54>
  3c8160:	e59aa000 	ldr	sl, [sl]
  3c8164:	e158000a 	cmp	r8, sl
  3c8168:	0a00021a 	beq	3c89d8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe54>
  3c816c:	e59a3008 	ldr	r3, [sl, #8]
  3c8170:	e3530000 	cmp	r3, #0	; 0x0
  3c8174:	0a00000c 	beq	3c81ac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x628>
  3c8178:	e5931004 	ldr	r1, [r3, #4]
  3c817c:	e1a00004 	mov	r0, r4
  3c8180:	eb1b5f4b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8184:	e28d9f8a 	add	r9, sp, #552	; 0x228
  3c8188:	e3a01000 	mov	r1, #0	; 0x0
  3c818c:	e1a0b000 	mov	fp, r0
  3c8190:	e1a00009 	mov	r0, r9
  3c8194:	eb1b56dd 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8198:	e1a0000b 	mov	r0, fp
  3c819c:	e1a01009 	mov	r1, r9
  3c81a0:	eb1b5ad8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c81a4:	e1a00009 	mov	r0, r9
  3c81a8:	eb1b5a25 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c81ac:	e158000a 	cmp	r8, sl
  3c81b0:	0a00020b 	beq	3c89e4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe60>
  3c81b4:	e59aa000 	ldr	sl, [sl]
  3c81b8:	e158000a 	cmp	r8, sl
  3c81bc:	0a000208 	beq	3c89e4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe60>
  3c81c0:	e59a3008 	ldr	r3, [sl, #8]
  3c81c4:	e3530000 	cmp	r3, #0	; 0x0
  3c81c8:	0a00000c 	beq	3c8200 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x67c>
  3c81cc:	e5931004 	ldr	r1, [r3, #4]
  3c81d0:	e1a00004 	mov	r0, r4
  3c81d4:	eb1b5f36 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c81d8:	e28d9f86 	add	r9, sp, #536	; 0x218
  3c81dc:	e3a01000 	mov	r1, #0	; 0x0
  3c81e0:	e1a0b000 	mov	fp, r0
  3c81e4:	e1a00009 	mov	r0, r9
  3c81e8:	eb1b56c8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c81ec:	e1a0000b 	mov	r0, fp
  3c81f0:	e1a01009 	mov	r1, r9
  3c81f4:	eb1b5ac3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c81f8:	e1a00009 	mov	r0, r9
  3c81fc:	eb1b5a10 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8200:	e158000a 	cmp	r8, sl
  3c8204:	0a0001f9 	beq	3c89f0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe6c>
  3c8208:	e59aa000 	ldr	sl, [sl]
  3c820c:	e158000a 	cmp	r8, sl
  3c8210:	0a0001f6 	beq	3c89f0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe6c>
  3c8214:	e59a3008 	ldr	r3, [sl, #8]
  3c8218:	e3530000 	cmp	r3, #0	; 0x0
  3c821c:	0a00000c 	beq	3c8254 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x6d0>
  3c8220:	e5931004 	ldr	r1, [r3, #4]
  3c8224:	e1a00004 	mov	r0, r4
  3c8228:	eb1b5f21 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c822c:	e28d9f82 	add	r9, sp, #520	; 0x208
  3c8230:	e3a01000 	mov	r1, #0	; 0x0
  3c8234:	e1a0b000 	mov	fp, r0
  3c8238:	e1a00009 	mov	r0, r9
  3c823c:	eb1b56b3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8240:	e1a0000b 	mov	r0, fp
  3c8244:	e1a01009 	mov	r1, r9
  3c8248:	eb1b5aae 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c824c:	e1a00009 	mov	r0, r9
  3c8250:	eb1b59fb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8254:	e158000a 	cmp	r8, sl
  3c8258:	0a0001e7 	beq	3c89fc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe78>
  3c825c:	e59aa000 	ldr	sl, [sl]
  3c8260:	e158000a 	cmp	r8, sl
  3c8264:	0a0001e4 	beq	3c89fc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe78>
  3c8268:	e59a3008 	ldr	r3, [sl, #8]
  3c826c:	e3530000 	cmp	r3, #0	; 0x0
  3c8270:	0a00000c 	beq	3c82a8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x724>
  3c8274:	e5931004 	ldr	r1, [r3, #4]
  3c8278:	e1a00004 	mov	r0, r4
  3c827c:	eb1b5f0c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8280:	e28d9f7e 	add	r9, sp, #504	; 0x1f8
  3c8284:	e3a01000 	mov	r1, #0	; 0x0
  3c8288:	e1a0b000 	mov	fp, r0
  3c828c:	e1a00009 	mov	r0, r9
  3c8290:	eb1b569e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8294:	e1a0000b 	mov	r0, fp
  3c8298:	e1a01009 	mov	r1, r9
  3c829c:	eb1b5a99 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c82a0:	e1a00009 	mov	r0, r9
  3c82a4:	eb1b59e6 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c82a8:	e158000a 	cmp	r8, sl
  3c82ac:	0a0001d5 	beq	3c8a08 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe84>
  3c82b0:	e59aa000 	ldr	sl, [sl]
  3c82b4:	e158000a 	cmp	r8, sl
  3c82b8:	0a0001d2 	beq	3c8a08 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe84>
  3c82bc:	e59a3008 	ldr	r3, [sl, #8]
  3c82c0:	e3530000 	cmp	r3, #0	; 0x0
  3c82c4:	0a00000c 	beq	3c82fc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x778>
  3c82c8:	e5931004 	ldr	r1, [r3, #4]
  3c82cc:	e1a00004 	mov	r0, r4
  3c82d0:	eb1b5ef7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c82d4:	e28d9f7a 	add	r9, sp, #488	; 0x1e8
  3c82d8:	e3a01000 	mov	r1, #0	; 0x0
  3c82dc:	e1a0b000 	mov	fp, r0
  3c82e0:	e1a00009 	mov	r0, r9
  3c82e4:	eb1b5689 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c82e8:	e1a0000b 	mov	r0, fp
  3c82ec:	e1a01009 	mov	r1, r9
  3c82f0:	eb1b5a84 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c82f4:	e1a00009 	mov	r0, r9
  3c82f8:	eb1b59d1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c82fc:	e158000a 	cmp	r8, sl
  3c8300:	0a0001c3 	beq	3c8a14 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe90>
  3c8304:	e59aa000 	ldr	sl, [sl]
  3c8308:	e158000a 	cmp	r8, sl
  3c830c:	0a0001c0 	beq	3c8a14 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe90>
  3c8310:	e59a3008 	ldr	r3, [sl, #8]
  3c8314:	e3530000 	cmp	r3, #0	; 0x0
  3c8318:	0a00000c 	beq	3c8350 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x7cc>
  3c831c:	e5931004 	ldr	r1, [r3, #4]
  3c8320:	e1a00004 	mov	r0, r4
  3c8324:	eb1b5ee2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8328:	e28d9f76 	add	r9, sp, #472	; 0x1d8
  3c832c:	e3a01000 	mov	r1, #0	; 0x0
  3c8330:	e1a0b000 	mov	fp, r0
  3c8334:	e1a00009 	mov	r0, r9
  3c8338:	eb1b5674 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c833c:	e1a0000b 	mov	r0, fp
  3c8340:	e1a01009 	mov	r1, r9
  3c8344:	eb1b5a6f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8348:	e1a00009 	mov	r0, r9
  3c834c:	eb1b59bc 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8350:	e158000a 	cmp	r8, sl
  3c8354:	0a0001b1 	beq	3c8a20 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe9c>
  3c8358:	e59aa000 	ldr	sl, [sl]
  3c835c:	e158000a 	cmp	r8, sl
  3c8360:	0a0001ae 	beq	3c8a20 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xe9c>
  3c8364:	e59a3008 	ldr	r3, [sl, #8]
  3c8368:	e3530000 	cmp	r3, #0	; 0x0
  3c836c:	0a00000c 	beq	3c83a4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x820>
  3c8370:	e5931004 	ldr	r1, [r3, #4]
  3c8374:	e1a00004 	mov	r0, r4
  3c8378:	eb1b5ecd 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c837c:	e28d9f72 	add	r9, sp, #456	; 0x1c8
  3c8380:	e3a01000 	mov	r1, #0	; 0x0
  3c8384:	e1a0b000 	mov	fp, r0
  3c8388:	e1a00009 	mov	r0, r9
  3c838c:	eb1b565f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8390:	e1a0000b 	mov	r0, fp
  3c8394:	e1a01009 	mov	r1, r9
  3c8398:	eb1b5a5a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c839c:	e1a00009 	mov	r0, r9
  3c83a0:	eb1b59a7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c83a4:	e158000a 	cmp	r8, sl
  3c83a8:	0a00019f 	beq	3c8a2c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xea8>
  3c83ac:	e59aa000 	ldr	sl, [sl]
  3c83b0:	e158000a 	cmp	r8, sl
  3c83b4:	0a00019c 	beq	3c8a2c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xea8>
  3c83b8:	e59a3008 	ldr	r3, [sl, #8]
  3c83bc:	e3530000 	cmp	r3, #0	; 0x0
  3c83c0:	0a00000c 	beq	3c83f8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x874>
  3c83c4:	e5931004 	ldr	r1, [r3, #4]
  3c83c8:	e1a00004 	mov	r0, r4
  3c83cc:	eb1b5eb8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c83d0:	e28d9f6e 	add	r9, sp, #440	; 0x1b8
  3c83d4:	e3a01000 	mov	r1, #0	; 0x0
  3c83d8:	e1a0b000 	mov	fp, r0
  3c83dc:	e1a00009 	mov	r0, r9
  3c83e0:	eb1b564a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c83e4:	e1a0000b 	mov	r0, fp
  3c83e8:	e1a01009 	mov	r1, r9
  3c83ec:	eb1b5a45 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c83f0:	e1a00009 	mov	r0, r9
  3c83f4:	eb1b5992 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c83f8:	e158000a 	cmp	r8, sl
  3c83fc:	0a00018d 	beq	3c8a38 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xeb4>
  3c8400:	e59aa000 	ldr	sl, [sl]
  3c8404:	e158000a 	cmp	r8, sl
  3c8408:	0a00018a 	beq	3c8a38 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xeb4>
  3c840c:	e59a3008 	ldr	r3, [sl, #8]
  3c8410:	e3530000 	cmp	r3, #0	; 0x0
  3c8414:	0a00000c 	beq	3c844c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x8c8>
  3c8418:	e5931004 	ldr	r1, [r3, #4]
  3c841c:	e1a00004 	mov	r0, r4
  3c8420:	eb1b5ea3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8424:	e28d9f6a 	add	r9, sp, #424	; 0x1a8
  3c8428:	e3a01000 	mov	r1, #0	; 0x0
  3c842c:	e1a0b000 	mov	fp, r0
  3c8430:	e1a00009 	mov	r0, r9
  3c8434:	eb1b5635 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8438:	e1a0000b 	mov	r0, fp
  3c843c:	e1a01009 	mov	r1, r9
  3c8440:	eb1b5a30 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8444:	e1a00009 	mov	r0, r9
  3c8448:	eb1b597d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c844c:	e158000a 	cmp	r8, sl
  3c8450:	0a000012 	beq	3c84a0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x91c>
  3c8454:	e59a3000 	ldr	r3, [sl]
  3c8458:	e1580003 	cmp	r8, r3
  3c845c:	0a00000f 	beq	3c84a0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x91c>
  3c8460:	e5933008 	ldr	r3, [r3, #8]
  3c8464:	e3530000 	cmp	r3, #0	; 0x0
  3c8468:	0a00000c 	beq	3c84a0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x91c>
  3c846c:	e5931004 	ldr	r1, [r3, #4]
  3c8470:	e1a00004 	mov	r0, r4
  3c8474:	eb1b5e8e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8478:	e28d8f66 	add	r8, sp, #408	; 0x198
  3c847c:	e3a01000 	mov	r1, #0	; 0x0
  3c8480:	e1a0a000 	mov	sl, r0
  3c8484:	e1a00008 	mov	r0, r8
  3c8488:	eb1b5620 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c848c:	e1a0000a 	mov	r0, sl
  3c8490:	e1a01008 	mov	r1, r8
  3c8494:	eb1b5a1b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8498:	e1a00008 	mov	r0, r8
  3c849c:	eb1b5968 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c84a0:	e59f15e0 	ldr	r1, [pc, #1504]	; 3c8a88 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf04>
  3c84a4:	e1a00007 	mov	r0, r7
  3c84a8:	e3a08000 	mov	r8, #0	; 0x0
  3c84ac:	e08f1001 	add	r1, pc, r1
  3c84b0:	eb1b5e7f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c84b4:	e1a01004 	mov	r1, r4
  3c84b8:	eb1b5a12 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c84bc:	e59d200c 	ldr	r2, [sp, #12]
  3c84c0:	e1a01007 	mov	r1, r7
  3c84c4:	e2820008 	add	r0, r2, #8	; 0x8
  3c84c8:	eb1b7965 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3c84cc:	e3a0000c 	mov	r0, #12	; 0xc
  3c84d0:	ebff1061 	bl	38c65c <_Znwj>
  3c84d4:	e59f25b0 	ldr	r2, [pc, #1456]	; 3c8a8c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf08>
  3c84d8:	e59f15b0 	ldr	r1, [pc, #1456]	; 3c8a90 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf0c>
  3c84dc:	e7962002 	ldr	r2, [r6, r2]
  3c84e0:	e08f1001 	add	r1, pc, r1
  3c84e4:	e282200c 	add	r2, r2, #12	; 0xc
  3c84e8:	e1a03000 	mov	r3, r0
  3c84ec:	e59d0014 	ldr	r0, [sp, #20]
  3c84f0:	e5838000 	str	r8, [r3]
  3c84f4:	e5838004 	str	r8, [r3, #4]
  3c84f8:	e5832008 	str	r2, [r3, #8]
  3c84fc:	e58d3358 	str	r3, [sp, #856]
  3c8500:	eb1a998a 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  3c8504:	e59f1588 	ldr	r1, [pc, #1416]	; 3c8a94 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf10>
  3c8508:	e08f1001 	add	r1, pc, r1
  3c850c:	e590a004 	ldr	sl, [r0, #4]
  3c8510:	e1a0000a 	mov	r0, sl
  3c8514:	ebfea147 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c8518:	e1500008 	cmp	r0, r8
  3c851c:	0a0000e2 	beq	3c88ac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xd28>
  3c8520:	e59f1570 	ldr	r1, [pc, #1392]	; 3c8a98 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf14>
  3c8524:	e1a0000a 	mov	r0, sl
  3c8528:	e08f1001 	add	r1, pc, r1
  3c852c:	ebfea141 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c8530:	e1500008 	cmp	r0, r8
  3c8534:	0a0000dc 	beq	3c88ac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xd28>
  3c8538:	e59d3358 	ldr	r3, [sp, #856]
  3c853c:	e5838004 	str	r8, [r3, #4]
  3c8540:	e59d3358 	ldr	r3, [sp, #856]
  3c8544:	e59d235c 	ldr	r2, [sp, #860]
  3c8548:	e5832000 	str	r2, [r3]
  3c854c:	e59d3358 	ldr	r3, [sp, #856]
  3c8550:	e5933004 	ldr	r3, [r3, #4]
  3c8554:	e3530002 	cmp	r3, #2	; 0x2
  3c8558:	0a0000dd 	beq	3c88d4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xd50>
  3c855c:	e5d53120 	ldrb	r3, [r5, #288]
  3c8560:	e3530000 	cmp	r3, #0	; 0x0
  3c8564:	0a000071 	beq	3c8730 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xbac>
  3c8568:	e28d8fc6 	add	r8, sp, #792	; 0x318
  3c856c:	e3a01000 	mov	r1, #0	; 0x0
  3c8570:	e1a00008 	mov	r0, r8
  3c8574:	e28dbf5e 	add	fp, sp, #376	; 0x178
  3c8578:	eb1b55b0 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c857c:	e59f1518 	ldr	r1, [pc, #1304]	; 3c8a9c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf18>
  3c8580:	e1a00008 	mov	r0, r8
  3c8584:	e28d9f5a 	add	r9, sp, #360	; 0x168
  3c8588:	e08f1001 	add	r1, pc, r1
  3c858c:	e28daf56 	add	sl, sp, #344	; 0x158
  3c8590:	eb1b5e47 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8594:	e28d3f52 	add	r3, sp, #328	; 0x148
  3c8598:	e58d3010 	str	r3, [sp, #16]
  3c859c:	e28d3f4a 	add	r3, sp, #296	; 0x128
  3c85a0:	e58d301c 	str	r3, [sp, #28]
  3c85a4:	e28d1f4e 	add	r1, sp, #312	; 0x138
  3c85a8:	e59d3358 	ldr	r3, [sp, #856]
  3c85ac:	e58d1014 	str	r1, [sp, #20]
  3c85b0:	e5931004 	ldr	r1, [r3, #4]
  3c85b4:	e1a02000 	mov	r2, r0
  3c85b8:	e1a0000b 	mov	r0, fp
  3c85bc:	e58d2004 	str	r2, [sp, #4]
  3c85c0:	eb1b55d2 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c85c4:	e59d2004 	ldr	r2, [sp, #4]
  3c85c8:	e1a0100b 	mov	r1, fp
  3c85cc:	e1a00002 	mov	r0, r2
  3c85d0:	eb1b59cc 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c85d4:	e1a0000b 	mov	r0, fp
  3c85d8:	eb1b5919 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c85dc:	e59f14bc 	ldr	r1, [pc, #1212]	; 3c8aa0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf1c>
  3c85e0:	e1a00008 	mov	r0, r8
  3c85e4:	e08f1001 	add	r1, pc, r1
  3c85e8:	eb1b5e31 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c85ec:	e1a01007 	mov	r1, r7
  3c85f0:	eb1b59c4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c85f4:	e59f14a8 	ldr	r1, [pc, #1192]	; 3c8aa4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf20>
  3c85f8:	e1a00008 	mov	r0, r8
  3c85fc:	e08f1001 	add	r1, pc, r1
  3c8600:	eb1b5e2b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8604:	e59f349c 	ldr	r3, [pc, #1180]	; 3c8aa8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf24>
  3c8608:	e7963003 	ldr	r3, [r6, r3]
  3c860c:	e5931000 	ldr	r1, [r3]
  3c8610:	e1a0b000 	mov	fp, r0
  3c8614:	e1a00009 	mov	r0, r9
  3c8618:	eb1b55bc 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c861c:	e1a01009 	mov	r1, r9
  3c8620:	e1a0000b 	mov	r0, fp
  3c8624:	eb1b59b7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8628:	e1a00009 	mov	r0, r9
  3c862c:	eb1b5904 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8630:	e59f1474 	ldr	r1, [pc, #1140]	; 3c8aac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf28>
  3c8634:	e1a00008 	mov	r0, r8
  3c8638:	e08f1001 	add	r1, pc, r1
  3c863c:	eb1b5e1c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8640:	e595108c 	ldr	r1, [r5, #140]
  3c8644:	e1a09000 	mov	r9, r0
  3c8648:	e1a0000a 	mov	r0, sl
  3c864c:	eb1b55af 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8650:	e1a0100a 	mov	r1, sl
  3c8654:	e1a00009 	mov	r0, r9
  3c8658:	eb1b59aa 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c865c:	e1a0000a 	mov	r0, sl
  3c8660:	eb1b58f7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8664:	e59f1444 	ldr	r1, [pc, #1092]	; 3c8ab0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf2c>
  3c8668:	e1a00008 	mov	r0, r8
  3c866c:	e08f1001 	add	r1, pc, r1
  3c8670:	eb1b5e0f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8674:	e1a0a000 	mov	sl, r0
  3c8678:	e2850008 	add	r0, r5, #8	; 0x8
  3c867c:	eb00f3a4 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  3c8680:	e1a01000 	mov	r1, r0
  3c8684:	e59d0010 	ldr	r0, [sp, #16]
  3c8688:	eb1b55a0 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c868c:	e59d1010 	ldr	r1, [sp, #16]
  3c8690:	e1a0000a 	mov	r0, sl
  3c8694:	eb1b599b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8698:	e59d0010 	ldr	r0, [sp, #16]
  3c869c:	eb1b58e8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c86a0:	e59f140c 	ldr	r1, [pc, #1036]	; 3c8ab4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf30>
  3c86a4:	e1a00008 	mov	r0, r8
  3c86a8:	e08f1001 	add	r1, pc, r1
  3c86ac:	eb1b5e00 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c86b0:	e1a0a000 	mov	sl, r0
  3c86b4:	e2850014 	add	r0, r5, #20	; 0x14
  3c86b8:	eb00f395 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  3c86bc:	e1a01000 	mov	r1, r0
  3c86c0:	e59d0014 	ldr	r0, [sp, #20]
  3c86c4:	eb1b5591 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c86c8:	e59d1014 	ldr	r1, [sp, #20]
  3c86cc:	e1a0000a 	mov	r0, sl
  3c86d0:	eb1b598c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c86d4:	e59d0014 	ldr	r0, [sp, #20]
  3c86d8:	eb1b58d9 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c86dc:	e59f13d4 	ldr	r1, [pc, #980]	; 3c8ab8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf34>
  3c86e0:	e1a00008 	mov	r0, r8
  3c86e4:	e08f1001 	add	r1, pc, r1
  3c86e8:	eb1b5df1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c86ec:	e1a0a000 	mov	sl, r0
  3c86f0:	e2850020 	add	r0, r5, #32	; 0x20
  3c86f4:	eb00f38b 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  3c86f8:	e1a01000 	mov	r1, r0
  3c86fc:	e59d001c 	ldr	r0, [sp, #28]
  3c8700:	eb1b5582 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c8704:	e59d101c 	ldr	r1, [sp, #28]
  3c8708:	e1a0000a 	mov	r0, sl
  3c870c:	eb1b597d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8710:	e59d001c 	ldr	r0, [sp, #28]
  3c8714:	eb1b58ca 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8718:	e1a00005 	mov	r0, r5
  3c871c:	e1a01008 	mov	r1, r8
  3c8720:	e3a02001 	mov	r2, #1	; 0x1
  3c8724:	eb21a154 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  3c8728:	e1a00008 	mov	r0, r8
  3c872c:	eb1b58c4 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8730:	e59d200c 	ldr	r2, [sp, #12]
  3c8734:	e28d0e35 	add	r0, sp, #848	; 0x350
  3c8738:	e59da358 	ldr	sl, [sp, #856]
  3c873c:	e2858048 	add	r8, r5, #72	; 0x48
  3c8740:	e282100c 	add	r1, r2, #12	; 0xc
  3c8744:	eb228a73 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3c8748:	e59d9350 	ldr	r9, [sp, #848]
  3c874c:	e28aa008 	add	sl, sl, #8	; 0x8
  3c8750:	e1a00009 	mov	r0, r9
  3c8754:	ebfe9f82 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3c8758:	e1a01009 	mov	r1, r9
  3c875c:	e1a02000 	mov	r2, r0
  3c8760:	e1a0000a 	mov	r0, sl
  3c8764:	eb229d87 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3c8768:	e59d0350 	ldr	r0, [sp, #848]
  3c876c:	e28d1e36 	add	r1, sp, #864	; 0x360
  3c8770:	e240000c 	sub	r0, r0, #12	; 0xc
  3c8774:	eb2295ff 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c8778:	e1a00008 	mov	r0, r8
  3c877c:	eb14b882 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  3c8780:	e5952040 	ldr	r2, [r5, #64]
  3c8784:	e5953038 	ldr	r3, [r5, #56]
  3c8788:	e2422004 	sub	r2, r2, #4	; 0x4
  3c878c:	e1530002 	cmp	r3, r2
  3c8790:	0a0000ad 	beq	3c8a4c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xec8>
  3c8794:	e3530000 	cmp	r3, #0	; 0x0
  3c8798:	159d2358 	ldrne	r2, [sp, #856]
  3c879c:	15832000 	strne	r2, [r3]
  3c87a0:	15953038 	ldrne	r3, [r5, #56]
  3c87a4:	e2833004 	add	r3, r3, #4	; 0x4
  3c87a8:	e5853038 	str	r3, [r5, #56]
  3c87ac:	e1a00008 	mov	r0, r8
  3c87b0:	eb14b879 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  3c87b4:	e1a00004 	mov	r0, r4
  3c87b8:	eb1b58a1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c87bc:	e1a00007 	mov	r0, r7
  3c87c0:	eb1b589f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c87c4:	e59d000c 	ldr	r0, [sp, #12]
  3c87c8:	eb228424 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3c87cc:	e59d3008 	ldr	r3, [sp, #8]
  3c87d0:	e2833001 	add	r3, r3, #1	; 0x1
  3c87d4:	e58d3008 	str	r3, [sp, #8]
  3c87d8:	e3530006 	cmp	r3, #6	; 0x6
  3c87dc:	1afffd01 	bne	3c7be8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x64>
  3c87e0:	e59d003c 	ldr	r0, [sp, #60]
  3c87e4:	e28d4fd2 	add	r4, sp, #840	; 0x348
  3c87e8:	eb0001ab 	bl	3c8e9c <_ZN16GSWeaponShopMenu8exitShopEv>
  3c87ec:	e28d5c01 	add	r5, sp, #256	; 0x100
  3c87f0:	ebff210a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c87f4:	eb0632dc 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3c87f8:	ebff77db 	bl	3a676c <_ZN7DayTime3GetEv>
  3c87fc:	e59d103c 	ldr	r1, [sp, #60]
  3c8800:	e1c121d0 	ldrd	r2, [r1, #16]
  3c8804:	e1c021f0 	strd	r2, [r0, #16]
  3c8808:	e1a00004 	mov	r0, r4
  3c880c:	eb023b3b 	bl	457500 <_ZN8SaveGameC1Ev>
  3c8810:	eb024eed 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3c8814:	e1a01000 	mov	r1, r0
  3c8818:	e1a00004 	mov	r0, r4
  3c881c:	eb023b91 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3c8820:	ebff2142 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c8824:	e59f1290 	ldr	r1, [pc, #656]	; 3c8abc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf38>
  3c8828:	e3a02000 	mov	r2, #0	; 0x0
  3c882c:	e08f1001 	add	r1, pc, r1
  3c8830:	eb05e333 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3c8834:	ebff213d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c8838:	e59f2280 	ldr	r2, [pc, #640]	; 3c8ac0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf3c>
  3c883c:	e3a03000 	mov	r3, #0	; 0x0
  3c8840:	e08f2002 	add	r2, pc, r2
  3c8844:	e1a01000 	mov	r1, r0
  3c8848:	e1a00005 	mov	r0, r5
  3c884c:	eb014653 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c8850:	e1a00005 	mov	r0, r5
  3c8854:	eb153fe7 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c8858:	e1a00004 	mov	r0, r4
  3c885c:	eb023b42 	bl	45756c <_ZN8SaveGameD1Ev>
  3c8860:	e28ddfdb 	add	sp, sp, #876	; 0x36c
  3c8864:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c8868:	e1a0000a 	mov	r0, sl
  3c886c:	ebfea191 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3c8870:	e3500000 	cmp	r0, #0	; 0x0
  3c8874:	0afffcf3 	beq	3c7c48 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xc4>
  3c8878:	e59f81fc 	ldr	r8, [pc, #508]	; 3c8a7c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xef8>
  3c887c:	e7969008 	ldr	r9, [r6, r8]
  3c8880:	e1a00009 	mov	r0, r9
  3c8884:	eb0209de 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  3c8888:	e1a0000a 	mov	r0, sl
  3c888c:	ebfea237 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3c8890:	e59f322c 	ldr	r3, [pc, #556]	; 3c8ac4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf40>
  3c8894:	e1a00009 	mov	r0, r9
  3c8898:	e7961003 	ldr	r1, [r6, r3]
  3c889c:	e59f3224 	ldr	r3, [pc, #548]	; 3c8ac8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf44>
  3c88a0:	e7962003 	ldr	r2, [r6, r3]
  3c88a4:	ebfea05d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3c88a8:	eafffce7 	b	3c7c4c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xc8>
  3c88ac:	e59d3358 	ldr	r3, [sp, #856]
  3c88b0:	e3a02002 	mov	r2, #2	; 0x2
  3c88b4:	e5832004 	str	r2, [r3, #4]
  3c88b8:	e59d3358 	ldr	r3, [sp, #856]
  3c88bc:	e59d235c 	ldr	r2, [sp, #860]
  3c88c0:	e5832000 	str	r2, [r3]
  3c88c4:	e59d3358 	ldr	r3, [sp, #856]
  3c88c8:	e5933004 	ldr	r3, [r3, #4]
  3c88cc:	e3530002 	cmp	r3, #2	; 0x2
  3c88d0:	1affff21 	bne	3c855c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x9d8>
  3c88d4:	e59f11f0 	ldr	r1, [pc, #496]	; 3c8acc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf48>
  3c88d8:	e1a00004 	mov	r0, r4
  3c88dc:	e28daf62 	add	sl, sp, #392	; 0x188
  3c88e0:	e28d8fd5 	add	r8, sp, #852	; 0x354
  3c88e4:	e08f1001 	add	r1, pc, r1
  3c88e8:	eb1b5d71 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c88ec:	e3a01000 	mov	r1, #0	; 0x0
  3c88f0:	e1a09000 	mov	r9, r0
  3c88f4:	e1a0000a 	mov	r0, sl
  3c88f8:	eb1b5504 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c88fc:	e1a0100a 	mov	r1, sl
  3c8900:	e1a00009 	mov	r0, r9
  3c8904:	eb1b58ff 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8908:	e1a0000a 	mov	r0, sl
  3c890c:	eb1b584c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c8910:	e59f11b8 	ldr	r1, [pc, #440]	; 3c8ad0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf4c>
  3c8914:	e1a00007 	mov	r0, r7
  3c8918:	e08f1001 	add	r1, pc, r1
  3c891c:	eb1b5d64 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c8920:	e1a01004 	mov	r1, r4
  3c8924:	eb1b58f7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c8928:	e59f11a4 	ldr	r1, [pc, #420]	; 3c8ad4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xf50>
  3c892c:	e28d2fd9 	add	r2, sp, #868	; 0x364
  3c8930:	e1a00008 	mov	r0, r8
  3c8934:	e08f1001 	add	r1, pc, r1
  3c8938:	eb2297f7 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3c893c:	e59d300c 	ldr	r3, [sp, #12]
  3c8940:	e1a01008 	mov	r1, r8
  3c8944:	e283000c 	add	r0, r3, #12	; 0xc
  3c8948:	eb2279f3 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  3c894c:	e1a00008 	mov	r0, r8
  3c8950:	eb2298c7 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c8954:	e59d100c 	ldr	r1, [sp, #12]
  3c8958:	e2810034 	add	r0, r1, #52	; 0x34
  3c895c:	e3a01000 	mov	r1, #0	; 0x0
  3c8960:	eb21ff8b 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3c8964:	e59d200c 	ldr	r2, [sp, #12]
  3c8968:	e1a01007 	mov	r1, r7
  3c896c:	e2820008 	add	r0, r2, #8	; 0x8
  3c8970:	eb1b783b 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3c8974:	eafffef8 	b	3c855c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x9d8>
  3c8978:	e1a0a008 	mov	sl, r8
  3c897c:	e158000a 	cmp	r8, sl
  3c8980:	1afffd63 	bne	3c7f14 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x390>
  3c8984:	e1a0a008 	mov	sl, r8
  3c8988:	e158000a 	cmp	r8, sl
  3c898c:	1afffd75 	bne	3c7f68 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x3e4>
  3c8990:	e1a0a008 	mov	sl, r8
  3c8994:	e158000a 	cmp	r8, sl
  3c8998:	1afffd87 	bne	3c7fbc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x438>
  3c899c:	e1a0a008 	mov	sl, r8
  3c89a0:	e158000a 	cmp	r8, sl
  3c89a4:	1afffd99 	bne	3c8010 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x48c>
  3c89a8:	e1a0a008 	mov	sl, r8
  3c89ac:	e158000a 	cmp	r8, sl
  3c89b0:	1afffdab 	bne	3c8064 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x4e0>
  3c89b4:	e1a0a008 	mov	sl, r8
  3c89b8:	e158000a 	cmp	r8, sl
  3c89bc:	1afffdbd 	bne	3c80b8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x534>
  3c89c0:	e1a0a008 	mov	sl, r8
  3c89c4:	e158000a 	cmp	r8, sl
  3c89c8:	1afffdcf 	bne	3c810c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x588>
  3c89cc:	e1a0a008 	mov	sl, r8
  3c89d0:	e158000a 	cmp	r8, sl
  3c89d4:	1afffde1 	bne	3c8160 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x5dc>
  3c89d8:	e1a0a008 	mov	sl, r8
  3c89dc:	e158000a 	cmp	r8, sl
  3c89e0:	1afffdf3 	bne	3c81b4 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x630>
  3c89e4:	e1a0a008 	mov	sl, r8
  3c89e8:	e158000a 	cmp	r8, sl
  3c89ec:	1afffe05 	bne	3c8208 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x684>
  3c89f0:	e1a0a008 	mov	sl, r8
  3c89f4:	e158000a 	cmp	r8, sl
  3c89f8:	1afffe17 	bne	3c825c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x6d8>
  3c89fc:	e1a0a008 	mov	sl, r8
  3c8a00:	e158000a 	cmp	r8, sl
  3c8a04:	1afffe29 	bne	3c82b0 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x72c>
  3c8a08:	e1a0a008 	mov	sl, r8
  3c8a0c:	e158000a 	cmp	r8, sl
  3c8a10:	1afffe3b 	bne	3c8304 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x780>
  3c8a14:	e1a0a008 	mov	sl, r8
  3c8a18:	e158000a 	cmp	r8, sl
  3c8a1c:	1afffe4d 	bne	3c8358 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x7d4>
  3c8a20:	e1a0a008 	mov	sl, r8
  3c8a24:	e158000a 	cmp	r8, sl
  3c8a28:	1afffe5f 	bne	3c83ac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x828>
  3c8a2c:	e1a0a008 	mov	sl, r8
  3c8a30:	e158000a 	cmp	r8, sl
  3c8a34:	1afffe71 	bne	3c8400 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x87c>
  3c8a38:	e1a0a008 	mov	sl, r8
  3c8a3c:	eafffe82 	b	3c844c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x8c8>
  3c8a40:	e59d000c 	ldr	r0, [sp, #12]
  3c8a44:	eb228385 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3c8a48:	eaffff5f 	b	3c87cc <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xc48>
  3c8a4c:	e2850020 	add	r0, r5, #32	; 0x20
  3c8a50:	e28d1fd6 	add	r1, sp, #856	; 0x358
  3c8a54:	eb011d2c 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  3c8a58:	eaffff53 	b	3c87ac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0xc28>
  3c8a5c:	009eb464 	.word	0x009eb464
  3c8a60:	00003748 	.word	0x00003748
  3c8a64:	000047e0 	.word	0x000047e0
  3c8a68:	0099d2cc 	.word	0x0099d2cc
  3c8a6c:	00abd8f0 	.word	0x00abd8f0
  3c8a70:	0096276c 	.word	0x0096276c
  3c8a74:	0096276c 	.word	0x0096276c
  3c8a78:	000021d8 	.word	0x000021d8
  3c8a7c:	000020f0 	.word	0x000020f0
  3c8a80:	00962598 	.word	0x00962598
  3c8a84:	009c895c 	.word	0x009c895c
  3c8a88:	009d5b0c 	.word	0x009d5b0c
  3c8a8c:	00004b4c 	.word	0x00004b4c
  3c8a90:	00961e78 	.word	0x00961e78
  3c8a94:	009c869c 	.word	0x009c869c
  3c8a98:	00961e3c 	.word	0x00961e3c
  3c8a9c:	00961dec 	.word	0x00961dec
  3c8aa0:	009e664c 	.word	0x009e664c
  3c8aa4:	00961d84 	.word	0x00961d84
  3c8aa8:	000012c8 	.word	0x000012c8
  3c8aac:	00961d54 	.word	0x00961d54
  3c8ab0:	00961d30 	.word	0x00961d30
  3c8ab4:	00961d0c 	.word	0x00961d0c
  3c8ab8:	00961cec 	.word	0x00961cec
  3c8abc:	00964b44 	.word	0x00964b44
  3c8ac0:	00964acc 	.word	0x00964acc
  3c8ac4:	00001e00 	.word	0x00001e00
  3c8ac8:	00001838 	.word	0x00001838
  3c8acc:	00961a88 	.word	0x00961a88
  3c8ad0:	009d56a0 	.word	0x009d56a0
  3c8ad4:	009abbb0 	.word	0x009abbb0
