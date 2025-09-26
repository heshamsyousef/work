use strict;
use warnings;
use POSIX ":sys_wait_h";
use Getopt::Long;
use Data::Dumper;
use Cwd qw(getcwd);

use File::Basename qw( fileparse );
use File::Path qw( make_path );
use File::Spec;
use File::Copy;

#use lib qw(C:/Users/yousefh/workspace-po/play_groundTest);
#require MySub qw(copy_file);

my ($source, $target, $file_name);
GetOptions (
    "source=s"    => \$source,
    "target=s"    => \$target,
    "file_name=s" => \$file_name,
) or die("Usage: $0 --source <dir> --target <dir> --file_name <pattern>\n");

die "Error: --source is a required argument.\n" unless $source;
die "Error: --target is a required argument.\n" unless $target;
die "Error: --file_name is a required argument.\n" unless $file_name;

die "Error: Source directory '$source' does not exist.\n" unless -d $source;

chdir $source or die "Can't chdir to $source: $!";

if (not -d $target) {
    make_path $target or die "Failed to create path: $target";
}

my @files_to_copy = glob($file_name);

if (!@files_to_copy) {
    my $cwd = getcwd();
    print "Info: No files found for pattern '$file_name' in directory '$cwd'. Nothing to copy.\n";
} else {
    for my $file (@files_to_copy) {
        print "Copying $file to $target\n";
        copy($file, $target) or die "Copy failed for $file: $!";
    }
}