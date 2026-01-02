#!/bin/csh
#
fpm run --target statistical_spe  --  6 3 100000 >& out.log
#
foreach file ( `ls -1 Out` )
    echo "Differences for ${file}"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines ${file} Out/${file}
    echo "End Difference"
    rm $file
    echo
end
#
