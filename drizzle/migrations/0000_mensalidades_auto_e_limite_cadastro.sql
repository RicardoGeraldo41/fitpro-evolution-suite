CREATE OR REPLACE FUNCTION private.gerar_mensalidades_mes()
RETURNS integer LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE n integer;
BEGIN
  INSERT INTO public.recorrencias (academia_id, aluno_id, valor, status, vencimento)
  SELECT m.academia_id, m.aluno_id, m.valor, 'PENDENTE',
         make_date(extract(year from current_date)::int, extract(month from current_date)::int, LEAST(COALESCE(m.dia_vencimento,10),28))
  FROM public.matriculas m
  WHERE m.status = 'ATIVA'
    AND NOT EXISTS (
      SELECT 1 FROM public.recorrencias r
      WHERE r.aluno_id = m.aluno_id
        AND r.vencimento = make_date(extract(year from current_date)::int, extract(month from current_date)::int, LEAST(COALESCE(m.dia_vencimento,10),28)));
  GET DIAGNOSTICS n = ROW_COUNT;
  RETURN n;
END $$;
REVOKE ALL ON FUNCTION private.gerar_mensalidades_mes() FROM PUBLIC, anon, authenticated;

CREATE TABLE public.cadastro_tentativas (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  chave text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX cadastro_tentativas_chave_idx ON public.cadastro_tentativas (chave, created_at);
GRANT ALL ON public.cadastro_tentativas TO service_role;
ALTER TABLE public.cadastro_tentativas ENABLE ROW LEVEL SECURITY;