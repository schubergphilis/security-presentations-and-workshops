#!/bin/bash

echo "--Converting to markdown"
pandoc text.txt -o /tmp/text.md

echo "--Counting words"
wc -w /tmp/text.md

echo "--Deleting"
rm /tmp/text.md 

