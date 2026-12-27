/* _ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb
 * LevelObject::updateShaderTechnique(glitch::collada::CRootSceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26100
 * Address: 0x003cdea0  Size: 0x924
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 26100
 * Status: analysis listing
 */

003cdea0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb>:
  3cdea0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cdea4:	e2505000 	subs	r5, r0, #0	; 0x0
  3cdea8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3cdeac:	e1a0b001 	mov	fp, r1
  3cdeb0:	0a00006b 	beq	3ce064 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x1c4>
  3cdeb4:	e59f37c8 	ldr	r3, [pc, #1992]	; 3ce684 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7e4>
  3cdeb8:	e3a04000 	mov	r4, #0	; 0x0
  3cdebc:	e59fa7c4 	ldr	sl, [pc, #1988]	; 3ce688 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7e8>
  3cdec0:	e08f3003 	add	r3, pc, r3
  3cdec4:	e58d3004 	str	r3, [sp, #4]
  3cdec8:	e59f37bc 	ldr	r3, [pc, #1980]	; 3ce68c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7ec>
  3cdecc:	e08fa00a 	add	sl, pc, sl
  3cded0:	e59f97b8 	ldr	r9, [pc, #1976]	; 3ce690 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7f0>
  3cded4:	e08f3003 	add	r3, pc, r3
  3cded8:	e58d3008 	str	r3, [sp, #8]
  3cdedc:	e59f37b0 	ldr	r3, [pc, #1968]	; 3ce694 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7f4>
  3cdee0:	e08f3003 	add	r3, pc, r3
  3cdee4:	e58d300c 	str	r3, [sp, #12]
  3cdee8:	e5953124 	ldr	r3, [r5, #292]
  3cdeec:	e3530000 	cmp	r3, #0	; 0x0
  3cdef0:	0a000051 	beq	3ce03c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x19c>
  3cdef4:	e5933010 	ldr	r3, [r3, #16]
  3cdef8:	e5933020 	ldr	r3, [r3, #32]
  3cdefc:	e5933064 	ldr	r3, [r3, #100]
  3cdf00:	e1540003 	cmp	r4, r3
  3cdf04:	aa000056 	bge	3ce064 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x1c4>
  3cdf08:	e28d6014 	add	r6, sp, #20	; 0x14
  3cdf0c:	e5953000 	ldr	r3, [r5]
  3cdf10:	e1a00006 	mov	r0, r6
  3cdf14:	e1a01005 	mov	r1, r5
  3cdf18:	e1a02004 	mov	r2, r4
  3cdf1c:	e1a0e00f 	mov	lr, pc
  3cdf20:	e593f08c 	ldr	pc, [r3, #140]
  3cdf24:	e59d7014 	ldr	r7, [sp, #20]
  3cdf28:	e3570000 	cmp	r7, #0	; 0x0
  3cdf2c:	0a00003e 	beq	3ce02c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x18c>
  3cdf30:	e5978004 	ldr	r8, [r7, #4]
  3cdf34:	e3580000 	cmp	r8, #0	; 0x0
  3cdf38:	0a000031 	beq	3ce004 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x164>
  3cdf3c:	e5980008 	ldr	r0, [r8, #8]
  3cdf40:	e3500000 	cmp	r0, #0	; 0x0
  3cdf44:	0a00002e 	beq	3ce004 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x164>
  3cdf48:	e1a0100a 	mov	r1, sl
  3cdf4c:	ebfe8ab9 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3cdf50:	e3500000 	cmp	r0, #0	; 0x0
  3cdf54:	1a00002a 	bne	3ce004 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x164>
  3cdf58:	e35b0000 	cmp	fp, #0	; 0x0
  3cdf5c:	e5d77008 	ldrb	r7, [r7, #8]
  3cdf60:	0a000041 	beq	3ce06c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x1cc>
  3cdf64:	e59f172c 	ldr	r1, [pc, #1836]	; 3ce698 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7f8>
  3cdf68:	e1a00008 	mov	r0, r8
  3cdf6c:	e08f1001 	add	r1, pc, r1
  3cdf70:	eb0e0055 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3cdf74:	e1500007 	cmp	r0, r7
  3cdf78:	0a0000d5 	beq	3ce2d4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x434>
  3cdf7c:	e59d8014 	ldr	r8, [sp, #20]
  3cdf80:	e3580000 	cmp	r8, #0	; 0x0
  3cdf84:	0a0000e3 	beq	3ce318 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x478>
  3cdf88:	e5980004 	ldr	r0, [r8, #4]
  3cdf8c:	e3500000 	cmp	r0, #0	; 0x0
  3cdf90:	0a0000ec 	beq	3ce348 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x4a8>
  3cdf94:	e59f1700 	ldr	r1, [pc, #1792]	; 3ce69c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7fc>
  3cdf98:	e08f1001 	add	r1, pc, r1
  3cdf9c:	eb0e004a 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3cdfa0:	e1500007 	cmp	r0, r7
  3cdfa4:	0a0000a3 	beq	3ce238 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x398>
  3cdfa8:	e59d8014 	ldr	r8, [sp, #20]
  3cdfac:	e3580000 	cmp	r8, #0	; 0x0
  3cdfb0:	0a0000b1 	beq	3ce27c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x3dc>
  3cdfb4:	e5980004 	ldr	r0, [r8, #4]
  3cdfb8:	e3500000 	cmp	r0, #0	; 0x0
  3cdfbc:	0a0000ba 	beq	3ce2ac <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x40c>
  3cdfc0:	e59f16d8 	ldr	r1, [pc, #1752]	; 3ce6a0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x800>
  3cdfc4:	e08f1001 	add	r1, pc, r1
  3cdfc8:	eb0e003f 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3cdfcc:	e1500007 	cmp	r0, r7
  3cdfd0:	0a000071 	beq	3ce19c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x2fc>
  3cdfd4:	e59d8014 	ldr	r8, [sp, #20]
  3cdfd8:	e3580000 	cmp	r8, #0	; 0x0
  3cdfdc:	0a00007f 	beq	3ce1e0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x340>
  3cdfe0:	e5980004 	ldr	r0, [r8, #4]
  3cdfe4:	e3500000 	cmp	r0, #0	; 0x0
  3cdfe8:	0a000088 	beq	3ce210 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x370>
  3cdfec:	e59f16b0 	ldr	r1, [pc, #1712]	; 3ce6a4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x804>
  3cdff0:	e08f1001 	add	r1, pc, r1
  3cdff4:	eb0e0034 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3cdff8:	e1500007 	cmp	r0, r7
  3cdffc:	0a000057 	beq	3ce160 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x2c0>
  3ce000:	e59d7014 	ldr	r7, [sp, #20]
  3ce004:	e3570000 	cmp	r7, #0	; 0x0
  3ce008:	0a000007 	beq	3ce02c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x18c>
  3ce00c:	e5973000 	ldr	r3, [r7]
  3ce010:	e3530002 	cmp	r3, #2	; 0x2
  3ce014:	0a00004e 	beq	3ce154 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x2b4>
  3ce018:	e1a00007 	mov	r0, r7
  3ce01c:	e3a01001 	mov	r1, #1	; 0x1
  3ce020:	ebfee314 	bl	386c78 <__aeabi_uwrite8+0x648>
  3ce024:	e3500000 	cmp	r0, #0	; 0x0
  3ce028:	0a000043 	beq	3ce13c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x29c>
  3ce02c:	e2844001 	add	r4, r4, #1	; 0x1
  3ce030:	e5953124 	ldr	r3, [r5, #292]
  3ce034:	e3530000 	cmp	r3, #0	; 0x0
  3ce038:	1affffad 	bne	3cdef4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x54>
  3ce03c:	e59d300c 	ldr	r3, [sp, #12]
  3ce040:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce044:	e99d0005 	ldmib	sp, {r0, r2}
  3ce048:	ebfe8ccc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce04c:	e5953124 	ldr	r3, [r5, #292]
  3ce050:	e5933010 	ldr	r3, [r3, #16]
  3ce054:	e5933020 	ldr	r3, [r3, #32]
  3ce058:	e5933064 	ldr	r3, [r3, #100]
  3ce05c:	e1540003 	cmp	r4, r3
  3ce060:	baffffa8 	blt	3cdf08 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x68>
  3ce064:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3ce068:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ce06c:	e1a00008 	mov	r0, r8
  3ce070:	e08f1009 	add	r1, pc, r9
  3ce074:	eb0e0014 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce078:	e1500007 	cmp	r0, r7
  3ce07c:	0a0000bb 	beq	3ce370 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x4d0>
  3ce080:	e59d8014 	ldr	r8, [sp, #20]
  3ce084:	e3580000 	cmp	r8, #0	; 0x0
  3ce088:	0a0000c9 	beq	3ce3b4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x514>
  3ce08c:	e5980004 	ldr	r0, [r8, #4]
  3ce090:	e3500000 	cmp	r0, #0	; 0x0
  3ce094:	0a0000d2 	beq	3ce3e4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x544>
  3ce098:	e59f1608 	ldr	r1, [pc, #1544]	; 3ce6a8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x808>
  3ce09c:	e08f1001 	add	r1, pc, r1
  3ce0a0:	eb0e0009 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce0a4:	e1500007 	cmp	r0, r7
  3ce0a8:	0a0000d7 	beq	3ce40c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x56c>
  3ce0ac:	e59d8014 	ldr	r8, [sp, #20]
  3ce0b0:	e3580000 	cmp	r8, #0	; 0x0
  3ce0b4:	0a0000e5 	beq	3ce450 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x5b0>
  3ce0b8:	e5980004 	ldr	r0, [r8, #4]
  3ce0bc:	e3500000 	cmp	r0, #0	; 0x0
  3ce0c0:	0a0000ee 	beq	3ce480 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x5e0>
  3ce0c4:	e59f15e0 	ldr	r1, [pc, #1504]	; 3ce6ac <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x80c>
  3ce0c8:	e08f1001 	add	r1, pc, r1
  3ce0cc:	eb0dfffe 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce0d0:	e1500007 	cmp	r0, r7
  3ce0d4:	0a0000f3 	beq	3ce4a8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x608>
  3ce0d8:	e59d8014 	ldr	r8, [sp, #20]
  3ce0dc:	e3580000 	cmp	r8, #0	; 0x0
  3ce0e0:	0a000101 	beq	3ce4ec <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x64c>
  3ce0e4:	e5980004 	ldr	r0, [r8, #4]
  3ce0e8:	e3500000 	cmp	r0, #0	; 0x0
  3ce0ec:	0a00010a 	beq	3ce51c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x67c>
  3ce0f0:	e59f15b8 	ldr	r1, [pc, #1464]	; 3ce6b0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x810>
  3ce0f4:	e08f1001 	add	r1, pc, r1
  3ce0f8:	eb0dfff3 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce0fc:	e1500007 	cmp	r0, r7
  3ce100:	1affffbe 	bne	3ce000 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x160>
  3ce104:	e1a00006 	mov	r0, r6
  3ce108:	eb009a5b 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce10c:	e1a07000 	mov	r7, r0
  3ce110:	e1a00006 	mov	r0, r6
  3ce114:	eb009a58 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce118:	e1a06000 	mov	r6, r0
  3ce11c:	e5900004 	ldr	r0, [r0, #4]
  3ce120:	e3500000 	cmp	r0, #0	; 0x0
  3ce124:	0a00014c 	beq	3ce65c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x7bc>
  3ce128:	e59f1584 	ldr	r1, [pc, #1412]	; 3ce6b4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x814>
  3ce12c:	e08f1001 	add	r1, pc, r1
  3ce130:	eb0dffe5 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce134:	e5c70008 	strb	r0, [r7, #8]
  3ce138:	eaffffb0 	b	3ce000 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x160>
  3ce13c:	e1a00007 	mov	r0, r7
  3ce140:	e2844001 	add	r4, r4, #1	; 0x1
  3ce144:	eb0df49e 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3ce148:	e1a00007 	mov	r0, r7
  3ce14c:	ebfef944 	bl	38c664 <_ZdlPv>
  3ce150:	eaffffb6 	b	3ce030 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x190>
  3ce154:	e1a00007 	mov	r0, r7
  3ce158:	eb0dfb24 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3ce15c:	eaffffad 	b	3ce018 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x178>
  3ce160:	e1a00006 	mov	r0, r6
  3ce164:	eb009a44 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce168:	e1a07000 	mov	r7, r0
  3ce16c:	e1a00006 	mov	r0, r6
  3ce170:	eb009a41 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce174:	e1a06000 	mov	r6, r0
  3ce178:	e5900004 	ldr	r0, [r0, #4]
  3ce17c:	e3500000 	cmp	r0, #0	; 0x0
  3ce180:	0a0000ef 	beq	3ce544 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x6a4>
  3ce184:	e59f152c 	ldr	r1, [pc, #1324]	; 3ce6b8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x818>
  3ce188:	e08f1001 	add	r1, pc, r1
  3ce18c:	eb0dffce 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce190:	e5c70008 	strb	r0, [r7, #8]
  3ce194:	e59d7014 	ldr	r7, [sp, #20]
  3ce198:	eaffff99 	b	3ce004 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x164>
  3ce19c:	e1a00006 	mov	r0, r6
  3ce1a0:	eb009a35 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce1a4:	e58d0000 	str	r0, [sp]
  3ce1a8:	e1a00006 	mov	r0, r6
  3ce1ac:	eb009a32 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce1b0:	e1a08000 	mov	r8, r0
  3ce1b4:	e5900004 	ldr	r0, [r0, #4]
  3ce1b8:	e3500000 	cmp	r0, #0	; 0x0
  3ce1bc:	0a00011c 	beq	3ce634 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x794>
  3ce1c0:	e59f14f4 	ldr	r1, [pc, #1268]	; 3ce6bc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x81c>
  3ce1c4:	e08f1001 	add	r1, pc, r1
  3ce1c8:	eb0dffbf 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce1cc:	e59d3000 	ldr	r3, [sp]
  3ce1d0:	e5c30008 	strb	r0, [r3, #8]
  3ce1d4:	e59d8014 	ldr	r8, [sp, #20]
  3ce1d8:	e3580000 	cmp	r8, #0	; 0x0
  3ce1dc:	1affff7f 	bne	3cdfe0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x140>
  3ce1e0:	e59f04d8 	ldr	r0, [pc, #1240]	; 3ce6c0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x820>
  3ce1e4:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce1e8:	e59f24d4 	ldr	r2, [pc, #1236]	; 3ce6c4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x824>
  3ce1ec:	e59f34d4 	ldr	r3, [pc, #1236]	; 3ce6c8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x828>
  3ce1f0:	e08f0000 	add	r0, pc, r0
  3ce1f4:	e08f2002 	add	r2, pc, r2
  3ce1f8:	e08f3003 	add	r3, pc, r3
  3ce1fc:	ebfe8c5f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce200:	e59d8014 	ldr	r8, [sp, #20]
  3ce204:	e5980004 	ldr	r0, [r8, #4]
  3ce208:	e3500000 	cmp	r0, #0	; 0x0
  3ce20c:	1affff76 	bne	3cdfec <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x14c>
  3ce210:	e59f04b4 	ldr	r0, [pc, #1204]	; 3ce6cc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x82c>
  3ce214:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce218:	e59f24b0 	ldr	r2, [pc, #1200]	; 3ce6d0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x830>
  3ce21c:	e59f34b0 	ldr	r3, [pc, #1200]	; 3ce6d4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x834>
  3ce220:	e08f0000 	add	r0, pc, r0
  3ce224:	e08f2002 	add	r2, pc, r2
  3ce228:	e08f3003 	add	r3, pc, r3
  3ce22c:	ebfe8c53 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce230:	e5980004 	ldr	r0, [r8, #4]
  3ce234:	eaffff6c 	b	3cdfec <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x14c>
  3ce238:	e1a00006 	mov	r0, r6
  3ce23c:	eb009a0e 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce240:	e58d0000 	str	r0, [sp]
  3ce244:	e1a00006 	mov	r0, r6
  3ce248:	eb009a0b 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce24c:	e1a08000 	mov	r8, r0
  3ce250:	e5900004 	ldr	r0, [r0, #4]
  3ce254:	e3500000 	cmp	r0, #0	; 0x0
  3ce258:	0a0000eb 	beq	3ce60c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x76c>
  3ce25c:	e59f1474 	ldr	r1, [pc, #1140]	; 3ce6d8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x838>
  3ce260:	e08f1001 	add	r1, pc, r1
  3ce264:	eb0dff98 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce268:	e59d3000 	ldr	r3, [sp]
  3ce26c:	e5c30008 	strb	r0, [r3, #8]
  3ce270:	e59d8014 	ldr	r8, [sp, #20]
  3ce274:	e3580000 	cmp	r8, #0	; 0x0
  3ce278:	1affff4d 	bne	3cdfb4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x114>
  3ce27c:	e59f0458 	ldr	r0, [pc, #1112]	; 3ce6dc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x83c>
  3ce280:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce284:	e59f2454 	ldr	r2, [pc, #1108]	; 3ce6e0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x840>
  3ce288:	e59f3454 	ldr	r3, [pc, #1108]	; 3ce6e4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x844>
  3ce28c:	e08f0000 	add	r0, pc, r0
  3ce290:	e08f2002 	add	r2, pc, r2
  3ce294:	e08f3003 	add	r3, pc, r3
  3ce298:	ebfe8c38 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce29c:	e59d8014 	ldr	r8, [sp, #20]
  3ce2a0:	e5980004 	ldr	r0, [r8, #4]
  3ce2a4:	e3500000 	cmp	r0, #0	; 0x0
  3ce2a8:	1affff44 	bne	3cdfc0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x120>
  3ce2ac:	e59f0434 	ldr	r0, [pc, #1076]	; 3ce6e8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x848>
  3ce2b0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce2b4:	e59f2430 	ldr	r2, [pc, #1072]	; 3ce6ec <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x84c>
  3ce2b8:	e59f3430 	ldr	r3, [pc, #1072]	; 3ce6f0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x850>
  3ce2bc:	e08f0000 	add	r0, pc, r0
  3ce2c0:	e08f2002 	add	r2, pc, r2
  3ce2c4:	e08f3003 	add	r3, pc, r3
  3ce2c8:	ebfe8c2c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce2cc:	e5980004 	ldr	r0, [r8, #4]
  3ce2d0:	eaffff3a 	b	3cdfc0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x120>
  3ce2d4:	e1a00006 	mov	r0, r6
  3ce2d8:	eb0099e7 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce2dc:	e58d0000 	str	r0, [sp]
  3ce2e0:	e1a00006 	mov	r0, r6
  3ce2e4:	eb0099e4 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce2e8:	e1a08000 	mov	r8, r0
  3ce2ec:	e5900004 	ldr	r0, [r0, #4]
  3ce2f0:	e3500000 	cmp	r0, #0	; 0x0
  3ce2f4:	0a0000ba 	beq	3ce5e4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x744>
  3ce2f8:	e59f13f4 	ldr	r1, [pc, #1012]	; 3ce6f4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x854>
  3ce2fc:	e08f1001 	add	r1, pc, r1
  3ce300:	eb0dff71 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce304:	e59d3000 	ldr	r3, [sp]
  3ce308:	e5c30008 	strb	r0, [r3, #8]
  3ce30c:	e59d8014 	ldr	r8, [sp, #20]
  3ce310:	e3580000 	cmp	r8, #0	; 0x0
  3ce314:	1affff1b 	bne	3cdf88 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0xe8>
  3ce318:	e59f03d8 	ldr	r0, [pc, #984]	; 3ce6f8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x858>
  3ce31c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce320:	e59f23d4 	ldr	r2, [pc, #980]	; 3ce6fc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x85c>
  3ce324:	e59f33d4 	ldr	r3, [pc, #980]	; 3ce700 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x860>
  3ce328:	e08f0000 	add	r0, pc, r0
  3ce32c:	e08f2002 	add	r2, pc, r2
  3ce330:	e08f3003 	add	r3, pc, r3
  3ce334:	ebfe8c11 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce338:	e59d8014 	ldr	r8, [sp, #20]
  3ce33c:	e5980004 	ldr	r0, [r8, #4]
  3ce340:	e3500000 	cmp	r0, #0	; 0x0
  3ce344:	1affff12 	bne	3cdf94 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0xf4>
  3ce348:	e59f03b4 	ldr	r0, [pc, #948]	; 3ce704 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x864>
  3ce34c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce350:	e59f23b0 	ldr	r2, [pc, #944]	; 3ce708 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x868>
  3ce354:	e59f33b0 	ldr	r3, [pc, #944]	; 3ce70c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x86c>
  3ce358:	e08f0000 	add	r0, pc, r0
  3ce35c:	e08f2002 	add	r2, pc, r2
  3ce360:	e08f3003 	add	r3, pc, r3
  3ce364:	ebfe8c05 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce368:	e5980004 	ldr	r0, [r8, #4]
  3ce36c:	eaffff08 	b	3cdf94 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0xf4>
  3ce370:	e1a00006 	mov	r0, r6
  3ce374:	eb0099c0 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce378:	e58d0000 	str	r0, [sp]
  3ce37c:	e1a00006 	mov	r0, r6
  3ce380:	eb0099bd 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce384:	e1a08000 	mov	r8, r0
  3ce388:	e5900004 	ldr	r0, [r0, #4]
  3ce38c:	e3500000 	cmp	r0, #0	; 0x0
  3ce390:	0a000089 	beq	3ce5bc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x71c>
  3ce394:	e59f1374 	ldr	r1, [pc, #884]	; 3ce710 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x870>
  3ce398:	e08f1001 	add	r1, pc, r1
  3ce39c:	eb0dff4a 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce3a0:	e59d3000 	ldr	r3, [sp]
  3ce3a4:	e5c30008 	strb	r0, [r3, #8]
  3ce3a8:	e59d8014 	ldr	r8, [sp, #20]
  3ce3ac:	e3580000 	cmp	r8, #0	; 0x0
  3ce3b0:	1affff35 	bne	3ce08c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x1ec>
  3ce3b4:	e59f0358 	ldr	r0, [pc, #856]	; 3ce714 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x874>
  3ce3b8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce3bc:	e59f2354 	ldr	r2, [pc, #852]	; 3ce718 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x878>
  3ce3c0:	e59f3354 	ldr	r3, [pc, #852]	; 3ce71c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x87c>
  3ce3c4:	e08f0000 	add	r0, pc, r0
  3ce3c8:	e08f2002 	add	r2, pc, r2
  3ce3cc:	e08f3003 	add	r3, pc, r3
  3ce3d0:	ebfe8bea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce3d4:	e59d8014 	ldr	r8, [sp, #20]
  3ce3d8:	e5980004 	ldr	r0, [r8, #4]
  3ce3dc:	e3500000 	cmp	r0, #0	; 0x0
  3ce3e0:	1affff2c 	bne	3ce098 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x1f8>
  3ce3e4:	e59f0334 	ldr	r0, [pc, #820]	; 3ce720 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x880>
  3ce3e8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce3ec:	e59f2330 	ldr	r2, [pc, #816]	; 3ce724 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x884>
  3ce3f0:	e59f3330 	ldr	r3, [pc, #816]	; 3ce728 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x888>
  3ce3f4:	e08f0000 	add	r0, pc, r0
  3ce3f8:	e08f2002 	add	r2, pc, r2
  3ce3fc:	e08f3003 	add	r3, pc, r3
  3ce400:	ebfe8bde 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce404:	e5980004 	ldr	r0, [r8, #4]
  3ce408:	eaffff22 	b	3ce098 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x1f8>
  3ce40c:	e1a00006 	mov	r0, r6
  3ce410:	eb009999 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce414:	e58d0000 	str	r0, [sp]
  3ce418:	e1a00006 	mov	r0, r6
  3ce41c:	eb009996 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce420:	e1a08000 	mov	r8, r0
  3ce424:	e5900004 	ldr	r0, [r0, #4]
  3ce428:	e3500000 	cmp	r0, #0	; 0x0
  3ce42c:	0a000058 	beq	3ce594 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x6f4>
  3ce430:	e59f12f4 	ldr	r1, [pc, #756]	; 3ce72c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x88c>
  3ce434:	e08f1001 	add	r1, pc, r1
  3ce438:	eb0dff23 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce43c:	e59d3000 	ldr	r3, [sp]
  3ce440:	e5c30008 	strb	r0, [r3, #8]
  3ce444:	e59d8014 	ldr	r8, [sp, #20]
  3ce448:	e3580000 	cmp	r8, #0	; 0x0
  3ce44c:	1affff19 	bne	3ce0b8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x218>
  3ce450:	e59f02d8 	ldr	r0, [pc, #728]	; 3ce730 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x890>
  3ce454:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce458:	e59f22d4 	ldr	r2, [pc, #724]	; 3ce734 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x894>
  3ce45c:	e59f32d4 	ldr	r3, [pc, #724]	; 3ce738 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x898>
  3ce460:	e08f0000 	add	r0, pc, r0
  3ce464:	e08f2002 	add	r2, pc, r2
  3ce468:	e08f3003 	add	r3, pc, r3
  3ce46c:	ebfe8bc3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce470:	e59d8014 	ldr	r8, [sp, #20]
  3ce474:	e5980004 	ldr	r0, [r8, #4]
  3ce478:	e3500000 	cmp	r0, #0	; 0x0
  3ce47c:	1affff10 	bne	3ce0c4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x224>
  3ce480:	e59f02b4 	ldr	r0, [pc, #692]	; 3ce73c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x89c>
  3ce484:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce488:	e59f22b0 	ldr	r2, [pc, #688]	; 3ce740 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8a0>
  3ce48c:	e59f32b0 	ldr	r3, [pc, #688]	; 3ce744 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8a4>
  3ce490:	e08f0000 	add	r0, pc, r0
  3ce494:	e08f2002 	add	r2, pc, r2
  3ce498:	e08f3003 	add	r3, pc, r3
  3ce49c:	ebfe8bb7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce4a0:	e5980004 	ldr	r0, [r8, #4]
  3ce4a4:	eaffff06 	b	3ce0c4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x224>
  3ce4a8:	e1a00006 	mov	r0, r6
  3ce4ac:	eb009972 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce4b0:	e58d0000 	str	r0, [sp]
  3ce4b4:	e1a00006 	mov	r0, r6
  3ce4b8:	eb00996f 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  3ce4bc:	e1a08000 	mov	r8, r0
  3ce4c0:	e5900004 	ldr	r0, [r0, #4]
  3ce4c4:	e3500000 	cmp	r0, #0	; 0x0
  3ce4c8:	0a000027 	beq	3ce56c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x6cc>
  3ce4cc:	e59f1274 	ldr	r1, [pc, #628]	; 3ce748 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8a8>
  3ce4d0:	e08f1001 	add	r1, pc, r1
  3ce4d4:	eb0dfefc 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3ce4d8:	e59d3000 	ldr	r3, [sp]
  3ce4dc:	e5c30008 	strb	r0, [r3, #8]
  3ce4e0:	e59d8014 	ldr	r8, [sp, #20]
  3ce4e4:	e3580000 	cmp	r8, #0	; 0x0
  3ce4e8:	1afffefd 	bne	3ce0e4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x244>
  3ce4ec:	e59f0258 	ldr	r0, [pc, #600]	; 3ce74c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8ac>
  3ce4f0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce4f4:	e59f2254 	ldr	r2, [pc, #596]	; 3ce750 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8b0>
  3ce4f8:	e59f3254 	ldr	r3, [pc, #596]	; 3ce754 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8b4>
  3ce4fc:	e08f0000 	add	r0, pc, r0
  3ce500:	e08f2002 	add	r2, pc, r2
  3ce504:	e08f3003 	add	r3, pc, r3
  3ce508:	ebfe8b9c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce50c:	e59d8014 	ldr	r8, [sp, #20]
  3ce510:	e5980004 	ldr	r0, [r8, #4]
  3ce514:	e3500000 	cmp	r0, #0	; 0x0
  3ce518:	1afffef4 	bne	3ce0f0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x250>
  3ce51c:	e59f0234 	ldr	r0, [pc, #564]	; 3ce758 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8b8>
  3ce520:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce524:	e59f2230 	ldr	r2, [pc, #560]	; 3ce75c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8bc>
  3ce528:	e59f3230 	ldr	r3, [pc, #560]	; 3ce760 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8c0>
  3ce52c:	e08f0000 	add	r0, pc, r0
  3ce530:	e08f2002 	add	r2, pc, r2
  3ce534:	e08f3003 	add	r3, pc, r3
  3ce538:	ebfe8b90 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce53c:	e5980004 	ldr	r0, [r8, #4]
  3ce540:	eafffeea 	b	3ce0f0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x250>
  3ce544:	e59f0218 	ldr	r0, [pc, #536]	; 3ce764 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8c4>
  3ce548:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce54c:	e59f2214 	ldr	r2, [pc, #532]	; 3ce768 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8c8>
  3ce550:	e59f3214 	ldr	r3, [pc, #532]	; 3ce76c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8cc>
  3ce554:	e08f0000 	add	r0, pc, r0
  3ce558:	e08f2002 	add	r2, pc, r2
  3ce55c:	e08f3003 	add	r3, pc, r3
  3ce560:	ebfe8b86 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce564:	e5960004 	ldr	r0, [r6, #4]
  3ce568:	eaffff05 	b	3ce184 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x2e4>
  3ce56c:	e59f01fc 	ldr	r0, [pc, #508]	; 3ce770 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8d0>
  3ce570:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce574:	e59f21f8 	ldr	r2, [pc, #504]	; 3ce774 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8d4>
  3ce578:	e59f31f8 	ldr	r3, [pc, #504]	; 3ce778 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8d8>
  3ce57c:	e08f0000 	add	r0, pc, r0
  3ce580:	e08f2002 	add	r2, pc, r2
  3ce584:	e08f3003 	add	r3, pc, r3
  3ce588:	ebfe8b7c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce58c:	e5980004 	ldr	r0, [r8, #4]
  3ce590:	eaffffcd 	b	3ce4cc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x62c>
  3ce594:	e59f01e0 	ldr	r0, [pc, #480]	; 3ce77c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8dc>
  3ce598:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce59c:	e59f21dc 	ldr	r2, [pc, #476]	; 3ce780 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8e0>
  3ce5a0:	e59f31dc 	ldr	r3, [pc, #476]	; 3ce784 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8e4>
  3ce5a4:	e08f0000 	add	r0, pc, r0
  3ce5a8:	e08f2002 	add	r2, pc, r2
  3ce5ac:	e08f3003 	add	r3, pc, r3
  3ce5b0:	ebfe8b72 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce5b4:	e5980004 	ldr	r0, [r8, #4]
  3ce5b8:	eaffff9c 	b	3ce430 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x590>
  3ce5bc:	e59f01c4 	ldr	r0, [pc, #452]	; 3ce788 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8e8>
  3ce5c0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce5c4:	e59f21c0 	ldr	r2, [pc, #448]	; 3ce78c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8ec>
  3ce5c8:	e59f31c0 	ldr	r3, [pc, #448]	; 3ce790 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8f0>
  3ce5cc:	e08f0000 	add	r0, pc, r0
  3ce5d0:	e08f2002 	add	r2, pc, r2
  3ce5d4:	e08f3003 	add	r3, pc, r3
  3ce5d8:	ebfe8b68 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce5dc:	e5980004 	ldr	r0, [r8, #4]
  3ce5e0:	eaffff6b 	b	3ce394 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x4f4>
  3ce5e4:	e59f01a8 	ldr	r0, [pc, #424]	; 3ce794 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8f4>
  3ce5e8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce5ec:	e59f21a4 	ldr	r2, [pc, #420]	; 3ce798 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8f8>
  3ce5f0:	e59f31a4 	ldr	r3, [pc, #420]	; 3ce79c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x8fc>
  3ce5f4:	e08f0000 	add	r0, pc, r0
  3ce5f8:	e08f2002 	add	r2, pc, r2
  3ce5fc:	e08f3003 	add	r3, pc, r3
  3ce600:	ebfe8b5e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce604:	e5980004 	ldr	r0, [r8, #4]
  3ce608:	eaffff3a 	b	3ce2f8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x458>
  3ce60c:	e59f018c 	ldr	r0, [pc, #396]	; 3ce7a0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x900>
  3ce610:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce614:	e59f2188 	ldr	r2, [pc, #392]	; 3ce7a4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x904>
  3ce618:	e59f3188 	ldr	r3, [pc, #392]	; 3ce7a8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x908>
  3ce61c:	e08f0000 	add	r0, pc, r0
  3ce620:	e08f2002 	add	r2, pc, r2
  3ce624:	e08f3003 	add	r3, pc, r3
  3ce628:	ebfe8b54 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce62c:	e5980004 	ldr	r0, [r8, #4]
  3ce630:	eaffff09 	b	3ce25c <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x3bc>
  3ce634:	e59f0170 	ldr	r0, [pc, #368]	; 3ce7ac <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x90c>
  3ce638:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce63c:	e59f216c 	ldr	r2, [pc, #364]	; 3ce7b0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x910>
  3ce640:	e59f316c 	ldr	r3, [pc, #364]	; 3ce7b4 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x914>
  3ce644:	e08f0000 	add	r0, pc, r0
  3ce648:	e08f2002 	add	r2, pc, r2
  3ce64c:	e08f3003 	add	r3, pc, r3
  3ce650:	ebfe8b4a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce654:	e5980004 	ldr	r0, [r8, #4]
  3ce658:	eafffed8 	b	3ce1c0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x320>
  3ce65c:	e59f0154 	ldr	r0, [pc, #340]	; 3ce7b8 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x918>
  3ce660:	e3a010a6 	mov	r1, #166	; 0xa6
  3ce664:	e59f2150 	ldr	r2, [pc, #336]	; 3ce7bc <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x91c>
  3ce668:	e59f3150 	ldr	r3, [pc, #336]	; 3ce7c0 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x920>
  3ce66c:	e08f0000 	add	r0, pc, r0
  3ce670:	e08f2002 	add	r2, pc, r2
  3ce674:	e08f3003 	add	r3, pc, r3
  3ce678:	ebfe8b40 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ce67c:	e5960004 	ldr	r0, [r6, #4]
  3ce680:	eafffea8 	b	3ce128 <_ZN11LevelObject21updateShaderTechniqueEPN6glitch7collada14CRootSceneNodeEb+0x288>
  3ce684:	0095bed4 	.word	0x0095bed4
  3ce688:	0095fae8 	.word	0x0095fae8
  3ce68c:	009681d4 	.word	0x009681d4
  3ce690:	0095f978 	.word	0x0095f978
  3ce694:	0095bef0 	.word	0x0095bef0
  3ce698:	0095fa58 	.word	0x0095fa58
  3ce69c:	0095fa74 	.word	0x0095fa74
  3ce6a0:	0095fa88 	.word	0x0095fa88
  3ce6a4:	0095fa9c 	.word	0x0095fa9c
  3ce6a8:	0095f990 	.word	0x0095f990
  3ce6ac:	0095f9a4 	.word	0x0095f9a4
  3ce6b0:	0095f9b8 	.word	0x0095f9b8
  3ce6b4:	0095f960 	.word	0x0095f960
  3ce6b8:	0095f924 	.word	0x0095f924
  3ce6bc:	0095f8a8 	.word	0x0095f8a8
  3ce6c0:	0095bba4 	.word	0x0095bba4
  3ce6c4:	00961334 	.word	0x00961334
  3ce6c8:	0095bbd8 	.word	0x0095bbd8
  3ce6cc:	0095bb74 	.word	0x0095bb74
  3ce6d0:	00961358 	.word	0x00961358
  3ce6d4:	0095bba8 	.word	0x0095bba8
  3ce6d8:	0095f7cc 	.word	0x0095f7cc
  3ce6dc:	0095bb08 	.word	0x0095bb08
  3ce6e0:	00961298 	.word	0x00961298
  3ce6e4:	0095bb3c 	.word	0x0095bb3c
  3ce6e8:	0095bad8 	.word	0x0095bad8
  3ce6ec:	009612bc 	.word	0x009612bc
  3ce6f0:	0095bb0c 	.word	0x0095bb0c
  3ce6f4:	0095f6ec 	.word	0x0095f6ec
  3ce6f8:	0095ba6c 	.word	0x0095ba6c
  3ce6fc:	009611fc 	.word	0x009611fc
  3ce700:	0095baa0 	.word	0x0095baa0
  3ce704:	0095ba3c 	.word	0x0095ba3c
  3ce708:	00961220 	.word	0x00961220
  3ce70c:	0095ba70 	.word	0x0095ba70
  3ce710:	0095f62c 	.word	0x0095f62c
  3ce714:	0095b9d0 	.word	0x0095b9d0
  3ce718:	00961160 	.word	0x00961160
  3ce71c:	0095ba04 	.word	0x0095ba04
  3ce720:	0095b9a0 	.word	0x0095b9a0
  3ce724:	00961184 	.word	0x00961184
  3ce728:	0095b9d4 	.word	0x0095b9d4
  3ce72c:	0095f5d8 	.word	0x0095f5d8
  3ce730:	0095b934 	.word	0x0095b934
  3ce734:	009610c4 	.word	0x009610c4
  3ce738:	0095b968 	.word	0x0095b968
  3ce73c:	0095b904 	.word	0x0095b904
  3ce740:	009610e8 	.word	0x009610e8
  3ce744:	0095b938 	.word	0x0095b938
  3ce748:	0095f57c 	.word	0x0095f57c
  3ce74c:	0095b898 	.word	0x0095b898
  3ce750:	00961028 	.word	0x00961028
  3ce754:	0095b8cc 	.word	0x0095b8cc
  3ce758:	0095b868 	.word	0x0095b868
  3ce75c:	0096104c 	.word	0x0096104c
  3ce760:	0095b89c 	.word	0x0095b89c
  3ce764:	0095b840 	.word	0x0095b840
  3ce768:	00961024 	.word	0x00961024
  3ce76c:	0095b874 	.word	0x0095b874
  3ce770:	0095b818 	.word	0x0095b818
  3ce774:	00960ffc 	.word	0x00960ffc
  3ce778:	0095b84c 	.word	0x0095b84c
  3ce77c:	0095b7f0 	.word	0x0095b7f0
  3ce780:	00960fd4 	.word	0x00960fd4
  3ce784:	0095b824 	.word	0x0095b824
  3ce788:	0095b7c8 	.word	0x0095b7c8
  3ce78c:	00960fac 	.word	0x00960fac
  3ce790:	0095b7fc 	.word	0x0095b7fc
  3ce794:	0095b7a0 	.word	0x0095b7a0
  3ce798:	00960f84 	.word	0x00960f84
  3ce79c:	0095b7d4 	.word	0x0095b7d4
  3ce7a0:	0095b778 	.word	0x0095b778
  3ce7a4:	00960f5c 	.word	0x00960f5c
  3ce7a8:	0095b7ac 	.word	0x0095b7ac
  3ce7ac:	0095b750 	.word	0x0095b750
  3ce7b0:	00960f34 	.word	0x00960f34
  3ce7b4:	0095b784 	.word	0x0095b784
  3ce7b8:	0095b728 	.word	0x0095b728
  3ce7bc:	00960f0c 	.word	0x00960f0c
  3ce7c0:	0095b75c 	.word	0x0095b75c
