-- Прецедент: Бет пішіні бойынша ұсынылған көзілдірік жақтауларын көру (JOIN)
SELECT u.full_name AS client_name,
       fs.name_kk AS detected_shape,
       fa.confidence_score,
       b.name AS brand,
       ef.model_name,
       ef.price,
       r.rank_order
FROM recommendations r
JOIN face_analyses fa ON r.analysis_id = fa.id
JOIN user_photos up ON fa.photo_id = up.id
JOIN users u ON up.user_id = u.id
JOIN face_shapes fs ON fa.face_shape_id = fs.id
JOIN eyeglass_frames ef ON r.frame_id = ef.id
JOIN brands b ON ef.brand_id = b.id
WHERE u.id = 2
ORDER BY r.rank_order ASC;

-- Прецедент: Әр бет пішіні бойынша жүргізілген талдаулар саны мен орташа дәлдігін есептеу (GROUP BY)
SELECT fs.name_kk AS face_shape,
       COUNT(fa.id) AS total_analyses,
       ROUND(AVG(fa.confidence_score), 2) AS avg_confidence
FROM face_shapes fs
LEFT JOIN face_analyses fa ON fs.id = fa.face_shape_id
GROUP BY fs.id, fs.name_kk
ORDER BY total_analyses DESC;

-- Прецедент: Дөңгелек бет пішініне сәйкес келетін қолжетімді жақтауларды сүзу
SELECT b.name AS brand,
       ef.model_name,
       ef.frame_type,
       ef.price,
       sfc.compatibility_score,
       sfc.stylist_note
FROM shape_frame_compatibility sfc
JOIN eyeglass_frames ef ON sfc.frame_id = ef.id
JOIN brands b ON ef.brand_id = b.id
WHERE sfc.face_shape_id = 2 AND ef.is_available = 1
ORDER BY sfc.compatibility_score DESC;

-- Прецедент: Пайдаланушылардың таңдаулы (Favorite) жақтаулар тізімін шығару
SELECT u.full_name,
       b.name AS brand,
       ef.model_name,
       ef.color,
       ef.price
FROM recommendations r
JOIN face_analyses fa ON r.analysis_id = fa.id
JOIN user_photos up ON fa.photo_id = up.id
JOIN users u ON up.user_id = u.id
JOIN eyeglass_frames ef ON r.frame_id = ef.id
JOIN brands b ON ef.brand_id = b.id
WHERE r.is_favorite = 1;

-- Прецедент: Брендтер бойынша жақтаулар саны мен орташа бағасын талдау (GROUP BY)
SELECT b.name AS brand,
       COUNT(ef.id) AS frame_count,
       ROUND(AVG(ef.price), 0) AS avg_price_kzt
FROM brands b
JOIN eyeglass_frames ef ON b.id = ef.brand_id
GROUP BY b.id, b.name
ORDER BY avg_price_kzt DESC;
