{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1",
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:revision": 1,
  "taffish:app": {
    "repository": "https://github.com/taffish/kraken2",
    "appName": "kraken2",
    "version": "2.17.2-r2",
    "command": "taf-kraken2"
  },
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "Use the default launcher for local files. Choose an explicit program for a pipe, inspection, local library changes, merging or managed storage. The local tasks use an existing taxonomy and files you supply. Provider downloads, special and partitioned builds, background processes, low-level utilities and uncommon switches are outside these forms. Consult the matching native help before departing from the examples.",
  "taffish:evidence": [
    {
      "key": "host",
      "doc": "Kraken 2 package 2.17.2-r2: generated launcher target/taf-kraken2-v2.17.2-r2, switch dispatch."
    },
    {
      "key": "launch",
      "doc": "Kraken 2 package 2.17.2-r2: src/main.taf, storage and default invocation."
    },
    {
      "key": "store",
      "doc": "Kraken 2 package 2.17.2-r2: src/kraken2_storage.py, main and prepare."
    },
    {
      "key": "classic",
      "doc": "Kraken 2 package 2.17.2-r2: upstream tag 2.17.2, scripts/kraken2."
    },
    {
      "key": "modern",
      "doc": "Kraken 2 package 2.17.2-r2: upstream tag 2.17.2, scripts/k2."
    },
    {
      "key": "inspect",
      "doc": "Kraken 2 package 2.17.2-r2: upstream tag 2.17.2, scripts/kraken2-inspect."
    },
    {
      "key": "build",
      "doc": "Kraken 2 package 2.17.2-r2: upstream tag 2.17.2, scripts/kraken2-build."
    },
    {
      "key": "local",
      "doc": "Kraken 2 package 2.17.2-r2, tag 2.17.2. See scripts/add_to_library.sh, build_kraken2_db.sh and clean_db.sh, and the add_to_library, build_kraken2_db and clean_db functions in scripts/k2."
    },
    {
      "key": "joint",
      "doc": "Kraken 2 package 2.17.2-r2, tag 2.17.2. See scripts/k2, classify_multi_dbs and merge_classification_output, plus src/merge.cc for row handling."
    }
  ],
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Classify files with the default launcher",
      "doc": "The launcher runs classic Kraken 2 and closes stdin. Supply local files; use only simple filenames without shell punctuation or spaces.",
      "baseCommand": [
        "taf-kraken2"
      ],
      "inputs": [
        {
          "id": "database",
          "type": "Directory",
          "label": "Kraken 2 database",
          "doc": "Purpose: Select a single compatible local index.\nValue: A directory with hash.k2d, opts.k2d and taxo.k2d.\nIf omitted: This form requires a database, even if the program has a configured default.\nConditions: Use one visible path without commas. An automatic bind does not select a database.\nExample: ./mock",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "reads",
          "type": "File",
          "label": "Input reads",
          "doc": "Purpose: Supply the single input or the first mate.\nValue: A local FASTA or FASTQ file.\nIf omitted: A file is required for file tasks. For a pipe, choose the separate explicit kraken2 or k2 stream task.\nConditions: Use simple paths and supply the first mate before the second. Never use /dev/stdin with the default launcher.\nExample: probe.fa",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "mate",
          "type": "File?",
          "label": "Second mate",
          "doc": "Purpose: Read the matching second file.\nValue: FASTA or FASTQ records in matching order.\nIf omitted: Omit for a single file or stream.\nConditions: Only for a pair: enable --paired and provide the first file.\nExample: second.fa",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "paired",
          "type": "boolean",
          "label": "Paired files",
          "doc": "Purpose: Treat consecutive files as one pair.\nValue: Enable the flag without a value.\nIf omitted: Treat a single input as unpaired.\nConditions: Supply both mates, one record per mate in matching order. Each pair counts as one fragment.\nExample: --paired",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--paired"
          },
          "default": false
        },
        {
          "id": "dest",
          "type": "string?",
          "label": "Per-fragment table",
          "doc": "Purpose: Save the calls instead of printing them.\nValue: A fresh path, or - to suppress the calls.\nIf omitted: Print one line per fragment to standard output.\nConditions: A dash suppresses this table for one database. Do not reuse an input or report path.\nExample: calls.tsv",
          "inputBinding": {
            "position": 40,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "report",
          "type": "string?",
          "label": "Sample summary",
          "doc": "Purpose: Write the sample counts by taxon.\nValue: A fresh writable file path. A dash is a literal filename.\nIf omitted: Do not create the summary.\nConditions: Keep this path separate from all inputs and the per-fragment table.\nExample: report.tsv",
          "inputBinding": {
            "position": 50,
            "prefix": "--report",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--report"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker threads",
          "doc": "Purpose: Set the number of worker threads.\nValue: A positive integer thread count.\nIf omitted: Use KRAKEN2_NUM_THREADS if set, otherwise one thread.\nConditions: Choose a count within the available CPU allocation. Check diagnostics even if the driver returns zero.\nExample: 1",
          "inputBinding": {
            "position": 30,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Default per-fragment output; empty if saved or suppressed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "The launcher runs classic Kraken 2 and closes stdin. Supply local files; use only simple filenames without shell punctuation or spaces.",
        "inputs": "partial",
        "outputs": "partial",
        "bindings": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial",
        "gaps": [
          {
            "area": "inputs",
            "key": "check-inputs",
            "impact": "review",
            "doc": "For quality filters, confidence, alternative report columns or split outputs, consult the native help before adding any switches."
          },
          {
            "area": "outputs",
            "key": "check-outputs",
            "impact": "collection",
            "doc": "Check each requested file manually; the form does not stage variable destinations.",
            "results": [
              "table",
              "summary"
            ]
          },
          {
            "area": "scenarios",
            "key": "check-scenarios",
            "impact": "review",
            "doc": "Only one database and at most one file pair are modeled. Consult native help separately for other layouts."
          },
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Verify database compatibility and record order, writable destinations and path aliases yourself. A dash after --report names a real file."
          },
          {
            "area": "effects",
            "key": "check-effects",
            "impact": "review",
            "doc": "The two output paths are covered. Check native help before using unmodeled output options, temporary compression files or other storage."
          },
          {
            "area": "results",
            "key": "check-results",
            "impact": "review",
            "doc": "Alternate formats and multi-index merges are outside this form. Check the fields of any additional output against native help."
          },
          {
            "area": "bindings",
            "key": "check-bindings",
            "impact": "binding",
            "doc": "The default entry embeds text in a shell here-document. In particular a dollar sign may expand before the inner shell reads quotes. Review the compiled script and use simple names or the explicit program form."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "single",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify one file",
            "doc": "Check stderr and the expected record count. Use new output paths.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "reads"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "rules": [
              {
                "key": "one",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply one file and leave the mate and --paired unset.",
                "evidence": [
                  "launch",
                  "classic"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classify one file. Check stderr and the expected record count. Use new output paths.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "probe.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "dest"
                    },
                    "value": "calls.tsv"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "report.tsv"
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "paired",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify a pair of files",
            "doc": "Select the two matching files in order. Check the number of pairs, not the number of individual reads.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "rules": [
              {
                "key": "paired-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "paired"
                  },
                  "value": true
                },
                "doc": "Enable --paired for this task.",
                "evidence": [
                  "launch",
                  "classic"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classify a pair of files. Select the two matching files in order. Check the number of pairs, not the number of individual reads.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "first.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "resourceHint": "second.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "classic"
            ]
          }
        ],
        "results": [
          {
            "key": "calls",
            "kind": "stdout",
            "label": "Printed calls",
            "doc": "Each tab-separated row gives C or U, fragment identifier, assigned taxon ID (0 for unclassified), sequence length in bases and the support string. A pair counts once and shows both lengths separated by |.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "dest"
              },
              "value": null
            }
          },
          {
            "key": "progress",
            "kind": "stderr",
            "label": "Progress and diagnostics",
            "doc": "Check the processed count and diagnostics independently of the exit status.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "table",
            "kind": "file",
            "label": "Saved calls",
            "doc": "Read one tab-separated row per fragment at this path. Check status, identifier, taxon ID, length in bases and support against the input order. Each pair counts once.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dest"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                }
              ]
            },
            "pathFrom": {
              "input": "dest"
            }
          },
          {
            "key": "summary",
            "kind": "file",
            "label": "Taxon summary",
            "doc": "Read the default report as the percentage of all fragments in the clade, clade count, direct count, rank code, taxon ID and indented name. A pair counts once. These are sample counts, distinct from database inspection.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "report"
                  },
                  "value": ""
                }
              ]
            },
            "pathFrom": {
              "input": "report"
            }
          }
        ],
        "rules": [
          {
            "key": "positive",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use at least one worker or omit --threads.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonempty",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "dest"
              },
              "value": ""
            },
            "doc": "Enter a destination or omit --output.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dest"
              }
            }
          },
          {
            "key": "report-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "report"
              },
              "value": ""
            },
            "doc": "Enter a report path or omit --report.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "report"
              }
            }
          },
          {
            "key": "different-paths",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "report"
                },
                {
                  "input": "dest"
                }
              ]
            },
            "doc": "Choose distinct table and report paths.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dest"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "dest"
                      },
                      "value": "-"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "dest"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "report"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "both",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mate"
                  }
                }
              ]
            },
            "doc": "Choose the two matching files or turn off --paired.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "paired"
              },
              "value": true
            }
          }
        ],
        "effects": [
          {
            "key": "write-table",
            "kind": "overwrite",
            "target": {
              "input": "dest"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dest"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Opening this path can truncate an existing file before the run succeeds. Use a fresh path outside inputs and the database.",
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "write-summary",
            "kind": "overwrite",
            "target": {
              "input": "report"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "report"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Opening this path can truncate an existing file before the run succeeds. Use a fresh path outside inputs and the database.",
            "evidence": [
              "launch",
              "classic"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#explicit",
      "class": "CommandLineTool",
      "label": "Classify files or a stream with the explicit classic program",
      "doc": "Run kraken2 explicitly with one database. For external input, name /dev/stdin and connect a finite uncompressed stream. The default launcher closes stdin.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2"
      ],
      "inputs": [
        {
          "id": "database",
          "type": "Directory",
          "label": "Kraken 2 database",
          "doc": "Purpose: Select a single compatible local index.\nValue: A directory with hash.k2d, opts.k2d and taxo.k2d.\nIf omitted: This form requires a database, even if the program has a configured default.\nConditions: Use one visible path without commas. An automatic bind does not select a database.\nExample: ./mock",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "reads",
          "type": "File?",
          "label": "Input reads",
          "doc": "Purpose: Supply the single input or the first mate.\nValue: A local FASTA or FASTQ file.\nIf omitted: A file is required for file tasks. Omit both files for the explicit stream task.\nConditions: Use simple paths and supply the first mate before the second. Never use /dev/stdin with the default launcher.\nExample: probe.fa",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "mate",
          "type": "File?",
          "label": "Second mate",
          "doc": "Purpose: Read the matching second file.\nValue: FASTA or FASTQ records in matching order.\nIf omitted: Omit for a single file or stream.\nConditions: Only for a pair: enable --paired and provide the first file.\nExample: second.fa",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "paired",
          "type": "boolean",
          "label": "Paired files",
          "doc": "Purpose: Treat consecutive files as one pair.\nValue: Enable the flag without a value.\nIf omitted: Treat a single input as unpaired.\nConditions: Supply both mates, one record per mate in matching order. Each pair counts as one fragment.\nExample: --paired",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--paired"
          },
          "default": false
        },
        {
          "id": "dest",
          "type": "string?",
          "label": "Per-fragment table",
          "doc": "Purpose: Save the calls instead of printing them.\nValue: A fresh path, or - to suppress the calls.\nIf omitted: Print one line per fragment to standard output.\nConditions: A dash suppresses this table for one database. Do not reuse an input or report path.\nExample: calls.tsv",
          "inputBinding": {
            "position": 40,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "report",
          "type": "string?",
          "label": "Sample summary",
          "doc": "Purpose: Write the sample counts by taxon.\nValue: A fresh writable file path. A dash is a literal filename.\nIf omitted: Do not create the summary.\nConditions: Keep this path separate from all inputs and the per-fragment table.\nExample: report.tsv",
          "inputBinding": {
            "position": 50,
            "prefix": "--report",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--report"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker threads",
          "doc": "Purpose: Set the number of worker threads.\nValue: A positive integer thread count.\nIf omitted: Use KRAKEN2_NUM_THREADS if set, otherwise one thread.\nConditions: Choose a count within the available CPU allocation. Check diagnostics even if the driver returns zero.\nExample: 1",
          "inputBinding": {
            "position": 30,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "pipe",
          "type": "string?",
          "label": "Standard input path",
          "doc": "Purpose: Read the attached stream instead of a named input file.\nValue: The literal /dev/stdin.\nIf omitted: Select a named file task instead.\nConditions: Use the explicit classic entry only. Connect uncompressed input and close the stream at the end. Do not add files or enable --paired.\nExample: /dev/stdin",
          "inputBinding": {
            "position": 95,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path-or-stdin"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Default per-fragment output; empty if saved or suppressed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        },
        "stdin": {
          "role": "data",
          "doc": "Read only when the explicit task names /dev/stdin."
        }
      },
      "taffish:coverage": {
        "basis": "Run kraken2 explicitly with one database. For external input, name /dev/stdin and connect a finite uncompressed stream. The default launcher closes stdin.",
        "inputs": "partial",
        "outputs": "partial",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial",
        "gaps": [
          {
            "area": "inputs",
            "key": "check-inputs",
            "impact": "review",
            "doc": "For quality filters, confidence, alternative report columns or split outputs, consult the native help before adding any switches."
          },
          {
            "area": "outputs",
            "key": "check-outputs",
            "impact": "collection",
            "doc": "Check each requested file manually; the form does not stage variable destinations.",
            "results": [
              "table",
              "summary"
            ]
          },
          {
            "area": "scenarios",
            "key": "check-scenarios",
            "impact": "review",
            "doc": "Only one database and at most one file pair are modeled. Consult native help separately for other layouts."
          },
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Verify database compatibility and record order, writable destinations and path aliases yourself. A dash after --report names a real file."
          },
          {
            "area": "effects",
            "key": "check-effects",
            "impact": "review",
            "doc": "The two output paths are covered. Check native help before using unmodeled output options, temporary compression files or other storage."
          },
          {
            "area": "results",
            "key": "check-results",
            "impact": "review",
            "doc": "Alternate formats and multi-index merges are outside this form. Check the fields of any additional output against native help."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "single",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify one file",
            "doc": "Check stderr and the expected record count. Use new output paths.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "reads"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "rules": [
              {
                "key": "one",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply one file and leave the mate and --paired unset.",
                "evidence": [
                  "launch",
                  "classic"
                ]
              },
              {
                "key": "file-only",
                "severity": "error",
                "doc": "Remove the standard input path for a file task.",
                "evidence": [
                  "launch",
                  "classic"
                ],
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "pipe"
                    }
                  }
                }
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classify one file. Check stderr and the expected record count. Use new output paths.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "probe.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "dest"
                    },
                    "value": "calls.tsv"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "report.tsv"
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "paired",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify a pair of files",
            "doc": "Select the two matching files in order. Check the number of pairs, not the number of individual reads.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "rules": [
              {
                "key": "paired-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "paired"
                  },
                  "value": true
                },
                "doc": "Enable --paired for this task.",
                "evidence": [
                  "launch",
                  "classic"
                ]
              },
              {
                "key": "file-only",
                "severity": "error",
                "doc": "Remove the standard input path for a file task.",
                "evidence": [
                  "launch",
                  "classic"
                ],
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "pipe"
                    }
                  }
                }
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classify a pair of files. Select the two matching files in order. Check the number of pairs, not the number of individual reads.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "first.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "resourceHint": "second.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "stream",
            "level": "basic",
            "kind": "analysis",
            "label": "Read a stream with the classic program",
            "doc": "Choose the explicit program and supply /dev/stdin as its only input path. Connect the stream before starting.",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite uncompressed input and close the stream at EOF."
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "pipe"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "report"
              },
              {
                "input": "dest"
              }
            ],
            "rules": [
              {
                "key": "pipe",
                "severity": "error",
                "doc": "Use /dev/stdin alone and turn off --paired.",
                "evidence": [
                  "launch",
                  "classic"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": "/dev/stdin"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": false
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Read one uncompressed FASTA stream with the explicit kraken2 program. Check the printed rows and reported total.",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "A finite, uncompressed FASTA stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": "/dev/stdin"
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "classic"
            ]
          }
        ],
        "results": [
          {
            "key": "calls",
            "kind": "stdout",
            "label": "Printed calls",
            "doc": "Each tab-separated row gives C or U, fragment identifier, assigned taxon ID (0 for unclassified), sequence length in bases and the support string. A pair counts once and shows both lengths separated by |.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "dest"
              },
              "value": null
            }
          },
          {
            "key": "progress",
            "kind": "stderr",
            "label": "Progress and diagnostics",
            "doc": "Check the processed count and diagnostics independently of the exit status.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "table",
            "kind": "file",
            "label": "Saved calls",
            "doc": "Read one tab-separated row per fragment at this path. Check status, identifier, taxon ID, length in bases and support against the input order. Each pair counts once.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dest"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                }
              ]
            },
            "pathFrom": {
              "input": "dest"
            }
          },
          {
            "key": "summary",
            "kind": "file",
            "label": "Taxon summary",
            "doc": "Read the default report as the percentage of all fragments in the clade, clade count, direct count, rank code, taxon ID and indented name. A pair counts once. These are sample counts, distinct from database inspection.",
            "quantity": "one",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "report"
                  },
                  "value": ""
                }
              ]
            },
            "pathFrom": {
              "input": "report"
            }
          }
        ],
        "rules": [
          {
            "key": "positive",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use at least one worker or omit --threads.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonempty",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "dest"
              },
              "value": ""
            },
            "doc": "Enter a destination or omit --output.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dest"
              }
            }
          },
          {
            "key": "report-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "report"
              },
              "value": ""
            },
            "doc": "Enter a report path or omit --report.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "report"
              }
            }
          },
          {
            "key": "different-paths",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "report"
                },
                {
                  "input": "dest"
                }
              ]
            },
            "doc": "Choose distinct table and report paths.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dest"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "dest"
                      },
                      "value": "-"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "dest"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "report"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "both",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mate"
                  }
                }
              ]
            },
            "doc": "Choose the two matching files or turn off --paired.",
            "evidence": [
              "launch",
              "classic"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "paired"
              },
              "value": true
            }
          }
        ],
        "effects": [
          {
            "key": "write-table",
            "kind": "overwrite",
            "target": {
              "input": "dest"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dest"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Opening this path can truncate an existing file before the run succeeds. Use a fresh path outside inputs and the database.",
            "evidence": [
              "launch",
              "classic"
            ]
          },
          {
            "key": "write-summary",
            "kind": "overwrite",
            "target": {
              "input": "report"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "report"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Opening this path can truncate an existing file before the run succeeds. Use a fresh path outside inputs and the database.",
            "evidence": [
              "launch",
              "classic"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#modern",
      "class": "CommandLineTool",
      "label": "Classify with the k2 driver",
      "doc": "The k2 driver accepts a single index in these tasks. Its exit code can mask a failed child process. Check both stderr and row counts.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "classify"
      ],
      "inputs": [
        {
          "id": "database",
          "type": "Directory",
          "label": "Kraken 2 database",
          "doc": "Purpose: Select a single compatible local index.\nValue: A directory with hash.k2d, opts.k2d and taxo.k2d.\nIf omitted: This form requires a database, even if the program has a configured default.\nConditions: Use one visible path without commas. An automatic bind does not select a database.\nExample: ./mock",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "reads",
          "type": "File?",
          "label": "Input reads",
          "doc": "Purpose: Supply the single input or the first mate.\nValue: A local FASTA or FASTQ file.\nIf omitted: A file is required for file tasks. Choose the separate k2 stream task to read a pipe.\nConditions: Use simple paths and supply the first mate before the second. Never use /dev/stdin with the default launcher.\nExample: probe.fa",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "mate",
          "type": "File?",
          "label": "Second mate",
          "doc": "Purpose: Read the matching second file.\nValue: FASTA or FASTQ records in matching order.\nIf omitted: Omit for a single file or stream.\nConditions: Only for a pair: enable --paired and provide the first file.\nExample: second.fa",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "paired",
          "type": "boolean",
          "label": "Paired files",
          "doc": "Purpose: Treat consecutive files as one pair.\nValue: Enable the flag without a value.\nIf omitted: Treat a single input as unpaired.\nConditions: Supply both mates, one record per mate in matching order. Each pair counts as one fragment.\nExample: --paired",
          "inputBinding": {
            "position": 20,
            "prefix": "--paired"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--paired"
          },
          "default": false
        },
        {
          "id": "dest",
          "type": "string?",
          "label": "Per-fragment table",
          "doc": "Purpose: Save the calls instead of printing them.\nValue: A fresh path, or - to suppress the calls.\nIf omitted: Print one line per fragment to standard output.\nConditions: A dash suppresses this table for one database. Do not reuse an input or report path.\nExample: calls.tsv",
          "inputBinding": {
            "position": 40,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "report",
          "type": "string?",
          "label": "Sample summary",
          "doc": "Purpose: Write the sample counts by taxon.\nValue: A fresh writable file path. A dash is a literal filename.\nIf omitted: Do not create the summary.\nConditions: Keep this path separate from all inputs and the per-fragment table.\nExample: report.tsv",
          "inputBinding": {
            "position": 50,
            "prefix": "--report",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--report"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker threads",
          "doc": "Purpose: Set the number of worker threads.\nValue: A positive integer thread count.\nIf omitted: Use KRAKEN2_NUM_THREADS if set, otherwise one thread.\nConditions: Choose a count within the available CPU allocation. Check diagnostics even if the driver returns zero.\nExample: 1",
          "inputBinding": {
            "position": 30,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Uncompressed reads when no input file is named."
        },
        "stdout": {
          "role": "data",
          "doc": "Default per-fragment output; empty if saved or suppressed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "The k2 driver accepts a single index in these tasks. Its exit code can mask a failed child process. Check both stderr and row counts.",
        "inputs": "partial",
        "outputs": "partial",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial",
        "gaps": [
          {
            "area": "inputs",
            "key": "check-inputs",
            "impact": "review",
            "doc": "For quality filters, confidence, alternative report columns or split outputs, consult the native help before adding any switches."
          },
          {
            "area": "outputs",
            "key": "check-outputs",
            "impact": "collection",
            "doc": "Check each requested file manually; the form does not stage variable destinations.",
            "results": [
              "table",
              "summary"
            ]
          },
          {
            "area": "scenarios",
            "key": "check-scenarios",
            "impact": "review",
            "doc": "Only one database and at most one file pair are modeled. Consult native help separately for other layouts."
          },
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Verify database compatibility and record order, writable destinations and path aliases yourself. A dash after --report names a real file."
          },
          {
            "area": "effects",
            "key": "check-effects",
            "impact": "review",
            "doc": "The two output paths are covered. Check native help before using unmodeled output options, temporary compression files or other storage."
          },
          {
            "area": "results",
            "key": "check-results",
            "impact": "review",
            "doc": "Alternate formats and multi-index merges are outside this form. Check the fields of any additional output against native help."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "single",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify one file",
            "doc": "Check stderr and the expected record count. Use new output paths.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "reads"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "rules": [
              {
                "key": "one",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Supply one file and leave the mate and --paired unset.",
                "evidence": [
                  "launch",
                  "modern"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classify one file. Check stderr and the expected record count. Use new output paths.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "probe.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "dest"
                    },
                    "value": "calls.tsv"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "report.tsv"
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "modern"
            ]
          },
          {
            "key": "paired",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify a pair of files",
            "doc": "Select the two matching files in order. Check the number of pairs, not the number of individual reads.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "rules": [
              {
                "key": "paired-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "paired"
                  },
                  "value": true
                },
                "doc": "Enable --paired for this task.",
                "evidence": [
                  "launch",
                  "modern"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classify a pair of files. Select the two matching files in order. Check the number of pairs, not the number of individual reads.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "first.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "resourceHint": "second.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "modern"
            ]
          },
          {
            "key": "stream",
            "level": "basic",
            "kind": "analysis",
            "label": "Read standard input with k2",
            "doc": "For a live pipe, connect a finite stream without naming an input file. Check the driver diagnostics.",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite uncompressed input and close the stream at EOF."
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              },
              {
                "input": "paired"
              },
              {
                "input": "dest"
              },
              {
                "input": "report"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "report"
              },
              {
                "input": "dest"
              }
            ],
            "rules": [
              {
                "key": "pipe",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "reads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paired"
                      },
                      "value": false
                    }
                  ]
                },
                "doc": "Omit filenames and turn off --paired to read standard input.",
                "evidence": [
                  "launch",
                  "modern"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Read standard input with k2. For a live pipe, connect a finite stream without naming an input file. Check the driver diagnostics.",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "A finite, uncompressed FASTA stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  }
                ]
              }
            ],
            "results": [
              "calls",
              "progress",
              "table",
              "summary"
            ],
            "evidence": [
              "launch",
              "modern"
            ]
          }
        ],
        "results": [
          {
            "key": "calls",
            "kind": "stdout",
            "label": "Printed calls",
            "doc": "Each tab-separated row gives C or U, fragment identifier, assigned taxon ID (0 for unclassified), sequence length in bases and the support string. A pair counts once and shows both lengths separated by |.",
            "quantity": "one",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "dest"
              },
              "value": null
            }
          },
          {
            "key": "progress",
            "kind": "stderr",
            "label": "Progress and diagnostics",
            "doc": "Check the processed count and diagnostics independently of the exit status.",
            "quantity": "one",
            "evidence": [
              "launch",
              "modern"
            ]
          },
          {
            "key": "table",
            "kind": "file",
            "label": "Saved calls",
            "doc": "Read one tab-separated row per fragment at this path. Check status, identifier, taxon ID, length in bases and support against the input order. Each pair counts once.",
            "quantity": "one",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dest"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                }
              ]
            },
            "pathFrom": {
              "input": "dest"
            }
          },
          {
            "key": "summary",
            "kind": "file",
            "label": "Taxon summary",
            "doc": "Read the default report as the percentage of all fragments in the clade, clade count, direct count, rank code, taxon ID and indented name. A pair counts once. These are sample counts, distinct from database inspection.",
            "quantity": "one",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "report"
                  },
                  "value": ""
                }
              ]
            },
            "pathFrom": {
              "input": "report"
            }
          }
        ],
        "rules": [
          {
            "key": "positive",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use at least one worker or omit --threads.",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "nonempty",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "dest"
              },
              "value": ""
            },
            "doc": "Enter a destination or omit --output.",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dest"
              }
            }
          },
          {
            "key": "report-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "report"
              },
              "value": ""
            },
            "doc": "Enter a report path or omit --report.",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "report"
              }
            }
          },
          {
            "key": "different-paths",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "report"
                },
                {
                  "input": "dest"
                }
              ]
            },
            "doc": "Choose distinct table and report paths.",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dest"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "dest"
                      },
                      "value": "-"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "dest"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "report"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "both",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mate"
                  }
                }
              ]
            },
            "doc": "Choose the two matching files or turn off --paired.",
            "evidence": [
              "launch",
              "modern"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "paired"
              },
              "value": true
            }
          }
        ],
        "effects": [
          {
            "key": "write-table",
            "kind": "overwrite",
            "target": {
              "input": "dest"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dest"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Opening this path can truncate an existing file before the run succeeds. Use a fresh path outside inputs and the database.",
            "evidence": [
              "launch",
              "modern"
            ]
          },
          {
            "key": "write-summary",
            "kind": "overwrite",
            "target": {
              "input": "report"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "report"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Opening this path can truncate an existing file before the run succeeds. Use a fresh path outside inputs and the database.",
            "evidence": [
              "launch",
              "modern"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#inspect",
      "class": "CommandLineTool",
      "label": "Inspect one database with kraken2-inspect",
      "doc": "Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-inspect"
      ],
      "inputs": [
        {
          "id": "database",
          "type": "Directory",
          "label": "Kraken 2 database",
          "doc": "Purpose: Select a single compatible local index.\nValue: A directory with hash.k2d, opts.k2d and taxo.k2d.\nIf omitted: This form requires a database, even if the program has a configured default.\nConditions: Use one visible path without commas. An automatic bind does not select a database.\nExample: ./mock",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Statistics and database table."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
        "inputs": "partial",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "partial",
        "results": "complete",
        "effects": "partial",
        "gaps": [
          {
            "area": "inputs",
            "key": "check-inputs",
            "impact": "review",
            "doc": "For summary-only output, alternative layouts or zero counts, read kraken2-inspect --help."
          },
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Verify that the supplied directory is a readable, compatible single database."
          },
          {
            "area": "scenarios",
            "key": "check-scenarios",
            "impact": "review",
            "doc": "Only default inspection is modeled. Other modes need separate output checks."
          },
          {
            "area": "effects",
            "key": "check-effects",
            "impact": "review",
            "doc": "This default inspection is read-only. Check native help before adding unmodeled flags, especially file destinations."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "counts",
            "level": "basic",
            "kind": "query",
            "label": "Inspect one database with kraken2-inspect",
            "doc": "Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              }
            ],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Inspect one database with kraken2-inspect. Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  }
                ]
              }
            ],
            "results": [
              "counts",
              "messages"
            ],
            "evidence": [
              "inspect"
            ]
          }
        ],
        "results": [
          {
            "key": "counts",
            "kind": "stdout",
            "label": "Database inventory",
            "doc": "Read the index header first. Default rows show the percentage and count of minimizers in a clade, the direct count, rank code, taxon ID and indented name. No reads are analyzed.",
            "quantity": "one",
            "evidence": [
              "inspect"
            ]
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostic stream",
            "doc": "Look here for lookup failures and warnings.",
            "quantity": "one",
            "evidence": [
              "inspect"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#index",
      "class": "CommandLineTool",
      "label": "Inspect one database with k2 inspect",
      "doc": "Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "inspect"
      ],
      "inputs": [
        {
          "id": "database",
          "type": "Directory",
          "label": "Kraken 2 database",
          "doc": "Purpose: Select a single compatible local index.\nValue: A directory with hash.k2d, opts.k2d and taxo.k2d.\nIf omitted: This form requires a database, even if the program has a configured default.\nConditions: Use one visible path without commas. An automatic bind does not select a database.\nExample: ./mock",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Statistics and database table."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
        "inputs": "partial",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "partial",
        "results": "complete",
        "effects": "partial",
        "gaps": [
          {
            "area": "inputs",
            "key": "check-inputs",
            "impact": "review",
            "doc": "For summary-only output, alternative layouts or zero counts, read k2 inspect --help."
          },
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Verify that the supplied directory is a readable, compatible single database."
          },
          {
            "area": "scenarios",
            "key": "check-scenarios",
            "impact": "review",
            "doc": "Only default inspection is modeled. Other modes need separate output checks."
          },
          {
            "area": "effects",
            "key": "check-effects",
            "impact": "review",
            "doc": "This default inspection is read-only. Check native help before adding unmodeled flags, especially file destinations."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "counts",
            "level": "basic",
            "kind": "query",
            "label": "Inspect one database with k2 inspect",
            "doc": "Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "database"
              }
            ],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Inspect one database with k2 inspect. Read the database summary and minimizer counts, not the sample report. Select a complete local index.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  }
                ]
              }
            ],
            "results": [
              "counts",
              "messages"
            ],
            "evidence": [
              "modern"
            ]
          }
        ],
        "results": [
          {
            "key": "counts",
            "kind": "stdout",
            "label": "Database inventory",
            "doc": "Read the index header first. Default rows show the percentage and count of minimizers in a clade, the direct count, rank code, taxon ID and indented name. No reads are analyzed.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostic stream",
            "doc": "Look here for lookup failures and warnings.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#add",
      "class": "CommandLineTool",
      "label": "Add one local file with kraken2-build",
      "doc": "Copy one local nucleotide FASTA into a separate project library. Use explicit taxon identifiers consistent with the local taxonomy. This step does not create a usable index.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-build"
      ],
      "inputs": [
        {
          "id": "workspace",
          "type": "string",
          "label": "Writable project directory",
          "doc": "Purpose: Select the directory to change in place.\nValue: A simple local path visible to the container, such as ./alpha.\nIf omitted: This operation requires --db.\nConditions: Use an existing, private, writable directory. Keep the original elsewhere. Existing files can be changed or reused. Do not give a shared root, a managed member, a link or a path with shell punctuation.\nExample: ./alpha",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "reference",
          "type": "File",
          "label": "Local reference file",
          "doc": "Purpose: Supply the file to copy into the library.\nValue: One uncompressed FASTA file with mapped identifiers.\nIf omitted: The add action needs a file.\nConditions: Choose a readable file with a literal, simple path. Check the copy and mapping even when the command reports success.\nExample: mock.fa",
          "inputBinding": {
            "position": 30,
            "prefix": "--add-to-library",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--add-to-library"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "unmasked",
          "type": "boolean",
          "label": "Skip masking",
          "doc": "Purpose: Copy the file without the default masking step.\nValue: A switch with no value.\nIf omitted: The native program attempts to mask low complexity regions.\nConditions: Applies only during addition. The example uses artificial records and makes no recommendation for real data.\nExample: --no-masking",
          "inputBinding": {
            "position": 20,
            "prefix": "--no-masking"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--no-masking"
          },
          "default": false
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Copy one local nucleotide FASTA into a separate project library. Use explicit taxon identifiers consistent with the local taxonomy. This step does not create a usable index.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Only a single literal path is modeled. Check native help for other input layouts, masking settings and protein mode.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the directory in place. Automatic collection of a modified directory is unavailable.",
            "impact": "collection",
            "results": [
              "folder"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the project identity, free space, write access and the absence of concurrent users and symlinks. Simple path checks cannot resolve aliases.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Only a single literal path is modeled. Check native help for other input layouts, masking settings and protein mode.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check the resulting directory manually. Internal filenames vary with the native implementation.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "The program writes below library/added and can leave partial files after an error. Use a fresh project and keep source files elsewhere.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "add",
            "level": "basic",
            "kind": "generation",
            "label": "Add one local file with kraken2-build",
            "doc": "Copy one local nucleotide FASTA into a separate project library. Use explicit taxon identifiers consistent with the local taxonomy. This step does not create a usable index.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "workspace"
              },
              {
                "input": "reference"
              },
              {
                "input": "unmasked"
              }
            ],
            "common": [
              {
                "input": "unmasked"
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Stage the artificial fixture in ./alpha without masking. Inspect library/added for a nonempty file and mapping.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "workspace"
                    },
                    "value": "./alpha"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "resourceHint": "mock.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "unmasked"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "folder",
              "messages"
            ],
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "results": [
          {
            "key": "folder",
            "kind": "directory",
            "label": "Project after this operation",
            "doc": "Find the copied sequence file and preliminary identifier mapping under library/added. Check both before building. The classic script chooses temporary filenames for the copies. A repeated addition can duplicate the input.",
            "quantity": "one",
            "evidence": [
              "build",
              "local"
            ],
            "pathFrom": {
              "input": "workspace"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostics",
            "doc": "Check diagnostics before using the modified project. Success requires checking the files.",
            "quantity": "one",
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "effects": [
          {
            "key": "update",
            "kind": "modify",
            "target": {
              "input": "workspace"
            },
            "doc": "The program writes below library/added and can leave partial files after an error. Use a fresh project and keep source files elsewhere.",
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "rules": [
          {
            "key": "workspace-safe",
            "severity": "error",
            "doc": "Use a dedicated project subdirectory. Do not select the working directory or a mount root.",
            "evidence": [
              "build",
              "local"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db-install"
                }
              ]
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#build",
      "class": "CommandLineTool",
      "label": "Build a local index with kraken2-build",
      "doc": "Start with a prepared project containing taxonomy/names.dmp, taxonomy/nodes.dmp, a library and its preliminary mappings. Use matching accession maps when required. Keep these inputs separate from managed storage.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-build",
        "--build"
      ],
      "inputs": [
        {
          "id": "workspace",
          "type": "string",
          "label": "Writable project directory",
          "doc": "Purpose: Select the directory to change in place.\nValue: A simple local path visible to the container, such as ./alpha.\nIf omitted: This operation requires --db.\nConditions: Use an existing, private, writable directory. Keep the original elsewhere. Existing files can be changed or reused. Do not give a shared root, a managed member, a link or a path with shell punctuation.\nExample: ./alpha",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker count",
          "doc": "Purpose: Set the requested thread count for this step.\nValue: A positive integer in threads.\nIf omitted: Use KRAKEN2_THREAD_CT if set to a positive count, otherwise one worker.\nConditions: Stay within the allocated CPUs. A successful parent exit does not guarantee a complete output.\nExample: 1",
          "inputBinding": {
            "position": 25,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The classic script prints build stages and timing here. The database is written to disk."
        }
      },
      "taffish:coverage": {
        "basis": "Start with a prepared project containing taxonomy/names.dmp, taxonomy/nodes.dmp, a library and its preliminary mappings. Use matching accession maps when required. Keep these inputs separate from managed storage.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Other build parameters, special and downloaded libraries, and incremental rebuilds are outside this local example.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the directory in place. Automatic collection of a modified directory is unavailable.",
            "impact": "collection",
            "results": [
              "folder"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the project identity, free space, write access and the absence of concurrent users and symlinks. Simple path checks cannot resolve aliases.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Other build parameters, special and downloaded libraries, and incremental rebuilds are outside this local example.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check the resulting directory manually. Internal filenames vary with the native implementation.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "The builder can reuse or replace intermediate files, maps and index files before finishing. Start from an unused project copy with sufficient free space. Keep a backup even on failure.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "build",
            "level": "basic",
            "kind": "generation",
            "label": "Build a local index with kraken2-build",
            "doc": "Start with a prepared project containing taxonomy/names.dmp, taxonomy/nodes.dmp, a library and its preliminary mappings. Use matching accession maps when required. Keep these inputs separate from managed storage.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "workspace"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "threads"
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Build the prepared directory ./alpha with one worker. Read it back with an inspection command before use.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "workspace"
                    },
                    "value": "./alpha"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "results": [
              "folder",
              "messages"
            ],
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "results": [
          {
            "key": "folder",
            "kind": "directory",
            "label": "Project after this operation",
            "doc": "Check for nonempty hash.k2d, opts.k2d and taxo.k2d in the project root. Inspect the index and read a known file. Preserve seqid2taxid.map and the taxonomy for later merges.",
            "quantity": "one",
            "evidence": [
              "build",
              "local"
            ],
            "pathFrom": {
              "input": "workspace"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostics",
            "doc": "Read errors and native diagnostics on stderr. The script also prints stages and timing on stdout. Verify the three nonempty files before using the directory.",
            "quantity": "one",
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "effects": [
          {
            "key": "update",
            "kind": "modify",
            "target": {
              "input": "workspace"
            },
            "doc": "The builder can reuse or replace intermediate files, maps and index files before finishing. Start from an unused project copy with sufficient free space. Keep a backup even on failure.",
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "rules": [
          {
            "key": "workspace-safe",
            "severity": "error",
            "doc": "Use a dedicated project subdirectory. Do not select the working directory or a mount root.",
            "evidence": [
              "build",
              "local"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db-install"
                }
              ]
            }
          },
          {
            "key": "positive",
            "severity": "error",
            "doc": "Choose at least one worker or omit the count.",
            "evidence": [
              "build",
              "local"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#append",
      "class": "CommandLineTool",
      "label": "Add one local file with k2",
      "doc": "Copy one local nucleotide FASTA into a separate project library. Use explicit taxon identifiers consistent with the local taxonomy. This step does not create a usable index.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "add-to-library"
      ],
      "inputs": [
        {
          "id": "workspace",
          "type": "string",
          "label": "Writable project directory",
          "doc": "Purpose: Select the directory to change in place.\nValue: A simple local path visible to the container, such as ./beta.\nIf omitted: This operation requires --db.\nConditions: Use an existing, private, writable directory. Keep the original elsewhere. Existing files can be changed or reused. Do not give a shared root, a managed member, a link or a path with shell punctuation.\nExample: ./beta",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "reference",
          "type": "File",
          "label": "Local reference file",
          "doc": "Purpose: Supply the file to copy into the library.\nValue: One uncompressed FASTA file with mapped identifiers.\nIf omitted: The add action needs a file.\nConditions: Choose a readable file with a literal, simple path. Check the copy and mapping even when the command reports success. Avoid glob characters because the program expands patterns.\nExample: mock.fa",
          "inputBinding": {
            "position": 30,
            "prefix": "--file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--file"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "unmasked",
          "type": "boolean",
          "label": "Skip masking",
          "doc": "Purpose: Copy the file without the default masking step.\nValue: A switch with no value.\nIf omitted: The native program attempts to mask low complexity regions.\nConditions: Applies only during addition. The example uses artificial records and makes no recommendation for real data.\nExample: --no-masking",
          "inputBinding": {
            "position": 20,
            "prefix": "--no-masking"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--no-masking"
          },
          "default": false
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Copy one local nucleotide FASTA into a separate project library. Use explicit taxon identifiers consistent with the local taxonomy. This step does not create a usable index.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Only a single literal path is modeled. Check native help for other input layouts, masking settings and protein mode.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the directory in place. Automatic collection of a modified directory is unavailable.",
            "impact": "collection",
            "results": [
              "folder"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the project identity, free space, write access and the absence of concurrent users and symlinks. Simple path checks cannot resolve aliases.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Only a single literal path is modeled. Check native help for other input layouts, masking settings and protein mode.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check the resulting directory manually. Internal filenames vary with the native implementation.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "The program writes below library/added and can leave partial files after an error. Use a fresh project and keep source files elsewhere.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "add",
            "level": "basic",
            "kind": "generation",
            "label": "Add one local file with k2",
            "doc": "Copy one local nucleotide FASTA into a separate project library. Use explicit taxon identifiers consistent with the local taxonomy. This step does not create a usable index.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "workspace"
              },
              {
                "input": "reference"
              },
              {
                "input": "unmasked"
              }
            ],
            "common": [
              {
                "input": "unmasked"
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Stage the artificial fixture in ./beta without masking. Inspect library/added for a nonempty file and mapping.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "workspace"
                    },
                    "value": "./beta"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "resourceHint": "mock.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "unmasked"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "folder",
              "messages"
            ],
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "results": [
          {
            "key": "folder",
            "kind": "directory",
            "label": "Project after this operation",
            "doc": "Find the copied sequence file and preliminary identifier mapping under library/added. Check both before building. The Python driver records added paths and hashes in added.md5. A repeated path can be skipped even if its content has changed.",
            "quantity": "one",
            "evidence": [
              "modern",
              "local"
            ],
            "pathFrom": {
              "input": "workspace"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostics",
            "doc": "Check diagnostics before using the modified project. Success requires checking the files.",
            "quantity": "one",
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "effects": [
          {
            "key": "update",
            "kind": "modify",
            "target": {
              "input": "workspace"
            },
            "doc": "The program writes below library/added and can leave partial files after an error. Use a fresh project and keep source files elsewhere.",
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "rules": [
          {
            "key": "workspace-safe",
            "severity": "error",
            "doc": "Use a dedicated project subdirectory. Do not select the working directory or a mount root.",
            "evidence": [
              "modern",
              "local"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db-install"
                }
              ]
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#assemble",
      "class": "CommandLineTool",
      "label": "Build a local index with k2",
      "doc": "Start with a prepared project containing taxonomy/names.dmp, taxonomy/nodes.dmp, a library and its preliminary mappings. Use matching accession maps when required. Keep these inputs separate from managed storage.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "build"
      ],
      "inputs": [
        {
          "id": "workspace",
          "type": "string",
          "label": "Writable project directory",
          "doc": "Purpose: Select the directory to change in place.\nValue: A simple local path visible to the container, such as ./beta.\nIf omitted: This operation requires --db.\nConditions: Use an existing, private, writable directory. Keep the original elsewhere. Existing files can be changed or reused. Do not give a shared root, a managed member, a link or a path with shell punctuation.\nExample: ./beta",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker count",
          "doc": "Purpose: Set the requested thread count for this step.\nValue: A positive integer in threads.\nIf omitted: Use KRAKEN2_NUM_THREADS if set, otherwise one worker.\nConditions: Stay within the allocated CPUs. A successful parent exit does not guarantee a complete output.\nExample: 1",
          "inputBinding": {
            "position": 25,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Start with a prepared project containing taxonomy/names.dmp, taxonomy/nodes.dmp, a library and its preliminary mappings. Use matching accession maps when required. Keep these inputs separate from managed storage.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Other build parameters, special and downloaded libraries, and incremental rebuilds are outside this local example.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the directory in place. Automatic collection of a modified directory is unavailable.",
            "impact": "collection",
            "results": [
              "folder"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the project identity, free space, write access and the absence of concurrent users and symlinks. Simple path checks cannot resolve aliases.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Other build parameters, special and downloaded libraries, and incremental rebuilds are outside this local example.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check the resulting directory manually. Internal filenames vary with the native implementation.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "The builder can reuse or replace intermediate files, maps and index files before finishing. Start from an unused project copy with sufficient free space. Keep a backup even on failure.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "build",
            "level": "basic",
            "kind": "generation",
            "label": "Build a local index with k2",
            "doc": "Start with a prepared project containing taxonomy/names.dmp, taxonomy/nodes.dmp, a library and its preliminary mappings. Use matching accession maps when required. Keep these inputs separate from managed storage.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "workspace"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "threads"
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Build the prepared directory ./beta with one worker. Read it back with an inspection command before use.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "workspace"
                    },
                    "value": "./beta"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "results": [
              "folder",
              "messages"
            ],
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "results": [
          {
            "key": "folder",
            "kind": "directory",
            "label": "Project after this operation",
            "doc": "Check for nonempty hash.k2d, opts.k2d and taxo.k2d in the project root. Inspect the index and read a known file. Preserve seqid2taxid.map and the taxonomy for later merges.",
            "quantity": "one",
            "evidence": [
              "modern",
              "local"
            ],
            "pathFrom": {
              "input": "workspace"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostics",
            "doc": "Check diagnostics before using the modified project. Success requires checking the files.",
            "quantity": "one",
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "effects": [
          {
            "key": "update",
            "kind": "modify",
            "target": {
              "input": "workspace"
            },
            "doc": "The builder can reuse or replace intermediate files, maps and index files before finishing. Start from an unused project copy with sufficient free space. Keep a backup even on failure.",
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "rules": [
          {
            "key": "workspace-safe",
            "severity": "error",
            "doc": "Use a dedicated project subdirectory. Do not select the working directory or a mount root.",
            "evidence": [
              "modern",
              "local"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db-install"
                }
              ]
            }
          },
          {
            "key": "positive",
            "severity": "error",
            "doc": "Choose at least one worker or omit the count.",
            "evidence": [
              "modern",
              "local"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#multi",
      "class": "CommandLineTool",
      "label": "Classify one file against two local indexes",
      "doc": "Run one classification per directory and combine the calls. Use this when the input is a read file, not a pair of call tables. Both indexes need compatible taxonomy and retained mapping files. A managed three-file member is insufficient.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "classify"
      ],
      "inputs": [
        {
          "id": "databases",
          "type": "string",
          "label": "Database paths in order",
          "doc": "Purpose: Select the two original directories as one argument.\nValue: Exactly two project paths separated by one comma, with no spaces or commas in either path.\nIf omitted: Both directories are required for this task.\nConditions: Check names.dmp, nodes.dmp and seqid2taxid.map. Use the same order as the input tables when merging. The comma has no escape syntax.\nExample: alpha,beta",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker count",
          "doc": "Purpose: Set the requested thread count for this step.\nValue: A positive integer in threads.\nIf omitted: Use KRAKEN2_NUM_THREADS if set, otherwise one worker.\nConditions: Stay within the allocated CPUs. A successful parent exit does not guarantee a complete output.\nExample: 1",
          "inputBinding": {
            "position": 25,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "dest",
          "type": "string",
          "label": "Merged call table",
          "doc": "Purpose: Write the combined rows to a file.\nValue: One new writable filename.\nIf omitted: This form requires a file. Native omission can print to stdout.\nConditions: Use a new path outside the database directories. Never reuse an input filename or use a dash.\nExample: joint.tsv",
          "inputBinding": {
            "position": 40,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "reads",
          "type": "File",
          "label": "Input reads",
          "doc": "Purpose: Read the same fragments for both indexes.\nValue: One local FASTA or FASTQ file.\nIf omitted: The file is required in this form.\nConditions: Choose a readable, uncompressed file. Check record count and order on output.\nExample: probe.fa",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Run one classification per directory and combine the calls. Use this when the input is a read file, not a pair of call tables. Both indexes need compatible taxonomy and retained mapping files. A managed three-file member is insufficient.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Only two compatible full indexes and the default call format are covered. Check native help for optional reports and other formats.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the requested table manually. Variable destinations are outside automatic collection.",
            "impact": "collection",
            "results": [
              "table"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the two comma-separated paths, order, taxonomy and destination aliases manually.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Only two compatible full indexes and the default call format are covered. Check native help for optional reports and other formats.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check identifiers and count. A combined row need not repeat either source row verbatim.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "The driver uses temporary taxonomy, calls and header files. Allow extra temporary space and check for leftovers after interruption.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "joint",
            "level": "basic",
            "kind": "analysis",
            "label": "Classify one file against two local indexes",
            "doc": "Run one classification per directory and combine the calls. Use this when the input is a read file, not a pair of call tables. Both indexes need compatible taxonomy and retained mapping files. A managed three-file member is insufficient.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "databases"
              },
              {
                "input": "threads"
              },
              {
                "input": "dest"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Use the two full projects in order. Save a new combined table and verify one output row per fragment.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "databases"
                    },
                    "value": "alpha,beta"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "dest"
                    },
                    "value": "joint.tsv"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "resourceHint": "probe.fa"
                    }
                  }
                ]
              }
            ],
            "results": [
              "table",
              "messages"
            ],
            "evidence": [
              "modern",
              "joint"
            ]
          }
        ],
        "results": [
          {
            "key": "table",
            "kind": "file",
            "label": "Combined per-fragment calls",
            "doc": "Read the tab-separated status, identifier, taxon ID, length and support column. Check for one row per original fragment in input order.",
            "quantity": "one",
            "evidence": [
              "modern",
              "joint"
            ],
            "pathFrom": {
              "input": "dest"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Merge diagnostics",
            "doc": "Check for missing maps, incompatible taxonomy, child failures and the number of processed fragments.",
            "quantity": "one",
            "evidence": [
              "modern",
              "joint"
            ]
          }
        ],
        "effects": [
          {
            "key": "replace",
            "kind": "overwrite",
            "target": {
              "input": "dest"
            },
            "doc": "The final move can replace an existing table. Use a new path. Check temporary space and the final row count even if the driver exits successfully.",
            "evidence": [
              "modern",
              "joint"
            ]
          }
        ],
        "rules": [
          {
            "key": "positive",
            "severity": "error",
            "doc": "Choose at least one worker or omit the count.",
            "evidence": [
              "modern",
              "joint"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "db-present",
            "severity": "error",
            "doc": "Give both project paths as one comma-separated argument.",
            "evidence": [
              "modern",
              "joint"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "databases"
              },
              "value": ""
            }
          },
          {
            "key": "safe-dest",
            "severity": "error",
            "doc": "Choose a new filename instead of a dash or empty name.",
            "evidence": [
              "modern",
              "joint"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                }
              ]
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#merge",
      "class": "CommandLineTool",
      "label": "Merge two existing call tables",
      "doc": "Combine calls already made for the same fragments in the same order. Supply the original two full database directories and both matching call tables. Both indexes need compatible taxonomy and retained mapping files. A managed three-file member is insufficient.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "merge-classifications"
      ],
      "inputs": [
        {
          "id": "databases",
          "type": "string",
          "label": "Database paths in order",
          "doc": "Purpose: Select the two original directories as one argument.\nValue: Exactly two project paths separated by one comma, with no spaces or commas in either path.\nIf omitted: Both directories are required for this task.\nConditions: Check names.dmp, nodes.dmp and seqid2taxid.map. Use the same order as the input tables when merging. The comma has no escape syntax.\nExample: alpha,beta",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "threads",
          "type": "int?",
          "label": "Worker count",
          "doc": "Purpose: Set the requested thread count for this step.\nValue: A positive integer in threads.\nIf omitted: Use KRAKEN2_NUM_THREADS if set, otherwise one worker.\nConditions: Stay within the allocated CPUs. A successful parent exit does not guarantee a complete output.\nExample: 1",
          "inputBinding": {
            "position": 25,
            "prefix": "--threads"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "dest",
          "type": "string",
          "label": "Merged call table",
          "doc": "Purpose: Write the combined rows to a file.\nValue: One new writable filename.\nIf omitted: This form requires a file. Native omission can print to stdout.\nConditions: Use a new path outside the database directories. Never reuse an input filename or use a dash.\nExample: combined.tsv",
          "inputBinding": {
            "position": 40,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "first",
          "type": "File",
          "label": "First call table",
          "doc": "Purpose: Read the table for the first directory.\nValue: One uncompressed default per-fragment table.\nIf omitted: This task requires two tables.\nConditions: Use ordinary numeric calls from the same reads. Verify equal row counts, identifiers and order. A taxon summary cannot replace a call table.\nExample: alpha.tsv",
          "inputBinding": {
            "position": 80,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "second",
          "type": "File",
          "label": "Second call table",
          "doc": "Purpose: Read the table for the second directory.\nValue: One uncompressed default per-fragment table.\nIf omitted: This task requires two tables.\nConditions: Use ordinary numeric calls from the same reads. Verify equal row counts, identifiers and order. A taxon summary cannot replace a call table.\nExample: beta.tsv",
          "inputBinding": {
            "position": 90,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:inputRole": "input-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Combine calls already made for the same fragments in the same order. Supply the original two full database directories and both matching call tables. Both indexes need compatible taxonomy and retained mapping files. A managed three-file member is insufficient.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Only two compatible full indexes and the default call format are covered. Check native help for optional reports and other formats.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the requested table manually. Variable destinations are outside automatic collection.",
            "impact": "collection",
            "results": [
              "table"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the two comma-separated paths, order, taxonomy and destination aliases manually.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Only two compatible full indexes and the default call format are covered. Check native help for optional reports and other formats.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check identifiers and count. A combined row need not repeat either source row verbatim.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "The driver uses temporary taxonomy, calls and header files. Allow extra temporary space and check for leftovers after interruption.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "reconcile",
            "level": "basic",
            "kind": "analysis",
            "label": "Merge two existing call tables",
            "doc": "Combine calls already made for the same fragments in the same order. Supply the original two full database directories and both matching call tables. Both indexes need compatible taxonomy and retained mapping files. A managed three-file member is insufficient.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "databases"
              },
              {
                "input": "threads"
              },
              {
                "input": "dest"
              },
              {
                "input": "first"
              },
              {
                "input": "second"
              }
            ],
            "common": [
              {
                "input": "threads"
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Use the two full projects in order. Save a new combined table and verify one output row per fragment.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "databases"
                    },
                    "value": "alpha,beta"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "dest"
                    },
                    "value": "combined.tsv"
                  },
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "resourceHint": "alpha.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": {
                      "resourceHint": "beta.tsv"
                    }
                  }
                ]
              }
            ],
            "results": [
              "table",
              "messages"
            ],
            "evidence": [
              "modern",
              "joint"
            ]
          }
        ],
        "results": [
          {
            "key": "table",
            "kind": "file",
            "label": "Combined per-fragment calls",
            "doc": "Read the tab-separated status, identifier, taxon ID, length and support column. Check for one row per original fragment in input order.",
            "quantity": "one",
            "evidence": [
              "modern",
              "joint"
            ],
            "pathFrom": {
              "input": "dest"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Merge diagnostics",
            "doc": "Check for missing maps, incompatible taxonomy, child failures and the number of processed fragments.",
            "quantity": "one",
            "evidence": [
              "modern",
              "joint"
            ]
          }
        ],
        "effects": [
          {
            "key": "replace",
            "kind": "overwrite",
            "target": {
              "input": "dest"
            },
            "doc": "The final move can replace an existing table. Use a new path. Check temporary space and the final row count even if the driver exits successfully.",
            "evidence": [
              "modern",
              "joint"
            ]
          }
        ],
        "rules": [
          {
            "key": "positive",
            "severity": "error",
            "doc": "Choose at least one worker or omit the count.",
            "evidence": [
              "modern",
              "joint"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "db-present",
            "severity": "error",
            "doc": "Give both project paths as one comma-separated argument.",
            "evidence": [
              "modern",
              "joint"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "databases"
              },
              "value": ""
            }
          },
          {
            "key": "safe-dest",
            "severity": "error",
            "doc": "Choose a new filename instead of a dash or empty name.",
            "evidence": [
              "modern",
              "joint"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dest"
                  },
                  "value": "-"
                }
              ]
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#prune",
      "class": "CommandLineTool",
      "label": "Remove intermediate files with kraken2-build",
      "doc": "Use only a disposable copy of a finished project. The command deletes files without asking. Keep a separate intact original for rebuilding or merging.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-build",
        "--clean"
      ],
      "inputs": [
        {
          "id": "workspace",
          "type": "string",
          "label": "Writable project directory",
          "doc": "Purpose: Select the directory to change in place.\nValue: A simple local path visible to the container, such as ./scratch-classic.\nIf omitted: This operation requires --db.\nConditions: Use an existing, private, writable directory. Files in this copy will be deleted without a prompt. Keep the original elsewhere. Do not give a shared root, a managed member, a link or a path with shell punctuation.\nExample: ./scratch-classic",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Use only a disposable copy of a finished project. The command deletes files without asking. Keep a separate intact original for rebuilding or merging.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Only the default cleanup of a finished directory is covered. Do not add custom patterns or use a managed or shared directory.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the directory in place. Automatic collection of a modified directory is unavailable.",
            "impact": "collection",
            "results": [
              "folder"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the project identity, free space, write access and the absence of concurrent users and symlinks. Simple path checks cannot resolve aliases.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Only the default cleanup of a finished directory is covered. Do not add custom patterns or use a managed or shared directory.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check the resulting directory manually. Internal filenames vary with the native implementation.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "This irreversibly removes library, taxonomy and seqid2taxid.map under the selected directory. Check the resolved path, stop readers and retain an independent backup. A failure can leave a partially cleaned directory.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "clean",
            "level": "basic",
            "kind": "generation",
            "label": "Remove intermediate files with kraken2-build",
            "doc": "Use only a disposable copy of a finished project. The command deletes files without asking. Keep a separate intact original for rebuilding or merging.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "workspace"
              }
            ],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Clean a disposable copy at ./scratch-classic. Compare its three index files with the untouched source and check that the mapping is gone.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "workspace"
                    },
                    "value": "./scratch-classic"
                  }
                ]
              }
            ],
            "results": [
              "folder",
              "messages"
            ],
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "results": [
          {
            "key": "folder",
            "kind": "directory",
            "label": "Project after this operation",
            "doc": "Verify that hash.k2d, opts.k2d and taxo.k2d still match the original. The remaining directory may work alone but lacks files needed for a later merge.",
            "quantity": "one",
            "evidence": [
              "build",
              "local"
            ],
            "pathFrom": {
              "input": "workspace"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostics",
            "doc": "Check diagnostics before using the modified project. Success requires checking the files.",
            "quantity": "one",
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "effects": [
          {
            "key": "remove",
            "kind": "delete",
            "target": {
              "input": "workspace"
            },
            "doc": "This irreversibly removes library, taxonomy and seqid2taxid.map under the selected directory. Check the resolved path, stop readers and retain an independent backup. A failure can leave a partially cleaned directory.",
            "evidence": [
              "build",
              "local"
            ]
          }
        ],
        "rules": [
          {
            "key": "workspace-safe",
            "severity": "error",
            "doc": "Use a dedicated project subdirectory. Do not select the working directory or a mount root.",
            "evidence": [
              "build",
              "local"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db-install"
                }
              ]
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#clean",
      "class": "CommandLineTool",
      "label": "Remove intermediate files with k2",
      "doc": "Use only a disposable copy of a finished project. The command deletes files without asking. Keep a separate intact original for rebuilding or merging.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "clean"
      ],
      "inputs": [
        {
          "id": "workspace",
          "type": "string",
          "label": "Writable project directory",
          "doc": "Purpose: Select the directory to change in place.\nValue: A simple local path visible to the container, such as ./scratch-k2.\nIf omitted: This operation requires --db.\nConditions: Use an existing, private, writable directory. Files in this copy will be deleted without a prompt. Keep the original elsewhere. Do not give a shared root, a managed member, a link or a path with shell punctuation.\nExample: ./scratch-k2",
          "inputBinding": {
            "position": 10,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db"
          },
          "taffish:inputRole": "directory-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors here. Verify the actual files even after exit zero."
        }
      },
      "taffish:coverage": {
        "basis": "Use only a disposable copy of a finished project. The command deletes files without asking. Keep a separate intact original for rebuilding or merging.",
        "bindings": "complete",
        "gaps": [
          {
            "key": "review-inputs",
            "area": "inputs",
            "doc": "Only the default cleanup of a finished directory is covered. Do not add custom patterns or use a managed or shared directory.",
            "impact": "review"
          },
          {
            "key": "review-outputs",
            "area": "outputs",
            "doc": "Read the directory in place. Automatic collection of a modified directory is unavailable.",
            "impact": "collection",
            "results": [
              "folder"
            ]
          },
          {
            "key": "review-rules",
            "area": "rules",
            "doc": "Verify the project identity, free space, write access and the absence of concurrent users and symlinks. Simple path checks cannot resolve aliases.",
            "impact": "review"
          },
          {
            "key": "review-scenarios",
            "area": "scenarios",
            "doc": "Only the default cleanup of a finished directory is covered. Do not add custom patterns or use a managed or shared directory.",
            "impact": "review"
          },
          {
            "key": "review-results",
            "area": "results",
            "doc": "Check the resulting directory manually. Internal filenames vary with the native implementation.",
            "impact": "review"
          },
          {
            "key": "review-effects",
            "area": "effects",
            "doc": "This deletes files under library, taxonomy and data, plus seqid2taxid.map and prelim_map.txt when present. Empty top-level folders and estimated_capacity can remain. Check the entire copy for links before running. Stop readers and retain an independent backup. A failure can leave a partially cleaned directory.",
            "impact": "review"
          }
        ],
        "inputs": "partial",
        "outputs": "partial",
        "rules": "partial",
        "scenarios": "partial",
        "results": "partial",
        "effects": "partial"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "clean",
            "level": "basic",
            "kind": "generation",
            "label": "Remove intermediate files with k2",
            "doc": "Use only a disposable copy of a finished project. The command deletes files without asking. Keep a separate intact original for rebuilding or merging.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "Runs in the foreground without a confirmation prompt."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "workspace"
              }
            ],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Clean a disposable copy at ./scratch-k2. Compare its three index files with the untouched source and check that the mapping is gone.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "workspace"
                    },
                    "value": "./scratch-k2"
                  }
                ]
              }
            ],
            "results": [
              "folder",
              "messages"
            ],
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "results": [
          {
            "key": "folder",
            "kind": "directory",
            "label": "Project after this operation",
            "doc": "Verify that hash.k2d, opts.k2d and taxo.k2d still match the original. The remaining directory may work alone but lacks files needed for a later merge.",
            "quantity": "one",
            "evidence": [
              "modern",
              "local"
            ],
            "pathFrom": {
              "input": "workspace"
            }
          },
          {
            "key": "messages",
            "kind": "stderr",
            "label": "Diagnostics",
            "doc": "Check diagnostics before using the modified project. Success requires checking the files.",
            "quantity": "one",
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "effects": [
          {
            "key": "remove",
            "kind": "delete",
            "target": {
              "input": "workspace"
            },
            "doc": "This deletes files under library, taxonomy and data, plus seqid2taxid.map and prelim_map.txt when present. Empty top-level folders and estimated_capacity can remain. Check the entire copy for links before running. Stop readers and retain an independent backup. A failure can leave a partially cleaned directory.",
            "evidence": [
              "modern",
              "local"
            ]
          }
        ],
        "rules": [
          {
            "key": "workspace-safe",
            "severity": "error",
            "doc": "Use a dedicated project subdirectory. Do not select the working directory or a mount root.",
            "evidence": [
              "modern",
              "local"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": ".."
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "workspace"
                  },
                  "value": "/db-install"
                }
              ]
            }
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#list",
      "class": "CommandLineTool",
      "label": "List verified members",
      "doc": "Verify the entire library before printing the complete list of installed identifiers. Empty or damaged libraries fail.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "list"
      ],
      "inputs": [
        {
          "id": "root",
          "type": "string",
          "label": "Mounted storage root",
          "doc": "Purpose: Identify the library inside the container.\nValue: An existing absolute physical directory path, not the filesystem root.\nIf omitted: Required; the helper has no default root.\nConditions: Use /db-install with the explicit writable bind for preparation or /db with the verified read-only bind for queries. Do not pass a host path that the container cannot see.\nExample: /db",
          "inputBinding": {
            "position": 10,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          },
          "taffish:inputRole": "directory-path"
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "JSON on success."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "Verify the entire library before printing the complete list of installed identifiers. Empty or damaged libraries fail.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete",
        "gaps": [
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Check the physical mount, permissions, free space, local file identities and sharing rights. The form cannot verify these conditions."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "check",
            "level": "basic",
            "kind": "query",
            "label": "List verified members",
            "doc": "Verify the entire library before printing the complete list of installed identifiers. Empty or damaged libraries fail.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "root"
              }
            ],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "List verified members. Verify the entire library before printing the complete list of installed identifiers. Empty or damaged libraries fail.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "/db"
                  }
                ]
              }
            ],
            "results": [
              "inventory"
            ],
            "evidence": [
              "launch",
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "inventory",
            "kind": "stdout",
            "label": "Verified IDs",
            "doc": "Read the sorted JSON array of installed IDs. Pending downloads are not listed.",
            "quantity": "one",
            "evidence": [
              "launch",
              "store"
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-root",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "root"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "root"
                  },
                  "value": "/"
                }
              ]
            },
            "doc": "Select an existing absolute directory other than /.",
            "evidence": [
              "launch",
              "store"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#verify",
      "class": "CommandLineTool",
      "label": "Verify an installed member",
      "doc": "Verify the entire library before printing one requested manifest. Empty or damaged libraries fail.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "verify"
      ],
      "inputs": [
        {
          "id": "root",
          "type": "string",
          "label": "Mounted storage root",
          "doc": "Purpose: Identify the library inside the container.\nValue: An existing absolute physical directory path, not the filesystem root.\nIf omitted: Required; the helper has no default root.\nConditions: Use /db-install with the explicit writable bind for preparation or /db with the verified read-only bind for queries. Do not pass a host path that the container cannot see.\nExample: /db",
          "inputBinding": {
            "position": 10,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "member",
          "type": "string",
          "label": "Installed identifier",
          "doc": "Purpose: Select one verified manifest.\nValue: Exact id--version as printed by list.\nIf omitted: Required for verify.\nConditions: All completed members must pass verification, including the requested one.\nExample: demo--1",
          "inputBinding": {
            "position": 20,
            "prefix": "--id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--id"
          }
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "JSON on success."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "Verify the entire library before printing one requested manifest. Empty or damaged libraries fail.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete",
        "gaps": [
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Check the physical mount, permissions, free space, local file identities and sharing rights. The form cannot verify these conditions."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "check",
            "level": "basic",
            "kind": "query",
            "label": "Verify an installed member",
            "doc": "Verify the entire library before printing one requested manifest. Empty or damaged libraries fail.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "root"
              },
              {
                "input": "member"
              }
            ],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Verify an installed member. Verify the entire library before printing one requested manifest. Empty or damaged libraries fail.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "/db"
                  },
                  {
                    "ref": {
                      "input": "member"
                    },
                    "value": "demo--1"
                  }
                ]
              }
            ],
            "results": [
              "inventory"
            ],
            "evidence": [
              "launch",
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "inventory",
            "kind": "stdout",
            "label": "Member manifest",
            "doc": "Read the JSON manifest, including the recorded checksums and license notice.",
            "quantity": "one",
            "evidence": [
              "launch",
              "store"
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-root",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "root"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "root"
                  },
                  "value": "/"
                }
              ]
            },
            "doc": "Select an existing absolute directory other than /.",
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "named",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "member"
              },
              "value": ""
            },
            "doc": "Copy a nonempty identifier from list.",
            "evidence": [
              "launch",
              "store"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#prepare",
      "class": "CommandLineTool",
      "label": "Prepare one versioned database",
      "doc": "Use one reviewed recipe. No database is chosen automatically. A real run can write a partial stage before returning an error.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "prepare"
      ],
      "inputs": [
        {
          "id": "root",
          "type": "string",
          "label": "Mounted storage root",
          "doc": "Purpose: Identify the library inside the container.\nValue: An existing absolute physical directory path, not the filesystem root.\nIf omitted: Required; the helper has no default root.\nConditions: Use /db-install with the explicit writable bind for preparation or /db with the verified read-only bind for queries. Do not pass a host path that the container cannot see.\nExample: /db-install",
          "inputBinding": {
            "position": 10,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "recipe",
          "type": "File",
          "label": "Trusted plan",
          "doc": "Purpose: Pin one named member and all three payloads.\nValue: A JSON file using taffish.kraken2.recipe.v1.\nIf omitted: Required, with no automatic choice.\nConditions: Check the source, license, sizes and SHA-256 values independently. Use a regular file without symlink components.\nExample: plan.json",
          "inputBinding": {
            "position": 20,
            "prefix": "--recipe",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--recipe"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "source",
          "type": "Directory?",
          "label": "Local source directory",
          "doc": "Purpose: Copy flat files from a local directory.\nValue: A directory containing hash.k2d, opts.k2d and taxo.k2d.\nIf omitted: Explicitly allow HTTPS instead.\nConditions: Never select both sources. A dry run does not read the payloads.\nExample: ./mock",
          "inputBinding": {
            "position": 30,
            "prefix": "--source-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--source-dir"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "download",
          "type": "boolean",
          "label": "Allow direct downloads",
          "doc": "Purpose: Permit HTTPS requests to the three pinned URLs.\nValue: Enable this flag without a value.\nIf omitted: A local source is required.\nConditions: Review all destinations and sizes first. A dry run never connects. A matching complete member is reused.\nExample: --allow-download",
          "inputBinding": {
            "position": 40,
            "prefix": "--allow-download"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--allow-download"
          },
          "default": false
        },
        {
          "id": "rights",
          "type": "boolean",
          "label": "Confirm rights review",
          "doc": "Purpose: Confirm that you checked acquisition and intended sharing rights.\nValue: Enable this flag only after review.\nIf omitted: The helper rejects the request.\nConditions: Required even for a preview. A checksum is not permission to redistribute files.\nExample: --rights-reviewed",
          "inputBinding": {
            "position": 50,
            "prefix": "--rights-reviewed"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--rights-reviewed"
          },
          "default": false
        },
        {
          "id": "dry",
          "type": "boolean",
          "label": "Preview only",
          "doc": "Purpose: Print the plan without writing or fetching payloads.\nValue: Enable the flag for a preview.\nIf omitted: Install, resume or reuse a matching member.\nConditions: Use the same source selection and rights review as for installation. A preview does not prove availability or free space.\nExample: --dry-run",
          "inputBinding": {
            "position": 60,
            "prefix": "--dry-run"
          },
          "taffish:cli": {
            "origin": "local",
            "long": "--dry-run"
          },
          "default": false
        }
      ],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "A JSON preview or a completion message."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect errors and progress separately. This stream may be empty."
        }
      },
      "taffish:coverage": {
        "basis": "Use one reviewed recipe. No database is chosen automatically. A real run can write a partial stage before returning an error.",
        "inputs": "complete",
        "outputs": "partial",
        "bindings": "complete",
        "rules": "partial",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete",
        "gaps": [
          {
            "area": "rules",
            "key": "check-rules",
            "impact": "review",
            "doc": "Check the physical mount, permissions, free space, local file identities and sharing rights. The form cannot verify these conditions."
          },
          {
            "area": "outputs",
            "key": "check-outputs",
            "impact": "collection",
            "doc": "The destination is computed from the recipe. Inspect it under the mounted root; it is not a static CWL output.",
            "results": [
              "member"
            ]
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "local",
            "level": "basic",
            "kind": "generation",
            "label": "Prepare a local copy",
            "doc": "Bind a dedicated writable host directory to /db-install. Use previously obtained files. The source is not modified. Only confirm rights after your own review.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "root"
              },
              {
                "input": "recipe"
              },
              {
                "input": "source"
              },
              {
                "input": "download"
              },
              {
                "input": "rights"
              },
              {
                "input": "dry"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "dry"
                  },
                  "value": false
                },
                "doc": "Remove --dry-run to prepare the resource.",
                "evidence": [
                  "launch",
                  "store"
                ]
              },
              {
                "key": "source-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "download"
                  },
                  "value": false
                },
                "doc": "Choose a local source and turn off downloads.",
                "evidence": [
                  "launch",
                  "store"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Prepare a local copy. Bind a dedicated writable host directory to /db-install. Use previously obtained files. The source is not modified. Only confirm rights after your own review.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "/db-install"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": {
                      "resourceHint": "plan.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "rights"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "notice",
              "member"
            ],
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "online",
            "level": "basic",
            "kind": "generation",
            "label": "Prepare a download",
            "doc": "Bind a dedicated writable host directory to /db-install. Authorize network access only for trusted HTTPS URLs. Keep the same recipe to resume. Only confirm rights after your own review.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "root"
              },
              {
                "input": "recipe"
              },
              {
                "input": "download"
              },
              {
                "input": "rights"
              },
              {
                "input": "dry"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "dry"
                  },
                  "value": false
                },
                "doc": "Remove --dry-run to prepare the resource.",
                "evidence": [
                  "launch",
                  "store"
                ]
              },
              {
                "key": "source-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "download"
                  },
                  "value": true
                },
                "doc": "Choose --allow-download and remove the local source.",
                "evidence": [
                  "launch",
                  "store"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Prepare a download. Bind a dedicated writable host directory to /db-install. Authorize network access only for trusted HTTPS URLs. Keep the same recipe to resume. Only confirm rights after your own review.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "/db-install"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": {
                      "resourceHint": "plan.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "download"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rights"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "notice",
              "member"
            ],
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "preview-local",
            "level": "basic",
            "kind": "preview",
            "label": "Preview a local copy",
            "doc": "Bind a dedicated writable host directory to /db-install. Review the plan; payload availability is not checked. Only confirm rights after your own review.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "root"
              },
              {
                "input": "recipe"
              },
              {
                "input": "source"
              },
              {
                "input": "download"
              },
              {
                "input": "rights"
              },
              {
                "input": "dry"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "dry"
                  },
                  "value": true
                },
                "doc": "Select --dry-run for a preview.",
                "evidence": [
                  "launch",
                  "store"
                ]
              },
              {
                "key": "source-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "download"
                  },
                  "value": false
                },
                "doc": "Choose a local source and turn off downloads.",
                "evidence": [
                  "launch",
                  "store"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Preview a local copy. Bind a dedicated writable host directory to /db-install. Review the plan; payload availability is not checked. Only confirm rights after your own review.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "/db-install"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": {
                      "resourceHint": "plan.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": {
                      "resourceHint": "./mock"
                    }
                  },
                  {
                    "ref": {
                      "input": "rights"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dry"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "notice",
              "member"
            ],
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "preview-online",
            "level": "basic",
            "kind": "preview",
            "label": "Preview a download",
            "doc": "Bind a dedicated writable host directory to /db-install. Review the plan; payload availability is not checked. Only confirm rights after your own review.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [
              {
                "input": "root"
              },
              {
                "input": "recipe"
              },
              {
                "input": "download"
              },
              {
                "input": "rights"
              },
              {
                "input": "dry"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "dry"
                  },
                  "value": true
                },
                "doc": "Select --dry-run for a preview.",
                "evidence": [
                  "launch",
                  "store"
                ]
              },
              {
                "key": "source-mode",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "download"
                  },
                  "value": true
                },
                "doc": "Choose --allow-download and remove the local source.",
                "evidence": [
                  "launch",
                  "store"
                ]
              }
            ],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Preview a download. Bind a dedicated writable host directory to /db-install. Review the plan; payload availability is not checked. Only confirm rights after your own review.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "root"
                    },
                    "value": "/db-install"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": {
                      "resourceHint": "plan.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "download"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rights"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dry"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "notice",
              "member"
            ],
            "evidence": [
              "launch",
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "notice",
            "kind": "stdout",
            "label": "Plan or completion notice",
            "doc": "A preview prints JSON. A real run reports an installation or reuse. Check the final manifest with verify.",
            "quantity": "one",
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "member",
            "kind": "directory",
            "label": "Prepared directory",
            "doc": "Find the recipe-defined id--version directory under the root. It contains the three files, recipe.json, RESOURCE_LICENSE.txt, manifest.json and READY. An existing verified member may be reused.",
            "quantity": "one",
            "evidence": [
              "launch",
              "store"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "dry"
              },
              "value": false
            }
          }
        ],
        "rules": [
          {
            "key": "nonempty-root",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "root"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "root"
                  },
                  "value": "/"
                }
              ]
            },
            "doc": "Select an existing absolute directory other than /.",
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "confirm",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "rights"
              },
              "value": true
            },
            "doc": "Review the source and license before explicitly confirming --rights-reviewed.",
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "one-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "source"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "download"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "source"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "download"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Choose a local source or allow HTTPS, never both.",
            "evidence": [
              "launch",
              "store"
            ]
          }
        ],
        "effects": [
          {
            "key": "new-member",
            "kind": "create",
            "when": {
              "op": "eq",
              "ref": {
                "input": "dry"
              },
              "value": false
            },
            "doc": "A new request creates a hidden pending directory and publishes one complete member under the selected root. Never reuse the same ID for a different recipe.",
            "evidence": [
              "launch",
              "store"
            ]
          },
          {
            "key": "partial-files",
            "kind": "modify",
            "target": {
              "input": "root"
            },
            "when": {
              "op": "eq",
              "ref": {
                "input": "dry"
              },
              "value": false
            },
            "doc": "A retry can append to an existing hidden stage and rename it on success. Interrupted jobs may leave partial data. Stop all users before moving a damaged stage aside.",
            "evidence": [
              "launch",
              "store"
            ]
          }
        ]
      },
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ]
    },
    {
      "id": "#help",
      "class": "CommandLineTool",
      "label": "Launcher help",
      "doc": "Read the bundled help without starting a container. The short spelling is -h.",
      "baseCommand": [
        "taf-kraken2",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Read the bundled help without starting a container. The short spelling is -h."
        }
      },
      "taffish:coverage": {
        "basis": "Read the bundled help without starting a container. The short spelling is -h.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "host"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Launcher help",
            "doc": "Read the bundled help without starting a container. The short spelling is -h.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Launcher help. Read the bundled help without starting a container. The short spelling is -h.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "host"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Launcher help",
            "doc": "Read the bundled help without starting a container. The short spelling is -h.",
            "quantity": "one",
            "evidence": [
              "host"
            ]
          }
        ]
      }
    },
    {
      "id": "#version",
      "class": "CommandLineTool",
      "label": "Package version",
      "doc": "Show the installed wrapper name, package version and repository without a container. The short spelling is -v.",
      "baseCommand": [
        "taf-kraken2",
        "--version"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Show the installed wrapper name, package version and repository without a container. The short spelling is -v."
        }
      },
      "taffish:coverage": {
        "basis": "Show the installed wrapper name, package version and repository without a container. The short spelling is -v.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "host"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Package version",
            "doc": "Show the installed wrapper name, package version and repository without a container. The short spelling is -v.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Package version. Show the installed wrapper name, package version and repository without a container. The short spelling is -v.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "host"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Package version",
            "doc": "Show the installed wrapper name, package version and repository without a container. The short spelling is -v.",
            "quantity": "one",
            "evidence": [
              "host"
            ]
          }
        ]
      }
    },
    {
      "id": "#compile",
      "class": "CommandLineTool",
      "label": "Preview the default command",
      "doc": "Print shell code for the default entry without running it. Inspect the generated mount and arguments locally. The preview may contain host paths.",
      "baseCommand": [
        "taf-kraken2",
        "--compile"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Print shell code for the default entry without running it. Inspect the generated mount and arguments locally. The preview may contain host paths."
        }
      },
      "taffish:coverage": {
        "basis": "Print shell code for the default entry without running it. Inspect the generated mount and arguments locally. The preview may contain host paths.",
        "inputs": "partial",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "partial",
        "results": "complete",
        "effects": "complete",
        "gaps": [
          {
            "area": "inputs",
            "key": "check-inputs",
            "impact": "review",
            "doc": "This preview uses no additional arguments. To inspect a particular call, append its arguments after --compile and inspect the generated shell."
          },
          {
            "area": "scenarios",
            "key": "check-scenarios",
            "impact": "review",
            "doc": "Previews of explicit command mode and backend-specific binds require a separate local compilation."
          }
        ]
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "host"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "preview",
            "label": "Preview the default command",
            "doc": "Print shell code for the default entry without running it. Inspect the generated mount and arguments locally. The preview may contain host paths.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Preview the default command. Print shell code for the default entry without running it. Inspect the generated mount and arguments locally. The preview may contain host paths.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "host"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Preview the default command",
            "doc": "Print shell code for the default entry without running it. Inspect the generated mount and arguments locally. The preview may contain host paths.",
            "quantity": "one",
            "evidence": [
              "host"
            ]
          }
        ]
      }
    },
    {
      "id": "#passhelp",
      "class": "CommandLineTool",
      "label": "Forward the help switch",
      "doc": "The separator bypasses launcher help and requests the classic usage text inside the container.",
      "baseCommand": [
        "taf-kraken2",
        "--",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "data",
          "doc": "The separator bypasses launcher help and requests the classic usage text inside the container."
        }
      },
      "taffish:coverage": {
        "basis": "The separator bypasses launcher help and requests the classic usage text inside the container.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Forward the help switch",
            "doc": "The separator bypasses launcher help and requests the classic usage text inside the container.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Forward the help switch. The separator bypasses launcher help and requests the classic usage text inside the container.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "classic"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stderr",
            "label": "Forward the help switch",
            "doc": "The separator bypasses launcher help and requests the classic usage text inside the container.",
            "quantity": "one",
            "evidence": [
              "classic"
            ]
          }
        ]
      }
    },
    {
      "id": "#passversion",
      "class": "CommandLineTool",
      "label": "Forward the version switch",
      "doc": "Read the native banner inside the container. Tag 2.17.2 still prints 2.17.1.",
      "baseCommand": [
        "taf-kraken2",
        "--",
        "--version"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Read the native banner inside the container. Tag 2.17.2 still prints 2.17.1."
        }
      },
      "taffish:coverage": {
        "basis": "Read the native banner inside the container. Tag 2.17.2 still prints 2.17.1.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Forward the version switch",
            "doc": "Read the native banner inside the container. Tag 2.17.2 still prints 2.17.1.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Forward the version switch. Read the native banner inside the container. Tag 2.17.2 still prints 2.17.1.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "classic"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Forward the version switch",
            "doc": "Read the native banner inside the container. Tag 2.17.2 still prints 2.17.1.",
            "quantity": "one",
            "evidence": [
              "classic"
            ]
          }
        ]
      }
    },
    {
      "id": "#classichelp",
      "class": "CommandLineTool",
      "label": "Classic classification options",
      "doc": "Read native input, output and report options on standard error.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "data",
          "doc": "Read native input, output and report options on standard error."
        }
      },
      "taffish:coverage": {
        "basis": "Read native input, output and report options on standard error.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Classic classification options",
            "doc": "Read native input, output and report options on standard error.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classic classification options. Read native input, output and report options on standard error.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "classic"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stderr",
            "label": "Classic classification options",
            "doc": "Read native input, output and report options on standard error.",
            "quantity": "one",
            "evidence": [
              "classic"
            ]
          }
        ]
      }
    },
    {
      "id": "#classicversion",
      "class": "CommandLineTool",
      "label": "Classic version",
      "doc": "Read the classic program banner. It says 2.17.1 despite the 2.17.2 source tag.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2",
        "--version"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Read the classic program banner. It says 2.17.1 despite the 2.17.2 source tag."
        }
      },
      "taffish:coverage": {
        "basis": "Read the classic program banner. It says 2.17.1 despite the 2.17.2 source tag.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Classic version",
            "doc": "Read the classic program banner. It says 2.17.1 despite the 2.17.2 source tag.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classic version. Read the classic program banner. It says 2.17.1 despite the 2.17.2 source tag.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "classic"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Classic version",
            "doc": "Read the classic program banner. It says 2.17.1 despite the 2.17.2 source tag.",
            "quantity": "one",
            "evidence": [
              "classic"
            ]
          }
        ]
      }
    },
    {
      "id": "#buildhelp",
      "class": "CommandLineTool",
      "label": "Database build help",
      "doc": "List the classic task selectors. Choose a separate local addition, build or cleanup task to change a project.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-build",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "data",
          "doc": "Review the classic database actions and dependencies before staging any resources. No database is built here."
        }
      },
      "taffish:coverage": {
        "basis": "Review the classic database actions and dependencies before staging any resources. No database is built here.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Database build help",
            "doc": "Review the classic database actions and dependencies before staging any resources. No database is built here.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Database build help. Review the classic database actions and dependencies before staging any resources. No database is built here.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "build"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stderr",
            "label": "Database build help",
            "doc": "Review the classic database actions and dependencies before staging any resources. No database is built here.",
            "quantity": "one",
            "evidence": [
              "build"
            ]
          }
        ]
      }
    },
    {
      "id": "#inspecthelp",
      "class": "CommandLineTool",
      "label": "Classic inspection help",
      "doc": "Show inspection options, not the contents of an index.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-inspect",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stderr": {
          "role": "data",
          "doc": "Show inspection options, not the contents of an index."
        }
      },
      "taffish:coverage": {
        "basis": "Show inspection options, not the contents of an index.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Classic inspection help",
            "doc": "Show inspection options, not the contents of an index.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Classic inspection help. Show inspection options, not the contents of an index.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "inspect"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stderr",
            "label": "Classic inspection help",
            "doc": "Show inspection options, not the contents of an index.",
            "quantity": "one",
            "evidence": [
              "inspect"
            ]
          }
        ]
      }
    },
    {
      "id": "#khelp",
      "class": "CommandLineTool",
      "label": "Find a k2 command",
      "doc": "List native commands. Some headings go to standard error, so read both streams.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "List native commands. Some headings go to standard error, so read both streams."
        },
        "stderr": {
          "role": "mixed",
          "doc": "Section headings and any errors."
        }
      },
      "taffish:coverage": {
        "basis": "List native commands. Some headings go to standard error, so read both streams.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Find a k2 command",
            "doc": "List native commands. Some headings go to standard error, so read both streams.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Find a k2 command. List native commands. Some headings go to standard error, so read both streams.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text",
              "headings"
            ],
            "evidence": [
              "modern"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Find a k2 command",
            "doc": "List native commands. Some headings go to standard error, so read both streams.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          },
          {
            "key": "headings",
            "kind": "stderr",
            "label": "Section headings",
            "doc": "Read alongside the help text.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          }
        ]
      }
    },
    {
      "id": "#kversion",
      "class": "CommandLineTool",
      "label": "Python driver version",
      "doc": "The upstream driver reports 2.17.1 for this build of tag 2.17.2.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "--version"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "The upstream driver reports 2.17.1 for this build of tag 2.17.2."
        }
      },
      "taffish:coverage": {
        "basis": "The upstream driver reports 2.17.1 for this build of tag 2.17.2.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Python driver version",
            "doc": "The upstream driver reports 2.17.1 for this build of tag 2.17.2.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Python driver version. The upstream driver reports 2.17.1 for this build of tag 2.17.2.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "modern"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Python driver version",
            "doc": "The upstream driver reports 2.17.1 for this build of tag 2.17.2.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          }
        ]
      }
    },
    {
      "id": "#classifyhelp",
      "class": "CommandLineTool",
      "label": "Read k2 classification help",
      "doc": "Review the native driver options, including choices not modeled in the single-database forms.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "classify",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Review the native driver options, including choices not modeled in the single-database forms."
        }
      },
      "taffish:coverage": {
        "basis": "Review the native driver options, including choices not modeled in the single-database forms.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Read k2 classification help",
            "doc": "Review the native driver options, including choices not modeled in the single-database forms.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Read k2 classification help. Review the native driver options, including choices not modeled in the single-database forms.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "modern"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Read k2 classification help",
            "doc": "Review the native driver options, including choices not modeled in the single-database forms.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          }
        ]
      }
    },
    {
      "id": "#indexhelp",
      "class": "CommandLineTool",
      "label": "Read k2 inspection help",
      "doc": "List options for examining an existing database. Does not open a database.",
      "baseCommand": [
        "taf-kraken2",
        "k2",
        "inspect",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "List options for examining an existing database. Does not open a database."
        }
      },
      "taffish:coverage": {
        "basis": "List options for examining an existing database. Does not open a database.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "upstream",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Read k2 inspection help",
            "doc": "List options for examining an existing database. Does not open a database.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Read k2 inspection help. List options for examining an existing database. Does not open a database.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "modern"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Read k2 inspection help",
            "doc": "List options for examining an existing database. Does not open a database.",
            "quantity": "one",
            "evidence": [
              "modern"
            ]
          }
        ]
      }
    },
    {
      "id": "#dbhelp",
      "class": "CommandLineTool",
      "label": "Storage helper help",
      "doc": "Find preparation, listing and verification commands.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Find preparation, listing and verification commands."
        }
      },
      "taffish:coverage": {
        "basis": "Find preparation, listing and verification commands.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Storage helper help",
            "doc": "Find preparation, listing and verification commands.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Storage helper help. Find preparation, listing and verification commands.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Storage helper help",
            "doc": "Find preparation, listing and verification commands.",
            "quantity": "one",
            "evidence": [
              "store"
            ]
          }
        ]
      }
    },
    {
      "id": "#dbversion",
      "class": "CommandLineTool",
      "label": "Storage helper version",
      "doc": "Read the packaged helper version, not the native classifier banner.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "--version"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Read the packaged helper version, not the native classifier banner."
        }
      },
      "taffish:coverage": {
        "basis": "Read the packaged helper version, not the native classifier banner.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Storage helper version",
            "doc": "Read the packaged helper version, not the native classifier banner.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Storage helper version. Read the packaged helper version, not the native classifier banner.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Storage helper version",
            "doc": "Read the packaged helper version, not the native classifier banner.",
            "quantity": "one",
            "evidence": [
              "store"
            ]
          }
        ]
      }
    },
    {
      "id": "#dbpreparehelp",
      "class": "CommandLineTool",
      "label": "Check kraken2-db prepare syntax",
      "doc": "Show the required arguments for prepare without opening a recipe or making a change.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "prepare",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Show the required arguments for prepare without opening a recipe or making a change."
        }
      },
      "taffish:coverage": {
        "basis": "Show the required arguments for prepare without opening a recipe or making a change.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Check kraken2-db prepare syntax",
            "doc": "Show the required arguments for prepare without opening a recipe or making a change.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Check kraken2-db prepare syntax. Show the required arguments for prepare without opening a recipe or making a change.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Check kraken2-db prepare syntax",
            "doc": "Show the required arguments for prepare without opening a recipe or making a change.",
            "quantity": "one",
            "evidence": [
              "store"
            ]
          }
        ]
      }
    },
    {
      "id": "#dblisthelp",
      "class": "CommandLineTool",
      "label": "Check kraken2-db list syntax",
      "doc": "Show the required arguments for list without opening a recipe or making a change.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "list",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Show the required arguments for list without opening a recipe or making a change."
        }
      },
      "taffish:coverage": {
        "basis": "Show the required arguments for list without opening a recipe or making a change.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Check kraken2-db list syntax",
            "doc": "Show the required arguments for list without opening a recipe or making a change.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Check kraken2-db list syntax. Show the required arguments for list without opening a recipe or making a change.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Check kraken2-db list syntax",
            "doc": "Show the required arguments for list without opening a recipe or making a change.",
            "quantity": "one",
            "evidence": [
              "store"
            ]
          }
        ]
      }
    },
    {
      "id": "#dbverifyhelp",
      "class": "CommandLineTool",
      "label": "Check kraken2-db verify syntax",
      "doc": "Show the required arguments for verify without opening a recipe or making a change.",
      "baseCommand": [
        "taf-kraken2",
        "kraken2-db",
        "verify",
        "--help"
      ],
      "inputs": [],
      "outputs": [],
      "taffish:streams": {
        "stdout": {
          "role": "data",
          "doc": "Show the required arguments for verify without opening a recipe or making a change."
        }
      },
      "taffish:coverage": {
        "basis": "Show the required arguments for verify without opening a recipe or making a change.",
        "inputs": "complete",
        "outputs": "complete",
        "bindings": "complete",
        "rules": "complete",
        "scenarios": "complete",
        "results": "complete",
        "effects": "complete"
      },
      "taffish:form": {
        "entry": {
          "origin": "taffish-wrapper",
          "dispatch": "program"
        },
        "scenarios": [
          {
            "key": "show",
            "level": "basic",
            "kind": "query",
            "label": "Check kraken2-db verify syntax",
            "doc": "Show the required arguments for verify without opening a recipe or making a change.",
            "context": {
              "stdin": "unused"
            },
            "interaction": {
              "requires": [],
              "doc": "This foreground command does not prompt or open a window."
            },
            "inputScope": "closed",
            "inputs": [],
            "common": [],
            "examples": [
              {
                "key": "example",
                "completeness": "complete",
                "doc": "Check kraken2-db verify syntax. Show the required arguments for verify without opening a recipe or making a change.",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "text"
            ],
            "evidence": [
              "store"
            ]
          }
        ],
        "results": [
          {
            "key": "text",
            "kind": "stdout",
            "label": "Check kraken2-db verify syntax",
            "doc": "Show the required arguments for verify without opening a recipe or making a change.",
            "quantity": "one",
            "evidence": [
              "store"
            ]
          }
        ]
      }
    }
  ]
}
