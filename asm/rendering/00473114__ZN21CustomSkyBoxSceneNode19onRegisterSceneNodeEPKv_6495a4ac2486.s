/* _ZN21CustomSkyBoxSceneNode19onRegisterSceneNodeEPKv
 * CustomSkyBoxSceneNode::onRegisterSceneNode(void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7145
 * Address: 0x00473114  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 7145
 * Status: analysis listing
 */

00473114 <_ZN21CustomSkyBoxSceneNode19onRegisterSceneNodeEPKv>:
  473114:	e92d4010 	push	{r4, lr}
  473118:	e1a01000 	mov	r1, r0
  47311c:	e24dd018 	sub	sp, sp, #24	; 0x18
  473120:	e59000f0 	ldr	r0, [r0, #240]
  473124:	e28d3018 	add	r3, sp, #24	; 0x18
  473128:	e3a0e000 	mov	lr, #0	; 0x0
  47312c:	e3a04003 	mov	r4, #3	; 0x3
  473130:	e1a0200e 	mov	r2, lr
  473134:	e523e004 	str	lr, [r3, #-4]!
  473138:	e590c02c 	ldr	ip, [r0, #44]
  47313c:	e1a0000c 	mov	r0, ip
  473140:	e59cc000 	ldr	ip, [ip]
  473144:	e58d4004 	str	r4, [sp, #4]
  473148:	e3e04102 	mvn	r4, #-2147483648	; 0x80000000
  47314c:	e58de000 	str	lr, [sp]
  473150:	e58d400c 	str	r4, [sp, #12]
  473154:	e58de008 	str	lr, [sp, #8]
  473158:	e1a0e00f 	mov	lr, pc
  47315c:	e59cf008 	ldr	pc, [ip, #8]
  473160:	e59d0014 	ldr	r0, [sp, #20]
  473164:	e3500000 	cmp	r0, #0	; 0x0
  473168:	0a000000 	beq	473170 <_ZN21CustomSkyBoxSceneNode19onRegisterSceneNodeEPKv+0x5c>
  47316c:	ebfeaeec 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  473170:	e3a00001 	mov	r0, #1	; 0x1
  473174:	e28dd018 	add	sp, sp, #24	; 0x18
  473178:	e8bd8010 	pop	{r4, pc}
