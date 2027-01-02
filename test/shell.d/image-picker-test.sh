#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const picker = requireFromRoot('shell/plugins/image-picker/ImagePickerModel.js')

assertEqual(picker.nameForPath('/themes/nord-river.png'), 'nord-river', 'image picker strips directory and extension')
assertEqual(picker.labelForPath('/themes/nord_river.png'), 'Nord River', 'image picker builds display labels')
assertEqual(picker.labelForPath('/themes/forêt-d\'été.png'), 'Forêt D\'été', 'image picker capitalizes only the start of a word')
assertEqual(picker.labelForPath('/themes/nord-(river).png'), 'Nord (River)', 'image picker capitalizes a word in brackets')
assertEqual(picker.labelForPath('/themes/omac-os-x.png'), 'Omac OS X', 'image picker writes OS in capitals')
assertEqual(picker.labelForPath('/themes/omarchy-xp.png'), 'Omarchy XP', 'image picker writes XP in capitals')

const rows = [
  '/themes/a/nord-river.png\t/cache/nord-river.jpg',
  '/themes/b/nord-river.png\t/cache/duplicate.jpg',
  '/themes/a/gruvbox-dark.jpeg',
  '',
  '\t/cache/no-path.jpg',
  '/themes/a/plain'
].join('\n')

const images = picker.loadRows(rows)
assertDeepEqual(
  images,
  [
    { filePath: '/themes/a/nord-river.png', fileName: 'nord-river.png', thumbnailPath: '/cache/nord-river.jpg' },
    { filePath: '/themes/a/gruvbox-dark.jpeg', fileName: 'gruvbox-dark.jpeg', thumbnailPath: '/themes/a/gruvbox-dark.jpeg' },
    { filePath: '/themes/a/plain', fileName: 'plain', thumbnailPath: '/themes/a/plain' }
  ],
  'image picker parses rows and dedupes by file name'
)

assert(picker.itemMatches(images, 0, 'river'), 'image picker matches file names')
assert(picker.itemMatches(images, 1, 'Gruvbox Dark'), 'image picker matches labels case-insensitively')
assert(!picker.itemMatches(images, 2, 'river'), 'image picker rejects non-matching filters')
assertEqual(picker.firstMatchingIndex(images, 'plain'), 2, 'image picker finds first matching index')
assertEqual(picker.indexForSelectedImage(images, '/themes/a/gruvbox-dark.jpeg'), 1, 'image picker finds selected image')
assertEqual(picker.indexForSelectedImage(images, '/missing.png'), 0, 'image picker defaults selected image to first row')

const iconRows = picker.parseIconRows([
  '/cache/icons/papercraft.png\t/cache/icons/papercraft.png',
  '/cache/icons/custom-set.png\t/cache/icons/custom-set.png',
  '@selected\t/cache/icons/custom-set.png'
].join('\n'))
assertEqual(iconRows.selectedImage, '/cache/icons/custom-set.png', 'icon picker reads the selected preview')
assertEqual(picker.loadRows(iconRows.rows).length, 2, 'icon picker removes its selection marker from the image rows')
assert(picker.hasRemovableIcon('custom-set', iconRows.rows), 'icon picker accepts a user icon set from its removable rows')
assert(!picker.hasRemovableIcon('bundled-only', iconRows.rows), 'icon picker rejects a bundled-only icon set')

