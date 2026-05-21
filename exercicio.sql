use estacio;
create TABLE Vendas (
    id INT PRIMARY KEY,
    produto VARCHAR(50),
    categoria VARCHAR(50),
    valor DECIMAL(10,2)
);
INSERT INTO Vendas (id, produto, categoria, valor) 
VALUES (1, 'Notebook', 'Eletronicos', 3500.00),
(2, 'Mouse', 'Eletronicos', 150.00),
(3, 'Teclado', 'Eletronicos', 250.00),
(4, 'Camiseta', 'Roupas', 80.00),
(5, 'Calca', 'Roupas', 120.00),
(6, 'Tenis', 'Roupas', 300.00),
(7, 'Arroz', 'Alimentos', 25.00),
(8, 'Feijao', 'Alimentos', 30.00),
(9, 'Carne', 'Alimentos', 80.00),
(10, 'Monitor', 'Eletronicos', 900.00),
(11, 'Jaqueta', 'Roupas', 200.00),
(12, 'Leite', 'Alimentos', 10.00);

select categoria,
			sum(valor) AS total_vendas
		from vendas
        group by categoria;
        
select categoria,
			Sum(valor) AS total_vendass
		From vendas
		Group By categoria
        Having sum(valor)>1000;