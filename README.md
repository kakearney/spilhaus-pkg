
# spilhaus: Matlab-based Spilhaus map projection utilities


This toolbox provides projection and plotting utilities to allow one to plot geographic data to a Spilhaus map projection.  The Spilhaus projection is a somewhat obscure ocean-centric projection developed in 1942 and popularized via social media around 2018.  This projection presents the world's oceans as a single connected body of water.

The inspiration for this function came from the ArcGIS implementation of this projection, as documented in the "The Spilhaus World Ocean Map in a Square" [storymap](https://storymaps.arcgis.com/stories/756bcae18d304a1eac140f19f4d5cb3d).  My implementation is not perfectly identical to that one, but it is pretty close.

## Getting started

### Prerequisites

This function uses syntax introduced in Matlab R2019b.  

Some features also require the Mapping Toolbox (for the polyxpoly function, called by spilhaus.m with addpoints=line option).  There are alternatives out there for this calculation and I may soon replace that dependency but for now it stands.  The examples also rely on some Mapping Toolbox functions.

### Downloading and installation

This code can be downloaded from [Github](https://github.com/kakearney/spilhaus-pkg/) or the [MatlabCentral File Exchange]().  The File Exchange entry is updated daily from the GitHub repository.

The code also relies on two external packages that must also be installed:

- [adamssquare2.m](https://github.com/kakearney/adamssquare2-pkg)
- [Rotated grid transform](https://www.mathworks.com/matlabcentral/fileexchange/43435)

## Package contents, syntax, and description

The following functions are included in this package.  See function headers and examples for further details of use.

`[x,y] = spilhaus(lat, lon)` projects points at latitude `lat` and longitude `lon` to Spilhaus coordinates `x` and `y`

`spilhausgrid` adds meridian (longitude) and parallel (latitude) grid lines to a Spilhaus-projected map

`spilhauszoom` sets axis limits and data aspect ratio of an axis to show the primary enclosed-ocean polygon region of a Spilhaus map

`p = spilhausoceanpolygon(mode)` returns a polyshape object `p` holding the enclosed-ocean polygon plus a small buffer distance, or the inverse polygon where this region is a hole in a bounding box encompassing potential coordinates returned from `spilhaus`.


## Examples

See the example folder for example Matlab live scripts, including:

***Example 1: Plot coastlines with Tissot's indicatrices***


This example recreates the image used for this function's MatlabCentral File Exchange entry. It shows world coastlines with Tissot's indicatrices, i.e., equal-area circles that displays the local distortion of this projection.

![Example 1](images/spilhaus_coast_tissot.png)

***Example 2: Plot gridded ocean data***


Plotting gridded data can be complicated given the unusual boundaries of this projection.  This example walks through a few techniques for accomplishing this task.

![Example 2](images/spilhaus_gridded_topo.png)

## Contributions


Community contributions to this package are welcome!

To report bugs, please submit [an issue](https://github.com/kakearney/spilhaus-pkg/issues) on GitHub and include:

  - your operating system
  - your version of Matlab and all relevant toolboxes (type `ver` at the Matlab command line to get this info)
  - code/data to reproduce the error or buggy behavior, and the full text of any error messages received

Please also feel free to submit enhancement requests, or to send pull requests (via GitHub) for bug fixes or new features.

I do monitor the MatlabCentral FileExchange entry for any issues raised in the comments, but would prefer to track issues on GitHub.