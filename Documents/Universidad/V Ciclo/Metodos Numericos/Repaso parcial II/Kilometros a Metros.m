if ~isempty(datos)
  metros = str2double(datos{1});
  pies   = metros * 3.28084;
  msgbox(sprintf('kilometros = %.4f ft', kilometros), 'Resultado Conversion');
end