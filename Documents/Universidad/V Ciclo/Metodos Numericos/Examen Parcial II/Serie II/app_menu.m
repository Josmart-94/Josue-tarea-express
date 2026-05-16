function app_menu
    fig = uifigure('Name','Menu App','Position',[100 100 400 400]);

    dd = uidropdown(fig,...
        'Items',{'Potencia','Raíz Cuadrada','Promedio','Área Cuadrado','Conversión Km','Área Triángulo','Guardar Datos'},...
        'Position',[100 350 200 30]);

    e1 = uieditfield(fig,'numeric','Position',[50 280 100 30]);
    e2 = uieditfield(fig,'numeric','Position',[160 280 100 30]);
    e3 = uieditfield(fig,'numeric','Position',[270 280 100 30]);

    txt = uitextarea(fig,'Position',[50 100 300 150]);

    btn = uibutton(fig,'Text','Calcular',...
        'Position',[150 50 100 30],...
        'ButtonPushedFcn',@(btn,event) calcular());

    function calcular()
        opcion = dd.Value;

        switch opcion
            case 'Potencia'
                txt.Value = {['Resultado: ' num2str(e1.Value^e2.Value)]};

            case 'Raíz Cuadrada'
                txt.Value = {['Raíz: ' num2str(sqrt(e1.Value))]};

            case 'Promedio'
                prom = (e1.Value + e2.Value + e3.Value)/3;
                txt.Value = {['Promedio: ' num2str(prom)]};

            case 'Área Cuadrado'
                txt.Value = {['Área: ' num2str(e1.Value^2)]};

            case 'Conversión Km'
                txt.Value = {['Metros: ' num2str(e1.Value*1000)]};

            case 'Área Triángulo'
                area = (e1.Value*e2.Value)/2;
                txt.Value = {['Área: ' num2str(area)]};

            case 'Guardar Datos'
                datos.edad = e1.Value;
                datos.nombre = 'Usuario';
                save('datos.mat','datos');
                txt.Value = {'Datos guardados'};
        end
    end
end
