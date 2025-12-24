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
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
						<label class="item-label">离职原因</label>
						<el-input v-model="searchForm.lizhiReason" placeholder="离职原因" clearable></el-input>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">审批状态</label>
						<el-select clearable v-model="searchForm.approvalStatus" placeholder="请选择审批状态">
							<el-option v-for="(item,index) in approvalStatusOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>

				<el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
					<el-button class="add" v-if="isAuth('lizhishenqing','新增')" type="success" @click="addOrUpdateHandler()">新增离职申请</el-button>
					<el-button class="del" v-if="isAuth('lizhishenqing','删除')" :disabled="dataListSelections.length?false:true" type="danger" @click="deleteHandler()">删除</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('lizhishenqing','查看')" :data="dataList" v-loading="dataListLoading" @selection-change="selectionChangeHandler">
					<el-table-column :resizable='true' type="selection" align="center" width="50"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="yuangonggonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="zhiwei" label="职位"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="lizhiType" label="离职类型"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="lizhiReason" label="离职原因" show-overflow-tooltip></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="applyDate" label="申请日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="planLizhiDate" label="计划离职日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="approvalStatus" label="审批状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.approvalStatus=='待审批'" type="info">待审批</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='已通过'" type="success">已通过</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='已驳回'" type="danger">已驳回</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="handoverStatus" label="交接状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.handoverStatus=='未交接'" type="warning">未交接</el-tag>
							<el-tag v-else-if="scope.row.handoverStatus=='已交接'" type="success">已交接</el-tag>
							<span v-else>{{ scope.row.handoverStatus || '未交接' }}</span>
						</template>
					</el-table-column>
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('lizhishenqing','查看')" type="success" size="small" @click="addOrUpdateHandler(scope.row.id,'info')">查看详情</el-button>
							<el-button class="edit" v-if="isAuth('lizhishenqing','修改') && scope.row.approvalStatus=='待审批' && canEdit(scope.row)" type="success" size="small" @click="addOrUpdateHandler(scope.row.id)">编辑</el-button>
							<el-button v-if="isAuth('lizhishenqing','审批') && scope.row.approvalStatus=='待审批' && canApprove(scope.row)" type="primary" size="small" @click="approveHandler(scope.row.id)">审批</el-button>
							<el-button v-if="isAuth('lizhishenqing','删除') && canDelete(scope.row)" type="danger" size="small" @click="deleteHandler(scope.row.id)">删除</el-button>
						</template>
					</el-table-column>
				</el-table>
			</div>
			<el-pagination @size-change="sizeChangeHandle" @current-change="currentChangeHandle" :current-page="pageIndex" background
				:page-sizes="[10, 50, 100, 200]" :page-size="pageSize" :layout="layouts.join()" :total="totalPage" prev-text="< " next-text="> "
				:hide-on-single-page="true" :style='{"width":"100%","padding":"0","margin":"20px 0 0","whiteSpace":"nowrap","color":"#333","fontWeight":"500"}'></el-pagination>
		</template>
		<add-or-update v-if="addOrUpdateFlag" :parent="this" ref="addOrUpdate"></add-or-update>
		<approve-dialog v-if="approveDialogVisible" :parent="this" ref="approveDialog"></approve-dialog>
	</div>
</template>
<script>
import AddOrUpdate from "./add-or-update";
import ApproveDialog from "./approve-dialog";
export default {
	data() {
		return {
			searchForm: { key: "" },
			dataList: [],
			pageIndex: 1,
			pageSize: 10,
			totalPage: 0,
			dataListLoading: false,
			dataListSelections: [],
			showFlag: true,
			addOrUpdateFlag: false,
			approveDialogVisible: false,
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
	components: { AddOrUpdate, ApproveDialog },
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
			if(this.searchForm.lizhiReason) params['lizhiReason'] = this.searchForm.lizhiReason;
			if(this.searchForm.approvalStatus) params['approvalStatus'] = this.searchForm.approvalStatus;
			this.$http({ url: "lizhishenqing/page", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.dataList = data.data.list;
					this.totalPage = data.data.total;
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
		selectionChangeHandler(val) {
			this.dataListSelections = val;
		},
		addOrUpdateHandler(id, type) {
			this.showFlag = false;
			this.addOrUpdateFlag = true;
			this.$nextTick(() => {
				this.$refs.addOrUpdate.init(id, type || 'else');
			});
		},
		deleteHandler(id) {
			let ids = id ? [id] : this.dataListSelections.map(item => item.id);
			this.$confirm(`确定删除选中的${ids.length}条数据?`, "提示", {
				confirmButtonText: "确定", cancelButtonText: "取消", type: "warning"
			}).then(() => {
				this.$http({ url: "lizhishenqing/delete", method: "post", data: ids }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("操作成功");
						this.getDataList();
					} else {
						this.$message.error(data.msg);
					}
				});
			});
		},
		approveHandler(id) {
			this.approveDialogVisible = true;
			this.$nextTick(() => {
				this.$refs.approveDialog.init(id);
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
		},
		canEdit(row) {
			let role = this.$storage.get('role');
			let bumen = this.$storage.get('bumen');
			let tableName = this.$storage.get('tableName');
			let userId = this.$storage.get('userId');
			
			// 员工只能修改自己的待审批申请
			if (tableName === 'yuangong' && userId) {
				return row.yuangongId === userId;
			}
			// 管理员可以修改所有
			if (role === '管理员') {
				return true;
			}
			// 普通管理员只能修改本部门的
			if (role === '普管') {
				return !bumen || bumen === row.bumen;
			}
			return false;
		},
		canDelete(row) {
			let role = this.$storage.get('role');
			let bumen = this.$storage.get('bumen');
			
			// 只有管理员和普通管理员可以删除
			if (role === '管理员') {
				return true;
			}
			// 普通管理员只能删除本部门的
			if (role === '普管') {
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

