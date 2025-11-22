SELECT 
    public.students.stay,
    COUNT(*) AS count_int,
    ROUND(AVG(public.students.todep), 2) AS average_phq,
    ROUND(AVG(public.students.tosc), 2)  AS average_scs,
    ROUND(AVG(public.students.toas), 2)  AS average_as
FROM public.students
WHERE public.students.inter_dom = 'Inter'
GROUP BY public.students.stay
ORDER BY public.students.stay DESC