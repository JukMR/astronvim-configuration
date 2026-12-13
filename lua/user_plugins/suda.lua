return {
  "lambdalisue/suda.vim",
  -- Only needed for :SudaWrite/:SudaRead on root-owned files; don't pay its
  -- startup cost on every launch.
  cmd = { "SudaRead", "SudaWrite" },
}
