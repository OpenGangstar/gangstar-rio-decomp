/* _ZN13ScriptManager11loadScriptsEv
 * ScriptManager::loadScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30968
 * Address: 0x00553da8  Size: 0x424
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 30968
 * Status: analysis listing
 */

00553da8 <_ZN13ScriptManager11loadScriptsEv>:
  553da8:	e59f13e0 	ldr	r1, [pc, #992]	; 554190 <_ZN13ScriptManager11loadScriptsEv+0x3e8>
  553dac:	e3a02000 	mov	r2, #0	; 0x0
  553db0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  553db4:	e08f1001 	add	r1, pc, r1
  553db8:	e24dd010 	sub	sp, sp, #16	; 0x10
  553dbc:	e1a04000 	mov	r4, r0
  553dc0:	ebffff0c 	bl	5539f8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>
  553dc4:	e59fa3c8 	ldr	sl, [pc, #968]	; 554194 <_ZN13ScriptManager11loadScriptsEv+0x3ec>
  553dc8:	e08fa00a 	add	sl, pc, sl
  553dcc:	e3500000 	cmp	r0, #0	; 0x0
  553dd0:	0a0000ea 	beq	554180 <_ZN13ScriptManager11loadScriptsEv+0x3d8>
  553dd4:	e59f13bc 	ldr	r1, [pc, #956]	; 554198 <_ZN13ScriptManager11loadScriptsEv+0x3f0>
  553dd8:	e1a00004 	mov	r0, r4
  553ddc:	e3a02001 	mov	r2, #1	; 0x1
  553de0:	e08f1001 	add	r1, pc, r1
  553de4:	ebffff03 	bl	5539f8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>
  553de8:	e3500000 	cmp	r0, #0	; 0x0
  553dec:	0a0000df 	beq	554170 <_ZN13ScriptManager11loadScriptsEv+0x3c8>
  553df0:	e59f13a4 	ldr	r1, [pc, #932]	; 55419c <_ZN13ScriptManager11loadScriptsEv+0x3f4>
  553df4:	e1a00004 	mov	r0, r4
  553df8:	e3a02002 	mov	r2, #2	; 0x2
  553dfc:	e08f1001 	add	r1, pc, r1
  553e00:	ebfffefc 	bl	5539f8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>
  553e04:	e3500000 	cmp	r0, #0	; 0x0
  553e08:	0a0000d4 	beq	554160 <_ZN13ScriptManager11loadScriptsEv+0x3b8>
  553e0c:	e59f938c 	ldr	r9, [pc, #908]	; 5541a0 <_ZN13ScriptManager11loadScriptsEv+0x3f8>
  553e10:	e2845d12 	add	r5, r4, #1152	; 0x480
  553e14:	e59f1388 	ldr	r1, [pc, #904]	; 5541a4 <_ZN13ScriptManager11loadScriptsEv+0x3fc>
  553e18:	e79a3009 	ldr	r3, [sl, r9]
  553e1c:	e08f1001 	add	r1, pc, r1
  553e20:	e5933000 	ldr	r3, [r3]
  553e24:	e1a00003 	mov	r0, r3
  553e28:	e5933000 	ldr	r3, [r3]
  553e2c:	e1a0e00f 	mov	lr, pc
  553e30:	e593f01c 	ldr	pc, [r3, #28]
  553e34:	e28d1010 	add	r1, sp, #16	; 0x10
  553e38:	e3a0e000 	mov	lr, #0	; 0x0
  553e3c:	e3a02004 	mov	r2, #4	; 0x4
  553e40:	e521e008 	str	lr, [r1, #-8]!
  553e44:	e3a03000 	mov	r3, #0	; 0x0
  553e48:	e58d000c 	str	r0, [sp, #12]
  553e4c:	e590c000 	ldr	ip, [r0]
  553e50:	e1a0e00f 	mov	lr, pc
  553e54:	e59cf014 	ldr	pc, [ip, #20]
  553e58:	e59dc00c 	ldr	ip, [sp, #12]
  553e5c:	e3a03000 	mov	r3, #0	; 0x0
  553e60:	e2851004 	add	r1, r5, #4	; 0x4
  553e64:	e1a0000c 	mov	r0, ip
  553e68:	e3a02004 	mov	r2, #4	; 0x4
  553e6c:	e59cc000 	ldr	ip, [ip]
  553e70:	e1a0e00f 	mov	lr, pc
  553e74:	e59cf014 	ldr	pc, [ip, #20]
  553e78:	e3a03001 	mov	r3, #1	; 0x1
  553e7c:	e3530000 	cmp	r3, #0	; 0x0
  553e80:	e58d3004 	str	r3, [sp, #4]
  553e84:	1a00000f 	bne	553ec8 <_ZN13ScriptManager11loadScriptsEv+0x120>
  553e88:	e2853006 	add	r3, r5, #6	; 0x6
  553e8c:	e2855005 	add	r5, r5, #5	; 0x5
  553e90:	e5d31001 	ldrb	r1, [r3, #1]
  553e94:	e1550003 	cmp	r5, r3
  553e98:	e5552001 	ldrb	r2, [r5, #-1]
  553e9c:	e0212002 	eor	r2, r1, r2
  553ea0:	e5452001 	strb	r2, [r5, #-1]
  553ea4:	e5d31001 	ldrb	r1, [r3, #1]
  553ea8:	e0222001 	eor	r2, r2, r1
  553eac:	e5c32001 	strb	r2, [r3, #1]
  553eb0:	e5551001 	ldrb	r1, [r5, #-1]
  553eb4:	e2433001 	sub	r3, r3, #1	; 0x1
  553eb8:	e0222001 	eor	r2, r2, r1
  553ebc:	e5452001 	strb	r2, [r5, #-1]
  553ec0:	e2855001 	add	r5, r5, #1	; 0x1
  553ec4:	3afffff1 	bcc	553e90 <_ZN13ScriptManager11loadScriptsEv+0xe8>
  553ec8:	e5941484 	ldr	r1, [r4, #1156]
  553ecc:	e3510000 	cmp	r1, #0	; 0x0
  553ed0:	1a000065 	bne	55406c <_ZN13ScriptManager11loadScriptsEv+0x2c4>
  553ed4:	e59dc00c 	ldr	ip, [sp, #12]
  553ed8:	e2845e47 	add	r5, r4, #1136	; 0x470
  553edc:	e3a03000 	mov	r3, #0	; 0x0
  553ee0:	e285100c 	add	r1, r5, #12	; 0xc
  553ee4:	e1a0000c 	mov	r0, ip
  553ee8:	e3a02004 	mov	r2, #4	; 0x4
  553eec:	e59cc000 	ldr	ip, [ip]
  553ef0:	e1a0e00f 	mov	lr, pc
  553ef4:	e59cf014 	ldr	pc, [ip, #20]
  553ef8:	e3a03001 	mov	r3, #1	; 0x1
  553efc:	e3530000 	cmp	r3, #0	; 0x0
  553f00:	e58d3004 	str	r3, [sp, #4]
  553f04:	1a00000f 	bne	553f48 <_ZN13ScriptManager11loadScriptsEv+0x1a0>
  553f08:	e285300e 	add	r3, r5, #14	; 0xe
  553f0c:	e285500d 	add	r5, r5, #13	; 0xd
  553f10:	e5d31001 	ldrb	r1, [r3, #1]
  553f14:	e1550003 	cmp	r5, r3
  553f18:	e5552001 	ldrb	r2, [r5, #-1]
  553f1c:	e0212002 	eor	r2, r1, r2
  553f20:	e5452001 	strb	r2, [r5, #-1]
  553f24:	e5d31001 	ldrb	r1, [r3, #1]
  553f28:	e0222001 	eor	r2, r2, r1
  553f2c:	e5c32001 	strb	r2, [r3, #1]
  553f30:	e5551001 	ldrb	r1, [r5, #-1]
  553f34:	e2433001 	sub	r3, r3, #1	; 0x1
  553f38:	e0222001 	eor	r2, r2, r1
  553f3c:	e5452001 	strb	r2, [r5, #-1]
  553f40:	e2855001 	add	r5, r5, #1	; 0x1
  553f44:	3afffff1 	bcc	553f10 <_ZN13ScriptManager11loadScriptsEv+0x168>
  553f48:	e594147c 	ldr	r1, [r4, #1148]
  553f4c:	e3510000 	cmp	r1, #0	; 0x0
  553f50:	1a000008 	bne	553f78 <_ZN13ScriptManager11loadScriptsEv+0x1d0>
  553f54:	e79a3009 	ldr	r3, [sl, r9]
  553f58:	e28d100c 	add	r1, sp, #12	; 0xc
  553f5c:	e5933000 	ldr	r3, [r3]
  553f60:	e1a00003 	mov	r0, r3
  553f64:	e5933000 	ldr	r3, [r3]
  553f68:	e1a0e00f 	mov	lr, pc
  553f6c:	e593f014 	ldr	pc, [r3, #20]
  553f70:	e28dd010 	add	sp, sp, #16	; 0x10
  553f74:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  553f78:	e59f0228 	ldr	r0, [pc, #552]	; 5541a8 <_ZN13ScriptManager11loadScriptsEv+0x400>
  553f7c:	e08f0000 	add	r0, pc, r0
  553f80:	eb0ec3e0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  553f84:	e594047c 	ldr	r0, [r4, #1148]
  553f88:	e59f121c 	ldr	r1, [pc, #540]	; 5541ac <_ZN13ScriptManager11loadScriptsEv+0x404>
  553f8c:	e3a03002 	mov	r3, #2	; 0x2
  553f90:	e300234f 	movw	r2, #847	; 0x34f
  553f94:	e1a00310 	lsl	r0, r0, r3
  553f98:	e08f1001 	add	r1, pc, r1
  553f9c:	ebf8e0c2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  553fa0:	e594347c 	ldr	r3, [r4, #1148]
  553fa4:	e3530000 	cmp	r3, #0	; 0x0
  553fa8:	e5840480 	str	r0, [r4, #1152]
  553fac:	daffffe8 	ble	553f54 <_ZN13ScriptManager11loadScriptsEv+0x1ac>
  553fb0:	e59f81f8 	ldr	r8, [pc, #504]	; 5541b0 <_ZN13ScriptManager11loadScriptsEv+0x408>
  553fb4:	e3a05000 	mov	r5, #0	; 0x0
  553fb8:	e3a07001 	mov	r7, #1	; 0x1
  553fbc:	e08f8008 	add	r8, pc, r8
  553fc0:	e59dc00c 	ldr	ip, [sp, #12]
  553fc4:	e1a06105 	lsl	r6, r5, #2
  553fc8:	e0801006 	add	r1, r0, r6
  553fcc:	e3a03000 	mov	r3, #0	; 0x0
  553fd0:	e1a0000c 	mov	r0, ip
  553fd4:	e3a02004 	mov	r2, #4	; 0x4
  553fd8:	e59cc000 	ldr	ip, [ip]
  553fdc:	e1a0e00f 	mov	lr, pc
  553fe0:	e59cf014 	ldr	pc, [ip, #20]
  553fe4:	e3570000 	cmp	r7, #0	; 0x0
  553fe8:	e58d7004 	str	r7, [sp, #4]
  553fec:	e5943480 	ldr	r3, [r4, #1152]
  553ff0:	1a000011 	bne	55403c <_ZN13ScriptManager11loadScriptsEv+0x294>
  553ff4:	e0833006 	add	r3, r3, r6
  553ff8:	e2832002 	add	r2, r3, #2	; 0x2
  553ffc:	e2833001 	add	r3, r3, #1	; 0x1
  554000:	e5d20001 	ldrb	r0, [r2, #1]
  554004:	e1530002 	cmp	r3, r2
  554008:	e5531001 	ldrb	r1, [r3, #-1]
  55400c:	e0201001 	eor	r1, r0, r1
  554010:	e5431001 	strb	r1, [r3, #-1]
  554014:	e5d20001 	ldrb	r0, [r2, #1]
  554018:	e0211000 	eor	r1, r1, r0
  55401c:	e5c21001 	strb	r1, [r2, #1]
  554020:	e5530001 	ldrb	r0, [r3, #-1]
  554024:	e2422001 	sub	r2, r2, #1	; 0x1
  554028:	e0211000 	eor	r1, r1, r0
  55402c:	e5431001 	strb	r1, [r3, #-1]
  554030:	e2833001 	add	r3, r3, #1	; 0x1
  554034:	3afffff1 	bcc	554000 <_ZN13ScriptManager11loadScriptsEv+0x258>
  554038:	e5943480 	ldr	r3, [r4, #1152]
  55403c:	e7932006 	ldr	r2, [r3, r6]
  554040:	e1a01005 	mov	r1, r5
  554044:	e5943584 	ldr	r3, [r4, #1412]
  554048:	e1a00008 	mov	r0, r8
  55404c:	e2855001 	add	r5, r5, #1	; 0x1
  554050:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  554054:	eb0ec3ab 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  554058:	e594347c 	ldr	r3, [r4, #1148]
  55405c:	e1530005 	cmp	r3, r5
  554060:	daffffbb 	ble	553f54 <_ZN13ScriptManager11loadScriptsEv+0x1ac>
  554064:	e5940480 	ldr	r0, [r4, #1152]
  554068:	eaffffd4 	b	553fc0 <_ZN13ScriptManager11loadScriptsEv+0x218>
  55406c:	e59f0140 	ldr	r0, [pc, #320]	; 5541b4 <_ZN13ScriptManager11loadScriptsEv+0x40c>
  554070:	e08f0000 	add	r0, pc, r0
  554074:	eb0ec3a3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  554078:	e5940484 	ldr	r0, [r4, #1156]
  55407c:	e59f1134 	ldr	r1, [pc, #308]	; 5541b8 <_ZN13ScriptManager11loadScriptsEv+0x410>
  554080:	e3a03002 	mov	r3, #2	; 0x2
  554084:	e3a02d0d 	mov	r2, #832	; 0x340
  554088:	e1a00310 	lsl	r0, r0, r3
  55408c:	e08f1001 	add	r1, pc, r1
  554090:	ebf8e085 	bl	38c2ac <_Z11CustomAllocjPKcii>
  554094:	e5943484 	ldr	r3, [r4, #1156]
  554098:	e3530000 	cmp	r3, #0	; 0x0
  55409c:	e5840488 	str	r0, [r4, #1160]
  5540a0:	daffff8b 	ble	553ed4 <_ZN13ScriptManager11loadScriptsEv+0x12c>
  5540a4:	e59f8110 	ldr	r8, [pc, #272]	; 5541bc <_ZN13ScriptManager11loadScriptsEv+0x414>
  5540a8:	e3a05000 	mov	r5, #0	; 0x0
  5540ac:	e3a07001 	mov	r7, #1	; 0x1
  5540b0:	e08f8008 	add	r8, pc, r8
  5540b4:	e59dc00c 	ldr	ip, [sp, #12]
  5540b8:	e1a06105 	lsl	r6, r5, #2
  5540bc:	e0801006 	add	r1, r0, r6
  5540c0:	e3a03000 	mov	r3, #0	; 0x0
  5540c4:	e1a0000c 	mov	r0, ip
  5540c8:	e3a02004 	mov	r2, #4	; 0x4
  5540cc:	e59cc000 	ldr	ip, [ip]
  5540d0:	e1a0e00f 	mov	lr, pc
  5540d4:	e59cf014 	ldr	pc, [ip, #20]
  5540d8:	e3570000 	cmp	r7, #0	; 0x0
  5540dc:	e58d7004 	str	r7, [sp, #4]
  5540e0:	e5943488 	ldr	r3, [r4, #1160]
  5540e4:	1a000011 	bne	554130 <_ZN13ScriptManager11loadScriptsEv+0x388>
  5540e8:	e0833006 	add	r3, r3, r6
  5540ec:	e2832002 	add	r2, r3, #2	; 0x2
  5540f0:	e2833001 	add	r3, r3, #1	; 0x1
  5540f4:	e5d20001 	ldrb	r0, [r2, #1]
  5540f8:	e1530002 	cmp	r3, r2
  5540fc:	e5531001 	ldrb	r1, [r3, #-1]
  554100:	e0201001 	eor	r1, r0, r1
  554104:	e5431001 	strb	r1, [r3, #-1]
  554108:	e5d20001 	ldrb	r0, [r2, #1]
  55410c:	e0211000 	eor	r1, r1, r0
  554110:	e5c21001 	strb	r1, [r2, #1]
  554114:	e5530001 	ldrb	r0, [r3, #-1]
  554118:	e2422001 	sub	r2, r2, #1	; 0x1
  55411c:	e0211000 	eor	r1, r1, r0
  554120:	e5431001 	strb	r1, [r3, #-1]
  554124:	e2833001 	add	r3, r3, #1	; 0x1
  554128:	3afffff1 	bcc	5540f4 <_ZN13ScriptManager11loadScriptsEv+0x34c>
  55412c:	e5943488 	ldr	r3, [r4, #1160]
  554130:	e7932006 	ldr	r2, [r3, r6]
  554134:	e1a01005 	mov	r1, r5
  554138:	e5943584 	ldr	r3, [r4, #1412]
  55413c:	e1a00008 	mov	r0, r8
  554140:	e2855001 	add	r5, r5, #1	; 0x1
  554144:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  554148:	eb0ec36e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  55414c:	e5943484 	ldr	r3, [r4, #1156]
  554150:	e1530005 	cmp	r3, r5
  554154:	daffff5e 	ble	553ed4 <_ZN13ScriptManager11loadScriptsEv+0x12c>
  554158:	e5940488 	ldr	r0, [r4, #1160]
  55415c:	eaffffd4 	b	5540b4 <_ZN13ScriptManager11loadScriptsEv+0x30c>
  554160:	e59f0058 	ldr	r0, [pc, #88]	; 5541c0 <_ZN13ScriptManager11loadScriptsEv+0x418>
  554164:	e08f0000 	add	r0, pc, r0
  554168:	eb0ec366 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  55416c:	eaffff26 	b	553e0c <_ZN13ScriptManager11loadScriptsEv+0x64>
  554170:	e59f004c 	ldr	r0, [pc, #76]	; 5541c4 <_ZN13ScriptManager11loadScriptsEv+0x41c>
  554174:	e08f0000 	add	r0, pc, r0
  554178:	eb0ec362 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  55417c:	eaffff1b 	b	553df0 <_ZN13ScriptManager11loadScriptsEv+0x48>
  554180:	e59f0040 	ldr	r0, [pc, #64]	; 5541c8 <_ZN13ScriptManager11loadScriptsEv+0x420>
  554184:	e08f0000 	add	r0, pc, r0
  554188:	eb0ec35e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  55418c:	eaffff10 	b	553dd4 <_ZN13ScriptManager11loadScriptsEv+0x2c>
  554190:	007f7e2c 	.word	0x007f7e2c
  554194:	009316dc 	.word	0x009316dc
  554198:	007f7e84 	.word	0x007f7e84
  55419c:	007f7eac 	.word	0x007f7eac
  5541a0:	00000dcc 	.word	0x00000dcc
  5541a4:	007f7ed4 	.word	0x007f7ed4
  5541a8:	007f7dbc 	.word	0x007f7dbc
  5541ac:	007f7c04 	.word	0x007f7c04
  5541b0:	007f7d74 	.word	0x007f7d74
  5541b4:	007f7ca0 	.word	0x007f7ca0
  5541b8:	007f7b10 	.word	0x007f7b10
  5541bc:	007f7c80 	.word	0x007f7c80
  5541c0:	007f7b5c 	.word	0x007f7b5c
  5541c4:	007f7b08 	.word	0x007f7b08
  5541c8:	007f7ab4 	.word	0x007f7ab4
