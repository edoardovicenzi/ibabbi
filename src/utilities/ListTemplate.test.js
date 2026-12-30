import test from 'node:test'
import assert from 'node:assert/strict'
import List, { listConverter } from './ListTemplate.js'

test('List initializes defaults and timestamp', () => {
  const list = new List()
  assert.deepEqual(list.combinations, [])
  assert.deepEqual(list.names, [])
  assert.ok(list.timestamp)
})

test('List stores provided combinations and names', () => {
  const combinations = [{ id: 1, secretFriend: { id: 2 } }]
  const names = [{ id: 1, name: 'Alice' }, { id: 2, name: 'Bob' }]

  const list = new List(combinations, names)

  assert.deepEqual(list.combinations, combinations)
  assert.deepEqual(list.names, names)
})

test('listConverter.toFirestore serializes list fields', () => {
  const list = new List([{ id: 1 }], [{ id: 1, name: 'Alice' }])
  const serialized = listConverter.toFirestore(list)

  assert.deepEqual(serialized, {
    combinations: list.combinations,
    names: list.names,
    timestamp: list.timestamp,
  })
})

test('listConverter.fromFirestore reconstructs List from snapshot', () => {
  const snapshotData = {
    combinations: [{ id: 1, secretFriend: { id: 2 } }],
    names: [{ id: 1, name: 'Alice' }, { id: 2, name: 'Bob' }],
  }
  let receivedOptions
  const snapshot = {
    data: (options) => {
      receivedOptions = options
      return snapshotData
    },
  }
  const opts = { serverTimestamps: 'estimate' }

  const list = listConverter.fromFirestore(snapshot, opts)

  assert.equal(receivedOptions, opts)
  assert.ok(list instanceof List)
  assert.deepEqual(list.combinations, snapshotData.combinations)
  assert.deepEqual(list.names, snapshotData.names)
})