// Clicking a removable icon asks for confirmation before starting the guarded
// removal command, and confirming keeps the nearest surviving row selected.
const iconPickerQml = fs.readFileSync(path.join(root, 'shell/plugins/image-picker/ImagePicker.qml'), 'utf8')
const cancelPicker = iconPickerQml.match(/function cancel\(\) \{[\s\S]*?\n  \}/)[0]
const cancelContext = {
  themeOpenPending: false,
  backgroundOpenPending: false,
  iconOpenPending: true,
  requestActive: false,
  selectionFile: '',
  doneFile: '',
  root: { opened: true }
}
require('vm').runInNewContext(cancelPicker, cancelContext)
cancelContext.cancel()
assertEqual(cancelContext.iconOpenPending, false, 'closing the picker clears its pending icon request')
const closeSelector = iconPickerQml.match(/function closeSelector\(nextDoneFile\) \{[\s\S]*?\n  \}/)[0]
const replaceContext = {
  requestSerial: 0,
  themeOpenPending: false,
  backgroundOpenPending: false,
  iconOpenPending: true,
  requestActive: false,
  selectionFile: '',
  doneFile: '',
  filterText: '',
  root: { opened: true }
}
require('vm').runInNewContext(closeSelector, replaceContext)
replaceContext.closeSelector('')
assertEqual(replaceContext.iconOpenPending, false, 'replacing the picker clears its pending icon request')
const requestIconDelete = iconPickerQml.match(/function requestDeleteSelectedIcon\(\) \{[\s\S]*?\n  \}/)[0]
const iconDeleteContext = {
  canDeleteSelectedIcon() { return true },
  selectedIconName() { return 'custom-set' },
  pendingDeleteIcon: '',
  deleteConfirm: { selectedIndex: 0 },
  deleteConfirmOpen: false
}
require('vm').runInNewContext(requestIconDelete, iconDeleteContext)
iconDeleteContext.requestDeleteSelectedIcon()
assertEqual(iconDeleteContext.deleteConfirmOpen, true, 'removing an icon set first opens confirmation')
assertEqual(iconDeleteContext.pendingDeleteIcon, 'custom-set', 'icon removal confirmation names the selected set')

const confirmIconDelete = iconPickerQml.match(/function confirmDeleteIcon\(\) \{[\s\S]*?\n  \}/)[0]
iconDeleteContext.pendingDeleteIcon = 'custom-set'
iconDeleteContext.deleteConfirmOpen = true
iconDeleteContext.deleteIconProc = { running: false, command: [] }
iconDeleteContext.selectedIconName = () => 'custom-set'
iconDeleteContext.imageArray = [{ filePath: '/icons/previous.png' }, { filePath: '/icons/custom-set.png' }, { filePath: '/icons/next.png' }]
iconDeleteContext.selectedIndex = 1
iconDeleteContext.filterText = ''
iconDeleteContext.ImagePickerModel = picker
iconDeleteContext.deleteIconSelectionPath = ''
require('vm').runInNewContext(confirmIconDelete, iconDeleteContext)
iconDeleteContext.confirmDeleteIcon()
assertDeepEqual(Array.from(iconDeleteContext.deleteIconProc.command), ['omarchy-icons-remove', 'custom-set'], 'icon confirmation calls the guarded remove command with the selected set')
assertEqual(iconDeleteContext.deleteIconSelectionPath, '/icons/previous.png', 'icon removal refresh keeps the previous visible selection')
assertEqual(iconDeleteContext.deleteIconProc.running, true, 'confirmed icon removal starts once')

assertEqual(picker.filteredPosition(images, 2, 'dark'), 1, 'image picker computes filtered position')
assertEqual(picker.selectedFilteredPosition(images, 2, 'dark'), 0, 'image picker selected filtered position falls back when selected is hidden')
assertEqual(picker.nextSelectedIndexForFilter(images, 0, 'dark'), 1, 'image picker moves selection to first match when filter hides current item')

class WindowModel {
  constructor() { this.items = []; this.insertions = 0 }
  get count() { return this.items.length }
  get(i) { return this.items[i] }
  remove(i) { this.items.splice(i, 1) }
  insert(i, item) { this.items.splice(i, 0, { ...item }); this.insertions++ }
  move(from, to) { this.items.splice(to, 0, this.items.splice(from, 1)[0]) }
  setProperty(i, key, value) { this.items[i][key] = value }
}

