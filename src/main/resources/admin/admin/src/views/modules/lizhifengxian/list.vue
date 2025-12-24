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
						<label class="item-label">风险等级</label>
						<el-select clearable v-model="searchForm.fengxianDengji" placeholder="请选择风险等级">
							<el-option label="高风险" value="高风险"></el-option>
							<el-option label="中风险" value="中风险"></el-option>
							<el-option label="低风险" value="低风险"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">预测时间起</label>
						<el-date-picker format="yyyy-MM-dd HH:mm:ss" value-format="yyyy-MM-dd HH:mm:ss" v-model="searchForm.yuceShijianStart" type="datetime" placeholder="预测时间起"></el-date-picker>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
						<label class="item-label">预测时间止</label>
						<el-date-picker format="yyyy-MM-dd HH:mm:ss" value-format="yyyy-MM-dd HH:mm:ss" v-model="searchForm.yuceShijianEnd" type="datetime" placeholder="预测时间止"></el-date-picker>
					</div>
					<el-button class="search" type="success" @click="search()">查询</el-button>
				</el-row>

				<el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
					<el-button class="refresh" v-if="isAuth('lizhifengxian','查看')" type="primary" @click="refreshData()">刷新数据</el-button>
				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables" :stripe='false' :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true' v-if="isAuth('lizhifengxian','查看')" :data="dataList" v-loading="dataListLoading">
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false' prop="xingming" label="员工姓名" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="bumen" label="所属部门" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="gangwei" label="岗位名称" width="120"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="ruzhiNianxian" label="入职年限" width="100"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="lizhiGailv" label="离职概率" width="100">
						<template slot-scope="scope">
							{{scope.row.lizhiGailv}}%
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="fengxianDengji" label="风险等级" width="100">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.fengxianDengji=='高风险'" type="danger">高风险</el-tag>
							<el-tag v-else-if="scope.row.fengxianDengji=='中风险'" type="warning">中风险</el-tag>
							<el-tag v-else type="success">低风险</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yuceShijian" label="预测时间" width="180"></el-table-column>
					<el-table-column :resizable='true' :sortable='false' prop="yujingStatus" label="预警状态" width="100">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.yujingStatus=='未干预'" type="info">未干预</el-tag>
							<el-tag v-else-if="scope.row.yujingStatus=='干预中'" type="warning">干预中</el-tag>
							<el-tag v-else type="success">已完成</el-tag>
						</template>
					</el-table-column>
					<el-table-column width="350" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('lizhifengxian','查看')" type="success" size="mini" @click="addOrUpdateHandler(scope.row.id,'info')">查看详情</el-button>
							<el-button v-if="isAuth('lizhifengxian','修改')" type="primary" size="mini" @click="addOrUpdateHandler(scope.row.id)">编辑</el-button>
							<el-button v-if="isAuth('lizhifengxian','新增')" type="warning" size="mini" @click="generateIntervention(scope.row.id)">生成干预方案</el-button>
							<el-button v-if="isAuth('lizhifengxian','删除')" type="danger" size="mini" @click="deleteHandler(scope.row.id)">删除</el-button>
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
			if(this.searchForm.fengxianDengji) params['fengxianDengji'] = this.searchForm.fengxianDengji;
			if(this.searchForm.yuceShijianStart) params['yuceShijianStart'] = this.searchForm.yuceShijianStart;
			if(this.searchForm.yuceShijianEnd) params['yuceShijianEnd'] = this.searchForm.yuceShijianEnd;
			this.$http({ url: "lizhifengxian/page", method: "get", params: params }).then(({ data }) => {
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
		addOrUpdateHandler(id, type) {
			this.showFlag = false;
			this.addOrUpdateFlag = true;
			this.$nextTick(() => {
				this.$refs.addOrUpdate.init(id, type || 'else');
			});
		},
		deleteHandler(id) {
			this.$confirm(`确定删除这条数据?`, "提示", {
				confirmButtonText: "确定", cancelButtonText: "取消", type: "warning"
			}).then(() => {
				this.$http({ url: "lizhifengxian/delete", method: "post", data: [id] }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("操作成功");
						this.getDataList();
					} else {
						this.$message.error(data.msg);
					}
				});
			});
		},
		generateIntervention(id) {
			this.$confirm('确定为此风险记录生成干预方案?', "提示", {
				confirmButtonText: "确定", cancelButtonText: "取消", type: "warning"
			}).then(() => {
				this.$http({ url: `lizhifengxian/generateIntervention/${id}`, method: "get" }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("干预方案生成成功");
						this.getDataList();
					} else {
						this.$message.error(data.msg);
					}
				});
			});
		},
		refreshData() {
			this.$http({ url: "lizhifengxian/refreshData", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.$message.success("数据已刷新");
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

