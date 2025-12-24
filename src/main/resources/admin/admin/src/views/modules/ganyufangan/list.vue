<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">员工姓名</label>
						<el-input v-model="searchForm.xingming" placeholder="员工姓名" clearable></el-input>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">所属部门</label>
						<el-select clearable v-model="searchForm.bumen" placeholder="请选择部门">
							<el-option v-for="item in bumenOptions" :key="item" :label="item" :value="item"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
						<label class="item-label">方案状态</label>
						<el-select clearable v-model="searchForm.zhixingStatus" placeholder="请选择方案状态">
							<el-option label="待执行" value="待执行"></el-option>
							<el-option label="执行中" value="执行中"></el-option>
							<el-option label="已完成" value="已完成"></el-option>
							<el-option label="执行失败" value="执行失败"></el-option>
						</el-select>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>

				<el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
					<el-button class="add" v-if="isAuth('ganyufangan','新增')" type="success" @click="addOrUpdateHandler()">新增干预方案</el-button>
					<el-button class="del" v-if="isAuth('ganyufangan','删除')" :disabled="dataListSelections.length?false:true" type="danger" @click="deleteHandler()">删除</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('ganyufangan','查看')" :data="dataList" v-loading="dataListLoading" @selection-change="selectionChangeHandler">
					<el-table-column :resizable='true' type="selection" align="center" width="50"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="fengxianDengji" label="风险等级" width="100">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.fengxianDengji=='高风险'" type="danger">高风险</el-tag>
							<el-tag v-else-if="scope.row.fengxianDengji=='中风险'" type="warning">中风险</el-tag>
							<el-tag v-else type="success">低风险</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="fanganType" label="方案类型" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="fanganNeirong" label="方案内容" show-overflow-tooltip></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuqiMubiao" label="预期目标" width="150" show-overflow-tooltip></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="zhixingShijian" label="执行时间" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="fuzeren" label="负责人" width="100"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="zhixingStatus" label="执行状态" width="100">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.zhixingStatus=='待执行'" type="info">待执行</el-tag>
							<el-tag v-else-if="scope.row.zhixingStatus=='执行中'" type="warning">执行中</el-tag>
							<el-tag v-else-if="scope.row.zhixingStatus=='已完成'" type="success">已完成</el-tag>
							<el-tag v-else type="danger">执行失败</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="chuangjianShijian" label="创建时间" width="180"></el-table-column>
					<el-table-column width="200" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('ganyufangan','查看')" type="success" size="mini" @click="addOrUpdateHandler(scope.row.id,'info')">查看</el-button>
							<el-button v-if="isAuth('ganyufangan','删除')" type="danger" size="mini" @click="deleteHandler(scope.row.id)">删除</el-button>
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
			layouts: ["total","prev","pager","next","sizes","jumper"],
		};
	},
	created() {
		this.getDataList();
		this.getBumenOptions();
	},
	components: { AddOrUpdate },
	methods: {
		getBumenOptions() {
			this.$http({ url: "bumen/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.bumenOptions = data.data.map(item => item.bumen).filter((value, index, self) => self.indexOf(value) === index);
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
			if(this.searchForm.zhixingStatus) params['zhixingStatus'] = this.searchForm.zhixingStatus;
			this.$http({ url: "ganyufangan/page", method: "get", params: params }).then(({ data }) => {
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
				this.$http({ url: "ganyufangan/delete", method: "post", data: ids }).then(({ data }) => {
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