for (const count of [0, 1, 200, 530, 10000]) {
  const collection = Array.from({ length: count }, (_, i) => ({ filePath: `/themes/theme-${i}.png` }))
  const indices = picker.matchingIndices(collection, '')
  const model = new WindowModel()
  for (const selected of [0, Math.min(1, count - 1), Math.floor(count / 2), count - 1]) {
    const window = picker.visibleWindow(indices, selected, 16)
    picker.syncWindow(model, window)
    assertDeepEqual(model.items, window, `carousel window reconciles ${count} images at ${selected}`)
    assert(model.count <= 33, `carousel bounds delegates for ${count} images`)
    if (count) assert(window.some(item => item.imageIndex === selected && item.relativeIndex === 0), `carousel includes selection in ${count} images`)
  }
  const matches = picker.matchingIndices(collection, 'theme-19')
  picker.syncWindow(model, picker.visibleWindow(matches, matches[0], 16))
  assert(model.items.every(item => collection[item.imageIndex].filePath.includes('theme-19')), `carousel filters ${count} images`)
  picker.syncWindow(model, picker.visibleWindow([], 0, 16))
  assertEqual(model.count, 0, `carousel clears ${count} images when there are no matches`)
}

const windowModel = new WindowModel()
const allIndices = Array.from({ length: 200 }, (_, i) => i)
picker.syncWindow(windowModel, picker.visibleWindow(allIndices, 100, 16))
const retained = windowModel.get(17)
picker.syncWindow(windowModel, picker.visibleWindow(allIndices, 101, 16))
assertEqual(windowModel.get(16), retained, 'carousel retains overlapping delegates when navigating')
assertEqual(windowModel.insertions, 34, 'carousel creates only one new delegate for an adjacent selection')
for (const radius of [1, 8, 16]) {
  assertEqual(picker.visibleWindow(allIndices, 100, radius).length, radius * 2 + 1, `carousel scales its window to radius ${radius}`)
}

const imagePickerQml = fs.readFileSync(path.join(root, 'shell/plugins/image-picker/ImagePicker.qml'), 'utf8')

// Legacy shell payloads must reach the native text commands, never
// recreate the removed image-carousel theme mode.
const openPicker = imagePickerQml.match(/function open\(payload\) \{[\s\S]*?\n  \}/)[0]
const openPickerContext = {
  Util: { execArgv(argv) { this.argv = argv } }
}
require('vm').runInNewContext(openPicker, openPickerContext)
openPickerContext.open('{"source":"themes"}')
assertDeepEqual(Array.from(openPickerContext.Util.argv), ['omarchy-theme-switcher'], 'legacy theme payloads open the name-only switcher')
openPickerContext.open('{"source":"themes","action":"remove"}')
assertDeepEqual(Array.from(openPickerContext.Util.argv), ['omarchy-theme-remove'], 'legacy theme removal payloads use the native text remover')

const backgroundQml = fs.readFileSync(path.join(root, 'shell/plugins/background/Background.qml'), 'utf8')
const openThemeSwitcher = backgroundQml.match(/function openThemeSwitcher\(\) \{[\s\S]*?\n  \}/)[0]
const backgroundContext = {
  Util: { execArgv(argv) { this.argv = argv } }
}
require('vm').runInNewContext(openThemeSwitcher, backgroundContext)
backgroundContext.openThemeSwitcher()
assertDeepEqual(Array.from(backgroundContext.Util.argv), ['omarchy-theme-switcher'], 'the background theme action uses the name-only switcher')

// Exercise the actual QML refresh handler: model-only filtering tests cannot
// catch a row refresh selecting an image outside the active filter.
const refreshHandler = imagePickerQml.match(/function loadRows\(rows, reveal\) \{[\s\S]*?\n  \}/)[0]
const refreshRoot = {
  filterText: 'dark',
  selectedImage: '/themes/removed-dark.png',
  requestSerial: 1,
  indexForSelectedImage(images) { return picker.indexForSelectedImage(images, this.selectedImage) },
  enableNeighborsWhenReady() {},
  revealWhenSettled() {}
}
const refreshContext = {
  root: refreshRoot,
  ImagePickerModel: picker,
  Qt: { callLater(callback) { callback() } }
}
require('vm').runInNewContext(`${refreshHandler}; loadRows`, refreshContext)
const refreshRows = '/themes/light.png\n/themes/remaining-dark.png\n/themes/other-dark.png'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 1, 'filtered refresh selects a visible row after the selected theme is removed')
assert(picker.visibleWindow(picker.matchingIndices(refreshRoot.imageArray, 'dark'), refreshRoot.selectedIndex, 8)
  .some(item => item.imageIndex === refreshRoot.selectedIndex), 'filtered refresh has a selected delegate to start preview loading')
