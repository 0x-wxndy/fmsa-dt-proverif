# ProVerif targets — requires `proverif` on PATH (see README.md).
OUT := out

.PHONY: all verify minimal abstract signed two_sensor he_sum clean

all: verify

verify: minimal abstract signed two_sensor he_sum

minimal:
	@mkdir -p $(OUT)
	proverif -in pitype examples/minimal_secrecy.pv | tee $(OUT)/minimal_secrecy.log

abstract:
	@mkdir -p $(OUT)
	proverif -in pitype sdt_abstract.pv | tee $(OUT)/sdt_abstract.log

signed:
	@mkdir -p $(OUT)
	proverif -in pitype sdt_signed_pipeline.pv | tee $(OUT)/sdt_signed_pipeline.log

two_sensor:
	@mkdir -p $(OUT)
	proverif -in pitype sdt_signed_pipeline_two_sensor.pv | tee $(OUT)/sdt_signed_pipeline_two_sensor.log
	proverif -in pitype sdt_signed_pipeline_one_sensor_fails.pv | tee $(OUT)/sdt_signed_pipeline_one_sensor_fails.log

he_sum:
	@mkdir -p $(OUT)
	proverif -in pitype sdt_signed_pipeline_he_sum.pv | tee $(OUT)/sdt_signed_pipeline_he_sum.log
	proverif -in pitype sdt_signed_pipeline_he_sum_fails.pv | tee $(OUT)/sdt_signed_pipeline_he_sum_fails.log

clean:
	rm -f $(OUT)/*.log
