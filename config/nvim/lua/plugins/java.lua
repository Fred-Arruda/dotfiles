-- Se o jdtls não veio do Mason (ex.: instalado em ~/.local/bin), não existe o lombok.jar
-- que a extra lang.java passa ao Java, e o servidor não inicia. Nesse caso, roda sem o Lombok.
-- Quando o Mason instalar o jdtls, o jar passa a existir e este ajuste não muda nada.
return {
  "mfussenegger/nvim-jdtls",
  opts = function(_, opts)
    local lombok = vim.fn.expand("$MASON/share/jdtls/lombok.jar")
    if vim.fn.filereadable(lombok) == 0 then
      opts.cmd = { vim.fn.exepath("jdtls") }
    end
  end,
}
