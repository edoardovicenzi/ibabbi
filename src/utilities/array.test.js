import test from 'node:test'
import assert from 'node:assert/strict'
import { selectSecretFriends, shuffle } from './array.js'

test('shuffle returns a new array with the same elements without mutating input', () => {
  const original = [1, 2, 3, 4, 5]
  const snapshot = [...original]

  const result = shuffle(original)

  assert.notEqual(result, original)
  assert.deepEqual(original, snapshot)
  assert.equal(result.length, original.length)
  assert.deepEqual([...result].sort((a, b) => a - b), original)
})

test('shuffle handles empty and single-element arrays', () => {
  assert.deepEqual(shuffle([]), [])
  assert.deepEqual(shuffle([42]), [42])
})

test('selectSecretFriends returns an empty array for empty input', () => {
  assert.deepEqual(selectSecretFriends([]), [])
})

test('selectSecretFriends assigns a unique secretFriend and never assigns self', () => {
  const participants = [
    { id: 1, name: 'Alice' },
    { id: 2, name: 'Bob' },
    { id: 3, name: 'Charlie' },
    { id: 4, name: 'Diana' },
  ]

  for (let run = 0; run < 20; run++) {
    const assignments = selectSecretFriends(participants)
    assert.equal(assignments.length, participants.length)

    const assignedIds = new Set()
    for (let i = 0; i < assignments.length; i++) {
      const person = assignments[i]
      assert.equal(person.id, participants[i].id)
      assert.equal(person.name, participants[i].name)
      assert.ok(person.secretFriend)
      assert.notEqual(person.secretFriend.id, person.id)
      assignedIds.add(person.secretFriend.id)
    }

    assert.equal(assignedIds.size, participants.length)
  }
})
