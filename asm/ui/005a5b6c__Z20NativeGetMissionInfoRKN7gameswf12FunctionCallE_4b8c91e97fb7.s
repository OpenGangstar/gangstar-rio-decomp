/* _Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE
 * NativeGetMissionInfo(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11887
 * Address: 0x005a5b6c  Size: 0xc48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11887
 * Status: analysis listing
 */

005a5b6c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE>:
  5a5b6c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a5b70:	e59f7be8 	ldr	r7, [pc, #3048]	; 5a6760 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbf4>
  5a5b74:	e1a05000 	mov	r5, r0
  5a5b78:	e59f0be4 	ldr	r0, [pc, #3044]	; 5a6764 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbf8>
  5a5b7c:	e08f7007 	add	r7, pc, r7
  5a5b80:	e24ddf9f 	sub	sp, sp, #636	; 0x27c
  5a5b84:	e7971000 	ldr	r1, [r7, r0]
  5a5b88:	e58d0008 	str	r0, [sp, #8]
  5a5b8c:	e5953014 	ldr	r3, [r5, #20]
  5a5b90:	e595200c 	ldr	r2, [r5, #12]
  5a5b94:	e5911000 	ldr	r1, [r1]
  5a5b98:	e0833083 	add	r3, r3, r3, lsl #1
  5a5b9c:	e58d1274 	str	r1, [sp, #628]
  5a5ba0:	e1a03103 	lsl	r3, r3, #2
  5a5ba4:	e5922000 	ldr	r2, [r2]
  5a5ba8:	e0821003 	add	r1, r2, r3
  5a5bac:	e19230d3 	ldrsb	r3, [r2, r3]
  5a5bb0:	e3530005 	cmp	r3, #5	; 0x5
  5a5bb4:	13a02000 	movne	r2, #0	; 0x0
  5a5bb8:	158d2014 	strne	r2, [sp, #20]
  5a5bbc:	05911004 	ldreq	r1, [r1, #4]
  5a5bc0:	058d1014 	streq	r1, [sp, #20]
  5a5bc4:	ebfaecb4 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a5bc8:	e5908004 	ldr	r8, [r0, #4]
  5a5bcc:	e3580000 	cmp	r8, #0	; 0x0
  5a5bd0:	0a0000e8 	beq	5a5f78 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x40c>
  5a5bd4:	e1a00008 	mov	r0, r8
  5a5bd8:	e5981014 	ldr	r1, [r8, #20]
  5a5bdc:	eb009629 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a5be0:	e3500000 	cmp	r0, #0	; 0x0
  5a5be4:	0a0000e3 	beq	5a5f78 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x40c>
  5a5be8:	e1a00008 	mov	r0, r8
  5a5bec:	eb009ca9 	bl	5cce98 <_ZNK7Mission8getStateEv>
  5a5bf0:	e3500006 	cmp	r0, #6	; 0x6
  5a5bf4:	0a0000df 	beq	5a5f78 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x40c>
  5a5bf8:	ebf7ac08 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a5bfc:	e59f3b64 	ldr	r3, [pc, #2916]	; 5a6768 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbfc>
  5a5c00:	e3a01000 	mov	r1, #0	; 0x0
  5a5c04:	e28d9f4b 	add	r9, sp, #300	; 0x12c
  5a5c08:	e1a0a001 	mov	sl, r1
  5a5c0c:	e28dbe26 	add	fp, sp, #608	; 0x260
  5a5c10:	e7973003 	ldr	r3, [r7, r3]
  5a5c14:	e28d6e12 	add	r6, sp, #288	; 0x120
  5a5c18:	e5902014 	ldr	r2, [r0, #20]
  5a5c1c:	e3a0003c 	mov	r0, #60	; 0x3c
  5a5c20:	e5832000 	str	r2, [r3]
  5a5c24:	eb0f840d 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a5c28:	e1a0100a 	mov	r1, sl
  5a5c2c:	e1a04000 	mov	r4, r0
  5a5c30:	eb10939c 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5a5c34:	e59f2b30 	ldr	r2, [pc, #2864]	; 5a676c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc00>
  5a5c38:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5a5c3c:	e3403001 	movt	r3, #1	; 0x1
  5a5c40:	e5950000 	ldr	r0, [r5]
  5a5c44:	e1a01009 	mov	r1, r9
  5a5c48:	e797c002 	ldr	ip, [r7, r2]
  5a5c4c:	e3a02001 	mov	r2, #1	; 0x1
  5a5c50:	e59cc000 	ldr	ip, [ip]
  5a5c54:	e79c5003 	ldr	r5, [ip, r3]
  5a5c58:	e5cd2130 	strb	r2, [sp, #304]
  5a5c5c:	e5cd212c 	strb	r2, [sp, #300]
  5a5c60:	e5cda12d 	strb	sl, [sp, #301]
  5a5c64:	eb11ca3c 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a5c68:	e1a00009 	mov	r0, r9
  5a5c6c:	eb11cb15 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5c70:	e5943000 	ldr	r3, [r4]
  5a5c74:	e59f1af4 	ldr	r1, [pc, #2804]	; 5a6770 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc04>
  5a5c78:	e1a0000b 	mov	r0, fp
  5a5c7c:	e08f1001 	add	r1, pc, r1
  5a5c80:	e593901c 	ldr	r9, [r3, #28]
  5a5c84:	ebffcd27 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a5c88:	e1a00008 	mov	r0, r8
  5a5c8c:	eb009755 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5a5c90:	e1a01000 	mov	r1, r0
  5a5c94:	e1a00005 	mov	r0, r5
  5a5c98:	ebfdfa2a 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a5c9c:	e5cda121 	strb	sl, [sp, #289]
  5a5ca0:	e5cda120 	strb	sl, [sp, #288]
  5a5ca4:	e1a01000 	mov	r1, r0
  5a5ca8:	e1a00006 	mov	r0, r6
  5a5cac:	eb11cd7e 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a5cb0:	e1a0100b 	mov	r1, fp
  5a5cb4:	e1a02006 	mov	r2, r6
  5a5cb8:	e1a00004 	mov	r0, r4
  5a5cbc:	e12fff39 	blx	r9
  5a5cc0:	e1a00006 	mov	r0, r6
  5a5cc4:	eb11caff 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5cc8:	e5dda260 	ldrb	sl, [sp, #608]
  5a5ccc:	e6af307a 	sxtb	r3, sl
  5a5cd0:	e3730001 	cmn	r3, #1	; 0x1
  5a5cd4:	0a00029c 	beq	5a674c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbe0>
  5a5cd8:	e5943000 	ldr	r3, [r4]
  5a5cdc:	e28d9f93 	add	r9, sp, #588	; 0x24c
  5a5ce0:	e59f1a8c 	ldr	r1, [pc, #2700]	; 5a6774 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc08>
  5a5ce4:	e1a00009 	mov	r0, r9
  5a5ce8:	e28d6f45 	add	r6, sp, #276	; 0x114
  5a5cec:	e08f1001 	add	r1, pc, r1
  5a5cf0:	e593a01c 	ldr	sl, [r3, #28]
  5a5cf4:	ebffcd0b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a5cf8:	e5981014 	ldr	r1, [r8, #20]
  5a5cfc:	e1a00008 	mov	r0, r8
  5a5d00:	eb0095e0 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a5d04:	e5901038 	ldr	r1, [r0, #56]
  5a5d08:	e1a00005 	mov	r0, r5
  5a5d0c:	ebfdfa0d 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a5d10:	e3a03000 	mov	r3, #0	; 0x0
  5a5d14:	e5cd3115 	strb	r3, [sp, #277]
  5a5d18:	e5cd3114 	strb	r3, [sp, #276]
  5a5d1c:	e1a01000 	mov	r1, r0
  5a5d20:	e1a00006 	mov	r0, r6
  5a5d24:	eb11cd60 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a5d28:	e1a01009 	mov	r1, r9
  5a5d2c:	e1a02006 	mov	r2, r6
  5a5d30:	e1a00004 	mov	r0, r4
  5a5d34:	e12fff3a 	blx	sl
  5a5d38:	e1a00006 	mov	r0, r6
  5a5d3c:	eb11cae1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5d40:	e5ddb24c 	ldrb	fp, [sp, #588]
  5a5d44:	e6af307b 	sxtb	r3, fp
  5a5d48:	e3730001 	cmn	r3, #1	; 0x1
  5a5d4c:	0a00027a 	beq	5a673c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbd0>
  5a5d50:	e5943000 	ldr	r3, [r4]
  5a5d54:	e28d9f8e 	add	r9, sp, #568	; 0x238
  5a5d58:	e59f1a18 	ldr	r1, [pc, #2584]	; 5a6778 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc0c>
  5a5d5c:	e1a00009 	mov	r0, r9
  5a5d60:	e28d6f42 	add	r6, sp, #264	; 0x108
  5a5d64:	e08f1001 	add	r1, pc, r1
  5a5d68:	e593a01c 	ldr	sl, [r3, #28]
  5a5d6c:	ebffcced 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a5d70:	e5981014 	ldr	r1, [r8, #20]
  5a5d74:	e1a00008 	mov	r0, r8
  5a5d78:	eb0095c2 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a5d7c:	e5901014 	ldr	r1, [r0, #20]
  5a5d80:	e1a00005 	mov	r0, r5
  5a5d84:	ebfdf9ef 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a5d88:	e3a03000 	mov	r3, #0	; 0x0
  5a5d8c:	e5cd3109 	strb	r3, [sp, #265]
  5a5d90:	e5cd3108 	strb	r3, [sp, #264]
  5a5d94:	e1a01000 	mov	r1, r0
  5a5d98:	e1a00006 	mov	r0, r6
  5a5d9c:	eb11cd42 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a5da0:	e1a01009 	mov	r1, r9
  5a5da4:	e1a02006 	mov	r2, r6
  5a5da8:	e1a00004 	mov	r0, r4
  5a5dac:	e12fff3a 	blx	sl
  5a5db0:	e1a00006 	mov	r0, r6
  5a5db4:	eb11cac3 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5db8:	e5ddc238 	ldrb	ip, [sp, #568]
  5a5dbc:	e6af307c 	sxtb	r3, ip
  5a5dc0:	e3730001 	cmn	r3, #1	; 0x1
  5a5dc4:	0a000258 	beq	5a672c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbc0>
  5a5dc8:	e5943000 	ldr	r3, [r4]
  5a5dcc:	e28d9f89 	add	r9, sp, #548	; 0x224
  5a5dd0:	e59f19a4 	ldr	r1, [pc, #2468]	; 5a677c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc10>
  5a5dd4:	e1a00009 	mov	r0, r9
  5a5dd8:	e28d60fc 	add	r6, sp, #252	; 0xfc
  5a5ddc:	e08f1001 	add	r1, pc, r1
  5a5de0:	e593a01c 	ldr	sl, [r3, #28]
  5a5de4:	ebffcccf 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a5de8:	e5981014 	ldr	r1, [r8, #20]
  5a5dec:	e1a00008 	mov	r0, r8
  5a5df0:	eb0095a4 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a5df4:	e5901030 	ldr	r1, [r0, #48]
  5a5df8:	e1a00005 	mov	r0, r5
  5a5dfc:	ebfdf9d1 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a5e00:	e3a03000 	mov	r3, #0	; 0x0
  5a5e04:	e5cd30fd 	strb	r3, [sp, #253]
  5a5e08:	e5cd30fc 	strb	r3, [sp, #252]
  5a5e0c:	e1a01000 	mov	r1, r0
  5a5e10:	e1a00006 	mov	r0, r6
  5a5e14:	eb11cd24 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a5e18:	e1a01009 	mov	r1, r9
  5a5e1c:	e1a02006 	mov	r2, r6
  5a5e20:	e1a00004 	mov	r0, r4
  5a5e24:	e12fff3a 	blx	sl
  5a5e28:	e1a00006 	mov	r0, r6
  5a5e2c:	eb11caa5 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5e30:	e5dd0224 	ldrb	r0, [sp, #548]
  5a5e34:	e6af3070 	sxtb	r3, r0
  5a5e38:	e3730001 	cmn	r3, #1	; 0x1
  5a5e3c:	0a000236 	beq	5a671c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbb0>
  5a5e40:	e5943000 	ldr	r3, [r4]
  5a5e44:	e28d9e21 	add	r9, sp, #528	; 0x210
  5a5e48:	e59f1930 	ldr	r1, [pc, #2352]	; 5a6780 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc14>
  5a5e4c:	e1a00009 	mov	r0, r9
  5a5e50:	e28d60f0 	add	r6, sp, #240	; 0xf0
  5a5e54:	e08f1001 	add	r1, pc, r1
  5a5e58:	e593a01c 	ldr	sl, [r3, #28]
  5a5e5c:	ebffccb1 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a5e60:	e5981014 	ldr	r1, [r8, #20]
  5a5e64:	e1a00008 	mov	r0, r8
  5a5e68:	eb009586 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a5e6c:	e5901010 	ldr	r1, [r0, #16]
  5a5e70:	e1a00005 	mov	r0, r5
  5a5e74:	ebfdf9b3 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a5e78:	e3a03000 	mov	r3, #0	; 0x0
  5a5e7c:	e5cd30f1 	strb	r3, [sp, #241]
  5a5e80:	e5cd30f0 	strb	r3, [sp, #240]
  5a5e84:	e1a01000 	mov	r1, r0
  5a5e88:	e1a00006 	mov	r0, r6
  5a5e8c:	eb11cd06 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a5e90:	e1a02006 	mov	r2, r6
  5a5e94:	e1a01009 	mov	r1, r9
  5a5e98:	e1a00004 	mov	r0, r4
  5a5e9c:	e12fff3a 	blx	sl
  5a5ea0:	e1a00006 	mov	r0, r6
  5a5ea4:	eb11ca87 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5ea8:	e5dd2210 	ldrb	r2, [sp, #528]
  5a5eac:	e6af3072 	sxtb	r3, r2
  5a5eb0:	e3730001 	cmn	r3, #1	; 0x1
  5a5eb4:	0a000214 	beq	5a670c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xba0>
  5a5eb8:	e5943000 	ldr	r3, [r4]
  5a5ebc:	e28daf7f 	add	sl, sp, #508	; 0x1fc
  5a5ec0:	e59f18bc 	ldr	r1, [pc, #2236]	; 5a6784 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc18>
  5a5ec4:	e1a0000a 	mov	r0, sl
  5a5ec8:	e28d50e4 	add	r5, sp, #228	; 0xe4
  5a5ecc:	e08f1001 	add	r1, pc, r1
  5a5ed0:	e593601c 	ldr	r6, [r3, #28]
  5a5ed4:	ebffcc93 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a5ed8:	e5981014 	ldr	r1, [r8, #20]
  5a5edc:	e1a00008 	mov	r0, r8
  5a5ee0:	eb009568 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a5ee4:	e3a03000 	mov	r3, #0	; 0x0
  5a5ee8:	e590100c 	ldr	r1, [r0, #12]
  5a5eec:	e1a00005 	mov	r0, r5
  5a5ef0:	e5cd30e5 	strb	r3, [sp, #229]
  5a5ef4:	e5cd30e4 	strb	r3, [sp, #228]
  5a5ef8:	eb11cceb 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a5efc:	e1a0100a 	mov	r1, sl
  5a5f00:	e1a02005 	mov	r2, r5
  5a5f04:	e1a00004 	mov	r0, r4
  5a5f08:	e12fff36 	blx	r6
  5a5f0c:	e1a00005 	mov	r0, r5
  5a5f10:	eb11ca6c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5f14:	e5dda1fc 	ldrb	sl, [sp, #508]
  5a5f18:	e6af307a 	sxtb	r3, sl
  5a5f1c:	e3730001 	cmn	r3, #1	; 0x1
  5a5f20:	0a0001f5 	beq	5a66fc <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb90>
  5a5f24:	e1a00004 	mov	r0, r4
  5a5f28:	e28d50d8 	add	r5, sp, #216	; 0xd8
  5a5f2c:	e3a03005 	mov	r3, #5	; 0x5
  5a5f30:	e58d40dc 	str	r4, [sp, #220]
  5a5f34:	e5cd30d8 	strb	r3, [sp, #216]
  5a5f38:	e3a03000 	mov	r3, #0	; 0x0
  5a5f3c:	e5cd30d9 	strb	r3, [sp, #217]
  5a5f40:	eb0f8f54 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a5f44:	e59d0014 	ldr	r0, [sp, #20]
  5a5f48:	e1a01005 	mov	r1, r5
  5a5f4c:	eb0f6487 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a5f50:	e1a00005 	mov	r0, r5
  5a5f54:	eb11ca5b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5f58:	e59d0008 	ldr	r0, [sp, #8]
  5a5f5c:	e59d2274 	ldr	r2, [sp, #628]
  5a5f60:	e7973000 	ldr	r3, [r7, r0]
  5a5f64:	e5933000 	ldr	r3, [r3]
  5a5f68:	e1520003 	cmp	r2, r3
  5a5f6c:	1a0001fa 	bne	5a675c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xbf0>
  5a5f70:	e28ddf9f 	add	sp, sp, #636	; 0x27c
  5a5f74:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a5f78:	e59f3808 	ldr	r3, [pc, #2056]	; 5a6788 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc1c>
  5a5f7c:	e797a003 	ldr	sl, [r7, r3]
  5a5f80:	e59a0000 	ldr	r0, [sl]
  5a5f84:	e3500000 	cmp	r0, #0	; 0x0
  5a5f88:	0a000059 	beq	5a60f4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x588>
  5a5f8c:	ebfb5a20 	bl	47c814 <_ZN11SideMission10inProgressEv>
  5a5f90:	e3500000 	cmp	r0, #0	; 0x0
  5a5f94:	0a000056 	beq	5a60f4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x588>
  5a5f98:	e3a01000 	mov	r1, #0	; 0x0
  5a5f9c:	e3a0003c 	mov	r0, #60	; 0x3c
  5a5fa0:	eb0f832e 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a5fa4:	e3a01000 	mov	r1, #0	; 0x0
  5a5fa8:	e28db0cc 	add	fp, sp, #204	; 0xcc
  5a5fac:	e3a08000 	mov	r8, #0	; 0x0
  5a5fb0:	e28d9f7a 	add	r9, sp, #488	; 0x1e8
  5a5fb4:	e28d60c0 	add	r6, sp, #192	; 0xc0
  5a5fb8:	e1a04000 	mov	r4, r0
  5a5fbc:	eb1092b9 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5a5fc0:	e59f27a4 	ldr	r2, [pc, #1956]	; 5a676c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc00>
  5a5fc4:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5a5fc8:	e3403001 	movt	r3, #1	; 0x1
  5a5fcc:	e5950000 	ldr	r0, [r5]
  5a5fd0:	e1a0100b 	mov	r1, fp
  5a5fd4:	e797c002 	ldr	ip, [r7, r2]
  5a5fd8:	e3a02001 	mov	r2, #1	; 0x1
  5a5fdc:	e59cc000 	ldr	ip, [ip]
  5a5fe0:	e79c3003 	ldr	r3, [ip, r3]
  5a5fe4:	e5cd20d0 	strb	r2, [sp, #208]
  5a5fe8:	e5cd20cc 	strb	r2, [sp, #204]
  5a5fec:	e58d300c 	str	r3, [sp, #12]
  5a5ff0:	e5cd80cd 	strb	r8, [sp, #205]
  5a5ff4:	eb11c958 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a5ff8:	e1a0000b 	mov	r0, fp
  5a5ffc:	eb11ca31 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6000:	e5943000 	ldr	r3, [r4]
  5a6004:	e59a5000 	ldr	r5, [sl]
  5a6008:	e1a00009 	mov	r0, r9
  5a600c:	e59f1778 	ldr	r1, [pc, #1912]	; 5a678c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc20>
  5a6010:	e593a01c 	ldr	sl, [r3, #28]
  5a6014:	e08f1001 	add	r1, pc, r1
  5a6018:	ebffcc42 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a601c:	e5951024 	ldr	r1, [r5, #36]
  5a6020:	e1a00006 	mov	r0, r6
  5a6024:	e5cd80c1 	strb	r8, [sp, #193]
  5a6028:	e5cd80c0 	strb	r8, [sp, #192]
  5a602c:	eb11cc9e 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a6030:	e1a01009 	mov	r1, r9
  5a6034:	e1a02006 	mov	r2, r6
  5a6038:	e1a00004 	mov	r0, r4
  5a603c:	e12fff3a 	blx	sl
  5a6040:	e1a00006 	mov	r0, r6
  5a6044:	eb11ca1f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6048:	e5ddb1e8 	ldrb	fp, [sp, #488]
  5a604c:	e6af307b 	sxtb	r3, fp
  5a6050:	e3730001 	cmn	r3, #1	; 0x1
  5a6054:	0a000184 	beq	5a666c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb00>
  5a6058:	e5943000 	ldr	r3, [r4]
  5a605c:	e28daf75 	add	sl, sp, #468	; 0x1d4
  5a6060:	e59f1728 	ldr	r1, [pc, #1832]	; 5a6790 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc24>
  5a6064:	e1a0000a 	mov	r0, sl
  5a6068:	e28d60b4 	add	r6, sp, #180	; 0xb4
  5a606c:	e08f1001 	add	r1, pc, r1
  5a6070:	e593801c 	ldr	r8, [r3, #28]
  5a6074:	ebffcc2b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a6078:	e5953000 	ldr	r3, [r5]
  5a607c:	e1a00005 	mov	r0, r5
  5a6080:	e1a0e00f 	mov	lr, pc
  5a6084:	e593f024 	ldr	pc, [r3, #36]
  5a6088:	e1a01000 	mov	r1, r0
  5a608c:	e59d000c 	ldr	r0, [sp, #12]
  5a6090:	ebfdf92c 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a6094:	e3a03000 	mov	r3, #0	; 0x0
  5a6098:	e5cd30b5 	strb	r3, [sp, #181]
  5a609c:	e5cd30b4 	strb	r3, [sp, #180]
  5a60a0:	e1a01000 	mov	r1, r0
  5a60a4:	e1a00006 	mov	r0, r6
  5a60a8:	eb11cc7f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a60ac:	e1a0100a 	mov	r1, sl
  5a60b0:	e1a02006 	mov	r2, r6
  5a60b4:	e1a00004 	mov	r0, r4
  5a60b8:	e12fff38 	blx	r8
  5a60bc:	e1a00006 	mov	r0, r6
  5a60c0:	eb11ca00 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a60c4:	e5ddc1d4 	ldrb	ip, [sp, #468]
  5a60c8:	e6af307c 	sxtb	r3, ip
  5a60cc:	e3730001 	cmn	r3, #1	; 0x1
  5a60d0:	0a000185 	beq	5a66ec <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb80>
  5a60d4:	e3a03005 	mov	r3, #5	; 0x5
  5a60d8:	e1a00004 	mov	r0, r4
  5a60dc:	e5cd30a8 	strb	r3, [sp, #168]
  5a60e0:	e28d50a8 	add	r5, sp, #168	; 0xa8
  5a60e4:	e3a03000 	mov	r3, #0	; 0x0
  5a60e8:	e58d40ac 	str	r4, [sp, #172]
  5a60ec:	e5cd30a9 	strb	r3, [sp, #169]
  5a60f0:	eaffff92 	b	5a5f40 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x3d4>
  5a60f4:	ebf7aac9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5a60f8:	e59f166c 	ldr	r1, [pc, #1644]	; 5a676c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc00>
  5a60fc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5a6100:	e3a04000 	mov	r4, #0	; 0x0
  5a6104:	e3403001 	movt	r3, #1	; 0x1
  5a6108:	e1a02004 	mov	r2, r4
  5a610c:	e797c001 	ldr	ip, [r7, r1]
  5a6110:	e28da090 	add	sl, sp, #144	; 0x90
  5a6114:	e28d109c 	add	r1, sp, #156	; 0x9c
  5a6118:	e28d6d05 	add	r6, sp, #320	; 0x140
  5a611c:	e59cc000 	ldr	ip, [ip]
  5a6120:	e79c3003 	ldr	r3, [ip, r3]
  5a6124:	e58d409c 	str	r4, [sp, #156]
  5a6128:	e58d40a0 	str	r4, [sp, #160]
  5a612c:	e58d300c 	str	r3, [sp, #12]
  5a6130:	e58d40a4 	str	r4, [sp, #164]
  5a6134:	ebfec562 	bl	5576c4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  5a6138:	e5950000 	ldr	r0, [r5]
  5a613c:	e1a0100a 	mov	r1, sl
  5a6140:	e3a03001 	mov	r3, #1	; 0x1
  5a6144:	e5cd4094 	strb	r4, [sp, #148]
  5a6148:	e5cd3090 	strb	r3, [sp, #144]
  5a614c:	e5cd4091 	strb	r4, [sp, #145]
  5a6150:	eb11c901 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a6154:	e1a0000a 	mov	r0, sl
  5a6158:	eb11c9da 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a615c:	e58d6140 	str	r6, [sp, #320]
  5a6160:	e58d6144 	str	r6, [sp, #324]
  5a6164:	ebf7aa28 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a6168:	e1a05000 	mov	r5, r0
  5a616c:	e5b540fc 	ldr	r4, [r5, #252]!
  5a6170:	e1540005 	cmp	r4, r5
  5a6174:	0a000005 	beq	5a6190 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x624>
  5a6178:	e594300c 	ldr	r3, [r4, #12]
  5a617c:	e3530024 	cmp	r3, #36	; 0x24
  5a6180:	0a000047 	beq	5a62a4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x738>
  5a6184:	e5944000 	ldr	r4, [r4]
  5a6188:	e1540005 	cmp	r4, r5
  5a618c:	1afffff9 	bne	5a6178 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x60c>
  5a6190:	ebf7aa1d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a6194:	e1a05000 	mov	r5, r0
  5a6198:	e5b540fc 	ldr	r4, [r5, #252]!
  5a619c:	e1540005 	cmp	r4, r5
  5a61a0:	0a000005 	beq	5a61bc <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x650>
  5a61a4:	e594300c 	ldr	r3, [r4, #12]
  5a61a8:	e3530029 	cmp	r3, #41	; 0x29
  5a61ac:	0a000045 	beq	5a62c8 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x75c>
  5a61b0:	e5944000 	ldr	r4, [r4]
  5a61b4:	e1540005 	cmp	r4, r5
  5a61b8:	1afffff9 	bne	5a61a4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x638>
  5a61bc:	ebf7aa12 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a61c0:	e1a05000 	mov	r5, r0
  5a61c4:	e5b540fc 	ldr	r4, [r5, #252]!
  5a61c8:	e1540005 	cmp	r4, r5
  5a61cc:	0a000005 	beq	5a61e8 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x67c>
  5a61d0:	e594300c 	ldr	r3, [r4, #12]
  5a61d4:	e3530023 	cmp	r3, #35	; 0x23
  5a61d8:	0a000043 	beq	5a62ec <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x780>
  5a61dc:	e5944000 	ldr	r4, [r4]
  5a61e0:	e1540005 	cmp	r4, r5
  5a61e4:	1afffff9 	bne	5a61d0 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x664>
  5a61e8:	e59f35a4 	ldr	r3, [pc, #1444]	; 5a6794 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc28>
  5a61ec:	e59d4140 	ldr	r4, [sp, #320]
  5a61f0:	e08f3003 	add	r3, pc, r3
  5a61f4:	e58d3018 	str	r3, [sp, #24]
  5a61f8:	e59f3598 	ldr	r3, [pc, #1432]	; 5a6798 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc2c>
  5a61fc:	e1540006 	cmp	r4, r6
  5a6200:	e59f0594 	ldr	r0, [pc, #1428]	; 5a679c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc30>
  5a6204:	e08f3003 	add	r3, pc, r3
  5a6208:	e58d301c 	str	r3, [sp, #28]
  5a620c:	e59f358c 	ldr	r3, [pc, #1420]	; 5a67a0 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc34>
  5a6210:	e58d0028 	str	r0, [sp, #40]
  5a6214:	e08f3003 	add	r3, pc, r3
  5a6218:	e58d3020 	str	r3, [sp, #32]
  5a621c:	e59f3580 	ldr	r3, [pc, #1408]	; 5a67a4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc38>
  5a6220:	e58d8010 	str	r8, [sp, #16]
  5a6224:	e08f3003 	add	r3, pc, r3
  5a6228:	e58d702c 	str	r7, [sp, #44]
  5a622c:	e58d3024 	str	r3, [sp, #36]
  5a6230:	0a00000a 	beq	5a6260 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x6f4>
  5a6234:	e5943008 	ldr	r3, [r4, #8]
  5a6238:	e5932004 	ldr	r2, [r3, #4]
  5a623c:	e3520024 	cmp	r2, #36	; 0x24
  5a6240:	0a000032 	beq	5a6310 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x7a4>
  5a6244:	e3520029 	cmp	r2, #41	; 0x29
  5a6248:	0a000030 	beq	5a6310 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x7a4>
  5a624c:	e3520023 	cmp	r2, #35	; 0x23
  5a6250:	0a00002e 	beq	5a6310 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x7a4>
  5a6254:	e5944000 	ldr	r4, [r4]
  5a6258:	e1540006 	cmp	r4, r6
  5a625c:	1afffff4 	bne	5a6234 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x6c8>
  5a6260:	e59d0140 	ldr	r0, [sp, #320]
  5a6264:	e59d702c 	ldr	r7, [sp, #44]
  5a6268:	e1500006 	cmp	r0, r6
  5a626c:	1a000001 	bne	5a6278 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x70c>
  5a6270:	ea000005 	b	5a628c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x720>
  5a6274:	e1a00004 	mov	r0, r4
  5a6278:	e5904000 	ldr	r4, [r0]
  5a627c:	e3a01000 	mov	r1, #0	; 0x0
  5a6280:	ebf7983e 	bl	38c380 <_Z10CustomFreePvi>
  5a6284:	e1540006 	cmp	r4, r6
  5a6288:	1afffff9 	bne	5a6274 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x708>
  5a628c:	e59d009c 	ldr	r0, [sp, #156]
  5a6290:	e3500000 	cmp	r0, #0	; 0x0
  5a6294:	0affff2f 	beq	5a5f58 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x3ec>
  5a6298:	e3a01000 	mov	r1, #0	; 0x0
  5a629c:	ebf79837 	bl	38c380 <_Z10CustomFreePvi>
  5a62a0:	eaffff2c 	b	5a5f58 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x3ec>
  5a62a4:	e3a0000c 	mov	r0, #12	; 0xc
  5a62a8:	ebf7982e 	bl	38c368 <_Z11CustomAllocj>
  5a62ac:	e1a01006 	mov	r1, r6
  5a62b0:	e3700008 	cmn	r0, #8	; 0x8
  5a62b4:	12843008 	addne	r3, r4, #8	; 0x8
  5a62b8:	15803008 	strne	r3, [r0, #8]
  5a62bc:	eb1a5457 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a62c0:	e5944000 	ldr	r4, [r4]
  5a62c4:	eaffffaf 	b	5a6188 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x61c>
  5a62c8:	e3a0000c 	mov	r0, #12	; 0xc
  5a62cc:	ebf79825 	bl	38c368 <_Z11CustomAllocj>
  5a62d0:	e1a01006 	mov	r1, r6
  5a62d4:	e3700008 	cmn	r0, #8	; 0x8
  5a62d8:	12843008 	addne	r3, r4, #8	; 0x8
  5a62dc:	15803008 	strne	r3, [r0, #8]
  5a62e0:	eb1a544e 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a62e4:	e5944000 	ldr	r4, [r4]
  5a62e8:	eaffffb1 	b	5a61b4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x648>
  5a62ec:	e3a0000c 	mov	r0, #12	; 0xc
  5a62f0:	ebf7981c 	bl	38c368 <_Z11CustomAllocj>
  5a62f4:	e1a01006 	mov	r1, r6
  5a62f8:	e3700008 	cmn	r0, #8	; 0x8
  5a62fc:	12843008 	addne	r3, r4, #8	; 0x8
  5a6300:	15803008 	strne	r3, [r0, #8]
  5a6304:	eb1a5445 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a6308:	e5944000 	ldr	r4, [r4]
  5a630c:	eaffffb3 	b	5a61e0 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x674>
  5a6310:	e593000c 	ldr	r0, [r3, #12]
  5a6314:	e3500000 	cmp	r0, #0	; 0x0
  5a6318:	0affffcd 	beq	5a6254 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x6e8>
  5a631c:	e593b008 	ldr	fp, [r3, #8]
  5a6320:	ebfb74dc 	bl	483698 <_ZNK6Script12getMissionIDEv>
  5a6324:	e1a01000 	mov	r1, r0
  5a6328:	e59d0010 	ldr	r0, [sp, #16]
  5a632c:	eb009455 	bl	5cb488 <_ZNK7Mission7missionEi>
  5a6330:	e2507000 	subs	r7, r0, #0	; 0x0
  5a6334:	0affffc6 	beq	5a6254 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x6e8>
  5a6338:	e3a01000 	mov	r1, #0	; 0x0
  5a633c:	e3a0003c 	mov	r0, #60	; 0x3c
  5a6340:	eb0f8246 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5a6344:	e3a01000 	mov	r1, #0	; 0x0
  5a6348:	e28d2d07 	add	r2, sp, #448	; 0x1c0
  5a634c:	e58d2004 	str	r2, [sp, #4]
  5a6350:	e28d8084 	add	r8, sp, #132	; 0x84
  5a6354:	e1a05000 	mov	r5, r0
  5a6358:	eb1091d2 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5a635c:	e59d1018 	ldr	r1, [sp, #24]
  5a6360:	e5953000 	ldr	r3, [r5]
  5a6364:	e59d0004 	ldr	r0, [sp, #4]
  5a6368:	e593901c 	ldr	r9, [r3, #28]
  5a636c:	ebffcb6d 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a6370:	ee06ba90 	fmsr	s13, fp
  5a6374:	eeb87be6 	fsitod	d7, s13
  5a6378:	e28d0f4e 	add	r0, sp, #312	; 0x138
  5a637c:	e30f1ec0 	movw	r1, #65216	; 0xfec0
  5a6380:	e28dcf9e 	add	ip, sp, #632	; 0x278
  5a6384:	e3a03002 	mov	r3, #2	; 0x2
  5a6388:	e34f1fff 	movt	r1, #65535	; 0xffff
  5a638c:	e5cd3084 	strb	r3, [sp, #132]
  5a6390:	e3a03000 	mov	r3, #0	; 0x0
  5a6394:	e5cd3085 	strb	r3, [sp, #133]
  5a6398:	e2883004 	add	r3, r8, #4	; 0x4
  5a639c:	e1a02008 	mov	r2, r8
  5a63a0:	ec5bab17 	vmov	sl, fp, d7
  5a63a4:	e18ca0f1 	strd	sl, [ip, r1]
  5a63a8:	e8900003 	ldm	r0, {r0, r1}
  5a63ac:	e8830003 	stm	r3, {r0, r1}
  5a63b0:	e1a00005 	mov	r0, r5
  5a63b4:	e59d1004 	ldr	r1, [sp, #4]
  5a63b8:	e12fff39 	blx	r9
  5a63bc:	e1a00008 	mov	r0, r8
  5a63c0:	eb11c940 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a63c4:	e5dd01c0 	ldrb	r0, [sp, #448]
  5a63c8:	e6af3070 	sxtb	r3, r0
  5a63cc:	e3730001 	cmn	r3, #1	; 0x1
  5a63d0:	0a0000c1 	beq	5a66dc <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb70>
  5a63d4:	e5953000 	ldr	r3, [r5]
  5a63d8:	e28d9f6b 	add	r9, sp, #428	; 0x1ac
  5a63dc:	e28d8078 	add	r8, sp, #120	; 0x78
  5a63e0:	e59d101c 	ldr	r1, [sp, #28]
  5a63e4:	e1a00009 	mov	r0, r9
  5a63e8:	e593a01c 	ldr	sl, [r3, #28]
  5a63ec:	ebffcb4d 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a63f0:	e1a00008 	mov	r0, r8
  5a63f4:	e59d1020 	ldr	r1, [sp, #32]
  5a63f8:	e3a03000 	mov	r3, #0	; 0x0
  5a63fc:	e5cd3079 	strb	r3, [sp, #121]
  5a6400:	e5cd3078 	strb	r3, [sp, #120]
  5a6404:	eb11cba8 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a6408:	e1a02008 	mov	r2, r8
  5a640c:	e1a01009 	mov	r1, r9
  5a6410:	e1a00005 	mov	r0, r5
  5a6414:	e12fff3a 	blx	sl
  5a6418:	e1a00008 	mov	r0, r8
  5a641c:	eb11c929 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6420:	e5dd21ac 	ldrb	r2, [sp, #428]
  5a6424:	e6af3072 	sxtb	r3, r2
  5a6428:	e3730001 	cmn	r3, #1	; 0x1
  5a642c:	0a0000a6 	beq	5a66cc <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb60>
  5a6430:	e5953000 	ldr	r3, [r5]
  5a6434:	e28d9f66 	add	r9, sp, #408	; 0x198
  5a6438:	e59d1024 	ldr	r1, [sp, #36]
  5a643c:	e1a00009 	mov	r0, r9
  5a6440:	e28d806c 	add	r8, sp, #108	; 0x6c
  5a6444:	e593a01c 	ldr	sl, [r3, #28]
  5a6448:	ebffcb36 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a644c:	e5971038 	ldr	r1, [r7, #56]
  5a6450:	e59d000c 	ldr	r0, [sp, #12]
  5a6454:	ebfdf83b 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a6458:	e3a03000 	mov	r3, #0	; 0x0
  5a645c:	e5cd306d 	strb	r3, [sp, #109]
  5a6460:	e5cd306c 	strb	r3, [sp, #108]
  5a6464:	e1a01000 	mov	r1, r0
  5a6468:	e1a00008 	mov	r0, r8
  5a646c:	eb11cb8e 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a6470:	e1a01009 	mov	r1, r9
  5a6474:	e1a02008 	mov	r2, r8
  5a6478:	e1a00005 	mov	r0, r5
  5a647c:	e12fff3a 	blx	sl
  5a6480:	e1a00008 	mov	r0, r8
  5a6484:	eb11c90f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6488:	e5dda198 	ldrb	sl, [sp, #408]
  5a648c:	e6af307a 	sxtb	r3, sl
  5a6490:	e3730001 	cmn	r3, #1	; 0x1
  5a6494:	0a000088 	beq	5a66bc <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb50>
  5a6498:	e5953000 	ldr	r3, [r5]
  5a649c:	e28d9f61 	add	r9, sp, #388	; 0x184
  5a64a0:	e59db028 	ldr	fp, [sp, #40]
  5a64a4:	e1a00009 	mov	r0, r9
  5a64a8:	e28d8060 	add	r8, sp, #96	; 0x60
  5a64ac:	e08f100b 	add	r1, pc, fp
  5a64b0:	e593a01c 	ldr	sl, [r3, #28]
  5a64b4:	ebffcb1b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a64b8:	e5971014 	ldr	r1, [r7, #20]
  5a64bc:	e59d000c 	ldr	r0, [sp, #12]
  5a64c0:	ebfdf820 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a64c4:	e3a03000 	mov	r3, #0	; 0x0
  5a64c8:	e5cd3061 	strb	r3, [sp, #97]
  5a64cc:	e5cd3060 	strb	r3, [sp, #96]
  5a64d0:	e1a01000 	mov	r1, r0
  5a64d4:	e1a00008 	mov	r0, r8
  5a64d8:	eb11cb73 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a64dc:	e1a01009 	mov	r1, r9
  5a64e0:	e1a02008 	mov	r2, r8
  5a64e4:	e1a00005 	mov	r0, r5
  5a64e8:	e12fff3a 	blx	sl
  5a64ec:	e1a00008 	mov	r0, r8
  5a64f0:	eb11c8f4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a64f4:	e5ddc184 	ldrb	ip, [sp, #388]
  5a64f8:	e6af307c 	sxtb	r3, ip
  5a64fc:	e3730001 	cmn	r3, #1	; 0x1
  5a6500:	0a000069 	beq	5a66ac <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb40>
  5a6504:	e5953000 	ldr	r3, [r5]
  5a6508:	e28d9e17 	add	r9, sp, #368	; 0x170
  5a650c:	e59f1294 	ldr	r1, [pc, #660]	; 5a67a8 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc3c>
  5a6510:	e1a00009 	mov	r0, r9
  5a6514:	e28d8054 	add	r8, sp, #84	; 0x54
  5a6518:	e08f1001 	add	r1, pc, r1
  5a651c:	e593a01c 	ldr	sl, [r3, #28]
  5a6520:	ebffcb00 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a6524:	e5971030 	ldr	r1, [r7, #48]
  5a6528:	e59d000c 	ldr	r0, [sp, #12]
  5a652c:	ebfdf805 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a6530:	e3a03000 	mov	r3, #0	; 0x0
  5a6534:	e5cd3055 	strb	r3, [sp, #85]
  5a6538:	e5cd3054 	strb	r3, [sp, #84]
  5a653c:	e1a01000 	mov	r1, r0
  5a6540:	e1a00008 	mov	r0, r8
  5a6544:	eb11cb58 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a6548:	e1a01009 	mov	r1, r9
  5a654c:	e1a02008 	mov	r2, r8
  5a6550:	e1a00005 	mov	r0, r5
  5a6554:	e12fff3a 	blx	sl
  5a6558:	e1a00008 	mov	r0, r8
  5a655c:	eb11c8d9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6560:	e5dd3170 	ldrb	r3, [sp, #368]
  5a6564:	e35300ff 	cmp	r3, #255	; 0xff
  5a6568:	0a00004b 	beq	5a669c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb30>
  5a656c:	e5953000 	ldr	r3, [r5]
  5a6570:	e28d9f57 	add	r9, sp, #348	; 0x15c
  5a6574:	e59f1230 	ldr	r1, [pc, #560]	; 5a67ac <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc40>
  5a6578:	e1a00009 	mov	r0, r9
  5a657c:	e28d8048 	add	r8, sp, #72	; 0x48
  5a6580:	e08f1001 	add	r1, pc, r1
  5a6584:	e593a01c 	ldr	sl, [r3, #28]
  5a6588:	ebffcae6 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a658c:	e5971010 	ldr	r1, [r7, #16]
  5a6590:	e59d000c 	ldr	r0, [sp, #12]
  5a6594:	ebfdf7eb 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a6598:	e3a03000 	mov	r3, #0	; 0x0
  5a659c:	e5cd3049 	strb	r3, [sp, #73]
  5a65a0:	e5cd3048 	strb	r3, [sp, #72]
  5a65a4:	e1a01000 	mov	r1, r0
  5a65a8:	e1a00008 	mov	r0, r8
  5a65ac:	eb11cb3e 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a65b0:	e1a01009 	mov	r1, r9
  5a65b4:	e1a02008 	mov	r2, r8
  5a65b8:	e1a00005 	mov	r0, r5
  5a65bc:	e12fff3a 	blx	sl
  5a65c0:	e1a00008 	mov	r0, r8
  5a65c4:	eb11c8bf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a65c8:	e5dd315c 	ldrb	r3, [sp, #348]
  5a65cc:	e35300ff 	cmp	r3, #255	; 0xff
  5a65d0:	0a00002d 	beq	5a668c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb20>
  5a65d4:	e5953000 	ldr	r3, [r5]
  5a65d8:	e28d9f52 	add	r9, sp, #328	; 0x148
  5a65dc:	e59f11cc 	ldr	r1, [pc, #460]	; 5a67b0 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xc44>
  5a65e0:	e28d803c 	add	r8, sp, #60	; 0x3c
  5a65e4:	e1a00009 	mov	r0, r9
  5a65e8:	e08f1001 	add	r1, pc, r1
  5a65ec:	e593a01c 	ldr	sl, [r3, #28]
  5a65f0:	ebffcacc 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a65f4:	e597100c 	ldr	r1, [r7, #12]
  5a65f8:	e1a00008 	mov	r0, r8
  5a65fc:	e3a03000 	mov	r3, #0	; 0x0
  5a6600:	e5cd303d 	strb	r3, [sp, #61]
  5a6604:	e5cd303c 	strb	r3, [sp, #60]
  5a6608:	eb11cb27 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a660c:	e1a01009 	mov	r1, r9
  5a6610:	e1a02008 	mov	r2, r8
  5a6614:	e1a00005 	mov	r0, r5
  5a6618:	e12fff3a 	blx	sl
  5a661c:	e1a00008 	mov	r0, r8
  5a6620:	eb11c8a8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6624:	e5dd3148 	ldrb	r3, [sp, #328]
  5a6628:	e35300ff 	cmp	r3, #255	; 0xff
  5a662c:	0a000012 	beq	5a667c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xb10>
  5a6630:	e1a00005 	mov	r0, r5
  5a6634:	e28d7030 	add	r7, sp, #48	; 0x30
  5a6638:	e3a03005 	mov	r3, #5	; 0x5
  5a663c:	e58d5034 	str	r5, [sp, #52]
  5a6640:	e5cd3030 	strb	r3, [sp, #48]
  5a6644:	e3a03000 	mov	r3, #0	; 0x0
  5a6648:	e5cd3031 	strb	r3, [sp, #49]
  5a664c:	eb0f8d91 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5a6650:	e59d0014 	ldr	r0, [sp, #20]
  5a6654:	e1a01007 	mov	r1, r7
  5a6658:	eb0f62c4 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a665c:	e1a00007 	mov	r0, r7
  5a6660:	eb11c898 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a6664:	e5944000 	ldr	r4, [r4]
  5a6668:	eafffefa 	b	5a6258 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x6ec>
  5a666c:	e59d01f4 	ldr	r0, [sp, #500]
  5a6670:	e59d11f0 	ldr	r1, [sp, #496]
  5a6674:	eb0f8152 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6678:	eafffe76 	b	5a6058 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x4ec>
  5a667c:	e59d0154 	ldr	r0, [sp, #340]
  5a6680:	e59d1150 	ldr	r1, [sp, #336]
  5a6684:	eb0f814e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6688:	eaffffe8 	b	5a6630 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xac4>
  5a668c:	e59d0168 	ldr	r0, [sp, #360]
  5a6690:	e59d1164 	ldr	r1, [sp, #356]
  5a6694:	eb0f814a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6698:	eaffffcd 	b	5a65d4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xa68>
  5a669c:	e59d017c 	ldr	r0, [sp, #380]
  5a66a0:	e59d1178 	ldr	r1, [sp, #376]
  5a66a4:	eb0f8146 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a66a8:	eaffffaf 	b	5a656c <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0xa00>
  5a66ac:	e59d0190 	ldr	r0, [sp, #400]
  5a66b0:	e59d118c 	ldr	r1, [sp, #396]
  5a66b4:	eb0f8142 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a66b8:	eaffff91 	b	5a6504 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x998>
  5a66bc:	e59d01a4 	ldr	r0, [sp, #420]
  5a66c0:	e59d11a0 	ldr	r1, [sp, #416]
  5a66c4:	eb0f813e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a66c8:	eaffff72 	b	5a6498 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x92c>
  5a66cc:	e59d01b8 	ldr	r0, [sp, #440]
  5a66d0:	e59d11b4 	ldr	r1, [sp, #436]
  5a66d4:	eb0f813a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a66d8:	eaffff54 	b	5a6430 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x8c4>
  5a66dc:	e59d01cc 	ldr	r0, [sp, #460]
  5a66e0:	e59d11c8 	ldr	r1, [sp, #456]
  5a66e4:	eb0f8136 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a66e8:	eaffff39 	b	5a63d4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x868>
  5a66ec:	e59d01e0 	ldr	r0, [sp, #480]
  5a66f0:	e59d11dc 	ldr	r1, [sp, #476]
  5a66f4:	eb0f8132 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a66f8:	eafffe75 	b	5a60d4 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x568>
  5a66fc:	e59d0208 	ldr	r0, [sp, #520]
  5a6700:	e59d1204 	ldr	r1, [sp, #516]
  5a6704:	eb0f812e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6708:	eafffe05 	b	5a5f24 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x3b8>
  5a670c:	e59d021c 	ldr	r0, [sp, #540]
  5a6710:	e59d1218 	ldr	r1, [sp, #536]
  5a6714:	eb0f812a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6718:	eafffde6 	b	5a5eb8 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x34c>
  5a671c:	e59d0230 	ldr	r0, [sp, #560]
  5a6720:	e59d122c 	ldr	r1, [sp, #556]
  5a6724:	eb0f8126 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6728:	eafffdc4 	b	5a5e40 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x2d4>
  5a672c:	e59d0244 	ldr	r0, [sp, #580]
  5a6730:	e59d1240 	ldr	r1, [sp, #576]
  5a6734:	eb0f8122 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6738:	eafffda2 	b	5a5dc8 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x25c>
  5a673c:	e59d0258 	ldr	r0, [sp, #600]
  5a6740:	e59d1254 	ldr	r1, [sp, #596]
  5a6744:	eb0f811e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6748:	eafffd80 	b	5a5d50 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x1e4>
  5a674c:	e59d026c 	ldr	r0, [sp, #620]
  5a6750:	e59d1268 	ldr	r1, [sp, #616]
  5a6754:	eb0f811a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a6758:	eafffd5e 	b	5a5cd8 <_Z20NativeGetMissionInfoRKN7gameswf12FunctionCallE+0x16c>
  5a675c:	ebf728b2 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5a6760:	008df928 	.word	0x008df928
  5a6764:	00004038 	.word	0x00004038
  5a6768:	00003d24 	.word	0x00003d24
  5a676c:	000047e0 	.word	0x000047e0
  5a6770:	007aa1d4 	.word	0x007aa1d4
  5a6774:	007aa178 	.word	0x007aa178
  5a6778:	007aa10c 	.word	0x007aa10c
  5a677c:	007aa0a4 	.word	0x007aa0a4
  5a6780:	007aa044 	.word	0x007aa044
  5a6784:	007a9fe0 	.word	0x007a9fe0
  5a6788:	00002638 	.word	0x00002638
  5a678c:	007a9e3c 	.word	0x007a9e3c
  5a6790:	007a9e14 	.word	0x007a9e14
  5a6794:	007a9ccc 	.word	0x007a9ccc
  5a6798:	007a9c4c 	.word	0x007a9c4c
  5a679c:	007a99c4 	.word	0x007a99c4
  5a67a0:	007ce2d0 	.word	0x007ce2d0
  5a67a4:	007a9c40 	.word	0x007a9c40
  5a67a8:	007a9968 	.word	0x007a9968
  5a67ac:	007a9918 	.word	0x007a9918
  5a67b0:	007a98c4 	.word	0x007a98c4
