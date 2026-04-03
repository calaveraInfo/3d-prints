//cube(10);
podlaha = 6;
odvesna = 2.5;
navyseni = 1.7;
spalik_sirka = 4.6;
spalik_vyska = 7;
cela_sirka = podlaha + 2*odvesna;
zuby = odvesna + navyseni;
zacatek_spaliku = (cela_sirka - spalik_sirka)/2;
konec_spaliku = zacatek_spaliku + spalik_sirka;
celkova_vyska = zuby + spalik_vyska;

linear_extrude(202){
polygon(points = [[odvesna, 0], [odvesna + podlaha, 0], [cela_sirka, odvesna], [cela_sirka, zuby], [konec_spaliku, zuby], [konec_spaliku, celkova_vyska], [zacatek_spaliku, celkova_vyska], [zacatek_spaliku, zuby], [0, zuby], [0, odvesna]]);
}