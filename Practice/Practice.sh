awk -F ',' '$5 > 30 && $3 > 60000 {print $2, $5, $3}' data.csv

awk -F ',' 'NR > 1 {avg = ($7 + $8 + $9) / 3} avg > 1500 {print $2, avg}' data.csv

awk -F ',' 'NR > 1 {sum += $3} END {avg = sum / NR; print sum + avg}' data.csv

awk -F ',' 'NR > 1 {
    sum[$4] += $3;
    count[$4]++
} 
END {
    for (country in sum) {
        avg = sum[country] / count[country];
        print country ": " avg;
    }
}' data.csv

awk -F ',' 'NR > 1 {
    country[$4]++
}
END {
    for(employee in country)
        print country[employee], employee
}' data.csv | sort -n