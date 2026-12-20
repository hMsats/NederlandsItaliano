% PAS OP:
% Hernummeren betekent dat de herhaal woorden niet meer kloppen.
% Leer eerst alle herhaal woorden tot de lijst leeg is.
% Daarna kun je het programma herladen.
% Het hernummeren voer je eigenlijk nooit uit tenzij je
% je echt vindt dat de nummers een rommeltje zijn geworden
fp=fopen('data_orig.html','r');
fpw=fopen('aap.html','w');

num=0;
pr_num=0;
while ~feof(fp)
  content = fgets(fp);

  if pr_num==1
    if (str2num(content) < 0)
      fprintf(fpw,"%s","-");
    endif
    fprintf(fpw,num2str(num));
    fprintf(fpw,"\n");
    num=num+1;
    pr_num=0;
    content="";
  else
    fprintf(fpw,content);
  endif

  if strcmp(content,"_NR_\n")
    pr_num=1;
  endif
end

fclose(fp);
fclose(fpw);
