#!/bin/bash



if [-z "$1"]; then
	echo "Usage: ./run_sim.sh <adder_type>"
	echo "adder_type: rca, cla, prefix, or all"
	exit 1
fi

ADDER= $1


case $ADDER in
	rca)
		echo "Testing RCA..."
		iverilog -o rca_sim adder_rtl/rca.v tb/tb_rca.v
		vvp rca_sim
		;;

	cla)
		echo "Testing CLA..."
		iverilog -o cla_sim adder_rtl/cla.v tb/tb_cla.v
		vvp cla_sim
		;;

	prefix) 
		echo "Testing Prefix.."
		iverilog -o prefix_sim adder_rtl/prefix.v tb/tb_prefix.v
		vvp prefix_sim
		;;

	all)
		echo "Testing all adders... "
		iverilog -o all_sim adder_rtl/*.v tb/tb_adders.v
		vvp all_sim
		;;
	*)
		echo "Unknown adder type: $ADDER"
		exit 1
		;;
esac 
