#!/usr/bin/env nextflow
// hash:sha256:a5becc380f719886dd5da9b430ea8b66bc368cf23d4d12422d56c8f7db5979cc

nextflow.enable.dsl = 1

params.ophys_mount_url = 's3://aind-open-data/multiplane-ophys_800995_2025-09-15_12-16-41'

ophys_mount_to_aind_running_speed_nwb_1 = channel.fromPath(params.ophys_mount_url + "/", type: 'any')
ophys_mount_to_aind_stimulus_camstim_nwb_2 = channel.fromPath(params.ophys_mount_url + "/", type: 'any')
capsule_aind_running_speed_nwb_3_to_capsule_aind_stimulus_camstim_nwb_4_3 = channel.create()
ophys_mount_to_aind_ophys_camstim_behavior_qc_4 = channel.fromPath(params.ophys_mount_url + "/", type: 'any')
capsule_aind_stimulus_camstim_nwb_4_to_capsule_aind_licks_rewards_nwb_6_5 = channel.create()
ophys_mount_to_aind_licks_rewards_nwb_6 = channel.fromPath(params.ophys_mount_url + "/", type: 'any')
capsule_aind_licks_rewards_nwb_6_to_capsule_aind_pipeline_processing_metadata_aggregator_7_7 = channel.create()
capsule_aind_stimulus_camstim_nwb_4_to_capsule_aind_pipeline_processing_metadata_aggregator_7_8 = channel.create()
capsule_aind_ophys_camstim_behavior_qc_5_to_capsule_aind_pipeline_processing_metadata_aggregator_7_9 = channel.create()
ophys_mount_to_aind_pipeline_processing_metadata_aggregator_10 = channel.fromPath(params.ophys_mount_url + "/*.json", type: 'any')
capsule_aind_running_speed_nwb_3_to_capsule_aind_pipeline_processing_metadata_aggregator_7_11 = channel.create()

// capsule - aind-running-speed-nwb
process capsule_aind_running_speed_nwb_3 {
	tag 'capsule-5981111'
	container "$REGISTRY_HOST/capsule/cae6cc32-44f9-49c4-aa70-b0236700e8ee"

	cpus 4
	memory '30 GB'

	input:
	path 'capsule/data/session' from ophys_mount_to_aind_running_speed_nwb_1.collect()

	output:
	path 'capsule/results/*' into capsule_aind_running_speed_nwb_3_to_capsule_aind_stimulus_camstim_nwb_4_3
	path 'capsule/results/*.json' into capsule_aind_running_speed_nwb_3_to_capsule_aind_pipeline_processing_metadata_aggregator_7_11

	script:
	"""
	#!/usr/bin/env bash
	set -e

	export CO_CAPSULE_ID=cae6cc32-44f9-49c4-aa70-b0236700e8ee
	export CO_CPUS=4
	export CO_MEMORY=32212254720

	mkdir -p capsule
	mkdir -p capsule/data && ln -s \$PWD/capsule/data /data
	mkdir -p capsule/results && ln -s \$PWD/capsule/results /results
	mkdir -p capsule/scratch && ln -s \$PWD/capsule/scratch /scratch

	echo "[${task.tag}] cloning git repo..."
	if [[ "\$(printf '%s\n' "2.20.0" "\$(git version | awk '{print \$3}')" | sort -V | head -n1)" = "2.20.0" ]]; then
		git -c credential.helper= clone --filter=tree:0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-5981111.git" capsule-repo
	else
		git -c credential.helper= clone "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-5981111.git" capsule-repo
	fi
	mv capsule-repo/code capsule/code && ln -s \$PWD/capsule/code /code
	rm -rf capsule-repo

	echo "[${task.tag}] running capsule..."
	cd capsule/code
	chmod +x run
	./run ${params.capsule_aind_running_speed_nwb_3_args}

	echo "[${task.tag}] completed!"
	"""
}

