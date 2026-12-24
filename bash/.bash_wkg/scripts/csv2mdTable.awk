#!/usr/bin/env -S awk -F ',' -f

{
    printf("|");
    for (i = 1; i <= NF; i++) {
        gsub(/\|/, ",", $i);
        printf(" %s |", $i);
    }
    printf("\n");
}

NR==1 {
    printf("|");
    for(i = 1; i <= NF; i++) {
        printf(" --- | ");
    }
    printf("\n");
}
