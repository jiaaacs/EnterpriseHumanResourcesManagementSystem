<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">交接状态</label>
						<el-select clearable v-model="searchForm.jiaojieStatus" placeholder="请选择交接状态">
							<el-option v-for="(item,index) in jiaojieStatusOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('lizhijiaojie','查看')" :data="dataList" v-loading="dataListLoading">
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuangonggonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="zhiwei" label="职位"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="jiaojieContent" label="交接内容" show-overflow-tooltip></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="jiaojieRen" label="交接接收人"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="jiaojieDate" label="交接日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="jiaojieStatus" label="交接状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.jiaojieStatus=='未完成'" type="warning">未完成</el-tag>
							<el-tag v-if="scope.row.jiaojieStatus=='已完成'" type="success">已完成</el-tag>
						</template>
					</el-table-column>
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('lizhijiaojie','查看')" type="success" size="small" @click="viewHandler(scope.row.id)">查看详情</el-button>
							<el-button v-if="isAuth('lizhijiaojie','修改') && scope.row.jiaojieStatus=='未完成' && canComplete(scope.row)" type="warning" size="small" @click="completeHandler(scope.row.id)">标记完成</el-button>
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
			jiaojieStatusOptions: ["未完成", "已完成"],
			layouts: ["total","prev","pager","next","sizes","jumper"],
		};
	},
	created() {
		this.getDataList();
	},
	methods: {
		search() {
			this.pageIndex = 1;
			this.getDataList();
		},
		getDataList() {
			this.dataListLoading = true;
			let params = { page: this.pageIndex, limit: this.pageSize, sort: 'id', order: 'desc' };
			if(this.searchForm.jiaojieStatus) params['jiaojieStatus'] = this.searchForm.jiaojieStatus;
			this.$http({ url: "lizhishenqing/jiaojie/page", method: "get", params: params }).then(({ data }) => {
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
			this.$http({ url: `lizhishenqing/jiaojie/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.$alert(JSON.stringify(data.data, null, 2), "交接详情", { confirmButtonText: "确定" });
				}
			});
		},
		completeHandler(id) {
			this.$prompt('请输入交接接收人和交接内容', '标记交接完成', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				inputPlaceholder: '交接接收人',
				inputValidator: (value) => {
					if (!value) {
						return '交接接收人不能为空';
					}
				}
			}).then(({ value }) => {
				this.$prompt('请输入交接内容', '交接内容', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					inputType: 'textarea',
					inputPlaceholder: '交接内容'
				}).then(({ value: content }) => {
					this.$http({ url: `lizhishenqing/jiaojie/complete/${id}`, method: "post", data: { jiaojieRen: value, jiaojieContent: content } }).then(({ data }) => {
						if (data && data.code === 0) {
							this.$message.success("操作成功");
							this.getDataList();
						} else {
							this.$message.error(data.msg);
						}
					});
				});
			});
		},
		canComplete(row) {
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

