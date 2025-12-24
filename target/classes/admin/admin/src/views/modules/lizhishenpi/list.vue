<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
						<label class="item-label">员工姓名</label>
						<el-input v-model="searchForm.xingming" placeholder="员工姓名" @keydown.enter.native="search()" clearable></el-input>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">部门</label>
						<el-select clearable v-model="searchForm.bumen" placeholder="请选择部门">
							<el-option v-for="(item,index) in bumenOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">离职类型</label>
						<el-select clearable v-model="searchForm.lizhiType" placeholder="请选择离职类型">
							<el-option v-for="(item,index) in lizhiTypeOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">审批状态</label>
						<el-select clearable v-model="searchForm.approvalStatus" placeholder="请选择审批状态">
							<el-option v-for="(item,index) in approvalStatusOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('lizhishenpi','查看')" :data="dataList" v-loading="dataListLoading">
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="yuangonggonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="lizhiType" label="离职类型"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="approvalStatus" label="审批状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.approvalStatus=='待审批'" type="info">待审批</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='已通过'" type="success">已通过</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='已驳回'" type="danger">已驳回</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="applyDate" label="申请日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="planLizhiDate" label="计划离职日期"></el-table-column>
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('lizhishenpi','查看')" type="success" size="small" @click="viewHandler(scope.row.id)">查看详情</el-button>
							<el-button v-if="isAuth('lizhishenpi','审批') && scope.row.approvalStatus=='待审批' && canApprove(scope.row)" type="primary" size="small" @click="approveHandler(scope.row.id)">审批</el-button>
						</template>
					</el-table-column>
				</el-table>
			</div>
			<el-pagination @size-change="sizeChangeHandle" @current-change="currentChangeHandle" :current-page="pageIndex" background
				:page-sizes="[10, 50, 100, 200]" :page-size="pageSize" :layout="layouts.join()" :total="totalPage" prev-text="< " next-text="> "
				:hide-on-single-page="true" :style='{"width":"100%","padding":"0","margin":"20px 0 0","whiteSpace":"nowrap","color":"#333","fontWeight":"500"}'></el-pagination>
		</template>
	</div>
</template>
<script>
export default {
	data() {
		return {
			searchForm: { key: "" },
			dataList: [],
			pageIndex: 1,
			pageSize: 10,
			totalPage: 0,
			dataListLoading: false,
			showFlag: true,
			bumenOptions: [],
			lizhiTypeOptions: ["主动离职", "辞退", "合同到期", "试用期不通过"],
			approvalStatusOptions: ["待审批", "已通过", "已驳回"],
			layouts: ["total","prev","pager","next","sizes","jumper"],
		};
	},
	created() {
		this.init();
		this.getDataList();
	},
	methods: {
		init() {
			this.getBumenList();
		},
		getBumenList() {
			this.$http({ url: "bumen/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.bumenOptions = [...new Set(data.data.map(item => item.bumen))];
				}
			});
		},
		search() {
			this.pageIndex = 1;
			this.getDataList();
		},
		getDataList() {
			this.dataListLoading = true;
			let params = { page: this.pageIndex, limit: this.pageSize, sort: 'id', order: 'desc' };
			if(this.searchForm.xingming) params['xingming'] = this.searchForm.xingming;
			if(this.searchForm.bumen) params['bumen'] = this.searchForm.bumen;
			if(this.searchForm.lizhiType) params['lizhiType'] = this.searchForm.lizhiType;
			if(this.searchForm.approvalStatus) params['approvalStatus'] = this.searchForm.approvalStatus;
			this.$http({ url: "lizhishenqing/shenpi/page", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.dataList = data.data.list || [];
					this.totalPage = data.data.total || 0;
				} else {
					this.dataList = [];
					this.totalPage = 0;
				}
				this.dataListLoading = false;
			});
		},
		sizeChangeHandle(val) {
			this.pageSize = val;
			this.pageIndex = 1;
			this.getDataList();
		},
		currentChangeHandle(val) {
			this.pageIndex = val;
			this.getDataList();
		},
		viewHandler(id) {
			this.$router.push({ path: '/lizhishenqing', query: { id: id, type: 'info' } });
		},
		approveHandler(id) {
			this.$prompt('请输入审批意见', '离职审批', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				inputType: 'textarea',
				inputPlaceholder: '审批意见（可选）'
			}).then(({ value }) => {
				this.$prompt('请选择审批结果', '审批结果', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					inputType: 'radio',
					inputOptions: {
						'通过': '通过',
						'驳回': '驳回'
					},
					inputValidator: (val) => {
						if (!val) {
							return '请选择审批结果';
						}
					}
				}).then(({ value: result }) => {
					this.$http({
						url: 'lizhishenqing/shenpi/approve',
						method: 'post',
						data: {
							lizhiId: id,
							shenpiJieguo: result,
							shenpiYijian: value || ''
						}
					}).then(({ data }) => {
						if (data && data.code === 0) {
							this.$message.success('审批成功');
							this.getDataList();
						} else {
							this.$message.error(data.msg || '审批失败');
						}
					});
				});
			});
		},
		canApprove(row) {
			let role = this.$storage.get('role');
			let bumen = this.$storage.get('bumen');
			if (role === '管理员') {
				return true;
			} else if (role === '普管') {
				return !bumen || bumen === row.bumen;
			}
			return false;
		}
	}
};
</script>
<style scoped>
.item-label { margin: 0 10px 0 0; color: #374254; display: inline-block; lineHeight: 40px; fontSize: 14px; fontWeight: 600; height: 40px; }
</style>

