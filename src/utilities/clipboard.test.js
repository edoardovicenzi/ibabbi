import test from 'node:test'
import assert from 'node:assert/strict'
import writeToClipboard from './clipboard.js'

test('writeToClipboard uses navigator.clipboard.writeText when available', () => {
  const originalNavigator = globalThis.navigator
  let copiedText = null

  Object.defineProperty(globalThis, 'navigator', {
    configurable: true,
    value: {
      clipboard: {
        writeText: (text) => {
          copiedText = text
          return Promise.resolve()
        },
      },
    },
  })

  try {
    writeToClipboard('https://example.com/list/123')
    assert.equal(copiedText, 'https://example.com/list/123')
  } finally {
    Object.defineProperty(globalThis, 'navigator', {
      configurable: true,
      value: originalNavigator,
    })
  }
})

test('writeToClipboard falls back to document.execCommand when clipboard API is absent', () => {
  const originalNavigator = globalThis.navigator
  const originalDocument = globalThis.document
  const calls = []

  Object.defineProperty(globalThis, 'navigator', {
    configurable: true,
    value: {},
  })
  Object.defineProperty(globalThis, 'document', {
    configurable: true,
    value: {
      execCommand: (...args) => {
        calls.push(args)
        return true
      },
    },
  })

  try {
    writeToClipboard('secret-code')
    assert.deepEqual(calls, [['copy', 'secret-code']])
  } finally {
    Object.defineProperty(globalThis, 'navigator', {
      configurable: true,
      value: originalNavigator,
    })
    Object.defineProperty(globalThis, 'document', {
      configurable: true,
      value: originalDocument,
    })
  }
})
