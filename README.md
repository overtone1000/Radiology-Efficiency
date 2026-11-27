# Radiology-Efficiency
Repo for PACS efficiency configurations

^ is Ctrl
+ is Shift
Send("{Blind}^") could be used to reactivate ctrl down (so it doesn't need to be pushed again)

Mapping to Ctrl & a instead of ^a will allow chaining multiple commands together with ctrl held.
If using ^a, the Ctrl will be undone with any "Send" commands.
The disadvantage of this approach is that this disables the native command! So, for example, selecting all with Ctrl+A will never work.

## Dependencies

[Capture2Text](https://sourceforge.net/projects/capture2text/files/Capture2Text/)

## Shortcuts

Capture2Text for capturing priors
```
C:\Users\B909907\OneDrive - Kaiser Permanente\@Tyler\Efficiency\Applications\Capture2Text\Capture2Text_CLI.exe --clipboard --screen-rect "3200 95 4363 123"
```