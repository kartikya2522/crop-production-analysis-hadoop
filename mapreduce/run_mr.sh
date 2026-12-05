#!/bin/bash

STREAM=$(ls $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-*.jar | head -1)

mkdir -p logs

run() {
    job=$1
    label=$2
    in=$3

    hdfs dfs -rm -r -f /crops/output/${job}_${label} >/dev/null 2>&1

    {
        time hadoop jar $STREAM \
            -files mapper_${job}.py,reducer_${job}.py \
            -mapper "python3 mapper_${job}.py" \
            -reducer "python3 reducer_${job}.py" \
            -input $in \
            -output /crops/output/${job}_${label}
    } > logs/${job}_${label}.log 2>&1

    echo "== job $job on $label"

    grep -E "^real|Map input records|Reduce input records|Shuffle|ProductionRows|PositiveRows|SkippedRows" \
        logs/${job}_${label}.log
}

for job in a b
do
    run $job sample /crops/sample
    run $job x30 /crops/sample_x30
    run $job full /crops/raw
done