// capsule - aind-stimulus-camstim-nwb
process capsule_aind_stimulus_camstim_nwb_4 {
	tag 'capsule-4510069'
	container "$REGISTRY_HOST/capsule/6b0aa5c9-bc08-46c6-8d16-712d706eb966"

	cpus 4
	memory '30 GB'

	input:
	path 'capsule/data/session' from ophys_mount_to_aind_stimulus_camstim_nwb_2.collect()
	path 'capsule/data/nwb/' from capsule_aind_running_speed_nwb_3_to_capsule_aind_stimulus_camstim_nwb_4_3.collect()

	output:
	path 'capsule/results/*' into capsule_aind_stimulus_camstim_nwb_4_to_capsule_aind_licks_rewards_nwb_6_5
	path 'capsule/results/*.json' into capsule_aind_stimulus_camstim_nwb_4_to_capsule_aind_pipeline_processing_metadata_aggregator_7_8

	script:
	"""
	#!/usr/bin/env bash
	set -e

	export CO_CAPSULE_ID=6b0aa5c9-bc08-46c6-8d16-712d706eb966
	export CO_CPUS=4
	export CO_MEMORY=32212254720

	mkdir -p capsule
	mkdir -p capsule/data && ln -s \$PWD/capsule/data /data
	mkdir -p capsule/results && ln -s \$PWD/capsule/results /results
	mkdir -p capsule/scratch && ln -s \$PWD/capsule/scratch /scratch

	echo "[${task.tag}] cloning git repo..."
	if [[ "\$(printf '%s\n' "2.20.0" "\$(git version | awk '{print \$3}')" | sort -V | head -n1)" = "2.20.0" ]]; then
		git -c credential.helper= clone --filter=tree:0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-4510069.git" capsule-repo
	else
		git -c credential.helper= clone "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-4510069.git" capsule-repo
	fi
	mv capsule-repo/code capsule/code && ln -s \$PWD/capsule/code /code
	rm -rf capsule-repo

	echo "[${task.tag}] running capsule..."
	cd capsule/code
	chmod +x run
	./run ${params.capsule_aind_stimulus_camstim_nwb_4_args}

	echo "[${task.tag}] completed!"
	"""
}

// capsule - aind-ophys-camstim-behavior-qc
process capsule_aind_ophys_camstim_behavior_qc_5 {
	tag 'capsule-9367761'
	container "$REGISTRY_HOST/capsule/a7306bbf-3ea1-4f7f-9b97-cd62658604e5"

	cpus 1
	memory '7.5 GB'

	publishDir "$RESULTS_PATH", mode: 'copy', saveAs: { filename -> new File(filename).getName() }

	input:
	path 'capsule/data/ophys' from ophys_mount_to_aind_ophys_camstim_behavior_qc_4.collect()

	output:
	path 'capsule/results/*'
	path 'capsule/results/*.json' into capsule_aind_ophys_camstim_behavior_qc_5_to_capsule_aind_pipeline_processing_metadata_aggregator_7_9

	script:
	"""
	#!/usr/bin/env bash
	set -e

	export CO_CAPSULE_ID=a7306bbf-3ea1-4f7f-9b97-cd62658604e5
	export CO_CPUS=1
	export CO_MEMORY=8053063680

	mkdir -p capsule
	mkdir -p capsule/data && ln -s \$PWD/capsule/data /data
	mkdir -p capsule/results && ln -s \$PWD/capsule/results /results
	mkdir -p capsule/scratch && ln -s \$PWD/capsule/scratch /scratch

	echo "[${task.tag}] cloning git repo..."
	if [[ "\$(printf '%s\n' "2.20.0" "\$(git version | awk '{print \$3}')" | sort -V | head -n1)" = "2.20.0" ]]; then
		git -c credential.helper= clone --filter=tree:0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-9367761.git" capsule-repo
	else
		git -c credential.helper= clone "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-9367761.git" capsule-repo
	fi
	mv capsule-repo/code capsule/code && ln -s \$PWD/capsule/code /code
	rm -rf capsule-repo

	echo "[${task.tag}] running capsule..."
	cd capsule/code
	chmod +x run
	./run

	echo "[${task.tag}] completed!"
	"""
}

