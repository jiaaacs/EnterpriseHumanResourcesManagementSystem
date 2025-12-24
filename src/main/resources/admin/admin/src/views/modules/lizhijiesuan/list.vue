<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">社保清算状态</label>
						<el-select clearable v-model="searchForm.shebaoClearStatus" placeholder="请选择状态">
							<el-option label="未清算" value="未清算"></el-option>
							<el-option label="已清算" value="已清算"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">公积金清算状态</label>
						<el-select clearable v-model="searchForm.gongjijinClearStatus" placeholder="请选择状态">
							<el-option label="未清算" value="未清算"></el-option>
							<el-option label="已清算" value="已清算"></el-option>
						</el-select>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('lizhijiesuan','查看')" :data="dataList" v-loading="dataListLoading">
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuangonggonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="lastSalary" label="最后一次应发工资"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="butieJine" label="补贴金额"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="koukuanJine" label="扣款金额"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="finalSalary" label="最终结算工资"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="shebaoClearStatus" label="社保清算状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.shebaoClearStatus=='未清算'" type="warning">未清算</el-tag>
							<el-tag v-if="scope.row.shebaoClearStatus=='已清算'" type="success">已清算</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="gongjijinClearStatus" label="公积金清算状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.gongjijinClearStatus=='未清算'" type="warning">未清算</el-tag>
							<el-tag v-if="scope.row.gongjijinClearStatus=='已清算'" type="success">已清算</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="clearDate" label="结算完成日期"></el-table-column>
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('lizhijiesuan','查看')" type="success" size="small" @click="viewHandler(scope.row.id)">查看详情</el-button>
							<el-button v-if="isAuth('lizhijiesuan','修改') && canExecute(scope.row)" type="primary" size="small" @click="executeHandler(scope.row.id)">执行结算</el-button>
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
			if(this.searchForm.shebaoClearStatus) params['shebaoClearStatus'] = this.searchForm.shebaoClearStatus;
			if(this.searchForm.gongjijinClearStatus) params['gongjijinClearStatus'] = this.searchForm.gongjijinClearStatus;
			this.$http({ url: "lizhishenqing/jiesuan/page", method: "get", params: params }).then(({ data }) => {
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
			this.$http({ url: `lizhishenqing/jiesuan/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.$alert(JSON.stringify(data.data, null, 2), "结算详情", { confirmButtonText: "确定" });
				}
			});
		},
		executeHandler(id) {
			this.$prompt('请输入结算信息', '执行结算', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				inputPlaceholder: '最后一次应发工资',
				inputValidator: (value) => {
					if (!value) {
						return '最后一次应发工资不能为空';
					}
				}
			}).then(({ value }) => {
				this.$http({ url: `lizhishenqing/jiesuan/execute/${id}`, method: "post", data: { lastSalary: value } }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("操作成功");
						this.getDataList();
					} else {
						this.$message.error(data.msg);
					}
				});
			});
		},
		canExecute(row) {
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

