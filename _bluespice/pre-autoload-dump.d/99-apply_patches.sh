#!/bin/sh

patch_dir="_bluespice/patches"

GREEN='\033[0;32m'
DIM_GREEN='\033[2;32m'
RED='\033[0;31m'
PURPLE='\033[0;35m'
NC='\033[0m'

find "$patch_dir" -type f -name "*.diff" | while read -r patch_file
do
	original_file=$(echo "$patch_file" | sed "s/\.diff//g")
	original_file=$(echo "$original_file" | sed "s/_bluespice\/patches\///g")
	printf "\n${PURPLE}Patching: ${GREEN}$original_file${NC} ==> "
	if /usr/bin/env patch --ignore-whitespace --batch --forward --dry-run "$original_file" "$patch_file" > /dev/null; then
		if /usr/bin/env patch --ignore-whitespace --batch --forward -s "$original_file" "$patch_file"; then
			printf "${GREEN}DONE!${NC}"
		else
			printf "${RED}FAILED!${NC}"
		fi
	elif /usr/bin/env patch --ignore-whitespace --batch --reverse --dry-run "$original_file" "$patch_file" > /dev/null; then
		printf "${DIM_GREEN}ALREADY APPLIED${NC}"
	else
		printf "${RED}FAILED!${NC}"
	fi
done
echo ""