refreshRoot.selectedImage = '/themes/other-dark.png'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 2, 'filtered refresh preserves a selected theme that still matches')
refreshRoot.selectedImage = '/themes/light.png'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 1, 'filtered refresh moves a hidden selection to the first match')
refreshRoot.filterText = 'missing'
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, -1, 'filtered refresh leaves no selection when nothing matches')
refreshRoot.filterText = ''
refreshContext.loadRows(refreshRows, false)
assertEqual(refreshRoot.selectedIndex, 0, 'unfiltered refresh retains its first-row fallback')
refreshContext.loadRows('', false)
assertEqual(refreshRoot.selectedIndex, -1, 'empty refresh has no selected image')

const sourceWidth = imagePickerQml.match(/sourceSize\.width: ([^\n]+)/)[1]
const sourceHeight = imagePickerQml.match(/sourceSize\.height: ([^\n]+)/)[1]
const decodeSize = new Function('root', 'Screen', `return [${sourceWidth}, ${sourceHeight}]`)
for (const [scale, expected] of [
  [1, [768, 475]],
  [1.25, [960, 594]],
  [1.5, [1152, 713]],
  [2, [1536, 950]]
]) {
  assertDeepEqual(
    decodeSize({ expandedWidth: 768, expandedHeight: 475 }, { devicePixelRatio: scale }),
    expected,
    `image picker decodes enough physical pixels at ${scale}x display scale`
  )
}

// Run the QML reveal guards themselves, the way the loadRows handler above
// runs, against mocked delegates in each state the gate must decide.
const revealFns = [
  imagePickerQml.match(/function allPreviewsSettled\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function settleReveal\(\) \{[\s\S]*?\n  \}/)[0],
  imagePickerQml.match(/function maybeReveal\(\) \{[\s\S]*?\n  \}/)[0]
].join('\n')
function revealContext(settledFlags, frames) {
  const ctx = {
    opened: true,
    imagesLoaded: true,
    layoutSettled: false,
    renderedFrames: frames,
    imageArray: settledFlags.map(() => ({})),
    focused: 0,
    Qt: { callLater(callback) { callback() } }
  }
  const items = settledFlags.map(previewSettled => ({ previewSettled }))
  ctx.imageCards = { count: items.length, itemAt(i) { return items[i] } }
  ctx.focusPicker = () => { ctx.focused += 1 }
  ctx.root = ctx
  require('vm').runInNewContext(revealFns, ctx)
  return ctx
}
let reveal = revealContext([true, true], 2)
reveal.maybeReveal()
assert(reveal.layoutSettled && reveal.focused === 1, 'reveal settles and focuses once every preview is settled and frames presented')
reveal = revealContext([true, false], 2)
reveal.maybeReveal()
assert(!reveal.layoutSettled, 'an unsettled preview holds the reveal')
reveal = revealContext([true, true], 1)
reveal.maybeReveal()
assert(!reveal.layoutSettled, 'reveal waits for presented frames')
reveal = revealContext([], 2)
reveal.maybeReveal()
assert(!reveal.layoutSettled, 'reveal waits while no cards are rendered')
reveal = revealContext([false], 0)
reveal.settleReveal()
assert(reveal.layoutSettled, 'fallback settle reveals despite a stalled preview')
reveal = revealContext([true], 2)
reveal.opened = false
reveal.settleReveal()
assert(!reveal.layoutSettled, 'settle does nothing once the picker is closed')

