$do_cd = 1;
$pdf_mode=1;
add_cus_dep('glo', 'gls', 0, 'makeglossaries_from_glo');
sub makeglossaries_from_glo {
    my ($base) = fileparse( $_[0] );
    system("makeglossaries", $base);
}

# With biblatex, a text needs a few more passes than the default of 5
$max_repeat = 8;
