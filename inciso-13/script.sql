-- A.	Escriba la consulta en SQL que devuelva el nombre del proyecto y sus productos correspondientes del proyecto Premia cuyo código es 1 
SELECT py.NOMBRE AS NOMBRE_PROYECTO, pd.DESCRIPCION AS PRODUCTO 
FROM PRODUCTO_PROYECTO pp
INNER JOIN PROYECTO py ON  pp.PROYECTO = py.PROYECTO
INNER JOIN PRODUCTO pd ON pp.PRODUCTO = pd.PRODUCTO
WHERE py.PROYECTO = 1;


-- B.	Escriba una consulta SQL que devuelva los distintos mensajes que hay, indicando a qué proyecto y producto pertenecen. 
SELECT AS ti.NOMBRE AS INFORMACION_MENSAJE, tp.NOMBRE AS TIPO_MENSAJE, py.NOMBRE AS PROYECTO, pd.DESCRIPCION AS PRODUCTO
FROM MENSAJE m
INNER JOIN PRODUCTO pd ON m.PRODUCTO = M.PRODUCTO 
INNER JOIN PROYECTO py ON m.PROYECTO = py.PROYECTO
INNER JOIN FORMATO_MENSAJE fm ON m.COD_FORMATO = fm.COD_FORMATO
INNER JOIN TIPO tp ON fm.COD_TIPO = tp.COD_TIPO
INNER JOIN TIPO_INFORMACION ti ON fm.COD_TIPO_INFORMACION = ti.COD_TIPO_INFORMACION;


-- C. Escriba una consulta SQL que devuelva los distintos mensajes que hay, indicando a qué proyecto y producto pertenecen. Pero si el mensaje está en todos los productos de un proyecto, en lugar de mostrar cada producto, debe mostrar el nombre del proyecto y un solo producto que diga “TODOS”.
SELECT  
    ti.NOMBRE AS INFORMACION_MENSAJE,
    tp.NOMBRE AS TIPO_MENSAJE,
    py.NOMBRE AS PROYECTO,
    CASE 
        WHEN COUNT(DISTINCT m.PRODUCTO) = (
            SELECT COUNT(*) 
            FROM PRODUCTO_PROYECTO pp
            WHERE pp.PROYECTO = m.PROYECTO
        )
        THEN 'TODOS'
        ELSE pd.DESCRIPCION
    END AS PRODUCTO
FROM MENSAJE m
INNER JOIN PRODUCTO pd 
    ON m.PRODUCTO = pd.PRODUCTO
INNER JOIN PROYECTO py 
    ON m.PROYECTO = py.PROYECTO
INNER JOIN FORMATO_MENSAJE fm 
    ON m.COD_FORMATO = fm.COD_FORMATO
INNER JOIN TIPO tp 
    ON fm.COD_TIPO = tp.COD_TIPO
INNER JOIN TIPO_INFORMACION ti 
    ON fm.COD_TIPO_INFORMACION = ti.COD_TIPO_INFORMACION
GROUP BY 
    ti.NOMBRE,
    tp.NOMBRE,
    py.NOMBRE,
    pd.DESCRIPCION,
    m.PROYECTO;