// capsule - aind-licks-rewards-nwb
process capsule_aind_licks_rewards_nwb_6 {
	tag 'capsule-3770822'
	container "$REGISTRY_HOST/published/a1a6795a-6f4c-4311-87f8-53e93bc90fb5:v2"

	cpus 1
	memory '7.5 GB'

	publishDir "$RESULTS_PATH", mode: 'copy', saveAs: { filename -> new File(filename).getName() }

	input:
	path 'capsule/data/nwb/' from capsule_aind_stimulus_camstim_nwb_4_to_capsule_aind_licks_rewards_nwb_6_5.collect()
	path 'capsule/data/session' from ophys_mount_to_aind_licks_rewards_nwb_6.collect()

	output:
	path 'capsule/results/*'
	path 'capsule/results/*.json' into capsule_aind_licks_rewards_nwb_6_to_capsule_aind_pipeline_processing_metadata_aggregator_7_7

	script:
	"""
	#!/usr/bin/env bash
	set -e

	export CO_CAPSULE_ID=a1a6795a-6f4c-4311-87f8-53e93bc90fb5
	export CO_CPUS=1
	export CO_MEMORY=8053063680

	mkdir -p capsule
	mkdir -p capsule/data && ln -s \$PWD/capsule/data /data
	mkdir -p capsule/results && ln -s \$PWD/capsule/results /results
	mkdir -p capsule/scratch && ln -s \$PWD/capsule/scratch /scratch

	echo "[${task.tag}] cloning git repo..."
	if [[ "\$(printf '%s\n' "2.20.0" "\$(git version | awk '{print \$3}')" | sort -V | head -n1)" = "2.20.0" ]]; then
		git -c credential.helper= clone --filter=tree:0 --branch v2.0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-3770822.git" capsule-repo
	else
		git -c credential.helper= clone --branch v2.0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-3770822.git" capsule-repo
	fi
	mv capsule-repo/code capsule/code && ln -s \$PWD/capsule/code /code
	rm -rf capsule-repo

	echo "[${task.tag}] running capsule..."
	cd capsule/code
	chmod +x run
	./run ${params.capsule_aind_licks_rewards_nwb_6_args}

	echo "[${task.tag}] completed!"
	"""
}

// capsule - aind-pipeline-processing-metadata-aggregator
process capsule_aind_pipeline_processing_metadata_aggregator_7 {
	tag 'capsule-8250608'
	container "$REGISTRY_HOST/published/d51df783-d892-4304-a129-238a9baea72a:v6"

	cpus 1
	memory '7.5 GB'

	publishDir "$RESULTS_PATH", mode: 'copy', saveAs: { filename -> new File(filename).getName() }

	input:
	path 'capsule/data/' from capsule_aind_licks_rewards_nwb_6_to_capsule_aind_pipeline_processing_metadata_aggregator_7_7.collect()
	path 'capsule/data/' from capsule_aind_stimulus_camstim_nwb_4_to_capsule_aind_pipeline_processing_metadata_aggregator_7_8.collect()
	path 'capsule/data/' from capsule_aind_ophys_camstim_behavior_qc_5_to_capsule_aind_pipeline_processing_metadata_aggregator_7_9.collect()
	path 'capsule/data/' from ophys_mount_to_aind_pipeline_processing_metadata_aggregator_10.collect()
	path 'capsule/data/' from capsule_aind_running_speed_nwb_3_to_capsule_aind_pipeline_processing_metadata_aggregator_7_11.collect()

	output:
	path 'capsule/results/*'

	script:
	"""
	#!/usr/bin/env bash
	set -e

	export CO_CAPSULE_ID=d51df783-d892-4304-a129-238a9baea72a
	export CO_CPUS=1
	export CO_MEMORY=8053063680

	mkdir -p capsule
	mkdir -p capsule/data && ln -s \$PWD/capsule/data /data
	mkdir -p capsule/results && ln -s \$PWD/capsule/results /results
	mkdir -p capsule/scratch && ln -s \$PWD/capsule/scratch /scratch

	echo "[${task.tag}] cloning git repo..."
	if [[ "\$(printf '%s\n' "2.20.0" "\$(git version | awk '{print \$3}')" | sort -V | head -n1)" = "2.20.0" ]]; then
		git -c credential.helper= clone --filter=tree:0 --branch v6.0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-8250608.git" capsule-repo
	else
		git -c credential.helper= clone --branch v6.0 "https://\$GIT_ACCESS_TOKEN@\$GIT_HOST/capsule-8250608.git" capsule-repo
	fi
	mv capsule-repo/code capsule/code && ln -s \$PWD/capsule/code /code
	rm -rf capsule-repo

	echo "[${task.tag}] running capsule..."
	cd capsule/code
	chmod +x run
	./run ${params.capsule_aind_pipeline_processing_metadata_aggregator_7_args}

	echo "[${task.tag}] completed!"
	"""
}