const requestDeleteBackgroundFn = imagePickerQml.match(/function requestDeleteSelectedBackground\(\) \{[\s\S]*?\n  \}/)[0]
const backgroundDeleteContext = {
  backgroundMode: true, removeBackgroundMode: true, pendingDeleteBackground: '',
  deleteBackgroundProc: { running: false }, deleteConfirm: { selectedIndex: 0 },
  currentPath() { return '/backgrounds/selected.jpg' }, deleteConfirmOpen: false
}
require('vm').runInNewContext(requestDeleteBackgroundFn, backgroundDeleteContext)
backgroundDeleteContext.requestDeleteSelectedBackground()
assertEqual(backgroundDeleteContext.pendingDeleteBackground, '/backgrounds/selected.jpg', 'background removal remembers the selected source')
assert(backgroundDeleteContext.deleteConfirmOpen, 'removing a background asks for confirmation')
backgroundDeleteContext.deleteConfirmOpen = false
backgroundDeleteContext.deleteBackgroundProc.running = true
backgroundDeleteContext.requestDeleteSelectedBackground()
assert(!backgroundDeleteContext.deleteConfirmOpen, 'background removal does not ask while a deletion is running')

const openFn = imagePickerQml.match(/function open\(payload\) \{[\s\S]*?\n  \}/)[0]
const legacyDeleteContext = {
  requests: [],
  Util: { execArgv() {} },
  openLegacyThemeSelector(selectionFile, doneFile, rows, selected) {
    legacyDeleteContext.requests.push([selectionFile, doneFile, rows, selected])
  },
  openSelector() { throw new Error('legacy theme payload opened the image carousel') }
}
require('vm').runInNewContext(openFn, legacyDeleteContext)
legacyDeleteContext.open(JSON.stringify({
  imageRows: '/c/p/fjord.jpg', selectedImage: '/c/p/fjord.jpg', themeDelete: 'true',
  selectionFile: '/tmp/theme-selection', doneFile: '/tmp/theme-done'
}))
assertDeepEqual(legacyDeleteContext.requests, [['/tmp/theme-selection', '/tmp/theme-done', '/c/p/fjord.jpg', '/c/p/fjord.jpg']], 'legacy theme-delete payloads preserve their selected image and handshake')

const openLegacyThemeSelectorFn = imagePickerQml.match(/function openLegacyThemeSelector\([^)]*\) \{[\s\S]*?\n  \}/)[0]
const legacyOpenContext = {
  ImagePickerModel: picker,
  requestSerial: 4,
  selectionFile: '/tmp/old-selection',
  doneFile: '/tmp/old-done',
  requestActive: true,
  legacyThemeSelectorProc: { running: false, requestSerial: 0, selectedTheme: '' },
  closeSelector() {
    legacyOpenContext.requestSerial += 1
    legacyOpenContext.selectionFile = ''
    legacyOpenContext.doneFile = ''
    legacyOpenContext.requestActive = false
  },
  finishDoneFile(path) { legacyOpenContext.finished.push(path) },
  finished: []
}
legacyOpenContext.root = { omarchyPath: '/omarchy' }
require('vm').runInNewContext(openLegacyThemeSelectorFn, legacyOpenContext)
legacyOpenContext.openLegacyThemeSelector('/tmp/theme-selection', '/tmp/theme-done', '/c/p/tokyo_night.2.png\t/cache/preview.jpg\n/c/p/fjord.jpg\t/cache/fjord.jpg', '/c/p/fjord.jpg')
assertEqual(legacyOpenContext.selectionFile, '/tmp/theme-selection', 'legacy theme selector retains the caller selection file')
assertEqual(legacyOpenContext.doneFile, '/tmp/theme-done', 'legacy theme selector retains the caller completion file')
assert(legacyOpenContext.requestActive && legacyOpenContext.legacyThemeSelectorProc.running, 'legacy theme selector waits for a selection or cancellation')
assertEqual(legacyOpenContext.legacyThemeSelectorProc.requestSerial, 5, 'legacy selection is tied to the active request')
assertDeepEqual(Array.from(legacyOpenContext.legacyThemeSelectorProc.command), ['/omarchy/bin/omarchy-theme-switcher', '--select-only', '--only', 'tokyo_night.2', '--only', 'fjord', '--selected', 'fjord'], 'the redirected selector offers the caller rows and preselects the selected image')

