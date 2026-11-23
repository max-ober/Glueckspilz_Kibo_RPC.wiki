### Participants
- Maximilian Oberländer
- Ming Gao
- Jakob Uhrhan

## 1. Project Status
- robot passes all checkpoint with lvl 3 score
- Observer is not working yet
- testing and optimizing for speed should be done next

## 2. Observer API
- Observer should output the relative position of the robot and the ID 
- Controller/Mover gets rel. position according to marker and based on that moves to the checkpoint position

## 3. Mover Failed Error Handling
1. if movement times out than first cancel movement, 
2. use STOP_MOVING to stop all movement
3. then move to the next checkpoint

## To-Dos

| Task | Owner | Issue |
| --- | --- | --- |
| Implement Observer node | Ming | TBD |
| Specify API between mover and observer | Max | TBD |
| Work on scoring evaluation, testing and if Observer is working work on movement fine tuning| Jakob | TBD |