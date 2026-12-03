#!/usr/bin/env ruby
# top3_min.rb -- terse sibling of top3.rb (Ruby >= 2.7 for Enumerable#tally)
# ARGF slurps the filename(s) on the command line; prints [least x least x least, most x most x most]

i,_=ARGF.read.lines.map(&:to_i).tally.sort_by(&:last).transpose
p i[0,3].inject(:*),i[-3,3].inject(:*)
