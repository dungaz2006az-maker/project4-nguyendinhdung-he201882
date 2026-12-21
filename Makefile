.PHONY: tools sim synth sta lec gls flow summary clean

tools:
	g++ -std=c++17 scripts/asm8.cpp -o scripts/asm8
	g++ -std=c++17 scripts/signoff_summary.cpp -o scripts/signoff_summary

sim:
	bash scripts/run_sim.sh

synth:
	bash scripts/run_synth.sh

sta:
	bash scripts/run_sta.sh

lec:
	bash scripts/run_lec.sh

gls:
	bash scripts/run_gls.sh

flow:
	librelane --dockerized config.json

summary:
	scripts/signoff_summary

clean:
	rm -rf runs/* results/* reports/*
