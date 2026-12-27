/* _ZN14ScriptCommands14StoryWaitLevel6updateEi
 * ScriptCommands::StoryWaitLevel::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30801
 * Address: 0x00611404  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30801
 * Status: analysis listing
 */

00611404 <_ZN14ScriptCommands14StoryWaitLevel6updateEi>:
  611404:	e59f2028 	ldr	r2, [pc, #40]	; 611434 <_ZN14ScriptCommands14StoryWaitLevel6updateEi+0x30>
  611408:	e5903010 	ldr	r3, [r0, #16]
  61140c:	e79f2002 	ldr	r2, [pc, r2]
  611410:	e5922000 	ldr	r2, [r2]
  611414:	e592067c 	ldr	r0, [r2, #1660]
  611418:	e1530000 	cmp	r3, r0
  61141c:	d3a00001 	movle	r0, #1	; 0x1
  611420:	d12fff1e 	bxle	lr
  611424:	e3700001 	cmn	r0, #1	; 0x1
  611428:	13a00000 	movne	r0, #0	; 0x0
  61142c:	03a00001 	moveq	r0, #1	; 0x1
  611430:	e12fff1e 	bx	lr
  611434:	008777e0 	.word	0x008777e0
