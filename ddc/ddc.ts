import { BaseConfig } from "https://deno.land/x/ddc_vim/types.ts";
import { ConfigArguments } from "https://deno.land/x/ddc_vim/base/config.ts";

export class Config extends BaseConfig {
  override async config(args: ConfigArguments): Promise<void> {
    args.contextBuilder.patchGlobal({
      ui: "pum",
      autoCompleteEvents: [
        "InsertEnter",
        "TextChangedI",
        "TextChangedP",
        "CmdlineEnter",
        "CmdlineChanged",
        "TextChangedT",
      ],
      backspaceCompletion: true,
      sources: ["vsnip", "around", "file"],
      sourceOptions: {
        _: {
          ignoreCase: true,
          matchers: ["matcher_fuzzy"],
          sorters: ["sorter_fuzzy"],
          converters: ["converter_fuzzy"],
          timeout: 1000,
          minAutoCompleteLength: 1,
        },
        around: {
          mark: "A",
        },
        file: {
          mark: "F",
          isVolatile: true,
          minAutoCompleteLength: 1000,
          forceCompletionPattern: "\\s/\\s*|\\/\\w*",
        },
        lsp: {
          mark: "lsp",
          maxItems: 15,
          forceCompletionPattern: "\\.\\w*|::\\w*|->\\w*",
          matchers: ["matcher_head"],
        },
        vsnip: {
          mark: "vsnip",
          dup: "keep",
        },
        buffer: {
          mark: "B",
        },
        "nvim-lua": {
          mark: "",
          forceCompletionPattern: "\\.\\w*",
        },
        skkeleton: {
          mark: "S",
          isVolatile: true,
          matchers: ["skkeleton"],
          sorters: [],
          converters: [],
          maxItems: 15,
        },
        treesitter: {
          mark: "T",
          maxItems: 5,
        },
      },
      sourceParams: {
        lsp: {
          enableResolveItem: true,
          enableAdditionalTextEdit: true,
          snippetEngine: async (body: string) =>
            await args.denops.call("vsnip#anonymous", body),
        },
      },
      filterParams: {
        matcher_fuzzy: {
          splitMode: "word",
        },
      },
    });

    args.contextBuilder.patchFiletype("lua", {
      sources: ["nvim-lua", "around", "buffer", "file"],
    });

    args.contextBuilder.patchFiletype("tex", {
      sources: [
        "skkeleton",
        "treesitter",
        "vsnip",
        "lsp",
        "around",
        "buffer",
        "file",
      ],
    });

    // Enable resolveItem for TS
    for (const fileType of ["typescript", "typescriptreact", "tsx"]) {
      args.contextBuilder.patchFiletype(fileType, {
        sources: ["vsnip", "lsp", "treesitter", "around", "buffer", "file"],
      });
    }

    // Other filetypes without resolveItem
    for (const fileType of ["graphql", "c", "cpp"]) {
      args.contextBuilder.patchFiletype(fileType, {
        sources: ["vsnip", "lsp", "treesitter", "around", "buffer", "file"],
      });
    }

    return Promise.resolve();
  }
}
