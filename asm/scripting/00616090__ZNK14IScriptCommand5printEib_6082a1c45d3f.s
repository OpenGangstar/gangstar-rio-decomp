/* _ZNK14IScriptCommand5printEib
 * IScriptCommand::print(int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35938
 * Address: 0x00616090  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:IScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35938
 * Status: analysis listing
 */

00616090 <_ZNK14IScriptCommand5printEib>:
  616090:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  616094:	e59f50ec 	ldr	r5, [pc, #236]	; 616188 <_ZNK14IScriptCommand5printEib+0xf8>
  616098:	e59f60ec 	ldr	r6, [pc, #236]	; 61618c <_ZNK14IScriptCommand5printEib+0xfc>
  61609c:	e24ddb01 	sub	sp, sp, #1024	; 0x400
  6160a0:	e08f5005 	add	r5, pc, r5
  6160a4:	e24dd008 	sub	sp, sp, #8	; 0x8
  6160a8:	e1a04000 	mov	r4, r0
  6160ac:	e3a0000e 	mov	r0, #14	; 0xe
  6160b0:	e7953006 	ldr	r3, [r5, r6]
  6160b4:	e1a08002 	mov	r8, r2
  6160b8:	e5933000 	ldr	r3, [r3]
  6160bc:	e58d3404 	str	r3, [sp, #1028]
  6160c0:	eb0bbad9 	bl	904c2c <_ZN3glf7Console9PushColorENS0_5ColorE>
  6160c4:	ebf5ead5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6160c8:	e5941004 	ldr	r1, [r4, #4]
  6160cc:	ebfd13db 	bl	55b040 <_ZNK13ScriptManager13getScriptNameEPK6Script>
  6160d0:	e5943000 	ldr	r3, [r4]
  6160d4:	e1a07000 	mov	r7, r0
  6160d8:	e1a00004 	mov	r0, r4
  6160dc:	e1a0e00f 	mov	lr, pc
  6160e0:	e593f028 	ldr	pc, [r3, #40]
  6160e4:	e3580000 	cmp	r8, #0	; 0x0
  6160e8:	e1a02000 	mov	r2, r0
  6160ec:	1a000021 	bne	616178 <_ZNK14IScriptCommand5printEib+0xe8>
  6160f0:	e59f3098 	ldr	r3, [pc, #152]	; 616190 <_ZNK14IScriptCommand5printEib+0x100>
  6160f4:	e08f3003 	add	r3, pc, r3
  6160f8:	e59f0094 	ldr	r0, [pc, #148]	; 616194 <_ZNK14IScriptCommand5printEib+0x104>
  6160fc:	e1a01007 	mov	r1, r7
  616100:	e08f0000 	add	r0, pc, r0
  616104:	eb0bbb7f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  616108:	ebf5eac4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  61610c:	e5941004 	ldr	r1, [r4, #4]
  616110:	ebfd13ca 	bl	55b040 <_ZNK13ScriptManager13getScriptNameEPK6Script>
  616114:	e5943000 	ldr	r3, [r4]
  616118:	e1a07000 	mov	r7, r0
  61611c:	e1a00004 	mov	r0, r4
  616120:	e1a0e00f 	mov	lr, pc
  616124:	e593f028 	ldr	pc, [r3, #40]
  616128:	e28d4008 	add	r4, sp, #8	; 0x8
  61612c:	e59f1064 	ldr	r1, [pc, #100]	; 616198 <_ZNK14IScriptCommand5printEib+0x108>
  616130:	e2444004 	sub	r4, r4, #4	; 0x4
  616134:	e1a02007 	mov	r2, r7
  616138:	e08f1001 	add	r1, pc, r1
  61613c:	e1a03000 	mov	r3, r0
  616140:	e1a00004 	mov	r0, r4
  616144:	ebf56c30 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  616148:	e1a00004 	mov	r0, r4
  61614c:	e3a01001 	mov	r1, #1	; 0x1
  616150:	eb081518 	bl	81b5b8 <_ZN6glitch2os7Printer3logEPKcNS_11E_LOG_LEVELE>
  616154:	eb0bbadc 	bl	904ccc <_ZN3glf7Console8PopColorEv>
  616158:	e7953006 	ldr	r3, [r5, r6]
  61615c:	e59d2404 	ldr	r2, [sp, #1028]
  616160:	e5933000 	ldr	r3, [r3]
  616164:	e1520003 	cmp	r2, r3
  616168:	1a000005 	bne	616184 <_ZNK14IScriptCommand5printEib+0xf4>
  61616c:	e28dd008 	add	sp, sp, #8	; 0x8
  616170:	e28ddb01 	add	sp, sp, #1024	; 0x400
  616174:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  616178:	e59f301c 	ldr	r3, [pc, #28]	; 61619c <_ZNK14IScriptCommand5printEib+0x10c>
  61617c:	e08f3003 	add	r3, pc, r3
  616180:	eaffffdc 	b	6160f8 <_ZNK14IScriptCommand5printEib+0x68>
  616184:	ebf56a28 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  616188:	0086f404 	.word	0x0086f404
  61618c:	00004038 	.word	0x00004038
  616190:	0075e3f0 	.word	0x0075e3f0
  616194:	0073ee74 	.word	0x0073ee74
  616198:	0073ee4c 	.word	0x0073ee4c
  61619c:	0077fb88 	.word	0x0077fb88
