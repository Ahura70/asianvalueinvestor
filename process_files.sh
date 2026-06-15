#!/bin/bash

# Copy uploaded files to temp directory for processing
mkdir -p temp_upload
cp /sessions/funny-busy-pascal/mnt/uploads/*.html temp_upload/

# Create directory structure
mkdir -p index
mkdir -p briefs
mkdir -p research  
mkdir -p desk
mkdir -p memo

# Function to update links in a file
update_links() {
    local file=$1
    local output=$2
    
    cat "$file" | \
    sed 's|href="AVI_Homepage_Mockup.html"|href="/"|g' | \
    sed 's|href="AVI_About.html"|href="/about.html"|g' | \
    sed 's|href="AVI_Subscribe.html"|href="/subscribe.html"|g' | \
    sed 's|onclick="location.href='"'"'AVI_Homepage_Mockup.html'"'"'"|onclick="location.href='"'"'/'"'"'"|g' | \
    sed 's|onclick="location.href='"'"'AVI_About.html'"'"'"|onclick="location.href='"'"'/about.html'"'"'"|g' | \
    sed 's|onclick="location.href='"'"'AVI_Subscribe.html'"'"'"|onclick="location.href='"'"'/subscribe.html'"'"'"|g' | \
    sed 's|href="AVI_Brief_HKMA_Peg.html"|href="/briefs/hkma-peg.html"|g' | \
    sed 's|href="AVI_Brief_Tencent_Q1.html"|href="/briefs/tencent-q1.html"|g' | \
    sed 's|href="AVI_Brief_NWD_Credit.html"|href="/briefs/nwd-credit.html"|g' | \
    sed 's|href="AVI_Research_CreditMap.html"|href="/research/credit-map.html"|g' | \
    sed 's|href="AVI_Desk_BOJ.html"|href="/desk/boj.html"|g' | \
    sed 's|href="AVI_Memo_SingFO.html"|href="/memo/singfo.html"|g' | \
    sed 's|onclick="location.href='"'"'AVI_Brief_HKMA_Peg.html'"'"'"|onclick="location.href='"'"'/briefs/hkma-peg.html'"'"'"|g' | \
    sed 's|onclick="location.href='"'"'AVI_Brief_Tencent_Q1.html'"'"'"|onclick="location.href='"'"'/briefs/tencent-q1.html'"'"'"|g' | \
    sed 's|onclick="location.href='"'"'AVI_Brief_NWD_Credit.html'"'"'"|onclick="location.href='"'"'/briefs/nwd-credit.html'"'"'"|g' \
    > "$output"
}

echo "Processing files..."

# Homepage -> index.html
update_links temp_upload/AVI_Homepage_Mockup.html index.html

# About page
update_links temp_upload/AVI_About.html about.html

# Subscribe page
update_links temp_upload/AVI_Subscribe.html subscribe.html

# Brief files
update_links temp_upload/AVI_Brief_HKMA_Peg.html briefs/hkma-peg.html
update_links temp_upload/AVI_Brief_Tencent_Q1.html briefs/tencent-q1.html
update_links temp_upload/AVI_Brief_NWD_Credit.html briefs/nwd-credit.html

# Research files
update_links temp_upload/AVI_Research_CreditMap.html research/credit-map.html

# Desk files
update_links temp_upload/AVI_Desk_BOJ.html desk/boj.html

# Memo files
update_links temp_upload/AVI_Memo_SingFO.html memo/singfo.html

echo "Files processed successfully!"
ls -la *.html briefs/ research/ desk/ memo/