const writeSelectionFn = imagePickerQml.match(/function writeSelection\(selection\) \{[\s\S]*?\n  \}/)[0]
const finishLegacyThemeSelectionFn = imagePickerQml.match(/function finishLegacyThemeSelection\(exitCode, serial, selectedTheme\) \{[\s\S]*?\n  \}/)[0]
const cancelFn = imagePickerQml.match(/function cancel\(\) \{[\s\S]*?\n  \}/)[0]
function legacyCompletionContext() {
  const context = {
    ImagePickerModel: picker,
    legacyThemeSelectorProc: { themeImages: picker.loadRows('/c/p/tokyo_night.2.png\t/cache/preview.jpg') },
    selectionFile: '/tmp/theme-selection',
    doneFile: '/tmp/theme-done',
    requestActive: true,
    requestSerial: 5,
    applySerial: 0,
    applyProc: { command: [], running: false },
    backgroundOpenPending: false,
    iconOpenPending: false,
    finished: [],
    Util: { shellQuote(value) { return `'${value}'` } },
    finishDoneFile(path) { context.finished.push(path) },
    opened: true
  }
  context.root = context
  require('vm').runInNewContext(`${writeSelectionFn}\n${cancelFn}\n${finishLegacyThemeSelectionFn}`, context)
  return context
}
let legacyCompletion = legacyCompletionContext()
legacyCompletion.finishLegacyThemeSelection(0, 5, 'tokyo_night.2\n')
assert(legacyCompletion.applyProc.running, 'a successful legacy theme selection completes through the result writer')
assert(legacyCompletion.applyProc.command[2].includes("'/c/p/tokyo_night.2.png'"), 'legacy callers receive the original image path, preserving dots in the theme key')
assert(!legacyCompletion.requestActive && legacyCompletion.selectionFile === '' && legacyCompletion.doneFile === '', 'a successful legacy selection releases request state')
legacyCompletion = legacyCompletionContext()
legacyCompletion.finishLegacyThemeSelection(0, 5, 'unlisted')
assertDeepEqual(legacyCompletion.finished, ['/tmp/theme-done'], 'a theme outside the caller rows completes without a selection')
legacyCompletion = legacyCompletionContext()
legacyCompletion.finishLegacyThemeSelection(1, 5, '')
assertDeepEqual(legacyCompletion.finished, ['/tmp/theme-done'], 'canceling the redirected selector completes the legacy request')

assertEqual(typeof picker.replacementSelectionPath, 'function', 'image picker model finds where to land after a deletion')
const siblings = ['/p/alpha.png', '/p/bravo.png', '/p/charlie.png'].map(filePath => ({ filePath }))
assertEqual(picker.replacementSelectionPath(siblings, 1, ''), '/p/alpha.png', 'deleting an image lands on the one before it')
assertEqual(picker.replacementSelectionPath(siblings, 2, ''), '/p/bravo.png', 'deleting the last image lands on the one before it')
assertEqual(picker.replacementSelectionPath(siblings, 0, ''), '/p/bravo.png', 'deleting the first image lands on the new first image')
assertEqual(picker.replacementSelectionPath(siblings.slice(0, 1), 0, ''), '', 'deleting the only image has nowhere to land')
assertEqual(picker.replacementSelectionPath(siblings, 9, ''), '', 'a stale selection has nowhere to land')
const mixed = ['/p/dark-a.png', '/p/light-b.png', '/p/dark-c.png', '/p/dark-d.png'].map(filePath => ({ filePath }))
assertEqual(picker.replacementSelectionPath(mixed, 2, 'dark'), '/p/dark-a.png', 'deleting a filtered image lands on the previous match')
assertEqual(picker.replacementSelectionPath(mixed, 0, 'dark'), '/p/dark-c.png', 'deleting the first match lands on the next match')

