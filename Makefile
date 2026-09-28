CC = gcc
CFLAGS = -O0 -Wall -Wextra

EXP_DIR = experiments
DATA_DIR = data
TARGETS = $(EXP_DIR)/exp_a $(EXP_DIR)/exp_b $(EXP_DIR)/exp_c $(EXP_DIR)/exp_d
RESULTS = $(DATA_DIR)/results.csv

.PHONY: all clean run help

all: $(TARGETS)

$(EXP_DIR)/exp_%: $(EXP_DIR)/exp_%.c $(EXP_DIR)/timing.h
	$(CC) $(CFLAGS) $< -o $@

run: all
	@mkdir -p $(DATA_DIR)
	@echo "Running CPU Cache benchmarks..."
	@$(EXP_DIR)/exp_a > $(RESULTS)
	@$(EXP_DIR)/exp_b | tail -n +2 >> $(RESULTS)
	@$(EXP_DIR)/exp_c | tail -n +2 >> $(RESULTS)
	@$(EXP_DIR)/exp_d | tail -n +2 >> $(RESULTS)
	@echo "Benchmark data written to $(RESULTS)"

clean:
	rm -f $(TARGETS) $(EXP_DIR)/*.exe $(EXP_DIR)/*.o

help:
	@echo "Why Your Data Runs Slow — CPU Cache Study Makefile"
	@echo "  make         - Compile all benchmark C programs with -O0"
	@echo "  make run     - Run all benchmarks and generate data/results.csv"
	@echo "  make clean   - Remove compiled binaries"
