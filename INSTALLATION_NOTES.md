# SHAPY Installation Notes

This document contains notes about the installation process and any issues encountered.

## Installation Status

### Completed Steps

1. ✅ Virtual environment created at `.venv/shapy`
2. ✅ PYTHONPATH configured to include `attributes/` directory
3. ✅ Base requirements installed (with some compatibility notes below)
4. ✅ Attributes package installed
5. ✅ Data directory structure created
6. ✅ Windows installation and activation scripts created

### Package Installation Notes

#### Successfully Installed
- Most core packages (numpy, scipy, matplotlib, etc.)
- PyTorch 2.9.1 (newer version, original requirement was 1.7.1)
- pytorch-lightning
- smplx
- pyrender
- torchmetrics
- nflows
- And many other dependencies

#### Compatibility Issues

**Python Version**: The installation was performed with Python 3.12.3, but the original requirements specify Python 3.8. Some packages may have compatibility issues:

1. **chumpy==0.70**: Failed to build due to build system issues with Python 3.12
2. **matplotlib==3.3.3**: Failed to build due to deprecated APIs in Python 3.12
3. **jpeg4py, kornia, torchgeometry**: Not yet installed (may need manual installation)
4. **sklearn==0.0**: This is a placeholder package, scikit-learn is installed instead

**Recommendation**: For best compatibility, use Python 3.8 as specified in the original INSTALL.md. However, the installation should work with Python 3.12 for most use cases.

#### CUDA Requirements

**mesh-mesh-intersection package**: This package requires CUDA to compile. The installation will fail if:
- CUDA is not installed
- CUDA_HOME environment variable is not set

To install this package:
1. Install CUDA toolkit
2. Set CUDA_HOME environment variable to your CUDA installation directory
3. Run: `cd mesh-mesh-intersection && python setup.py install`

## Windows Scripts

Two sets of scripts are provided for Windows:

### PowerShell Scripts (Recommended)
- `install.ps1`: Full installation script
- `activate.ps1`: Environment activation script

### Batch Scripts
- `install.bat`: Full installation script (CMD compatible)
- `activate.bat`: Environment activation script (CMD compatible)

## Next Steps

1. **Download SMPL-X Models**:
   - Visit https://smpl-x.is.tue.mpg.de/
   - Download the SMPL-X model files
   - Place them in `data/body_models/smplx/`:
     - `SMPLX_NEUTRAL.npz`
     - `SMPLX_FEMALE.npz`
     - `SMPLX_MALE.npz`
   - Optionally download SMPL models to `data/body_models/smpl/`

2. **Download SHAPY Data**:
   - Option 1: Visit https://shapy.is.tue.mpg.de/ and download `shapy_data.zip`
     - Extract it in the `data/` folder
   - Option 2: Run `data/download_data.sh` (requires SHAPY website credentials)
     - Note: This is a bash script, you may need WSL or Git Bash on Windows

3. **Activate Environment**:
   - PowerShell: `.venv\shapy\Scripts\Activate.ps1`
   - CMD: `.venv\shapy\Scripts\activate.bat`
   - Or use the provided `activate.ps1` / `activate.bat` scripts

## Troubleshooting

### Long Path Issues
If you encounter "No such file or directory" errors during package installation, you may need to enable Windows Long Path support:
- See: https://pip.pypa.io/warnings/enable-long-paths

### CUDA Issues
If mesh-mesh-intersection fails to install:
- Verify CUDA is installed: `nvcc --version`
- Set CUDA_HOME: `set CUDA_HOME=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.x` (adjust version)
- Ensure CUDA version is compatible with your PyTorch installation

### Missing Packages
If certain packages are missing:
- Try installing them individually: `pip install <package-name>`
- Check if newer versions are available that work with Python 3.12
- Consider using Python 3.8 for full compatibility

## Environment Variables

The following environment variables should be set when using SHAPY:

- `PYTHONPATH`: Should include the `attributes/` directory path
- `CUDA_SAMPLES_INC`: Required for mesh-mesh-intersection (set to `mesh-mesh-intersection/include`)
- `CUDA_HOME`: Required for compiling CUDA extensions (if using CUDA)

The activation scripts (`activate.ps1` and `activate.bat`) automatically set `PYTHONPATH`.