const iconAnchor = picker.createScrubAnchor(3, 1, 720, 1440)
assertEqual(iconAnchor.leftPitch, 96, 'small collection clamps left scrub pitch to maxPitch')
assertEqual(iconAnchor.rightPitch, 96, 'small collection clamps right scrub pitch to maxPitch')
assertEqual(picker.scrubPosition(3, 1, iconAnchor, 780), 2, 'moving slightly right inside the preview frame advances to the next icon')
assertEqual(picker.scrubPosition(3, 2, iconAnchor, 766), 2, 'small jitter inside boundary hysteresis keeps current icon')
assertEqual(picker.scrubPosition(3, 2, iconAnchor, 760), 1, 'reversing back across the boundary returns to the previous icon immediately')
assertEqual(picker.scrubPosition(3, 1, iconAnchor, 660), 0, 'moving slightly left inside the preview frame selects the previous icon')

const themeAnchor = picker.createScrubAnchor(23, 10, 720, 1440)
let pos = 10
const visitedRight = new Set([pos])
for (let x = 720; x <= 1400; x += 4) {
  pos = picker.scrubPosition(23, pos, themeAnchor, x)
  visitedRight.add(pos)
}
assertEqual(pos, 22, 'sweeping right to the margin reaches the last theme')
assertEqual(visitedRight.size, 13, 'sweeping right visits every theme from 10 through 22 without skipping')
const visitedLeft = new Set([pos])
for (let x = 1400; x >= 40; x -= 4) {
  pos = picker.scrubPosition(23, pos, themeAnchor, x)
  visitedLeft.add(pos)
}
assertEqual(pos, 0, 'sweeping left to the margin reaches the first theme')
assertEqual(visitedLeft.size, 23, 'sweeping across the screen visits all 23 themes smoothly in order')
assertEqual(picker.createScrubAnchor(23, 10, 1320, 1440).rightPitch, 32, 'anchoring near the right edge clamps pitch to minPitch')

const updateVisibleFn = imagePickerQml.match(/function updateVisibleItems\(\) \{[\s\S]*?\n  \}/)[0]
const visibleModel = new WindowModel()
const visibleCtx = {
  previewHold: { held: true },
  visibleImages: visibleModel,
  matchingImageIndices: [0, 1, 2, 3, 4],
  selectedIndex: 2,
  previewRadius: 1,
  ImagePickerModel: picker
}
require('vm').runInNewContext(updateVisibleFn, visibleCtx)
visibleCtx.updateVisibleItems()
assertEqual(visibleModel.count, 3, 'updateVisibleItems populates delegates while previews are held')
visibleCtx.previewHold.held = false
visibleCtx.updateVisibleItems()
assertEqual(visibleModel.count, 0, 'updateVisibleItems releases delegates once preview hold expires')
visibleCtx.previewHold.held = true
visibleCtx.updateVisibleItems()
assertEqual(visibleModel.count, 3, 'updateVisibleItems restores delegates when previews are held again')

const bgLoadRoot = {
  filterText: '', selectedImage: '', requestSerial: 1, backgroundMode: true,
  initialBackgroundSelection: '',
  indexForSelectedImage(images) { return picker.indexForSelectedImage(images, this.selectedImage) },
  currentPath() { return this.imageArray[this.selectedIndex]?.filePath || '' },
  enableNeighborsWhenReady() {}, revealWhenSettled() {}
}
const bgLoadCtx = { root: bgLoadRoot, ImagePickerModel: picker, Qt: { callLater(cb) { cb() } } }
require('vm').runInNewContext(`${refreshHandler}; loadRows`, bgLoadCtx)
bgLoadCtx.loadRows('/bg/first.png\n/bg/active.png', false)
assertEqual(bgLoadRoot.initialBackgroundSelection, '/bg/first.png', 'cold background load records initial selection so a late current-background lookup can still jump')

