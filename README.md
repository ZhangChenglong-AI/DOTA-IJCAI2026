# DOTA-IJCAI2026

This is the MATLAB implementation of **Dual-Topology Learning with Adaptive Anchors for Multi-View Clustering**.

DOTA jointly optimizes the sample-anchor bipartite graph and the anchor-anchor topology, and uses adaptive view weights to improve multi-view clustering performance.

## Usage

Run the demo in MATLAB:

```matlab
Run_DOTA
```

By default, the script runs on `100leaves_Anchor.mat`. The repository also provides `COIL100_Anchor.mat` as another demo dataset.

To run COIL100, change the dataset name and parameters in `Run_DOTA.m`:

```matlab
dataName = 'COIL100_Anchor';
lambda = 1e-3;
beta = 1e-2;
```

Note: influenced by MATLAB versions and the initialization of K-means, the clustering results may have slight deviations from those reported in the paper.

## Citation

If you find this code useful, please cite:

```bibtex
@inproceedings{zhang2026dualtopology,
  title     = {Dual-topology learning with adaptive anchors for multi-view clustering},
  author    = {Zhang, Chenglong and Zhang, Chao and Zhang, Junhao and Guan, Junyi and Zhou, Xianzhong and Wang, Bo and Li, Huaxiong},
  booktitle = {Proceedings of the International Joint Conference on Artificial Intelligence},
  pages     = {5297--5305},
  year      = {2026}
}
```

## Contact

If you have any questions, please contact:

- Chenglong Zhang: `clzhang123@163.com`
- Chao Zhang: `czhang@nju.edu.cn`
