/* _ZN7Vehicle17_handleDriverLeanEv
 * Vehicle::_handleDriverLean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34301
 * Address: 0x00620cd8  Size: 0x4f8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34301
 * Status: analysis listing
 */

00620cd8 <_ZN7Vehicle17_handleDriverLeanEv>:
  620cd8:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  620cdc:	e5d03351 	ldrb	r3, [r0, #849]
  620ce0:	e59f54e0 	ldr	r5, [pc, #1248]	; 6211c8 <_ZN7Vehicle17_handleDriverLeanEv+0x4f0>
  620ce4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  620ce8:	e3530000 	cmp	r3, #0	; 0x0
  620cec:	e1a04000 	mov	r4, r0
  620cf0:	e08f5005 	add	r5, pc, r5
  620cf4:	059027d0 	ldreq	r2, [r0, #2000]
  620cf8:	0a00000d 	beq	620d34 <_ZN7Vehicle17_handleDriverLeanEv+0x5c>
  620cfc:	e59037d0 	ldr	r3, [r0, #2000]
  620d00:	e3a08c01 	mov	r8, #256	; 0x100
  620d04:	e3a09000 	mov	r9, #0	; 0x0
  620d08:	e3530000 	cmp	r3, #0	; 0x0
  620d0c:	e1a02003 	mov	r2, r3
  620d10:	d3a00000 	movle	r0, #0	; 0x0
  620d14:	c59417dc 	ldrgt	r1, [r4, #2012]
  620d18:	c5910000 	ldrgt	r0, [r1]
  620d1c:	e30018b8 	movw	r1, #2232	; 0x8b8
  620d20:	e18060d1 	ldrd	r6, [r0, r1]
  620d24:	e0060008 	and	r0, r6, r8
  620d28:	e0071009 	and	r1, r7, r9
  620d2c:	e3500c01 	cmp	r0, #256	; 0x100
  620d30:	0a000010 	beq	620d78 <_ZN7Vehicle17_handleDriverLeanEv+0xa0>
  620d34:	e3520000 	cmp	r2, #0	; 0x0
  620d38:	d3a03000 	movle	r3, #0	; 0x0
  620d3c:	c59437dc 	ldrgt	r3, [r4, #2012]
  620d40:	c5933000 	ldrgt	r3, [r3]
  620d44:	e5931884 	ldr	r1, [r3, #2180]
  620d48:	e3510000 	cmp	r1, #0	; 0x0
  620d4c:	0a000007 	beq	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620d50:	e30018b8 	movw	r1, #2232	; 0x8b8
  620d54:	e3a06c01 	mov	r6, #256	; 0x100
  620d58:	e3a07000 	mov	r7, #0	; 0x0
  620d5c:	e18380d1 	ldrd	r8, [r3, r1]
  620d60:	e0080006 	and	r0, r8, r6
  620d64:	e0091007 	and	r1, r9, r7
  620d68:	e3500c01 	cmp	r0, #256	; 0x100
  620d6c:	0a000054 	beq	620ec4 <_ZN7Vehicle17_handleDriverLeanEv+0x1ec>
  620d70:	e28dd00c 	add	sp, sp, #12	; 0xc
  620d74:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  620d78:	e3510000 	cmp	r1, #0	; 0x0
  620d7c:	1affffec 	bne	620d34 <_ZN7Vehicle17_handleDriverLeanEv+0x5c>
  620d80:	e3a08502 	mov	r8, #8388608	; 0x800000
  620d84:	e3a09000 	mov	r9, #0	; 0x0
  620d88:	e0060008 	and	r0, r6, r8
  620d8c:	e0071009 	and	r1, r7, r9
  620d90:	e3500502 	cmp	r0, #8388608	; 0x800000
  620d94:	1affffe6 	bne	620d34 <_ZN7Vehicle17_handleDriverLeanEv+0x5c>
  620d98:	e3510000 	cmp	r1, #0	; 0x0
  620d9c:	1affffe4 	bne	620d34 <_ZN7Vehicle17_handleDriverLeanEv+0x5c>
  620da0:	e3530000 	cmp	r3, #0	; 0x0
  620da4:	d1a02001 	movle	r2, r1
  620da8:	c59427dc 	ldrgt	r2, [r4, #2012]
  620dac:	c5922000 	ldrgt	r2, [r2]
  620db0:	e2822e6a 	add	r2, r2, #1696	; 0x6a0
  620db4:	e282200c 	add	r2, r2, #12	; 0xc
  620db8:	edd27a00 	flds	s15, [r2]
  620dbc:	eef57ac0 	fcmpezs	s15
  620dc0:	eef1fa10 	fmstat
  620dc4:	5a000082 	bpl	620fd4 <_ZN7Vehicle17_handleDriverLeanEv+0x2fc>
  620dc8:	e59422c4 	ldr	r2, [r4, #708]
  620dcc:	e3520000 	cmp	r2, #0	; 0x0
  620dd0:	1a00007f 	bne	620fd4 <_ZN7Vehicle17_handleDriverLeanEv+0x2fc>
  620dd4:	e3530000 	cmp	r3, #0	; 0x0
  620dd8:	e3a01018 	mov	r1, #24	; 0x18
  620ddc:	d3a00000 	movle	r0, #0	; 0x0
  620de0:	c59437dc 	ldrgt	r3, [r4, #2012]
  620de4:	c5930000 	ldrgt	r0, [r3]
  620de8:	e280006c 	add	r0, r0, #108	; 0x6c
  620dec:	ebfab163 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  620df0:	e2506000 	subs	r6, r0, #0	; 0x0
  620df4:	1a0000db 	bne	621168 <_ZN7Vehicle17_handleDriverLeanEv+0x490>
  620df8:	e59437d0 	ldr	r3, [r4, #2000]
  620dfc:	e1a00004 	mov	r0, r4
  620e00:	e3530000 	cmp	r3, #0	; 0x0
  620e04:	c59437dc 	ldrgt	r3, [r4, #2012]
  620e08:	c5936000 	ldrgt	r6, [r3]
  620e0c:	ebffff8b 	bl	620c40 <_ZNK7Vehicle19getBurnoutAnimationEv>
  620e10:	e59fc3b4 	ldr	ip, [pc, #948]	; 6211cc <_ZN7Vehicle17_handleDriverLeanEv+0x4f4>
  620e14:	e3a0307d 	mov	r3, #125	; 0x7d
  620e18:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  620e1c:	e3a0e000 	mov	lr, #0	; 0x0
  620e20:	e58de004 	str	lr, [sp, #4]
  620e24:	e795c00c 	ldr	ip, [r5, ip]
  620e28:	e58dc000 	str	ip, [sp]
  620e2c:	e1a01000 	mov	r1, r0
  620e30:	e1a00006 	mov	r0, r6
  620e34:	ebfd5911 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  620e38:	e59437d0 	ldr	r3, [r4, #2000]
  620e3c:	e3530000 	cmp	r3, #0	; 0x0
  620e40:	d3a02000 	movle	r2, #0	; 0x0
  620e44:	c59427dc 	ldrgt	r2, [r4, #2012]
  620e48:	c5922000 	ldrgt	r2, [r2]
  620e4c:	e2822e6a 	add	r2, r2, #1696	; 0x6a0
  620e50:	e282200c 	add	r2, r2, #12	; 0xc
  620e54:	edd27a00 	flds	s15, [r2]
  620e58:	eef57ac0 	fcmpezs	s15
  620e5c:	eef1fa10 	fmstat
  620e60:	5a00000a 	bpl	620e90 <_ZN7Vehicle17_handleDriverLeanEv+0x1b8>
  620e64:	e2842e52 	add	r2, r4, #1312	; 0x520
  620e68:	e2822004 	add	r2, r2, #4	; 0x4
  620e6c:	edd27a00 	flds	s15, [r2]
  620e70:	eef57ac0 	fcmpezs	s15
  620e74:	eef1fa10 	fmstat
  620e78:	da000004 	ble	620e90 <_ZN7Vehicle17_handleDriverLeanEv+0x1b8>
  620e7c:	e59422c4 	ldr	r2, [r4, #708]
  620e80:	e2422001 	sub	r2, r2, #1	; 0x1
  620e84:	e3520001 	cmp	r2, #1	; 0x1
  620e88:	83a02001 	movhi	r2, #1	; 0x1
  620e8c:	85c42350 	strbhi	r2, [r4, #848]
  620e90:	e3530000 	cmp	r3, #0	; 0x0
  620e94:	d3a03000 	movle	r3, #0	; 0x0
  620e98:	c59437dc 	ldrgt	r3, [r4, #2012]
  620e9c:	c5933000 	ldrgt	r3, [r3]
  620ea0:	e2833e6a 	add	r3, r3, #1696	; 0x6a0
  620ea4:	e283300c 	add	r3, r3, #12	; 0xc
  620ea8:	edd37a00 	flds	s15, [r3]
  620eac:	eef57ac0 	fcmpezs	s15
  620eb0:	eef1fa10 	fmstat
  620eb4:	ba000088 	blt	6210dc <_ZN7Vehicle17_handleDriverLeanEv+0x404>
  620eb8:	e3a03000 	mov	r3, #0	; 0x0
  620ebc:	e5c43350 	strb	r3, [r4, #848]
  620ec0:	eaffffaa 	b	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620ec4:	e3510000 	cmp	r1, #0	; 0x0
  620ec8:	1affffa8 	bne	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620ecc:	e3520000 	cmp	r2, #0	; 0x0
  620ed0:	d1a03001 	movle	r3, r1
  620ed4:	c59437dc 	ldrgt	r3, [r4, #2012]
  620ed8:	c5933000 	ldrgt	r3, [r3]
  620edc:	e5d3361f 	ldrb	r3, [r3, #1567]
  620ee0:	e3530000 	cmp	r3, #0	; 0x0
  620ee4:	0affffa1 	beq	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620ee8:	e3520000 	cmp	r2, #0	; 0x0
  620eec:	d3a03000 	movle	r3, #0	; 0x0
  620ef0:	c59437dc 	ldrgt	r3, [r4, #2012]
  620ef4:	c5933000 	ldrgt	r3, [r3]
  620ef8:	e59339c0 	ldr	r3, [r3, #2496]
  620efc:	e3530000 	cmp	r3, #0	; 0x0
  620f00:	1affff9a 	bne	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620f04:	e3520000 	cmp	r2, #0	; 0x0
  620f08:	e30018b8 	movw	r1, #2232	; 0x8b8
  620f0c:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  620f10:	e3a09000 	mov	r9, #0	; 0x0
  620f14:	c59437dc 	ldrgt	r3, [r4, #2012]
  620f18:	c5933000 	ldrgt	r3, [r3]
  620f1c:	e18100d3 	ldrd	r0, [r1, r3]
  620f20:	e0006008 	and	r6, r0, r8
  620f24:	e0017009 	and	r7, r1, r9
  620f28:	e3560102 	cmp	r6, #-2147483648	; 0x80000000
  620f2c:	0a000025 	beq	620fc8 <_ZN7Vehicle17_handleDriverLeanEv+0x2f0>
  620f30:	e3a08000 	mov	r8, #0	; 0x0
  620f34:	e3a09001 	mov	r9, #1	; 0x1
  620f38:	e0006008 	and	r6, r0, r8
  620f3c:	e0017009 	and	r7, r1, r9
  620f40:	e3560000 	cmp	r6, #0	; 0x0
  620f44:	1a000001 	bne	620f50 <_ZN7Vehicle17_handleDriverLeanEv+0x278>
  620f48:	e3570001 	cmp	r7, #1	; 0x1
  620f4c:	0affff87 	beq	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620f50:	e59432c4 	ldr	r3, [r4, #708]
  620f54:	e3530001 	cmp	r3, #1	; 0x1
  620f58:	9a000084 	bls	621170 <_ZN7Vehicle17_handleDriverLeanEv+0x498>
  620f5c:	e3530003 	cmp	r3, #3	; 0x3
  620f60:	1affff82 	bne	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620f64:	ebfa0abc 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  620f68:	e59437d0 	ldr	r3, [r4, #2000]
  620f6c:	e3a020cc 	mov	r2, #204	; 0xcc
  620f70:	e3530000 	cmp	r3, #0	; 0x0
  620f74:	d3a01000 	movle	r1, #0	; 0x0
  620f78:	c59437dc 	ldrgt	r3, [r4, #2012]
  620f7c:	c5931000 	ldrgt	r1, [r3]
  620f80:	e2811070 	add	r1, r1, #112	; 0x70
  620f84:	ebff17b2 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  620f88:	e3500000 	cmp	r0, #0	; 0x0
  620f8c:	daffff77 	ble	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620f90:	e59437d0 	ldr	r3, [r4, #2000]
  620f94:	e3a010cc 	mov	r1, #204	; 0xcc
  620f98:	e59fc22c 	ldr	ip, [pc, #556]	; 6211cc <_ZN7Vehicle17_handleDriverLeanEv+0x4f4>
  620f9c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  620fa0:	e3530000 	cmp	r3, #0	; 0x0
  620fa4:	e3a0e000 	mov	lr, #0	; 0x0
  620fa8:	d3a00000 	movle	r0, #0	; 0x0
  620fac:	c59437dc 	ldrgt	r3, [r4, #2012]
  620fb0:	e795c00c 	ldr	ip, [r5, ip]
  620fb4:	c5930000 	ldrgt	r0, [r3]
  620fb8:	e3a0307d 	mov	r3, #125	; 0x7d
  620fbc:	e88d5000 	stm	sp, {ip, lr}
  620fc0:	ebfd58ae 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  620fc4:	eaffff69 	b	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620fc8:	e3570000 	cmp	r7, #0	; 0x0
  620fcc:	0affff67 	beq	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  620fd0:	eaffffd6 	b	620f30 <_ZN7Vehicle17_handleDriverLeanEv+0x258>
  620fd4:	e5d42350 	ldrb	r2, [r4, #848]
  620fd8:	e3520000 	cmp	r2, #0	; 0x0
  620fdc:	1affff7c 	bne	620dd4 <_ZN7Vehicle17_handleDriverLeanEv+0xfc>
  620fe0:	e3530000 	cmp	r3, #0	; 0x0
  620fe4:	c59427dc 	ldrgt	r2, [r4, #2012]
  620fe8:	c5922000 	ldrgt	r2, [r2]
  620fec:	e5921884 	ldr	r1, [r2, #2180]
  620ff0:	e3510000 	cmp	r1, #0	; 0x0
  620ff4:	0affff90 	beq	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  620ff8:	e30018b8 	movw	r1, #2232	; 0x8b8
  620ffc:	e3a06c01 	mov	r6, #256	; 0x100
  621000:	e3a07000 	mov	r7, #0	; 0x0
  621004:	e18280d1 	ldrd	r8, [r2, r1]
  621008:	e0080006 	and	r0, r8, r6
  62100c:	e0091007 	and	r1, r9, r7
  621010:	e3500c01 	cmp	r0, #256	; 0x100
  621014:	1affff88 	bne	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  621018:	e3510000 	cmp	r1, #0	; 0x0
  62101c:	1affff86 	bne	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  621020:	e3530000 	cmp	r3, #0	; 0x0
  621024:	d1a02001 	movle	r2, r1
  621028:	c59427dc 	ldrgt	r2, [r4, #2012]
  62102c:	c5922000 	ldrgt	r2, [r2]
  621030:	e5d2261f 	ldrb	r2, [r2, #1567]
  621034:	e3520000 	cmp	r2, #0	; 0x0
  621038:	0affff7f 	beq	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  62103c:	e3530000 	cmp	r3, #0	; 0x0
  621040:	d3a02000 	movle	r2, #0	; 0x0
  621044:	c59427dc 	ldrgt	r2, [r4, #2012]
  621048:	c5922000 	ldrgt	r2, [r2]
  62104c:	e59229c0 	ldr	r2, [r2, #2496]
  621050:	e3520000 	cmp	r2, #0	; 0x0
  621054:	1affff78 	bne	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  621058:	e3530000 	cmp	r3, #0	; 0x0
  62105c:	e30018b8 	movw	r1, #2232	; 0x8b8
  621060:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  621064:	e3a09000 	mov	r9, #0	; 0x0
  621068:	c59427dc 	ldrgt	r2, [r4, #2012]
  62106c:	c5922000 	ldrgt	r2, [r2]
  621070:	e18100d2 	ldrd	r0, [r1, r2]
  621074:	e0006008 	and	r6, r0, r8
  621078:	e0017009 	and	r7, r1, r9
  62107c:	e3560102 	cmp	r6, #-2147483648	; 0x80000000
  621080:	0a00004c 	beq	6211b8 <_ZN7Vehicle17_handleDriverLeanEv+0x4e0>
  621084:	e3a08000 	mov	r8, #0	; 0x0
  621088:	e3a09001 	mov	r9, #1	; 0x1
  62108c:	e0006008 	and	r6, r0, r8
  621090:	e0017009 	and	r7, r1, r9
  621094:	e3560000 	cmp	r6, #0	; 0x0
  621098:	1a000001 	bne	6210a4 <_ZN7Vehicle17_handleDriverLeanEv+0x3cc>
  62109c:	e3570001 	cmp	r7, #1	; 0x1
  6210a0:	0affff65 	beq	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  6210a4:	e59402c4 	ldr	r0, [r4, #708]
  6210a8:	e3500000 	cmp	r0, #0	; 0x0
  6210ac:	1a000011 	bne	6210f8 <_ZN7Vehicle17_handleDriverLeanEv+0x420>
  6210b0:	e3530000 	cmp	r3, #0	; 0x0
  6210b4:	e3a010bf 	mov	r1, #191	; 0xbf
  6210b8:	e3a020b1 	mov	r2, #177	; 0xb1
  6210bc:	c59437dc 	ldrgt	r3, [r4, #2012]
  6210c0:	c5930000 	ldrgt	r0, [r3]
  6210c4:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  6210c8:	eddf7a3d 	flds	s15, [pc, #244]
  6210cc:	edcd7a00 	fsts	s15, [sp]
  6210d0:	ebfd5855 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  6210d4:	e59437d0 	ldr	r3, [r4, #2000]
  6210d8:	eaffff57 	b	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  6210dc:	e2843e52 	add	r3, r4, #1312	; 0x520
  6210e0:	e2833004 	add	r3, r3, #4	; 0x4
  6210e4:	edd37a00 	flds	s15, [r3]
  6210e8:	eef57a40 	fcmpzs	s15
  6210ec:	eef1fa10 	fmstat
  6210f0:	1affff1e 	bne	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  6210f4:	eaffff6f 	b	620eb8 <_ZN7Vehicle17_handleDriverLeanEv+0x1e0>
  6210f8:	e3500001 	cmp	r0, #1	; 0x1
  6210fc:	0a000026 	beq	62119c <_ZN7Vehicle17_handleDriverLeanEv+0x4c4>
  621100:	e3500003 	cmp	r0, #3	; 0x3
  621104:	1affff4c 	bne	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  621108:	ebfa0a53 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  62110c:	e59437d0 	ldr	r3, [r4, #2000]
  621110:	e3a020cc 	mov	r2, #204	; 0xcc
  621114:	e3530000 	cmp	r3, #0	; 0x0
  621118:	d3a01000 	movle	r1, #0	; 0x0
  62111c:	c59437dc 	ldrgt	r3, [r4, #2012]
  621120:	c5931000 	ldrgt	r1, [r3]
  621124:	e2811070 	add	r1, r1, #112	; 0x70
  621128:	ebff1749 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  62112c:	e3500000 	cmp	r0, #0	; 0x0
  621130:	da00000c 	ble	621168 <_ZN7Vehicle17_handleDriverLeanEv+0x490>
  621134:	e59437d0 	ldr	r3, [r4, #2000]
  621138:	e3a010cc 	mov	r1, #204	; 0xcc
  62113c:	e59fc088 	ldr	ip, [pc, #136]	; 6211cc <_ZN7Vehicle17_handleDriverLeanEv+0x4f4>
  621140:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  621144:	e3530000 	cmp	r3, #0	; 0x0
  621148:	e3a0e000 	mov	lr, #0	; 0x0
  62114c:	d3a00000 	movle	r0, #0	; 0x0
  621150:	c59437dc 	ldrgt	r3, [r4, #2012]
  621154:	e795c00c 	ldr	ip, [r5, ip]
  621158:	c5930000 	ldrgt	r0, [r3]
  62115c:	e3a0307d 	mov	r3, #125	; 0x7d
  621160:	e88d5000 	stm	sp, {ip, lr}
  621164:	ebfd5845 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  621168:	e59437d0 	ldr	r3, [r4, #2000]
  62116c:	eaffff32 	b	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  621170:	e3520000 	cmp	r2, #0	; 0x0
  621174:	e3a010bf 	mov	r1, #191	; 0xbf
  621178:	d3a00000 	movle	r0, #0	; 0x0
  62117c:	e3a020b1 	mov	r2, #177	; 0xb1
  621180:	c59437dc 	ldrgt	r3, [r4, #2012]
  621184:	eddf7a0e 	flds	s15, [pc, #56]
  621188:	c5930000 	ldrgt	r0, [r3]
  62118c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  621190:	edcd7a00 	fsts	s15, [sp]
  621194:	ebfd5824 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  621198:	eafffef4 	b	620d70 <_ZN7Vehicle17_handleDriverLeanEv+0x98>
  62119c:	e3530000 	cmp	r3, #0	; 0x0
  6211a0:	e3a010bf 	mov	r1, #191	; 0xbf
  6211a4:	d3a00000 	movle	r0, #0	; 0x0
  6211a8:	e3a020c2 	mov	r2, #194	; 0xc2
  6211ac:	c59437dc 	ldrgt	r3, [r4, #2012]
  6211b0:	c5930000 	ldrgt	r0, [r3]
  6211b4:	eaffffc2 	b	6210c4 <_ZN7Vehicle17_handleDriverLeanEv+0x3ec>
  6211b8:	e3570000 	cmp	r7, #0	; 0x0
  6211bc:	0affff1e 	beq	620e3c <_ZN7Vehicle17_handleDriverLeanEv+0x164>
  6211c0:	eaffffaf 	b	621084 <_ZN7Vehicle17_handleDriverLeanEv+0x3ac>
  6211c4:	42fa0000 	.word	0x42fa0000
  6211c8:	008647b4 	.word	0x008647b4
  6211cc:	00002340 	.word	0x00002340