const cardAtFn = imagePickerQml.match(/function imageCardAt\(x, y\) \{[\s\S]*?\n  \}/)[0]
const skew = 28
const card = (imageIndex, relativeIndex, selected, visible, x, y, width, height, z) => ({
  imageIndex, relativeIndex, selected, visible, x, y, width, height, z,
  topLeft: skew, topRight: width, bottomRight: width - skew, bottomLeft: 0
})
const cardItems = [
  card(0, -1, false, true, 429, 21.5, 108, 432, 49),
  card(1, 0, true, true, 507, 0, 768, 475, 100),
  card(2, 1, false, true, 1245, 21.5, 108, 432, 49),
  card(3, 2, false, true, 1323, 21.5, 108, 432, 48),
  card(4, 3, false, false, 1245, 21.5, 108, 432, 200)
]
const cardAtCtx = { imageCards: { count: cardItems.length, itemAt(i) { return cardItems[i] } } }
require('vm').runInNewContext(cardAtFn, cardAtCtx)
assertEqual(cardAtCtx.imageCardAt(1260, 200), cardItems[1], 'right-edge interior resolves to the selected preview')
assertEqual(cardAtCtx.imageCardAt(1249, 420), cardItems[1], 'right-edge slanted overlap resolves to the selected preview by z-order')
assertEqual(cardAtCtx.imageCardAt(1265, 420), cardItems[2], 'right neighbor outside the selected preview slant resolves to the neighbor')
assertEqual(cardAtCtx.imageCardAt(1340, 200), cardItems[2], 'right neighbor overlap resolves to the nearer slice by z-order')
assertEqual(cardAtCtx.imageCardAt(1340, 420), cardItems[3], 'second right neighbor outside the first slice slant resolves to the second slice')
assertEqual(cardAtCtx.imageCardAt(524, 200), cardItems[1], 'left-edge slanted overlap resolves to the selected preview by z-order')
assertEqual(cardAtCtx.imageCardAt(520, 200), cardItems[0], 'left neighbor outside the selected preview slant resolves to the neighbor')
assertEqual(cardAtCtx.imageCardAt(450, 200), cardItems[0], 'visible left neighbor resolves to that slice')
assertEqual(cardAtCtx.imageCardAt(1255, 460), null, 'empty space outside the selected preview slant returns null')
assertEqual(cardAtCtx.imageCardAt(10, 200), null, 'empty space outside carousel slices returns null')
const negSkewCard = {
  imageIndex: 0, relativeIndex: 0, selected: true, visible: true, x: 100, y: 0, width: 200, height: 100, z: 100,
  topLeft: 0, topRight: 172, bottomRight: 200, bottomLeft: 28
}
const negSkewCtx = { imageCards: { count: 1, itemAt() { return negSkewCard } } }
require('vm').runInNewContext(cardAtFn, negSkewCtx)
assertEqual(negSkewCtx.imageCardAt(120, 90), null, 'negative skew excludes empty bottom-left corner')
assertEqual(negSkewCtx.imageCardAt(290, 90), negSkewCard, 'negative skew includes filled bottom-right corner')
JS


# Removing a synthetic user background should announce the operation as a
# background removal, not reuse the theme-removal notification.
background_test_tmp=$(mktemp -d)
trap 'rm -rf -- "$background_test_tmp"' EXIT
mock_bin="$background_test_tmp/bin"
background="$background_test_tmp/home/.config/omarchy/backgrounds/synthetic.png"
notification="$background_test_tmp/notification"
mkdir -p "$mock_bin" "${background%/*}"
: >"$background"
cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_NOTIFICATION"
SH
chmod +x "$mock_bin/omarchy-notification-send"
HOME="$background_test_tmp/home" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_NOTIFICATION="$notification" PATH="$mock_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-bg-remove" "$background"
[[ ! -e $background ]] || fail "the synthetic user background is removed"
[[ $(<"$notification") == $'Background removed\nsynthetic.png' ]] || fail "background removal uses its own notification" "$(cat "$notification")"
pass "removing a background sends a background-specific notification"
