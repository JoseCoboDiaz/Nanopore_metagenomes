
#pass/barcode24/fastq_runid_a99c47c7afa798bb9e2e40b5a5184fd0ae999d62_6886_0.fastq.gz
#pass/barcode24/bam_runid_a99c47c7afa798bb9e2e40b5a5184fd0ae999d62_6886_0.bam

#`mkdir 00.raw_reads/`
#`mkdir bam_files_basesmodif_prueba`

aa=File.open("barcode_runid_list_prueba.txt").each_line do |line|
line.chomp!
#Id=31   acquisition_run_id=b2bcc71997bb79a4917c1f5e847ea93a9b6f7b1e     barcode13       4DAD1
col=line.split("\t")
fc=col[0].split("=")[1]
runid=col[1].split("=")[1]
puts "......merging fastq files from flowcell#{fc}-#{col[2]} to 00.reads/#{col[3]}.fastq"
puts fc
puts runid
#`mkdir bam_files_basesmodif_prueba/#{col[3]}`
`zcat fastq_pass/#{col[2]}/fastq_runid_#{runid}*.fastq.gz >> 00.raw_reads/#{col[3]}.fastq`
#`mv fastq_pass/#{col[2]}/bam_runid_#{runid}* bam_files_basesmodif_prueba/#{col[3]}/`
end
aa.close
