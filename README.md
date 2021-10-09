# Coffee Run

I always forget who asked for oat milk by the time I reach the counter. I wanted a list I could fix without typing the whole order again.

<img src="Docs/CoffeeRun.png" width="285" alt="Four drinks with names and milk choices">

Tap Maya, change her flat white to an espresso and go back. She still has her flat white. Do it again and tap **Save** this time. Her row changes and the milk choice disappears. Use **+** for another drink or swipe left to remove one.

I was trying to figure out who should change the array. [The editor](App/OrderEditor.swift) gets a copy of the order. It only calls its delegate on Save, so I didn't need an undo button for Back. The [list](App/OrderListController.swift) owns the array and decides whether to add a row or replace one.

The four sample drinks come back on every launch. The tests cover editing, cancelling, deleting, the weak delegate and a couple of silly orders like an espresso with oat milk.

## Run it

Open [CoffeeRun.xcodeproj](CoffeeRun.xcodeproj) and select an iPhone simulator. Press ⌘R to run or ⌘U to run the tests. No external packages.

The October 2021 target is Xcode 13.0, Swift 5.5, iOS 15 SDK and iOS 14 or later. I ran the tests and took the screenshot with Xcode 26.3 on an iPhone 15 Pro simulator running iOS 18.6.

Reconstructed exercise. Author dates follow the study plan. Committer dates record the rebuild.
