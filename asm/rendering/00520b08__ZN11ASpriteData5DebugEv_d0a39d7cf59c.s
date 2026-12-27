/* _ZN11ASpriteData5DebugEv
 * ASpriteData::Debug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14611
 * Address: 0x00520b08  Size: 0x878
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14611
 * Status: analysis listing
 */

00520b08 <_ZN11ASpriteData5DebugEv>:
  520b08:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  520b0c:	e1a04000 	mov	r4, r0
  520b10:	e59f07ac 	ldr	r0, [pc, #1964]	; 5212c4 <_ZN11ASpriteData5DebugEv+0x7bc>
  520b14:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  520b18:	e5941000 	ldr	r1, [r4]
  520b1c:	e08f0000 	add	r0, pc, r0
  520b20:	eb0f90f8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520b24:	e5943000 	ldr	r3, [r4]
  520b28:	e3530000 	cmp	r3, #0	; 0x0
  520b2c:	da000077 	ble	520d10 <_ZN11ASpriteData5DebugEv+0x208>
  520b30:	e59f3790 	ldr	r3, [pc, #1936]	; 5212c8 <_ZN11ASpriteData5DebugEv+0x7c0>
  520b34:	e3a09000 	mov	r9, #0	; 0x0
  520b38:	e59fa78c 	ldr	sl, [pc, #1932]	; 5212cc <_ZN11ASpriteData5DebugEv+0x7c4>
  520b3c:	e1a0b009 	mov	fp, r9
  520b40:	e08f3003 	add	r3, pc, r3
  520b44:	e58d300c 	str	r3, [sp, #12]
  520b48:	e59f3780 	ldr	r3, [pc, #1920]	; 5212d0 <_ZN11ASpriteData5DebugEv+0x7c8>
  520b4c:	e08fa00a 	add	sl, pc, sl
  520b50:	e59f877c 	ldr	r8, [pc, #1916]	; 5212d4 <_ZN11ASpriteData5DebugEv+0x7cc>
  520b54:	e08f3003 	add	r3, pc, r3
  520b58:	e58d3010 	str	r3, [sp, #16]
  520b5c:	e59f3774 	ldr	r3, [pc, #1908]	; 5212d8 <_ZN11ASpriteData5DebugEv+0x7d0>
  520b60:	e08f8008 	add	r8, pc, r8
  520b64:	e08f3003 	add	r3, pc, r3
  520b68:	e58d3014 	str	r3, [sp, #20]
  520b6c:	e59f3768 	ldr	r3, [pc, #1896]	; 5212dc <_ZN11ASpriteData5DebugEv+0x7d4>
  520b70:	e58d3004 	str	r3, [sp, #4]
  520b74:	e59f3764 	ldr	r3, [pc, #1892]	; 5212e0 <_ZN11ASpriteData5DebugEv+0x7d8>
  520b78:	e58d3008 	str	r3, [sp, #8]
  520b7c:	e594301c 	ldr	r3, [r4, #28]
  520b80:	e59d000c 	ldr	r0, [sp, #12]
  520b84:	e0843003 	add	r3, r4, r3
  520b88:	e0835009 	add	r5, r3, r9
  520b8c:	e7d31009 	ldrb	r1, [r3, r9]
  520b90:	e5d5c001 	ldrb	ip, [r5, #1]
  520b94:	e5d52002 	ldrb	r2, [r5, #2]
  520b98:	e5d53003 	ldrb	r3, [r5, #3]
  520b9c:	e181140c 	orr	r1, r1, ip, lsl #8
  520ba0:	e1811802 	orr	r1, r1, r2, lsl #16
  520ba4:	e1811c03 	orr	r1, r1, r3, lsl #24
  520ba8:	eb0f90d6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520bac:	e5d5c005 	ldrb	ip, [r5, #5]
  520bb0:	e5d52006 	ldrb	r2, [r5, #6]
  520bb4:	e5d51004 	ldrb	r1, [r5, #4]
  520bb8:	e5d53007 	ldrb	r3, [r5, #7]
  520bbc:	e181140c 	orr	r1, r1, ip, lsl #8
  520bc0:	e59d0010 	ldr	r0, [sp, #16]
  520bc4:	e1811802 	orr	r1, r1, r2, lsl #16
  520bc8:	e1811c03 	orr	r1, r1, r3, lsl #24
  520bcc:	eb0f90cd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520bd0:	e5d5c009 	ldrb	ip, [r5, #9]
  520bd4:	e5d5200a 	ldrb	r2, [r5, #10]
  520bd8:	e5d51008 	ldrb	r1, [r5, #8]
  520bdc:	e5d5300b 	ldrb	r3, [r5, #11]
  520be0:	e181140c 	orr	r1, r1, ip, lsl #8
  520be4:	e59d0014 	ldr	r0, [sp, #20]
  520be8:	e1811802 	orr	r1, r1, r2, lsl #16
  520bec:	e1811c03 	orr	r1, r1, r3, lsl #24
  520bf0:	eb0f90c4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520bf4:	e5d5c00d 	ldrb	ip, [r5, #13]
  520bf8:	e59d3004 	ldr	r3, [sp, #4]
  520bfc:	e5d5200e 	ldrb	r2, [r5, #14]
  520c00:	e5d5100c 	ldrb	r1, [r5, #12]
  520c04:	e08f0003 	add	r0, pc, r3
  520c08:	e5d5300f 	ldrb	r3, [r5, #15]
  520c0c:	e181140c 	orr	r1, r1, ip, lsl #8
  520c10:	e1811802 	orr	r1, r1, r2, lsl #16
  520c14:	e1811c03 	orr	r1, r1, r3, lsl #24
  520c18:	eb0f90ba 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520c1c:	e59d3008 	ldr	r3, [sp, #8]
  520c20:	e5d5c011 	ldrb	ip, [r5, #17]
  520c24:	e5d52012 	ldrb	r2, [r5, #18]
  520c28:	e08f0003 	add	r0, pc, r3
  520c2c:	e5d51010 	ldrb	r1, [r5, #16]
  520c30:	e5d53013 	ldrb	r3, [r5, #19]
  520c34:	e181140c 	orr	r1, r1, ip, lsl #8
  520c38:	e1811802 	orr	r1, r1, r2, lsl #16
  520c3c:	e1811c03 	orr	r1, r1, r3, lsl #24
  520c40:	eb0f90b0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520c44:	e5d52009 	ldrb	r2, [r5, #9]
  520c48:	e5d53008 	ldrb	r3, [r5, #8]
  520c4c:	e5d5100a 	ldrb	r1, [r5, #10]
  520c50:	e1833402 	orr	r3, r3, r2, lsl #8
  520c54:	e5d5200b 	ldrb	r2, [r5, #11]
  520c58:	e1833801 	orr	r3, r3, r1, lsl #16
  520c5c:	e1932c02 	orrs	r2, r3, r2, lsl #24
  520c60:	0a000025 	beq	520cfc <_ZN11ASpriteData5DebugEv+0x1f4>
  520c64:	e3a07000 	mov	r7, #0	; 0x0
  520c68:	e5d5c00d 	ldrb	ip, [r5, #13]
  520c6c:	e1a0000a 	mov	r0, sl
  520c70:	e5d5200e 	ldrb	r2, [r5, #14]
  520c74:	e5d5100c 	ldrb	r1, [r5, #12]
  520c78:	e5d5300f 	ldrb	r3, [r5, #15]
  520c7c:	e181140c 	orr	r1, r1, ip, lsl #8
  520c80:	e1811802 	orr	r1, r1, r2, lsl #16
  520c84:	e1813c03 	orr	r3, r1, r3, lsl #24
  520c88:	e0843003 	add	r3, r4, r3
  520c8c:	e0836187 	add	r6, r3, r7, lsl #3
  520c90:	e7d31187 	ldrb	r1, [r3, r7, lsl #3]
  520c94:	e2877001 	add	r7, r7, #1	; 0x1
  520c98:	e5d6c001 	ldrb	ip, [r6, #1]
  520c9c:	e5d62002 	ldrb	r2, [r6, #2]
  520ca0:	e5d63003 	ldrb	r3, [r6, #3]
  520ca4:	e181140c 	orr	r1, r1, ip, lsl #8
  520ca8:	e1811802 	orr	r1, r1, r2, lsl #16
  520cac:	e1811c03 	orr	r1, r1, r3, lsl #24
  520cb0:	eb0f9094 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520cb4:	e5d6c005 	ldrb	ip, [r6, #5]
  520cb8:	e5d63006 	ldrb	r3, [r6, #6]
  520cbc:	e1a00008 	mov	r0, r8
  520cc0:	e5d62004 	ldrb	r2, [r6, #4]
  520cc4:	e5d6e007 	ldrb	lr, [r6, #7]
  520cc8:	e182240c 	orr	r2, r2, ip, lsl #8
  520ccc:	e1822803 	orr	r2, r2, r3, lsl #16
  520cd0:	e1821c0e 	orr	r1, r2, lr, lsl #24
  520cd4:	eb0f908b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520cd8:	e5d50009 	ldrb	r0, [r5, #9]
  520cdc:	e5d51008 	ldrb	r1, [r5, #8]
  520ce0:	e5d5200a 	ldrb	r2, [r5, #10]
  520ce4:	e5d5300b 	ldrb	r3, [r5, #11]
  520ce8:	e1811400 	orr	r1, r1, r0, lsl #8
  520cec:	e1811802 	orr	r1, r1, r2, lsl #16
  520cf0:	e1813c03 	orr	r3, r1, r3, lsl #24
  520cf4:	e1530007 	cmp	r3, r7
  520cf8:	8affffda 	bhi	520c68 <_ZN11ASpriteData5DebugEv+0x160>
  520cfc:	e5943000 	ldr	r3, [r4]
  520d00:	e28bb001 	add	fp, fp, #1	; 0x1
  520d04:	e2899014 	add	r9, r9, #20	; 0x14
  520d08:	e153000b 	cmp	r3, fp
  520d0c:	caffff9a 	bgt	520b7c <_ZN11ASpriteData5DebugEv+0x74>
  520d10:	e59f05cc 	ldr	r0, [pc, #1484]	; 5212e4 <_ZN11ASpriteData5DebugEv+0x7dc>
  520d14:	e5941004 	ldr	r1, [r4, #4]
  520d18:	e08f0000 	add	r0, pc, r0
  520d1c:	eb0f9079 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520d20:	e5943004 	ldr	r3, [r4, #4]
  520d24:	e3530000 	cmp	r3, #0	; 0x0
  520d28:	da000035 	ble	520e04 <_ZN11ASpriteData5DebugEv+0x2fc>
  520d2c:	e59fb5b4 	ldr	fp, [pc, #1460]	; 5212e8 <_ZN11ASpriteData5DebugEv+0x7e0>
  520d30:	e3a06000 	mov	r6, #0	; 0x0
  520d34:	e59f95b0 	ldr	r9, [pc, #1456]	; 5212ec <_ZN11ASpriteData5DebugEv+0x7e4>
  520d38:	e1a07006 	mov	r7, r6
  520d3c:	e59fa5ac 	ldr	sl, [pc, #1452]	; 5212f0 <_ZN11ASpriteData5DebugEv+0x7e8>
  520d40:	e08fb00b 	add	fp, pc, fp
  520d44:	e59f85a8 	ldr	r8, [pc, #1448]	; 5212f4 <_ZN11ASpriteData5DebugEv+0x7ec>
  520d48:	e08f9009 	add	r9, pc, r9
  520d4c:	e59f35a4 	ldr	r3, [pc, #1444]	; 5212f8 <_ZN11ASpriteData5DebugEv+0x7f0>
  520d50:	e08fa00a 	add	sl, pc, sl
  520d54:	e08f8008 	add	r8, pc, r8
  520d58:	e08f3003 	add	r3, pc, r3
  520d5c:	e58d3004 	str	r3, [sp, #4]
  520d60:	e59f3594 	ldr	r3, [pc, #1428]	; 5212fc <_ZN11ASpriteData5DebugEv+0x7f4>
  520d64:	e08f3003 	add	r3, pc, r3
  520d68:	e58d3008 	str	r3, [sp, #8]
  520d6c:	e5943020 	ldr	r3, [r4, #32]
  520d70:	e1a0000b 	mov	r0, fp
  520d74:	e2877001 	add	r7, r7, #1	; 0x1
  520d78:	e0843003 	add	r3, r4, r3
  520d7c:	e0835006 	add	r5, r3, r6
  520d80:	e7d31006 	ldrb	r1, [r3, r6]
  520d84:	e286600a 	add	r6, r6, #10	; 0xa
  520d88:	eb0f905e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520d8c:	e1a00009 	mov	r0, r9
  520d90:	e5d51001 	ldrb	r1, [r5, #1]
  520d94:	eb0f905b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520d98:	e5d51003 	ldrb	r1, [r5, #3]
  520d9c:	e5d53002 	ldrb	r3, [r5, #2]
  520da0:	e1a0000a 	mov	r0, sl
  520da4:	e1831401 	orr	r1, r3, r1, lsl #8
  520da8:	e6bf1071 	sxth	r1, r1
  520dac:	eb0f9055 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520db0:	e5d51005 	ldrb	r1, [r5, #5]
  520db4:	e5d53004 	ldrb	r3, [r5, #4]
  520db8:	e1a00008 	mov	r0, r8
  520dbc:	e1831401 	orr	r1, r3, r1, lsl #8
  520dc0:	e6bf1071 	sxth	r1, r1
  520dc4:	eb0f904f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520dc8:	e5d51007 	ldrb	r1, [r5, #7]
  520dcc:	e5d53006 	ldrb	r3, [r5, #6]
  520dd0:	e59d0004 	ldr	r0, [sp, #4]
  520dd4:	e1831401 	orr	r1, r3, r1, lsl #8
  520dd8:	e6bf1071 	sxth	r1, r1
  520ddc:	eb0f9049 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520de0:	e5d51009 	ldrb	r1, [r5, #9]
  520de4:	e5d53008 	ldrb	r3, [r5, #8]
  520de8:	e59d0008 	ldr	r0, [sp, #8]
  520dec:	e1831401 	orr	r1, r3, r1, lsl #8
  520df0:	e6bf1071 	sxth	r1, r1
  520df4:	eb0f9043 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520df8:	e5943004 	ldr	r3, [r4, #4]
  520dfc:	e1530007 	cmp	r3, r7
  520e00:	caffffd9 	bgt	520d6c <_ZN11ASpriteData5DebugEv+0x264>
  520e04:	e59f04f4 	ldr	r0, [pc, #1268]	; 521300 <_ZN11ASpriteData5DebugEv+0x7f8>
  520e08:	e5941008 	ldr	r1, [r4, #8]
  520e0c:	e08f0000 	add	r0, pc, r0
  520e10:	eb0f903c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520e14:	e5943008 	ldr	r3, [r4, #8]
  520e18:	e3530000 	cmp	r3, #0	; 0x0
  520e1c:	da00001b 	ble	520e90 <_ZN11ASpriteData5DebugEv+0x388>
  520e20:	e59f94dc 	ldr	r9, [pc, #1244]	; 521304 <_ZN11ASpriteData5DebugEv+0x7fc>
  520e24:	e3a05000 	mov	r5, #0	; 0x0
  520e28:	e59fa4d8 	ldr	sl, [pc, #1240]	; 521308 <_ZN11ASpriteData5DebugEv+0x800>
  520e2c:	e59f84d8 	ldr	r8, [pc, #1240]	; 52130c <_ZN11ASpriteData5DebugEv+0x804>
  520e30:	e08f9009 	add	r9, pc, r9
  520e34:	e59f74d4 	ldr	r7, [pc, #1236]	; 521310 <_ZN11ASpriteData5DebugEv+0x808>
  520e38:	e08fa00a 	add	sl, pc, sl
  520e3c:	e08f8008 	add	r8, pc, r8
  520e40:	e08f7007 	add	r7, pc, r7
  520e44:	e5943024 	ldr	r3, [r4, #36]
  520e48:	e1a00009 	mov	r0, r9
  520e4c:	e0843003 	add	r3, r4, r3
  520e50:	e0836205 	add	r6, r3, r5, lsl #4
  520e54:	e7931205 	ldr	r1, [r3, r5, lsl #4]
  520e58:	e2855001 	add	r5, r5, #1	; 0x1
  520e5c:	eb0f9029 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520e60:	e1a0000a 	mov	r0, sl
  520e64:	e5961004 	ldr	r1, [r6, #4]
  520e68:	eb0f9026 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520e6c:	e1a00008 	mov	r0, r8
  520e70:	e5961008 	ldr	r1, [r6, #8]
  520e74:	eb0f9023 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520e78:	e1a00007 	mov	r0, r7
  520e7c:	e596100c 	ldr	r1, [r6, #12]
  520e80:	eb0f9020 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520e84:	e5943008 	ldr	r3, [r4, #8]
  520e88:	e1530005 	cmp	r3, r5
  520e8c:	caffffec 	bgt	520e44 <_ZN11ASpriteData5DebugEv+0x33c>
  520e90:	e59f047c 	ldr	r0, [pc, #1148]	; 521314 <_ZN11ASpriteData5DebugEv+0x80c>
  520e94:	e594100c 	ldr	r1, [r4, #12]
  520e98:	e08f0000 	add	r0, pc, r0
  520e9c:	eb0f9019 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520ea0:	e594300c 	ldr	r3, [r4, #12]
  520ea4:	e3530000 	cmp	r3, #0	; 0x0
  520ea8:	da000066 	ble	521048 <_ZN11ASpriteData5DebugEv+0x540>
  520eac:	e59f3464 	ldr	r3, [pc, #1124]	; 521318 <_ZN11ASpriteData5DebugEv+0x810>
  520eb0:	e3a06000 	mov	r6, #0	; 0x0
  520eb4:	e59fb460 	ldr	fp, [pc, #1120]	; 52131c <_ZN11ASpriteData5DebugEv+0x814>
  520eb8:	e1a07006 	mov	r7, r6
  520ebc:	e08f3003 	add	r3, pc, r3
  520ec0:	e58d3004 	str	r3, [sp, #4]
  520ec4:	e59f3454 	ldr	r3, [pc, #1108]	; 521320 <_ZN11ASpriteData5DebugEv+0x818>
  520ec8:	e08fb00b 	add	fp, pc, fp
  520ecc:	e59f9450 	ldr	r9, [pc, #1104]	; 521324 <_ZN11ASpriteData5DebugEv+0x81c>
  520ed0:	e08f3003 	add	r3, pc, r3
  520ed4:	e58d3008 	str	r3, [sp, #8]
  520ed8:	e59f3448 	ldr	r3, [pc, #1096]	; 521328 <_ZN11ASpriteData5DebugEv+0x820>
  520edc:	e08f9009 	add	r9, pc, r9
  520ee0:	e59fa444 	ldr	sl, [pc, #1092]	; 52132c <_ZN11ASpriteData5DebugEv+0x824>
  520ee4:	e08f3003 	add	r3, pc, r3
  520ee8:	e59f8440 	ldr	r8, [pc, #1088]	; 521330 <_ZN11ASpriteData5DebugEv+0x828>
  520eec:	e58d300c 	str	r3, [sp, #12]
  520ef0:	e08fa00a 	add	sl, pc, sl
  520ef4:	e59f3438 	ldr	r3, [pc, #1080]	; 521334 <_ZN11ASpriteData5DebugEv+0x82c>
  520ef8:	e08f8008 	add	r8, pc, r8
  520efc:	e08f3003 	add	r3, pc, r3
  520f00:	e58d3010 	str	r3, [sp, #16]
  520f04:	e59f342c 	ldr	r3, [pc, #1068]	; 521338 <_ZN11ASpriteData5DebugEv+0x830>
  520f08:	e08f3003 	add	r3, pc, r3
  520f0c:	e58d3014 	str	r3, [sp, #20]
  520f10:	e5943028 	ldr	r3, [r4, #40]
  520f14:	e1a0000b 	mov	r0, fp
  520f18:	e2877001 	add	r7, r7, #1	; 0x1
  520f1c:	e0843003 	add	r3, r4, r3
  520f20:	e0835006 	add	r5, r3, r6
  520f24:	e7d33006 	ldrb	r3, [r3, r6]
  520f28:	e286601c 	add	r6, r6, #28	; 0x1c
  520f2c:	e5d52001 	ldrb	r2, [r5, #1]
  520f30:	e1833402 	orr	r3, r3, r2, lsl #8
  520f34:	e6bf1073 	sxth	r1, r3
  520f38:	eb0f8ff2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520f3c:	e5d52003 	ldrb	r2, [r5, #3]
  520f40:	e5d53002 	ldrb	r3, [r5, #2]
  520f44:	e1a00009 	mov	r0, r9
  520f48:	e1833402 	orr	r3, r3, r2, lsl #8
  520f4c:	e6bf1073 	sxth	r1, r3
  520f50:	eb0f8fec 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520f54:	e5d5c005 	ldrb	ip, [r5, #5]
  520f58:	e5d52006 	ldrb	r2, [r5, #6]
  520f5c:	e1a0000a 	mov	r0, sl
  520f60:	e5d51004 	ldrb	r1, [r5, #4]
  520f64:	e5d53007 	ldrb	r3, [r5, #7]
  520f68:	e181140c 	orr	r1, r1, ip, lsl #8
  520f6c:	e1811802 	orr	r1, r1, r2, lsl #16
  520f70:	e1811c03 	orr	r1, r1, r3, lsl #24
  520f74:	eb0f8fe3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520f78:	e5d5c009 	ldrb	ip, [r5, #9]
  520f7c:	e5d5200a 	ldrb	r2, [r5, #10]
  520f80:	e1a00008 	mov	r0, r8
  520f84:	e5d51008 	ldrb	r1, [r5, #8]
  520f88:	e5d5300b 	ldrb	r3, [r5, #11]
  520f8c:	e181140c 	orr	r1, r1, ip, lsl #8
  520f90:	e1811802 	orr	r1, r1, r2, lsl #16
  520f94:	e1811c03 	orr	r1, r1, r3, lsl #24
  520f98:	eb0f8fda 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520f9c:	e5d5c00d 	ldrb	ip, [r5, #13]
  520fa0:	e5d5200e 	ldrb	r2, [r5, #14]
  520fa4:	e5d5100c 	ldrb	r1, [r5, #12]
  520fa8:	e5d5300f 	ldrb	r3, [r5, #15]
  520fac:	e181140c 	orr	r1, r1, ip, lsl #8
  520fb0:	e59d0004 	ldr	r0, [sp, #4]
  520fb4:	e1811802 	orr	r1, r1, r2, lsl #16
  520fb8:	e1811c03 	orr	r1, r1, r3, lsl #24
  520fbc:	eb0f8fd1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520fc0:	e5d5c011 	ldrb	ip, [r5, #17]
  520fc4:	e5d52012 	ldrb	r2, [r5, #18]
  520fc8:	e5d51010 	ldrb	r1, [r5, #16]
  520fcc:	e5d53013 	ldrb	r3, [r5, #19]
  520fd0:	e181140c 	orr	r1, r1, ip, lsl #8
  520fd4:	e59d0008 	ldr	r0, [sp, #8]
  520fd8:	e1811802 	orr	r1, r1, r2, lsl #16
  520fdc:	e1811c03 	orr	r1, r1, r3, lsl #24
  520fe0:	eb0f8fc8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520fe4:	e5d52015 	ldrb	r2, [r5, #21]
  520fe8:	e5d53014 	ldrb	r3, [r5, #20]
  520fec:	e59d000c 	ldr	r0, [sp, #12]
  520ff0:	e1833402 	orr	r3, r3, r2, lsl #8
  520ff4:	e6bf1073 	sxth	r1, r3
  520ff8:	eb0f8fc2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  520ffc:	e5d52017 	ldrb	r2, [r5, #23]
  521000:	e5d53016 	ldrb	r3, [r5, #22]
  521004:	e59d0010 	ldr	r0, [sp, #16]
  521008:	e1833402 	orr	r3, r3, r2, lsl #8
  52100c:	e6bf1073 	sxth	r1, r3
  521010:	eb0f8fbc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521014:	e5d51019 	ldrb	r1, [r5, #25]
  521018:	e5d5301a 	ldrb	r3, [r5, #26]
  52101c:	e5d52018 	ldrb	r2, [r5, #24]
  521020:	e5d5c01b 	ldrb	ip, [r5, #27]
  521024:	e1822401 	orr	r2, r2, r1, lsl #8
  521028:	e59d0014 	ldr	r0, [sp, #20]
  52102c:	e1822803 	orr	r2, r2, r3, lsl #16
  521030:	e1822c0c 	orr	r2, r2, ip, lsl #24
  521034:	e0841002 	add	r1, r4, r2
  521038:	eb0f8fb2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52103c:	e594300c 	ldr	r3, [r4, #12]
  521040:	e1530007 	cmp	r3, r7
  521044:	caffffb1 	bgt	520f10 <_ZN11ASpriteData5DebugEv+0x408>
  521048:	e59f02ec 	ldr	r0, [pc, #748]	; 52133c <_ZN11ASpriteData5DebugEv+0x834>
  52104c:	e5941010 	ldr	r1, [r4, #16]
  521050:	e08f0000 	add	r0, pc, r0
  521054:	eb0f8fab 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521058:	e5943010 	ldr	r3, [r4, #16]
  52105c:	e3530000 	cmp	r3, #0	; 0x0
  521060:	da000028 	ble	521108 <_ZN11ASpriteData5DebugEv+0x600>
  521064:	e59fb2d4 	ldr	fp, [pc, #724]	; 521340 <_ZN11ASpriteData5DebugEv+0x838>
  521068:	e3a06000 	mov	r6, #0	; 0x0
  52106c:	e59f92d0 	ldr	r9, [pc, #720]	; 521344 <_ZN11ASpriteData5DebugEv+0x83c>
  521070:	e59fa2d0 	ldr	sl, [pc, #720]	; 521348 <_ZN11ASpriteData5DebugEv+0x840>
  521074:	e08fb00b 	add	fp, pc, fp
  521078:	e59f82cc 	ldr	r8, [pc, #716]	; 52134c <_ZN11ASpriteData5DebugEv+0x844>
  52107c:	e08f9009 	add	r9, pc, r9
  521080:	e59f72c8 	ldr	r7, [pc, #712]	; 521350 <_ZN11ASpriteData5DebugEv+0x848>
  521084:	e08fa00a 	add	sl, pc, sl
  521088:	e08f8008 	add	r8, pc, r8
  52108c:	e08f7007 	add	r7, pc, r7
  521090:	e594302c 	ldr	r3, [r4, #44]
  521094:	e1a0000b 	mov	r0, fp
  521098:	e0843003 	add	r3, r4, r3
  52109c:	e0835186 	add	r5, r3, r6, lsl #3
  5210a0:	e7d33186 	ldrb	r3, [r3, r6, lsl #3]
  5210a4:	e2866001 	add	r6, r6, #1	; 0x1
  5210a8:	e5d51001 	ldrb	r1, [r5, #1]
  5210ac:	e1831401 	orr	r1, r3, r1, lsl #8
  5210b0:	eb0f8f94 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5210b4:	e5d51003 	ldrb	r1, [r5, #3]
  5210b8:	e5d53002 	ldrb	r3, [r5, #2]
  5210bc:	e1a00009 	mov	r0, r9
  5210c0:	e1831401 	orr	r1, r3, r1, lsl #8
  5210c4:	e6bf1071 	sxth	r1, r1
  5210c8:	eb0f8f8e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5210cc:	e5d51005 	ldrb	r1, [r5, #5]
  5210d0:	e5d53004 	ldrb	r3, [r5, #4]
  5210d4:	e1a0000a 	mov	r0, sl
  5210d8:	e1831401 	orr	r1, r3, r1, lsl #8
  5210dc:	e6bf1071 	sxth	r1, r1
  5210e0:	eb0f8f88 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5210e4:	e1a00008 	mov	r0, r8
  5210e8:	e5d51006 	ldrb	r1, [r5, #6]
  5210ec:	eb0f8f85 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5210f0:	e1a00007 	mov	r0, r7
  5210f4:	e5d51007 	ldrb	r1, [r5, #7]
  5210f8:	eb0f8f82 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5210fc:	e5943010 	ldr	r3, [r4, #16]
  521100:	e1530006 	cmp	r3, r6
  521104:	caffffe1 	bgt	521090 <_ZN11ASpriteData5DebugEv+0x588>
  521108:	e59f0244 	ldr	r0, [pc, #580]	; 521354 <_ZN11ASpriteData5DebugEv+0x84c>
  52110c:	e5941014 	ldr	r1, [r4, #20]
  521110:	e08f0000 	add	r0, pc, r0
  521114:	eb0f8f7b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521118:	e5943014 	ldr	r3, [r4, #20]
  52111c:	e3530000 	cmp	r3, #0	; 0x0
  521120:	da000030 	ble	5211e8 <_ZN11ASpriteData5DebugEv+0x6e0>
  521124:	e59fb22c 	ldr	fp, [pc, #556]	; 521358 <_ZN11ASpriteData5DebugEv+0x850>
  521128:	e3a06000 	mov	r6, #0	; 0x0
  52112c:	e59f9228 	ldr	r9, [pc, #552]	; 52135c <_ZN11ASpriteData5DebugEv+0x854>
  521130:	e1a07006 	mov	r7, r6
  521134:	e59fa224 	ldr	sl, [pc, #548]	; 521360 <_ZN11ASpriteData5DebugEv+0x858>
  521138:	e08fb00b 	add	fp, pc, fp
  52113c:	e59f8220 	ldr	r8, [pc, #544]	; 521364 <_ZN11ASpriteData5DebugEv+0x85c>
  521140:	e08f9009 	add	r9, pc, r9
  521144:	e08fa00a 	add	sl, pc, sl
  521148:	e08f8008 	add	r8, pc, r8
  52114c:	e5943030 	ldr	r3, [r4, #48]
  521150:	e1a0000b 	mov	r0, fp
  521154:	e2877001 	add	r7, r7, #1	; 0x1
  521158:	e0843003 	add	r3, r4, r3
  52115c:	e0835006 	add	r5, r3, r6
  521160:	e7d33006 	ldrb	r3, [r3, r6]
  521164:	e286600c 	add	r6, r6, #12	; 0xc
  521168:	e5d51001 	ldrb	r1, [r5, #1]
  52116c:	e1831401 	orr	r1, r3, r1, lsl #8
  521170:	e6bf1071 	sxth	r1, r1
  521174:	eb0f8f63 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521178:	e5d51003 	ldrb	r1, [r5, #3]
  52117c:	e5d53002 	ldrb	r3, [r5, #2]
  521180:	e1a00009 	mov	r0, r9
  521184:	e1831401 	orr	r1, r3, r1, lsl #8
  521188:	e6bf1071 	sxth	r1, r1
  52118c:	eb0f8f5d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521190:	e5d5c005 	ldrb	ip, [r5, #5]
  521194:	e5d52006 	ldrb	r2, [r5, #6]
  521198:	e1a0000a 	mov	r0, sl
  52119c:	e5d53004 	ldrb	r3, [r5, #4]
  5211a0:	e5d51007 	ldrb	r1, [r5, #7]
  5211a4:	e183340c 	orr	r3, r3, ip, lsl #8
  5211a8:	e1833802 	orr	r3, r3, r2, lsl #16
  5211ac:	e1831c01 	orr	r1, r3, r1, lsl #24
  5211b0:	eb0f8f54 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5211b4:	e5d5c009 	ldrb	ip, [r5, #9]
  5211b8:	e5d51008 	ldrb	r1, [r5, #8]
  5211bc:	e1a00008 	mov	r0, r8
  5211c0:	e5d5200a 	ldrb	r2, [r5, #10]
  5211c4:	e5d5300b 	ldrb	r3, [r5, #11]
  5211c8:	e181140c 	orr	r1, r1, ip, lsl #8
  5211cc:	e1811802 	orr	r1, r1, r2, lsl #16
  5211d0:	e1811c03 	orr	r1, r1, r3, lsl #24
  5211d4:	e0841001 	add	r1, r4, r1
  5211d8:	eb0f8f4a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5211dc:	e5943014 	ldr	r3, [r4, #20]
  5211e0:	e1530007 	cmp	r3, r7
  5211e4:	caffffd8 	bgt	52114c <_ZN11ASpriteData5DebugEv+0x644>
  5211e8:	e59f0178 	ldr	r0, [pc, #376]	; 521368 <_ZN11ASpriteData5DebugEv+0x860>
  5211ec:	e5941018 	ldr	r1, [r4, #24]
  5211f0:	e08f0000 	add	r0, pc, r0
  5211f4:	eb0f8f43 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5211f8:	e5943018 	ldr	r3, [r4, #24]
  5211fc:	e3530000 	cmp	r3, #0	; 0x0
  521200:	da00002d 	ble	5212bc <_ZN11ASpriteData5DebugEv+0x7b4>
  521204:	e59fb160 	ldr	fp, [pc, #352]	; 52136c <_ZN11ASpriteData5DebugEv+0x864>
  521208:	e3a06000 	mov	r6, #0	; 0x0
  52120c:	e59f915c 	ldr	r9, [pc, #348]	; 521370 <_ZN11ASpriteData5DebugEv+0x868>
  521210:	e1a07006 	mov	r7, r6
  521214:	e59fa158 	ldr	sl, [pc, #344]	; 521374 <_ZN11ASpriteData5DebugEv+0x86c>
  521218:	e08fb00b 	add	fp, pc, fp
  52121c:	e59f8154 	ldr	r8, [pc, #340]	; 521378 <_ZN11ASpriteData5DebugEv+0x870>
  521220:	e08f9009 	add	r9, pc, r9
  521224:	e59f3150 	ldr	r3, [pc, #336]	; 52137c <_ZN11ASpriteData5DebugEv+0x874>
  521228:	e08fa00a 	add	sl, pc, sl
  52122c:	e08f8008 	add	r8, pc, r8
  521230:	e08f3003 	add	r3, pc, r3
  521234:	e58d3004 	str	r3, [sp, #4]
  521238:	e5943034 	ldr	r3, [r4, #52]
  52123c:	e1a0000b 	mov	r0, fp
  521240:	e2877001 	add	r7, r7, #1	; 0x1
  521244:	e0843003 	add	r3, r4, r3
  521248:	e0835006 	add	r5, r3, r6
  52124c:	e7d33006 	ldrb	r3, [r3, r6]
  521250:	e2866009 	add	r6, r6, #9	; 0x9
  521254:	e5d51001 	ldrb	r1, [r5, #1]
  521258:	e1831401 	orr	r1, r3, r1, lsl #8
  52125c:	eb0f8f29 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521260:	e5d51003 	ldrb	r1, [r5, #3]
  521264:	e5d53002 	ldrb	r3, [r5, #2]
  521268:	e1a00009 	mov	r0, r9
  52126c:	e1831401 	orr	r1, r3, r1, lsl #8
  521270:	eb0f8f24 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  521274:	e5d51005 	ldrb	r1, [r5, #5]
  521278:	e5d53004 	ldrb	r3, [r5, #4]
  52127c:	e1a0000a 	mov	r0, sl
  521280:	e1831401 	orr	r1, r3, r1, lsl #8
  521284:	e6bf1071 	sxth	r1, r1
  521288:	eb0f8f1e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52128c:	e5d51007 	ldrb	r1, [r5, #7]
  521290:	e5d53006 	ldrb	r3, [r5, #6]
  521294:	e1a00008 	mov	r0, r8
  521298:	e1831401 	orr	r1, r3, r1, lsl #8
  52129c:	e6bf1071 	sxth	r1, r1
  5212a0:	eb0f8f18 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5212a4:	e59d0004 	ldr	r0, [sp, #4]
  5212a8:	e5d51008 	ldrb	r1, [r5, #8]
  5212ac:	eb0f8f15 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5212b0:	e5943018 	ldr	r3, [r4, #24]
  5212b4:	e1530007 	cmp	r3, r7
  5212b8:	caffffde 	bgt	521238 <_ZN11ASpriteData5DebugEv+0x730>
  5212bc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5212c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5212c4:	0082463c 	.word	0x0082463c
  5212c8:	00824624 	.word	0x00824624
  5212cc:	00824678 	.word	0x00824678
  5212d0:	00824624 	.word	0x00824624
  5212d4:	0082467c 	.word	0x0082467c
  5212d8:	00824628 	.word	0x00824628
  5212dc:	0082459c 	.word	0x0082459c
  5212e0:	0082458c 	.word	0x0082458c
  5212e4:	008244d8 	.word	0x008244d8
  5212e8:	008244bc 	.word	0x008244bc
  5212ec:	008244c4 	.word	0x008244c4
  5212f0:	008244d0 	.word	0x008244d0
  5212f4:	008244dc 	.word	0x008244dc
  5212f8:	008244e8 	.word	0x008244e8
  5212fc:	008244f0 	.word	0x008244f0
  521300:	0082445c 	.word	0x0082445c
  521304:	00824448 	.word	0x00824448
  521308:	00824450 	.word	0x00824450
  52130c:	0082445c 	.word	0x0082445c
  521310:	00824468 	.word	0x00824468
  521314:	00824424 	.word	0x00824424
  521318:	00824478 	.word	0x00824478
  52131c:	00824400 	.word	0x00824400
  521320:	00824480 	.word	0x00824480
  521324:	00824408 	.word	0x00824408
  521328:	00824488 	.word	0x00824488
  52132c:	0082440c 	.word	0x0082440c
  521330:	00824420 	.word	0x00824420
  521334:	0082448c 	.word	0x0082448c
  521338:	00824498 	.word	0x00824498
  52133c:	00824364 	.word	0x00824364
  521340:	00824350 	.word	0x00824350
  521344:	00824360 	.word	0x00824360
  521348:	00824368 	.word	0x00824368
  52134c:	00824374 	.word	0x00824374
  521350:	00824384 	.word	0x00824384
  521354:	00824314 	.word	0x00824314
  521358:	008242f8 	.word	0x008242f8
  52135c:	00824308 	.word	0x00824308
  521360:	0082431c 	.word	0x0082431c
  521364:	00824330 	.word	0x00824330
  521368:	0082429c 	.word	0x0082429c
  52136c:	00824280 	.word	0x00824280
  521370:	0082428c 	.word	0x0082428c
  521374:	00824298 	.word	0x00824298
  521378:	008242a8 	.word	0x008242a8
  52137c:	008242b8 	.word	0x008242b8
