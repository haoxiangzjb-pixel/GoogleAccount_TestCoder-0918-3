-- Corpo do pacote genérico para listas em Ada
with Ada.Unchecked_Deallocation;

package body Generic_List_Package is

    function Create_List return List_Ptr is
        New_List : List_Ptr := new List;
    begin
        return New_List;
    end Create_List;

    procedure Append(Item : in Item_Type; L : in out List_Ptr) is
        New_Node : Node_Ptr := new Node;
    begin
        New_Node.Data := Item;
        New_Node.Next := null;
        
        if L.Head = null then
            L.Head := New_Node;
        else
            declare
                Current : Node_Ptr := L.Head;
            begin
                while Current.Next /= null loop
                    Current := Current.Next;
                end loop;
                Current.Next := New_Node;
            end;
        end if;
        
        L.Size := L.Size + 1;
    end Append;

    procedure Remove(Item : in Item_Type; L : in out List_Ptr) is
        Current : Node_Ptr := L.Head;
        Previous : Node_Ptr := null;
    begin
        while Current /= null loop
            if Current.Data = Item then
                if Previous = null then
                    -- Removendo o primeiro nó
                    L.Head := Current.Next;
                else
                    Previous.Next := Current.Next;
                end if;
                
                -- Libera a memória do nó
                declare
                    Temp : Node_Ptr := Current;
                begin
                    Current := Current.Next;
                    Free(Temp);
                end;
                
                L.Size := L.Size - 1;
                return; -- Remove apenas a primeira ocorrência
            else
                Previous := Current;
                Current := Current.Next;
            end if;
        end loop;
    end Remove;

    function Contains(Item : in Item_Type; L : in List_Ptr) return Boolean is
        Current : Node_Ptr := L.Head;
    begin
        while Current /= null loop
            if Current.Data = Item then
                return True;
            end if;
            Current := Current.Next;
        end loop;
        return False;
    end Contains;

    function Length(L : in List_Ptr) return Natural is
    begin
        return L.Size;
    end Length;

    procedure Destroy_List(L : in out List_Ptr) is
        Current : Node_Ptr := L.Head;
    begin
        while Current /= null loop
            declare
                Temp : Node_Ptr := Current;
            begin
                Current := Current.Next;
                Free(Temp);
            end;
        end loop;
        
        L.Head := null;
        L.Size := 0;
        Free(L);
    end Destroy_List;

    procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    procedure Free_List_Ptr is new Ada.Unchecked_Deallocation(List, List_Ptr);

end Generic_List_Package;