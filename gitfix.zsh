#!/bin/sh

git fetch origin

git rebase origin/master --allow-unrelated-histories

git push --force-with-lease origin master

