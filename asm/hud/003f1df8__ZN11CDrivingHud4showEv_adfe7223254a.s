/* _ZN11CDrivingHud4showEv
 * CDrivingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25679
 * Address: 0x003f1df8  Size: 0x6a4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25679
 * Status: analysis listing
 */

003f1df8 <_ZN11CDrivingHud4showEv>:
  3f1df8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3f1dfc:	e59f568c 	ldr	r5, [pc, #1676]	; 3f2490 <_ZN11CDrivingHud4showEv+0x698>
  3f1e00:	e59f668c 	ldr	r6, [pc, #1676]	; 3f2494 <_ZN11CDrivingHud4showEv+0x69c>
  3f1e04:	e3a03001 	mov	r3, #1	; 0x1
  3f1e08:	e08f5005 	add	r5, pc, r5
  3f1e0c:	e5c03004 	strb	r3, [r0, #4]
  3f1e10:	e3a08c01 	mov	r8, #256	; 0x100
  3f1e14:	e3a09000 	mov	r9, #0	; 0x0
  3f1e18:	e7953006 	ldr	r3, [r5, r6]
  3f1e1c:	e24dd004 	sub	sp, sp, #4	; 0x4
  3f1e20:	e1a04000 	mov	r4, r0
  3f1e24:	e5931000 	ldr	r1, [r3]
  3f1e28:	e30038b8 	movw	r3, #2232	; 0x8b8
  3f1e2c:	e181a0d3 	ldrd	sl, [r1, r3]
  3f1e30:	e00a2008 	and	r2, sl, r8
  3f1e34:	e00b3009 	and	r3, fp, r9
  3f1e38:	e3520c01 	cmp	r2, #256	; 0x100
  3f1e3c:	0a0000f2 	beq	3f220c <_ZN11CDrivingHud4showEv+0x414>
  3f1e40:	e1c420d8 	ldrd	r2, [r4, #8]
  3f1e44:	e3a08901 	mov	r8, #16384	; 0x4000
  3f1e48:	e3a09000 	mov	r9, #0	; 0x0
  3f1e4c:	e0020008 	and	r0, r2, r8
  3f1e50:	e0031009 	and	r1, r3, r9
  3f1e54:	e190c001 	orrs	ip, r0, r1
  3f1e58:	1a0000e3 	bne	3f21ec <_ZN11CDrivingHud4showEv+0x3f4>
  3f1e5c:	e3a08801 	mov	r8, #65536	; 0x10000
  3f1e60:	e3a09000 	mov	r9, #0	; 0x0
  3f1e64:	e0020008 	and	r0, r2, r8
  3f1e68:	e0031009 	and	r1, r3, r9
  3f1e6c:	e190c001 	orrs	ip, r0, r1
  3f1e70:	1a0000d5 	bne	3f21cc <_ZN11CDrivingHud4showEv+0x3d4>
  3f1e74:	e3a08601 	mov	r8, #1048576	; 0x100000
  3f1e78:	e3a09000 	mov	r9, #0	; 0x0
  3f1e7c:	e0020008 	and	r0, r2, r8
  3f1e80:	e0031009 	and	r1, r3, r9
  3f1e84:	e190c001 	orrs	ip, r0, r1
  3f1e88:	1a0000c7 	bne	3f21ac <_ZN11CDrivingHud4showEv+0x3b4>
  3f1e8c:	e3a08080 	mov	r8, #128	; 0x80
  3f1e90:	e3a09000 	mov	r9, #0	; 0x0
  3f1e94:	e0020008 	and	r0, r2, r8
  3f1e98:	e0031009 	and	r1, r3, r9
  3f1e9c:	e190c001 	orrs	ip, r0, r1
  3f1ea0:	1a0000b9 	bne	3f218c <_ZN11CDrivingHud4showEv+0x394>
  3f1ea4:	e3a08c01 	mov	r8, #256	; 0x100
  3f1ea8:	e3a09000 	mov	r9, #0	; 0x0
  3f1eac:	e0020008 	and	r0, r2, r8
  3f1eb0:	e0031009 	and	r1, r3, r9
  3f1eb4:	e190c001 	orrs	ip, r0, r1
  3f1eb8:	1a0000ab 	bne	3f216c <_ZN11CDrivingHud4showEv+0x374>
  3f1ebc:	e3a08a01 	mov	r8, #4096	; 0x1000
  3f1ec0:	e3a09000 	mov	r9, #0	; 0x0
  3f1ec4:	e0020008 	and	r0, r2, r8
  3f1ec8:	e0031009 	and	r1, r3, r9
  3f1ecc:	e190c001 	orrs	ip, r0, r1
  3f1ed0:	1a00009d 	bne	3f214c <_ZN11CDrivingHud4showEv+0x354>
  3f1ed4:	e3a08b01 	mov	r8, #1024	; 0x400
  3f1ed8:	e3a09000 	mov	r9, #0	; 0x0
  3f1edc:	e0020008 	and	r0, r2, r8
  3f1ee0:	e0031009 	and	r1, r3, r9
  3f1ee4:	e190c001 	orrs	ip, r0, r1
  3f1ee8:	1a00008f 	bne	3f212c <_ZN11CDrivingHud4showEv+0x334>
  3f1eec:	e3a08202 	mov	r8, #536870912	; 0x20000000
  3f1ef0:	e3a09000 	mov	r9, #0	; 0x0
  3f1ef4:	e0020008 	and	r0, r2, r8
  3f1ef8:	e0031009 	and	r1, r3, r9
  3f1efc:	e190c001 	orrs	ip, r0, r1
  3f1f00:	1a000081 	bne	3f210c <_ZN11CDrivingHud4showEv+0x314>
  3f1f04:	e3a08302 	mov	r8, #134217728	; 0x8000000
  3f1f08:	e3a09000 	mov	r9, #0	; 0x0
  3f1f0c:	e0020008 	and	r0, r2, r8
  3f1f10:	e0031009 	and	r1, r3, r9
  3f1f14:	e190c001 	orrs	ip, r0, r1
  3f1f18:	1a000073 	bne	3f20ec <_ZN11CDrivingHud4showEv+0x2f4>
  3f1f1c:	e3a08a02 	mov	r8, #8192	; 0x2000
  3f1f20:	e3a09000 	mov	r9, #0	; 0x0
  3f1f24:	e0020008 	and	r0, r2, r8
  3f1f28:	e0031009 	and	r1, r3, r9
  3f1f2c:	e190c001 	orrs	ip, r0, r1
  3f1f30:	1a000065 	bne	3f20cc <_ZN11CDrivingHud4showEv+0x2d4>
  3f1f34:	e3a08401 	mov	r8, #16777216	; 0x1000000
  3f1f38:	e3a09000 	mov	r9, #0	; 0x0
  3f1f3c:	e0020008 	and	r0, r2, r8
  3f1f40:	e0031009 	and	r1, r3, r9
  3f1f44:	e190c001 	orrs	ip, r0, r1
  3f1f48:	1a000057 	bne	3f20ac <_ZN11CDrivingHud4showEv+0x2b4>
  3f1f4c:	e3a08402 	mov	r8, #33554432	; 0x2000000
  3f1f50:	e3a09000 	mov	r9, #0	; 0x0
  3f1f54:	e0020008 	and	r0, r2, r8
  3f1f58:	e0031009 	and	r1, r3, r9
  3f1f5c:	e190c001 	orrs	ip, r0, r1
  3f1f60:	1a000049 	bne	3f208c <_ZN11CDrivingHud4showEv+0x294>
  3f1f64:	e3a08201 	mov	r8, #268435456	; 0x10000000
  3f1f68:	e3a09000 	mov	r9, #0	; 0x0
  3f1f6c:	e0020008 	and	r0, r2, r8
  3f1f70:	e0031009 	and	r1, r3, r9
  3f1f74:	e190c001 	orrs	ip, r0, r1
  3f1f78:	1a00003b 	bne	3f206c <_ZN11CDrivingHud4showEv+0x274>
  3f1f7c:	e3a09001 	mov	r9, #1	; 0x1
  3f1f80:	e0031009 	and	r1, r3, r9
  3f1f84:	e3510000 	cmp	r1, #0	; 0x0
  3f1f88:	1a00002f 	bne	3f204c <_ZN11CDrivingHud4showEv+0x254>
  3f1f8c:	e3a08010 	mov	r8, #16	; 0x10
  3f1f90:	e3a09000 	mov	r9, #0	; 0x0
  3f1f94:	e0020008 	and	r0, r2, r8
  3f1f98:	e0031009 	and	r1, r3, r9
  3f1f9c:	e190c001 	orrs	ip, r0, r1
  3f1fa0:	1a000013 	bne	3f1ff4 <_ZN11CDrivingHud4showEv+0x1fc>
  3f1fa4:	e3a06502 	mov	r6, #8388608	; 0x800000
  3f1fa8:	e3a07000 	mov	r7, #0	; 0x0
  3f1fac:	e0020006 	and	r0, r2, r6
  3f1fb0:	e0031007 	and	r1, r3, r7
  3f1fb4:	e1903001 	orrs	r3, r0, r1
  3f1fb8:	1a000001 	bne	3f1fc4 <_ZN11CDrivingHud4showEv+0x1cc>
  3f1fbc:	e28dd004 	add	sp, sp, #4	; 0x4
  3f1fc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3f1fc4:	e3a00001 	mov	r0, #1	; 0x1
  3f1fc8:	ebffff58 	bl	3f1d30 <_Z21activateAccelerometerb>
  3f1fcc:	e59f24c4 	ldr	r2, [pc, #1220]	; 3f2498 <_ZN11CDrivingHud4showEv+0x6a0>
  3f1fd0:	e3073af4 	movw	r3, #31476	; 0x7af4
  3f1fd4:	e3403001 	movt	r3, #1	; 0x1
  3f1fd8:	e7952002 	ldr	r2, [r5, r2]
  3f1fdc:	e5922000 	ldr	r2, [r2]
  3f1fe0:	e7923003 	ldr	r3, [r2, r3]
  3f1fe4:	e5930008 	ldr	r0, [r3, #8]
  3f1fe8:	e28dd004 	add	sp, sp, #4	; 0x4
  3f1fec:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3f1ff0:	ea013353 	b	43ed44 <_ZN21DrivingControlHandler19enableAccelerometerEv>
  3f1ff4:	e7956006 	ldr	r6, [r5, r6]
  3f1ff8:	e5963000 	ldr	r3, [r6]
  3f1ffc:	e1a00003 	mov	r0, r3
  3f2000:	e5933000 	ldr	r3, [r3]
  3f2004:	e1a0e00f 	mov	lr, pc
  3f2008:	e593f140 	ldr	pc, [r3, #320]
  3f200c:	e3500000 	cmp	r0, #0	; 0x0
  3f2010:	0a00000b 	beq	3f2044 <_ZN11CDrivingHud4showEv+0x24c>
  3f2014:	e5963000 	ldr	r3, [r6]
  3f2018:	e1a00003 	mov	r0, r3
  3f201c:	e5933000 	ldr	r3, [r3]
  3f2020:	e1a0e00f 	mov	lr, pc
  3f2024:	e593f140 	ldr	pc, [r3, #320]
  3f2028:	e5903050 	ldr	r3, [r0, #80]
  3f202c:	e3530f65 	cmp	r3, #404	; 0x194
  3f2030:	0a0000c3 	beq	3f2344 <_ZN11CDrivingHud4showEv+0x54c>
  3f2034:	e3530e1f 	cmp	r3, #496	; 0x1f0
  3f2038:	0a0000c1 	beq	3f2344 <_ZN11CDrivingHud4showEv+0x54c>
  3f203c:	e353000b 	cmp	r3, #11	; 0xb
  3f2040:	0a0000bf 	beq	3f2344 <_ZN11CDrivingHud4showEv+0x54c>
  3f2044:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2048:	eaffffd5 	b	3f1fa4 <_ZN11CDrivingHud4showEv+0x1ac>
  3f204c:	e5943010 	ldr	r3, [r4, #16]
  3f2050:	e59330a8 	ldr	r3, [r3, #168]
  3f2054:	e1a00003 	mov	r0, r3
  3f2058:	e5933000 	ldr	r3, [r3]
  3f205c:	e1a0e00f 	mov	lr, pc
  3f2060:	e593f014 	ldr	pc, [r3, #20]
  3f2064:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2068:	eaffffc7 	b	3f1f8c <_ZN11CDrivingHud4showEv+0x194>
  3f206c:	e5943010 	ldr	r3, [r4, #16]
  3f2070:	e59330f4 	ldr	r3, [r3, #244]
  3f2074:	e1a00003 	mov	r0, r3
  3f2078:	e5933000 	ldr	r3, [r3]
  3f207c:	e1a0e00f 	mov	lr, pc
  3f2080:	e593f014 	ldr	pc, [r3, #20]
  3f2084:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2088:	eaffffbb 	b	3f1f7c <_ZN11CDrivingHud4showEv+0x184>
  3f208c:	e5943010 	ldr	r3, [r4, #16]
  3f2090:	e59330e0 	ldr	r3, [r3, #224]
  3f2094:	e1a00003 	mov	r0, r3
  3f2098:	e5933000 	ldr	r3, [r3]
  3f209c:	e1a0e00f 	mov	lr, pc
  3f20a0:	e593f014 	ldr	pc, [r3, #20]
  3f20a4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f20a8:	eaffffad 	b	3f1f64 <_ZN11CDrivingHud4showEv+0x16c>
  3f20ac:	e5943010 	ldr	r3, [r4, #16]
  3f20b0:	e59330a4 	ldr	r3, [r3, #164]
  3f20b4:	e1a00003 	mov	r0, r3
  3f20b8:	e5933000 	ldr	r3, [r3]
  3f20bc:	e1a0e00f 	mov	lr, pc
  3f20c0:	e593f014 	ldr	pc, [r3, #20]
  3f20c4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f20c8:	eaffff9f 	b	3f1f4c <_ZN11CDrivingHud4showEv+0x154>
  3f20cc:	e5943010 	ldr	r3, [r4, #16]
  3f20d0:	e59330e4 	ldr	r3, [r3, #228]
  3f20d4:	e1a00003 	mov	r0, r3
  3f20d8:	e5933000 	ldr	r3, [r3]
  3f20dc:	e1a0e00f 	mov	lr, pc
  3f20e0:	e593f014 	ldr	pc, [r3, #20]
  3f20e4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f20e8:	eaffff91 	b	3f1f34 <_ZN11CDrivingHud4showEv+0x13c>
  3f20ec:	e5943010 	ldr	r3, [r4, #16]
  3f20f0:	e59330d8 	ldr	r3, [r3, #216]
  3f20f4:	e1a00003 	mov	r0, r3
  3f20f8:	e5933000 	ldr	r3, [r3]
  3f20fc:	e1a0e00f 	mov	lr, pc
  3f2100:	e593f014 	ldr	pc, [r3, #20]
  3f2104:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2108:	eaffff83 	b	3f1f1c <_ZN11CDrivingHud4showEv+0x124>
  3f210c:	e5943010 	ldr	r3, [r4, #16]
  3f2110:	e59330d4 	ldr	r3, [r3, #212]
  3f2114:	e1a00003 	mov	r0, r3
  3f2118:	e5933000 	ldr	r3, [r3]
  3f211c:	e1a0e00f 	mov	lr, pc
  3f2120:	e593f014 	ldr	pc, [r3, #20]
  3f2124:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2128:	eaffff75 	b	3f1f04 <_ZN11CDrivingHud4showEv+0x10c>
  3f212c:	e5943010 	ldr	r3, [r4, #16]
  3f2130:	e59330cc 	ldr	r3, [r3, #204]
  3f2134:	e1a00003 	mov	r0, r3
  3f2138:	e5933000 	ldr	r3, [r3]
  3f213c:	e1a0e00f 	mov	lr, pc
  3f2140:	e593f014 	ldr	pc, [r3, #20]
  3f2144:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2148:	eaffff67 	b	3f1eec <_ZN11CDrivingHud4showEv+0xf4>
  3f214c:	e5943010 	ldr	r3, [r4, #16]
  3f2150:	e59330f0 	ldr	r3, [r3, #240]
  3f2154:	e1a00003 	mov	r0, r3
  3f2158:	e5933000 	ldr	r3, [r3]
  3f215c:	e1a0e00f 	mov	lr, pc
  3f2160:	e593f014 	ldr	pc, [r3, #20]
  3f2164:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2168:	eaffff59 	b	3f1ed4 <_ZN11CDrivingHud4showEv+0xdc>
  3f216c:	e5943010 	ldr	r3, [r4, #16]
  3f2170:	e59330f8 	ldr	r3, [r3, #248]
  3f2174:	e1a00003 	mov	r0, r3
  3f2178:	e5933000 	ldr	r3, [r3]
  3f217c:	e1a0e00f 	mov	lr, pc
  3f2180:	e593f014 	ldr	pc, [r3, #20]
  3f2184:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2188:	eaffff4b 	b	3f1ebc <_ZN11CDrivingHud4showEv+0xc4>
  3f218c:	e5943010 	ldr	r3, [r4, #16]
  3f2190:	e59330c8 	ldr	r3, [r3, #200]
  3f2194:	e1a00003 	mov	r0, r3
  3f2198:	e5933000 	ldr	r3, [r3]
  3f219c:	e1a0e00f 	mov	lr, pc
  3f21a0:	e593f014 	ldr	pc, [r3, #20]
  3f21a4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f21a8:	eaffff3d 	b	3f1ea4 <_ZN11CDrivingHud4showEv+0xac>
  3f21ac:	e5943010 	ldr	r3, [r4, #16]
  3f21b0:	e5933080 	ldr	r3, [r3, #128]
  3f21b4:	e1a00003 	mov	r0, r3
  3f21b8:	e5933000 	ldr	r3, [r3]
  3f21bc:	e1a0e00f 	mov	lr, pc
  3f21c0:	e593f014 	ldr	pc, [r3, #20]
  3f21c4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f21c8:	eaffff2f 	b	3f1e8c <_ZN11CDrivingHud4showEv+0x94>
  3f21cc:	e5943010 	ldr	r3, [r4, #16]
  3f21d0:	e5933078 	ldr	r3, [r3, #120]
  3f21d4:	e1a00003 	mov	r0, r3
  3f21d8:	e5933000 	ldr	r3, [r3]
  3f21dc:	e1a0e00f 	mov	lr, pc
  3f21e0:	e593f014 	ldr	pc, [r3, #20]
  3f21e4:	e1c420d8 	ldrd	r2, [r4, #8]
  3f21e8:	eaffff21 	b	3f1e74 <_ZN11CDrivingHud4showEv+0x7c>
  3f21ec:	e5943010 	ldr	r3, [r4, #16]
  3f21f0:	e5933044 	ldr	r3, [r3, #68]
  3f21f4:	e1a00003 	mov	r0, r3
  3f21f8:	e5933000 	ldr	r3, [r3]
  3f21fc:	e1a0e00f 	mov	lr, pc
  3f2200:	e593f014 	ldr	pc, [r3, #20]
  3f2204:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2208:	eaffff13 	b	3f1e5c <_ZN11CDrivingHud4showEv+0x64>
  3f220c:	e3530000 	cmp	r3, #0	; 0x0
  3f2210:	1affff0a 	bne	3f1e40 <_ZN11CDrivingHud4showEv+0x48>
  3f2214:	e5913708 	ldr	r3, [r1, #1800]
  3f2218:	e3530000 	cmp	r3, #0	; 0x0
  3f221c:	1affff07 	bne	3f1e40 <_ZN11CDrivingHud4showEv+0x48>
  3f2220:	e1c020d8 	ldrd	r2, [r0, #8]
  3f2224:	e3a08001 	mov	r8, #1	; 0x1
  3f2228:	e3a09000 	mov	r9, #0	; 0x0
  3f222c:	e0020008 	and	r0, r2, r8
  3f2230:	e0031009 	and	r1, r3, r9
  3f2234:	e190c001 	orrs	ip, r0, r1
  3f2238:	0a000006 	beq	3f2258 <_ZN11CDrivingHud4showEv+0x460>
  3f223c:	e5943010 	ldr	r3, [r4, #16]
  3f2240:	e5933038 	ldr	r3, [r3, #56]
  3f2244:	e1a00003 	mov	r0, r3
  3f2248:	e5933000 	ldr	r3, [r3]
  3f224c:	e1a0e00f 	mov	lr, pc
  3f2250:	e593f014 	ldr	pc, [r3, #20]
  3f2254:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2258:	e3a08002 	mov	r8, #2	; 0x2
  3f225c:	e3a09000 	mov	r9, #0	; 0x0
  3f2260:	e0020008 	and	r0, r2, r8
  3f2264:	e0031009 	and	r1, r3, r9
  3f2268:	e190c001 	orrs	ip, r0, r1
  3f226c:	1a00007f 	bne	3f2470 <_ZN11CDrivingHud4showEv+0x678>
  3f2270:	e3a08004 	mov	r8, #4	; 0x4
  3f2274:	e3a09000 	mov	r9, #0	; 0x0
  3f2278:	e0020008 	and	r0, r2, r8
  3f227c:	e0031009 	and	r1, r3, r9
  3f2280:	e190c001 	orrs	ip, r0, r1
  3f2284:	1a00006b 	bne	3f2438 <_ZN11CDrivingHud4showEv+0x640>
  3f2288:	e3a08008 	mov	r8, #8	; 0x8
  3f228c:	e3a09000 	mov	r9, #0	; 0x0
  3f2290:	e0020008 	and	r0, r2, r8
  3f2294:	e0031009 	and	r1, r3, r9
  3f2298:	e190c001 	orrs	ip, r0, r1
  3f229c:	1a000057 	bne	3f2400 <_ZN11CDrivingHud4showEv+0x608>
  3f22a0:	e3a08902 	mov	r8, #32768	; 0x8000
  3f22a4:	e3a09000 	mov	r9, #0	; 0x0
  3f22a8:	e0020008 	and	r0, r2, r8
  3f22ac:	e0031009 	and	r1, r3, r9
  3f22b0:	e190c001 	orrs	ip, r0, r1
  3f22b4:	1a000049 	bne	3f23e0 <_ZN11CDrivingHud4showEv+0x5e8>
  3f22b8:	e3a08701 	mov	r8, #262144	; 0x40000
  3f22bc:	e3a09000 	mov	r9, #0	; 0x0
  3f22c0:	e0020008 	and	r0, r2, r8
  3f22c4:	e0031009 	and	r1, r3, r9
  3f22c8:	e190c001 	orrs	ip, r0, r1
  3f22cc:	1a00003b 	bne	3f23c0 <_ZN11CDrivingHud4showEv+0x5c8>
  3f22d0:	e3a08702 	mov	r8, #524288	; 0x80000
  3f22d4:	e3a09000 	mov	r9, #0	; 0x0
  3f22d8:	e0020008 	and	r0, r2, r8
  3f22dc:	e0031009 	and	r1, r3, r9
  3f22e0:	e190c001 	orrs	ip, r0, r1
  3f22e4:	1a00002d 	bne	3f23a0 <_ZN11CDrivingHud4showEv+0x5a8>
  3f22e8:	e3a08802 	mov	r8, #131072	; 0x20000
  3f22ec:	e3a09000 	mov	r9, #0	; 0x0
  3f22f0:	e0020008 	and	r0, r2, r8
  3f22f4:	e0031009 	and	r1, r3, r9
  3f22f8:	e190c001 	orrs	ip, r0, r1
  3f22fc:	1a00001f 	bne	3f2380 <_ZN11CDrivingHud4showEv+0x588>
  3f2300:	e3a08602 	mov	r8, #2097152	; 0x200000
  3f2304:	e3a09000 	mov	r9, #0	; 0x0
  3f2308:	e0020008 	and	r0, r2, r8
  3f230c:	e0031009 	and	r1, r3, r9
  3f2310:	e190c001 	orrs	ip, r0, r1
  3f2314:	1a000011 	bne	3f2360 <_ZN11CDrivingHud4showEv+0x568>
  3f2318:	e3a09c02 	mov	r9, #512	; 0x200
  3f231c:	e0031009 	and	r1, r3, r9
  3f2320:	e3510000 	cmp	r1, #0	; 0x0
  3f2324:	0afffec6 	beq	3f1e44 <_ZN11CDrivingHud4showEv+0x4c>
  3f2328:	e5943010 	ldr	r3, [r4, #16]
  3f232c:	e5933090 	ldr	r3, [r3, #144]
  3f2330:	e1a00003 	mov	r0, r3
  3f2334:	e5933000 	ldr	r3, [r3]
  3f2338:	e1a0e00f 	mov	lr, pc
  3f233c:	e593f014 	ldr	pc, [r3, #20]
  3f2340:	eafffebe 	b	3f1e40 <_ZN11CDrivingHud4showEv+0x48>
  3f2344:	e5943010 	ldr	r3, [r4, #16]
  3f2348:	e59330c4 	ldr	r3, [r3, #196]
  3f234c:	e1a00003 	mov	r0, r3
  3f2350:	e5933000 	ldr	r3, [r3]
  3f2354:	e1a0e00f 	mov	lr, pc
  3f2358:	e593f014 	ldr	pc, [r3, #20]
  3f235c:	eaffff38 	b	3f2044 <_ZN11CDrivingHud4showEv+0x24c>
  3f2360:	e5943010 	ldr	r3, [r4, #16]
  3f2364:	e593307c 	ldr	r3, [r3, #124]
  3f2368:	e1a00003 	mov	r0, r3
  3f236c:	e5933000 	ldr	r3, [r3]
  3f2370:	e1a0e00f 	mov	lr, pc
  3f2374:	e593f014 	ldr	pc, [r3, #20]
  3f2378:	e1c420d8 	ldrd	r2, [r4, #8]
  3f237c:	eaffffe5 	b	3f2318 <_ZN11CDrivingHud4showEv+0x520>
  3f2380:	e5943010 	ldr	r3, [r4, #16]
  3f2384:	e5933074 	ldr	r3, [r3, #116]
  3f2388:	e1a00003 	mov	r0, r3
  3f238c:	e5933000 	ldr	r3, [r3]
  3f2390:	e1a0e00f 	mov	lr, pc
  3f2394:	e593f014 	ldr	pc, [r3, #20]
  3f2398:	e1c420d8 	ldrd	r2, [r4, #8]
  3f239c:	eaffffd7 	b	3f2300 <_ZN11CDrivingHud4showEv+0x508>
  3f23a0:	e5943010 	ldr	r3, [r4, #16]
  3f23a4:	e5933070 	ldr	r3, [r3, #112]
  3f23a8:	e1a00003 	mov	r0, r3
  3f23ac:	e5933000 	ldr	r3, [r3]
  3f23b0:	e1a0e00f 	mov	lr, pc
  3f23b4:	e593f014 	ldr	pc, [r3, #20]
  3f23b8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f23bc:	eaffffc9 	b	3f22e8 <_ZN11CDrivingHud4showEv+0x4f0>
  3f23c0:	e5943010 	ldr	r3, [r4, #16]
  3f23c4:	e5933068 	ldr	r3, [r3, #104]
  3f23c8:	e1a00003 	mov	r0, r3
  3f23cc:	e5933000 	ldr	r3, [r3]
  3f23d0:	e1a0e00f 	mov	lr, pc
  3f23d4:	e593f014 	ldr	pc, [r3, #20]
  3f23d8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f23dc:	eaffffbb 	b	3f22d0 <_ZN11CDrivingHud4showEv+0x4d8>
  3f23e0:	e5943010 	ldr	r3, [r4, #16]
  3f23e4:	e5933040 	ldr	r3, [r3, #64]
  3f23e8:	e1a00003 	mov	r0, r3
  3f23ec:	e5933000 	ldr	r3, [r3]
  3f23f0:	e1a0e00f 	mov	lr, pc
  3f23f4:	e593f014 	ldr	pc, [r3, #20]
  3f23f8:	e1c420d8 	ldrd	r2, [r4, #8]
  3f23fc:	eaffffad 	b	3f22b8 <_ZN11CDrivingHud4showEv+0x4c0>
  3f2400:	e5943010 	ldr	r3, [r4, #16]
  3f2404:	e5933050 	ldr	r3, [r3, #80]
  3f2408:	e1a00003 	mov	r0, r3
  3f240c:	e5933000 	ldr	r3, [r3]
  3f2410:	e1a0e00f 	mov	lr, pc
  3f2414:	e593f014 	ldr	pc, [r3, #20]
  3f2418:	e5943010 	ldr	r3, [r4, #16]
  3f241c:	e5933054 	ldr	r3, [r3, #84]
  3f2420:	e1a00003 	mov	r0, r3
  3f2424:	e5933000 	ldr	r3, [r3]
  3f2428:	e1a0e00f 	mov	lr, pc
  3f242c:	e593f014 	ldr	pc, [r3, #20]
  3f2430:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2434:	eaffff99 	b	3f22a0 <_ZN11CDrivingHud4showEv+0x4a8>
  3f2438:	e5943010 	ldr	r3, [r4, #16]
  3f243c:	e5933048 	ldr	r3, [r3, #72]
  3f2440:	e1a00003 	mov	r0, r3
  3f2444:	e5933000 	ldr	r3, [r3]
  3f2448:	e1a0e00f 	mov	lr, pc
  3f244c:	e593f014 	ldr	pc, [r3, #20]
  3f2450:	e5943010 	ldr	r3, [r4, #16]
  3f2454:	e593304c 	ldr	r3, [r3, #76]
  3f2458:	e1a00003 	mov	r0, r3
  3f245c:	e5933000 	ldr	r3, [r3]
  3f2460:	e1a0e00f 	mov	lr, pc
  3f2464:	e593f014 	ldr	pc, [r3, #20]
  3f2468:	e1c420d8 	ldrd	r2, [r4, #8]
  3f246c:	eaffff85 	b	3f2288 <_ZN11CDrivingHud4showEv+0x490>
  3f2470:	e5943010 	ldr	r3, [r4, #16]
  3f2474:	e593303c 	ldr	r3, [r3, #60]
  3f2478:	e1a00003 	mov	r0, r3
  3f247c:	e5933000 	ldr	r3, [r3]
  3f2480:	e1a0e00f 	mov	lr, pc
  3f2484:	e593f014 	ldr	pc, [r3, #20]
  3f2488:	e1c420d8 	ldrd	r2, [r4, #8]
  3f248c:	eaffff77 	b	3f2270 <_ZN11CDrivingHud4showEv+0x478>
  3f2490:	00a9369c 	.word	0x00a9369c
  3f2494:	00003748 	.word	0x00003748
  3f2498:	000047e0 	.word	0x000047e0
