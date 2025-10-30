-- Exemplo de uso do pacote genérico para listas
with Generic_List_Package;
with Ada.Text_IO;

procedure Example_Usage is
    -- Instanciando o pacote genérico para Integer
    package Integer_Lists is new Generic_List_Package(Integer);
    use Integer_Lists;
    
    -- Criando uma lista de inteiros
    My_List : List_Ptr := Create_List;
begin
    -- Adicionando alguns números à lista
    Append(10, My_List);
    Append(20, My_List);
    Append(30, My_List);
    
    -- Mostrando o tamanho da lista
    Ada.Text_IO.Put_Line("Tamanho da lista: " & Integer'Image(Length(My_List)));
    
    -- Verificando se contém certos elementos
    if Contains(20, My_List) then
        Ada.Text_IO.Put_Line("A lista contém o número 20");
    end if;
    
    if not Contains(40, My_List) then
        Ada.Text_IO.Put_Line("A lista não contém o número 40");
    end if;
    
    -- Removendo um elemento
    Remove(20, My_List);
    Ada.Text_IO.Put_Line("Após remover 20, tamanho: " & Integer'Image(Length(My_List)));
    
    -- Destruindo a lista
    Destroy_List(My_List);
    
    Ada.Text_IO.Put_Line("Exemplo concluído com sucesso!");
end Example_Usage;