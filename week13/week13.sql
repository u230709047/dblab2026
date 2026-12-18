select * from proteins;

explain select * from proteins where pid like "5TH%";

create index idx1 on proteins(pid);

alter table proteins drop index idxl;

create unique index idx2 on proteins(accession);
drop index idx2 on proteins;
create unique index idx3 on proteins(accession, pid);

alter table protiens add constraint acc_pk primary key (accession);

