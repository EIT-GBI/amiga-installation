# amiga-installation

Installs `amiga` into a local `.venv` using `uv`.

# HOW TO INSTALL

Clone the repo if needed:

```bash
git clone git@github.com:EIT-GBI/amiga-installation.git
cd amiga-installation
```

Then run:

```bash
./install_amiga.sh
```

The script installs `uv` if missing, then runs `uv sync --frozen --python 3.12` against the repo's `pyproject.toml` / `uv.lock`.

## After install

```bash
source .venv/bin/activate
# or
uv run amiga --help
```

## Check installation

To check that the installation worked, you can run the command below. Then check the outputs in `test_data/amiga/data/` and `test_data/amiga/figures/` to see if the data was processed and the plots were generated correctly.

```bash
bash test_amiga.sh
```

# HOW TO RUN

## 1. Prepare the data files for AMIGA using the `prepare_amiga_data.py` script. 

AMIGA expects the data in a specific format, so this script takes care of the necessary transformations. If you have a folder with multiple files and want to process all of them, you can run it like this:

```bash
python prepare_amiga_data.py --input_folder path/to/your/plate_reader_output_folder/
```

If you want to process a single file from a folder of many, you can specify the file name:

```bash
python prepare_amiga_data.py --input_file path/to/your/plate_reader_output_folder/your_file.csv
```
This outputs .tsv files in a newly created `data/` folder, which is one-up from your input folder. You can then use these .tsv files as input for AMIGA.


## 2. Run AMIGA

Once you have the data prepared, you can run AMIGA using the `amiga` command. Like in the previous step, you can specify either a folder or a single file. To process all .tsv files in a folder, use:

```bash
amiga fit -i path/to/your/data/
```
To process a single .tsv file, use:

```bash
amiga fit -i path/to/your/data/your_file.tsv
```
This does the fancy curve fitting of the data. If you want to see plots of the fitted curves do:

```bash
amiga summarize -i path/to/your/data/
```
Or for a single file:

```bash
amiga summarize -i path/to/your/data/your_file.tsv --plot
``` 
