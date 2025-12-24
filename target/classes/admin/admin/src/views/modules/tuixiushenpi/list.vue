<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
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
					:border='true' :data="dataList" v-loading="dataListLoading">
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuangonggonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="retirementType" label="退休类型"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="retirementDate" label="退休日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="approvalStatus" label="审批状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.approvalStatus=='待审批'" type="info">待审批</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='审批中'" type="warning">审批中</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='已通过'" type="success">已通过</el-tag>
							<el-tag v-if="scope.row.approvalStatus=='已驳回'" type="danger">已驳回</el-tag>
						</template>
					</el-table-column>
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" type="success" @click="viewDetail(scope.row.id)">查看详情</el-button>
							<el-button v-if="canApprove(scope.row)" type="primary" @click="approveDialog(scope.row)">审批</el-button>
						</template>
					</el-table-column>
				</el-table>
			</div>
			<el-pagination @size-change="sizeChangeHandle" @current-change="currentChangeHandle" :current-page="pageIndex" background
				:page-sizes="[10, 50, 100, 200]" :page-size="pageSize" :layout="layouts.join()" :total="totalPage" prev-text="< " next-text="> "
				:hide-on-single-page="true" :style='{"width":"100%","padding":"0","margin":"20px 0 0","whiteSpace":"nowrap","color":"#333","fontWeight":"500"}'></el-pagination>
		</template>

		<el-dialog title="审批操作" :visible.sync="approveVisiable" width="50%">
			<el-form ref="approveForm" :model="approveForm" label-width="100px">
				<el-form-item label="审批结果">
					<el-radio-group v-model="approveForm.shenpiJieguo">
						<el-radio label="通过">通过</el-radio>
						<el-radio label="驳回">驳回</el-radio>
					</el-radio-group>
				</el-form-item>
				<el-form-item label="审批意见">
					<el-input type="textarea" :rows="4" v-model="approveForm.shenpiYijian" placeholder="请输入审批意见"></el-input>
				</el-form-item>
			</el-form>
			<span slot="footer" class="dialog-footer">
				<el-button @click="approveVisiable=false">取 消</el-button>
				<el-button type="primary" @click="approveHandler">确 定</el-button>
			</span>
		</el-dialog>
	</div>
</template>
<script>
export default {
	data() {
		return {
			searchForm: {},
			dataList: [],
			pageIndex: 1,
			pageSize: 10,
			totalPage: 0,
			dataListLoading: false,
			showFlag: true,
			approveVisiable: false,
			approveForm: { tuixiuId: null, shenpiJieguo: '通过', shenpiYijian: '' },
			approvalStatusOptions: ["待审批", "审批中", "已通过", "已驳回"],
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
			if(this.searchForm.approvalStatus) params['approvalStatus'] = this.searchForm.approvalStatus;
			this.$http({ url: "tuixiuxinxi/page", method: "get", params: params }).then(({ data }) => {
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
		viewDetail(id) {
			this.$router.push({ path: '/tuixiuxinxi', query: { id: id, type: 'info' } });
		},
		canApprove(row) {
			let role = this.$storage.get('role');
			let bumen = this.$storage.get('bumen');
			// 管理员可以审批所有，普通管理员只能审批本部门的
			if (role === '管理员') {
				return row.approvalStatus === '审批中';
			} else if (role === '普管') {
				return row.approvalStatus === '审批中' && (!bumen || bumen === row.bumen);
			}
			return false;
		},
		approveDialog(row) {
			this.approveForm.tuixiuId = row.id;
			this.approveForm.shenpiJieguo = '通过';
			this.approveForm.shenpiYijian = '';
			this.approveVisiable = true;
		},
		approveHandler() {
			if (!this.approveForm.shenpiYijian && this.approveForm.shenpiJieguo === '驳回') {
				this.$message.warning('驳回操作必须填写审批意见');
				return;
			}
			this.$http({ url: "tuixiuxinxi/approve", method: "post", data: this.approveForm }).then(({ data }) => {
				if (data && data.code === 0) {
					this.$message.success(data.msg || "操作成功");
					this.approveVisiable = false;
					this.getDataList();
				} else {
					this.$message.error(data.msg);
				}
			});
		}
	}
};
</script>
<style scoped>
.item-label { margin: 0 10px 0 0; color: #374254; display: inline-block; lineHeight: 40px; fontSize: 14px; fontWeight: 600; height: 40px; }
</style>

