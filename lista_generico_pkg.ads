-- Pacote genérico para listas em Ada
generic
    type Item_Type is private;
package Generic_List_Package is
    
    -- Tipo para representar uma lista
    type List;
    type List_Ptr is access List;
    
    -- Construtor para criar uma nova lista vazia
    function Create_List return List_Ptr;
    
    -- Adiciona um item ao final da lista
    procedure Append(Item : in Item_Type; L : in out List_Ptr);
    
    -- Remove um item da lista
    procedure Remove(Item : in Item_Type; L : in out List_Ptr);
    
    -- Verifica se um item está presente na lista
    function Contains(Item : in Item_Type; L : in List_Ptr) return Boolean;
    
    -- Retorna o tamanho da lista
    function Length(L : in List_Ptr) return Natural;
    
    -- Libera a memória alocada pela lista
    procedure Destroy_List(L : in out List_Ptr);
    
private
    type Node;
    type Node_Ptr is access Node;
    
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Natural := 0;
    end record;

end Generic_List_Package;