<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">变更类型</label>
						<el-select clearable v-model="searchForm.biangengType" placeholder="请选择变更类型">
							<el-option v-for="(item,index) in biangengTypeOptions" :key="index" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">变更日期起</label>
						<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.biangengDateStart" type="date" placeholder="变更日期起"></el-date-picker>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">变更日期止</label>
						<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.biangengDateEnd" type="date" placeholder="变更日期止"></el-date-picker>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>

				<el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
					<el-button class="add" v-if="isAuth('laodonghetongbiangeng','新增')" type="success" @click="addOrUpdateHandler()">新增变更</el-button>
					<el-button class="del" v-if="isAuth('laodonghetongbiangeng','删除')" :disabled="dataListSelections.length?false:true" type="danger" @click="deleteHandler()">删除</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('laodonghetongbiangeng','查看')" :data="dataList" v-loading="dataListLoading" @selection-change="selectionChangeHandler">
					<el-table-column :resizable='true' type="selection" align="center" width="50"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="yuangongName" label="员工姓名"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuangongGonghao" label="员工工号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="hetongNum" label="合同编号"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="hetongType" label="合同类型"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="biangengType" label="变更类型">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.biangengType=='续签'" type="success">续签</el-tag>
							<el-tag v-if="scope.row.biangengType=='终止'" type="danger">终止</el-tag>
							<el-tag v-if="scope.row.biangengType=='其他'" type="info">其他</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="biangengDate" label="变更日期"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="biangengReason" label="变更原因" show-overflow-tooltip></el-table-column>
					<el-table-column width="250" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('laodonghetongbiangeng','查看')" type="success" @click="addOrUpdateHandler(scope.row.id,'info')">查看</el-button>
							<el-button v-if="isAuth('laodonghetongbiangeng','删除')" type="danger" @click="deleteHandler(scope.row.id)">删除</el-button>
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
			biangengTypeOptions: ["续签", "终止", "其他"],
			layouts: ["total","prev","pager","next","sizes","jumper"],
		};
	},
	created() {
		this.getDataList();
	},
	components: { AddOrUpdate },
	methods: {
		search() {
			this.pageIndex = 1;
			this.getDataList();
		},
		getDataList() {
			this.dataListLoading = true;
			let params = { page: this.pageIndex, limit: this.pageSize, sort: 'id', order: 'desc' };
			if(this.searchForm.biangengType) params['biangengType'] = this.searchForm.biangengType;
			if(this.searchForm.biangengDateStart) params['biangengDateStart'] = this.searchForm.biangengDateStart;
			if(this.searchForm.biangengDateEnd) params['biangengDateEnd'] = this.searchForm.biangengDateEnd;
			this.$http({ url: "laodonghetong/biangeng/page", method: "get", params: params }).then(({ data }) => {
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
				this.$http({ url: "laodonghetong/biangeng/delete", method: "post", data: ids }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("操作成功");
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

