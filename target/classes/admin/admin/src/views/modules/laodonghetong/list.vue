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
						<label class="item-label">合同类型</label>
						<el-select clearable v-model="searchForm.hetongType" placeholder="请选择合同类型">
							<el-option v-for="(item,index) in hetongTypeOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">续签状态</label>
						<el-select clearable v-model="searchForm.renewalStatus" placeholder="请选择续签状态">
							<el-option v-for="(item,index) in renewalStatusOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">生效日期起</label>
						<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.startDateStart" type="date" placeholder="生效日期起"></el-date-picker>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">生效日期止</label>
						<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.startDateEnd" type="date" placeholder="生效日期止"></el-date-picker>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">到期日期起</label>
						<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.endDateStart" type="date" placeholder="到期日期起"></el-date-picker>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">到期日期止</label>
						<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.endDateEnd" type="date" placeholder="到期日期止"></el-date-picker>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>

				<el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
					<el-button class="add" v-if="isAuth('laodonghetong','新增')" type="success" @click="addOrUpdateHandler()">新增合同记录</el-button>
					<el-button class="del" v-if="isAuth('laodonghetong','删除')" :disabled="dataListSelections.length?false:true" type="danger" @click="deleteHandler()">删除</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('laodonghetong','查看')" :data="dataList" v-loading="dataListLoading" @selection-change="selectionChangeHandler">
					<el-table-column :resizable='true' type="selection" align="center" width="50"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="yuangongGonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuangongName" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="hetongType" label="合同类型"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="hetongNum" label="合同编号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="startDate" label="生效日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="endDate" label="到期日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="hetongSalary" label="合同薪资"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="renewalStatus" label="续签状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.renewalStatus=='未续签'" type="info">未续签</el-tag>
							<el-tag v-if="scope.row.renewalStatus=='已续签'" type="success">已续签</el-tag>
							<el-tag v-if="scope.row.renewalStatus=='到期终止'" type="danger">到期终止</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="warningStatus" label="预警状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.warningStatus==0" type="info">未预警</el-tag>
							<el-tag v-if="scope.row.warningStatus==1" type="warning">已预警</el-tag>
						</template>
					</el-table-column>
					<el-table-column width="400" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('laodonghetong','查看')" type="success" @click="addOrUpdateHandler(scope.row.id,'info')">查看详情</el-button>
							<el-button class="edit" v-if="isAuth('laodonghetong','修改')" type="success" @click="addOrUpdateHandler(scope.row.id)">编辑</el-button>
							<el-button v-if="isAuth('laodonghetong','预警设置')" :type="scope.row.warningStatus==1?'warning':'info'" @click="setWarning(scope.row.id, scope.row.warningStatus)">{{scope.row.warningStatus==1?'取消预警':'设置预警'}}</el-button>
							<el-button v-if="isAuth('laodonghetong','删除')" type="danger" @click="deleteHandler(scope.row.id)">删除</el-button>
						</template>
					</el-table-column>
				</el-table>
			</div>
			<el-pagination @size-change="sizeChangeHandle" @current-change="currentChangeHandle" :current-page="pageIndex" background
				:page-sizes="[10, 50, 100, 200]" :page-size="pageSize" :layout="layouts.join()" :total="totalPage" prev-text="< " next-text="> "
				:hide-on-single-page="true" :style='{"width":"100%","padding":"0","margin":"20px 0 0","whiteSpace":"nowrap","color":"#333","fontWeight":"500"}'></el-pagination>
		</template>
		<add-or-update v-if="addOrUpdateFlag" :parent="this" ref="addOrUpdate"></add-or-update>
	</div>
</template>
<script>
import AddOrUpdate from "./add-or-update";
export default {
	data() {
		return {
			searchForm: {},
			dataList: [],
			pageIndex: 1,
			pageSize: 10,
			totalPage: 0,
			dataListLoading: false,
			dataListSelections: [],
			showFlag: true,
			addOrUpdateFlag: false,
			bumenOptions: [],
			hetongTypeOptions: ["固定期限", "无固定期限"],
			renewalStatusOptions: ["未续签", "已续签", "到期终止"],
			layouts: ["total","prev","pager","next","sizes","jumper"],
		};
	},
	created() {
		this.init();
		this.getDataList();
	},
	components: { AddOrUpdate },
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
			if(this.searchForm.hetongType) params['hetongType'] = this.searchForm.hetongType;
			if(this.searchForm.renewalStatus) params['renewalStatus'] = this.searchForm.renewalStatus;
			if(this.searchForm.startDateStart) params['startDateStart'] = this.searchForm.startDateStart;
			if(this.searchForm.startDateEnd) params['startDateEnd'] = this.searchForm.startDateEnd;
			if(this.searchForm.endDateStart) params['endDateStart'] = this.searchForm.endDateStart;
			if(this.searchForm.endDateEnd) params['endDateEnd'] = this.searchForm.endDateEnd;
			this.$http({ url: "laodonghetong/page", method: "get", params: params }).then(({ data }) => {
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
				this.$http({ url: "laodonghetong/delete", method: "post", data: ids }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("操作成功");
						this.getDataList();
					} else {
						this.$message.error(data.msg);
					}
				});
			});
		},
		setWarning(id, currentStatus) {
			let newStatus = currentStatus == 1 ? 0 : 1;
			let action = newStatus == 1 ? '设置预警' : '取消预警';
			this.$confirm(`确定${action}?`, "提示", {
				confirmButtonText: "确定", cancelButtonText: "取消", type: "warning"
			}).then(() => {
				this.$http({ url: `laodonghetong/setWarning/${id}`, method: "post", params: { warningStatus: newStatus } }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success(data.msg || "操作成功");
						this.getDataList();
					} else {
						this.$message.error(data.msg);
					}
				});
			});
		}
	}
};
</script>
<style scoped>
.item-label { margin: 0 10px 0 0; color: #374254; display: inline-block; lineHeight: 40px; fontSize: 14px; fontWeight: 600; height: 40px; }
</style>

