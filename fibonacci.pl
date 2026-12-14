#!/usr/local/bin/perl -w
use strict;
use warnings;
use Getopt::Std;
use Data::Dumper;
use FindBin;
use lib $FindBin::Bin;

require "display_pod_help.pl";

my %options = ( "d" => 0 , "h" => 0 );

######################################################################
#
# Function  : MAIN
#
# Purpose   : Calculate Fibonacci numbers
#
# Inputs    : @ARGV - optional arguments
#
# Output    : (none)
#
# Returns   : 0 --> success , non-zero --> failure
#
# Example   : fibonacci.pl 3
#
# Notes     : (none)
#
######################################################################

MAIN:
{
	my ( $status , $count , @fib );

    $status = getopts("hd",\%options);
    if ( $options{"h"} ) { 
        display_pod_help($0);
        exit 0;
    } # IF
    unless ( $status && 1 == scalar@ARGV ) { 
        die("Usage : $0 [-hd] count\n");
    } # UNLESS

    $count = $ARGV[0];
    @fib = ( 1 ,1 );
    map { $fib[$_] = $fib[$_-1] + $fib[$_-2] } ( 2 .. $count - 1); 

    print join(" , ",@fib),"\n";

	exit 0;
} # end of MAIN
__END__
=head1 NAME

fibonacci.pl - Calculate Fibonacci numbers

=head1 SYNOPSIS

fibonacci.pl [-hd] count

=head1 DESCRIPTION

Calculate Fibonacci numbers

=head1 PARAMETERS

  count - number of fibnoacci numbers to display

=head1 OPTIONS

  -h - produce this summary
  -d - activate debugging mode

=head1 EXAMPLES

fibonacci.pl 5

=head1 EXIT STATUS

 0 - successful completion
 nonzero - an error occurred

=head1 AUTHOR

Barry Kimelman

=cut
