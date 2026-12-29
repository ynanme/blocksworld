BUILD := build

SOURCES := $(shell find src -name '*.java')
TEST_SOURCES := $(filter %/Test.java %/Tester.java,$(SOURCES))
GUI_SOURCES := $(filter src/blocksworld/demos/gui/%.java,$(SOURCES))
DATAMINING_DEMO := src/blocksworld/demos/cli/DemoDatamining.java

CORE_SOURCES := $(filter-out $(TEST_SOURCES) $(GUI_SOURCES) $(DATAMINING_DEMO),$(SOURCES))

TEST_JARS := lib/modellingtests.jar lib/planningtests.jar lib/cptests.jar lib/dataminingtests.jar

REPRESENTATION_ARGS ?= 7 4
SIMULATION_ARGS ?= 3 3 2 4 1
MODEL_ARGS ?= 4 2 5
MODELLING_ARGS ?= 4 3
PLANNING_ARGS ?= 4 3 2
CP_ARGS ?= 4 3 2 1

.PHONY: all demos compile-gui compile-datamining representation simulation datamining model modelling planning cp test clean

all:
	mkdir -p $(BUILD)
	javac -d $(BUILD) $(CORE_SOURCES)

demos: compile-gui compile-datamining

compile-gui: all lib/blocksworld.jar
	javac -cp "$(BUILD):lib/blocksworld.jar" -d $(BUILD) $(GUI_SOURCES)

compile-datamining: all lib/bwgenerator.jar
	javac -cp "$(BUILD):lib/bwgenerator.jar" -d $(BUILD) $(DATAMINING_DEMO)

representation: compile-gui
	java -cp "$(BUILD):lib/blocksworld.jar" blocksworld.demos.gui.GUIRepresentation $(REPRESENTATION_ARGS)

simulation: compile-gui
	java -cp "$(BUILD):lib/blocksworld.jar" blocksworld.demos.gui.GUIPlanning $(SIMULATION_ARGS)

datamining: compile-datamining
	java -cp "$(BUILD):lib/bwgenerator.jar" blocksworld.demos.cli.DemoDatamining

model: all
	java -cp "$(BUILD)" blocksworld.demos.cli.DemoModel $(MODEL_ARGS)

modelling: all
	java -cp "$(BUILD)" blocksworld.demos.cli.DemoModelling $(MODELLING_ARGS)

planning: all
	java -cp "$(BUILD)" blocksworld.demos.cli.DemoPlanning $(PLANNING_ARGS)

cp: all
	java -cp "$(BUILD)" blocksworld.demos.cli.DemoCP $(CP_ARGS)

test: all $(TEST_JARS)
	javac -cp "$(BUILD):lib/*" -d $(BUILD) $(TEST_SOURCES)
	java -cp "$(BUILD):lib/*" modelling.Tester
	java -cp "$(BUILD):lib/*" planning.Test
	java -cp "$(BUILD):lib/*" cp.Test
	java -cp "$(BUILD):lib/*" datamining.Test

clean:
	rm -rf $(BUILD)
