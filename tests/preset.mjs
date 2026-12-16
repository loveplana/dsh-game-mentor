// Run in an isolated DSH test installation after adding the packed bundle.
import assert from 'node:assert/strict'
import { runProfile } from '@deepseek-ai/dsh/profile-boot'
import { loadLayeredEnv } from '@deepseek-ai/dsh-app-boot'
import { createScope } from '@deepseek-ai/dsh-scope'

assert(process.env.DSH_HOME, 'Set DSH_HOME to a disposable test profile root')
const { ctx, shutdown } = await runProfile({
  profile: 'web', environment: loadLayeredEnv('dsh'),
  patchFiles: [], args: ['--no-open', '--port', '0'],
})
let status = 1
try {
  const row = (await ctx.agentPresets.list()).find(p => p.id === 'game-mentor')
  assert(row, 'Missing game-mentor preset')
  assert.equal(row.broken, undefined)
  const key = {}
  const agent = createScope(ctx, key)
  try {
    await ctx.agentPresets.mount(agent.ctx, row.id)
    const skill = await ctx.skills.get('game-concept', { scope: key })
    assert.match(skill?.content, /最小可玩原型/)
    console.log('PASS', row.name, skill.name, skill.content.length)
    status = 0
  } finally {
    await agent.dispose()
  }
} catch (error) {
  console.error(error)
} finally {
  await shutdown.shutdown(status)
}
