### Participants
- Ming Gao
- Jakob Uhrhan

## 1. Project Status
- robot checks if it has settled before starting the hold timer (Jakob)
- measuring travel time, settling time, hold time for each checkpoint and other measures (Jakob)
- tested web simulator (Jakob)
- robot passes all checkpoint with lvl 3 on Web Simulator Level Normal (Jakob)
- still working on ```marker_position_comparation.py```, ```aruco_detector.py``` works (Ming)
- interface between observer and mover/maestro is still missing


## To-Dos

| Task | Owner | Issue |
| --- | --- | --- |
| Implement Observer node especially interface | Ming | TBD |
| Specify API between mover and observer | Max | TBD ?|
| Test if ctl/wrench can move the robot faster than ctl/command| Tatheer | TBD |
| Alternate path planning: Optimize time time it takes to travel and roatate to reach checkpoint and not distance between checkpoints | ? | TBD |
