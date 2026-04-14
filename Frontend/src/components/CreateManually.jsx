import React from 'react'

function CreateManually({daysOfWeek,addSingleDayRoutine,initialWorkouts,selectedMember,exercises,capabilites,editInitialWorkOut,handleInitialEdit,isDay7Enabled}) {

  console.log("Hello kjh lkja hi")
  console.log("Hello days",daysOfWeek)
  return (
    <div>
      <div>
        <h3 className="text-lg font-medium text-card-foreground mb-6">Weekly Schedule</h3>
        
        { 
          <div className="space-y-6">
          {daysOfWeek.map((day,index) => {
            let res=(day === 'Day 4' || day === 'Day 5' || day === 'Day 6') && editInitialWorkOut;
            return (
              <div>
                <AddWorkout
                  key={day}
                  day={day}
                  index={index}
                  addSingleDayRoutine={addSingleDayRoutine}
                  initialWorkouts={initialWorkouts}
                  selectedMember={selectedMember}
                  exercises={exercises}
                  capabilites={capabilites}
                  editInitialWorkOut={res}
                  handleInitialEdit={handleInitialEdit}
                />
            </div>
          )
          })}
          <div className="flex items-end pb-3">
            <label className="flex items-center space-x-3 cursor-pointer">
              <input
                type="checkbox"
                checked={isDay7Enabled}
                onChange={(e) => setIsDay7Enabled(e.target.checked)}
                className="w-5 h-5 rounded border-border text-primary focus:ring-primary"
              />
              <span className="text-sm font-medium text-card-foreground">Add 7th Day Workout</span>
            </label>
          </div>
          {isDay7Enabled && (
            <AddWorkout
              key="Day 7"
              day="Day 7"
              index={6}
              addSingleDayRoutine={addDay7Routine}
              initialWorkouts={day7Workouts}
              selectedMember={selectedMember}
              exercises={availableExercise}
              capabilites={showTestTable}
              editInitialWorkOut={false}
              handleInitialEdit={() => {}}
            />
          )}
        </div>}
      </div>
    </div>
  )
}

export default CreateManually