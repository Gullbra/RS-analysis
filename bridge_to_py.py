from pathlib import Path
from typing import Callable
import matlab.engine
from contextlib import contextmanager
import tempfile


@contextmanager
def matlab_engine():
  """
  This is here to prevent memory leaks when the matlab engine is started but never exited. 
  It should be started in the if __name__ == "__main__" block.

  Example:
  ```
  if __name__ == "__main__":
    with matlab_engine() as eng:
      function_calling_matlab_function(eng)
  ```
  """
  print("Starting Matlab engine...")
  eng = matlab.engine.start_matlab()
  print("Matlab engine running!")
  try:
    # This sets the Matlab engine to use this folder as its working directory, nomatter what entry point the python environment has.
    eng.addpath(str(Path(__file__).parent), nargout=0)
    yield eng
  finally:
    eng.quit()


def run_rs_analysis_on_img(eng: matlab.engine.MatlabEngine, path_to_img: Path, verbose=False):
  result = eng.RS(str(path_to_img.resolve()), nargout=9)

  if verbose:
    print(f"RSAnalysis result: {result}")

  return result


PLOT_STEPS = 100
def compute_and_plot(
  eng: matlab.engine.MatlabEngine,
  path_to_img: Path,
  embed_fn: Callable[[Path, Path, float], None],
):
  results = []
  with tempfile.NamedTemporaryFile(suffix=".png", delete=False) as f:
    temp_stego = Path(f.name)

  try:
    for step in range(PLOT_STEPS + 1):
      threshold = step / PLOT_STEPS
    
      try:
        embed_fn(path_to_img, temp_stego, threshold)
      except ValueError:
        continue

      rs_values = eng.RS(str(temp_stego.resolve()), nargout=9)
      results.append((threshold, rs_values))
  finally:
    temp_stego.unlink(missing_ok=True)

  # print(results[:10])
  # plot(results)


if __name__ == "__main__":
  with matlab_engine() as eng:
    run_rs_analysis_on_img(
      eng, 
      Path("C:/Users/Martin/Documents/Studier/26 1-VT/kex/CodeBase/steganalysis/rs_analysis/Images/1_stego.png"),
      True
    )
    pass
