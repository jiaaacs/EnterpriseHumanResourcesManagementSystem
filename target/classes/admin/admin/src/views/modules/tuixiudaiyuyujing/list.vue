<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<el-tabs v-model="activeTab" type="card">
			<el-tab-pane label="退休待遇管理" name="daiyu">
				<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
					<el-row>
						<div :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
							<label class="item-label">员工姓名</label>
							<el-input v-model="searchForm.xingming" placeholder="员工姓名" @keydown.enter.native="searchDaiyu()" clearable></el-input>
						</div>
						<el-button class="search" type="success" @click="searchDaiyu()">查询</el-button>
					</el-row>
				</el-form>
				<el-table :data="daiyuList" v-loading="daiyuLoading" border>
					<el-table-column type="index" label="序号" width="50"></el-table-column>
					<el-table-column prop="xingming" label="员工姓名"></el-table-column>
					<el-table-column prop="yuangonggonghao" label="员工工号"></el-table-column>
					<el-table-column prop="yanglaojinBase" label="养老金基数"></el-table-column>
					<el-table-column prop="yanglaojinMonthly" label="月养老金"></el-table-column>
					<el-table-column prop="shebaoClearStatus" label="社保清算状态"></el-table-column>
					<el-table-column prop="gongjijinClearStatus" label="公积金清算状态"></el-table-column>
					<el-table-column width="200" label="操作">
						<template slot-scope="scope">
							<el-button v-if="isAuth('tuixiudaiyuyujing','修改')" type="success" @click="editDaiyu(scope.row)">更新待遇</el-button>
						</template>
					</el-table-column>
				</el-table>
			</el-tab-pane>
			<el-tab-pane label="退休预警管理" name="yujing">
				<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="yujingForm">
					<el-row>
						<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
							<label class="item-label">预警级别</label>
							<el-select clearable v-model="yujingForm.warningLevel" placeholder="请选择预警级别">
								<el-option v-for="(item,index) in warningLevelOptions" :key="index" :label="item" :value="item"></el-option>
							</el-select>
						</div>
						<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
							<label class="item-label">处理状态</label>
							<el-select clearable v-model="yujingForm.handled" placeholder="请选择处理状态">
								<el-option label="未处理" :value="0"></el-option>
								<el-option label="已处理" :value="1"></el-option>
							</el-select>
						</div>
						<el-button class="search" type="success" @click="searchYujing()">查询</el-button>
					</el-row>
				</el-form>
				<el-table :data="yujingList" v-loading="yujingLoading" border>
					<el-table-column type="index" label="序号" width="50"></el-table-column>
					<el-table-column prop="yuangongName" label="员工姓名"></el-table-column>
					<el-table-column prop="predictRetirementDate" label="预计退休日期"></el-table-column>
					<el-table-column prop="warningTime" label="预警触发日期"></el-table-column>
					<el-table-column prop="warningLevel" label="预警级别">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.warningLevel=='提前3年'" type="warning">提前3年</el-tag>
							<el-tag v-if="scope.row.warningLevel=='提前1年'" type="info">提前1年</el-tag>
							<el-tag v-if="scope.row.warningLevel=='提前半年'" type="danger">提前半年</el-tag>
						</template>
					</el-table-column>
					<el-table-column prop="handled" label="处理状态">
						<template slot-scope="scope">
							<el-tag v-if="scope.row.handled==0" type="warning">未处理</el-tag>
							<el-tag v-if="scope.row.handled==1" type="success">已处理</el-tag>
						</template>
					</el-table-column>
					<el-table-column width="200" label="操作">
						<template slot-scope="scope">
							<el-button v-if="scope.row.handled==0 && isAuth('tuixiudaiyuyujing','修改')" type="primary" @click="handleYujing(scope.row.id)">处理预警</el-button>
						</template>
					</el-table-column>
				</el-table>
			</el-tab-pane>
		</el-tabs>
	</div>
</template>
<script>
export default {
	data() {
		return {
			activeTab: 'daiyu',
			searchForm: {},
			yujingForm: {},
			daiyuList: [],
			yujingList: [],
			daiyuLoading: false,
			yujingLoading: false,
			warningLevelOptions: ["提前3年", "提前1年", "提前半年"]
		};
	},
	created() {
		this.searchDaiyu();
		this.searchYujing();
	},
	methods: {
		searchDaiyu() {
			this.daiyuLoading = true;
			let params = {};
			if(this.searchForm.xingming) params['xingming'] = this.searchForm.xingming;
			this.$http({ url: "tuixiuxinxi/daiyu/list", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.daiyuList = data.data || [];
				} else {
					this.daiyuList = [];
				}
				this.daiyuLoading = false;
			}).catch(() => {
				this.daiyuList = [];
				this.daiyuLoading = false;
			});
		},
		searchYujing() {
			this.yujingLoading = true;
			let params = { page: 1, limit: 100 };
			if(this.yujingForm.warningLevel) params['warningLevel'] = this.yujingForm.warningLevel;
			if(this.yujingForm.handled !== undefined && this.yujingForm.handled !== null && this.yujingForm.handled !== '') {
				params['handled'] = this.yujingForm.handled;
			}
			this.$http({ url: "tuixiuxinxi/yujing/list", method: "get", params: params }).then(({ data }) => {
				console.log('预警接口返回数据:', data);
				if (data && data.code === 0) {
					this.yujingList = data.data.list || [];
					console.log('预警列表数据:', this.yujingList);
				} else {
					this.$message.error(data.msg || '获取预警数据失败');
					this.yujingList = [];
				}
				this.yujingLoading = false;
			}).catch((error) => {
				console.error('预警接口错误:', error);
				this.$message.error('获取预警数据失败');
				this.yujingList = [];
				this.yujingLoading = false;
			});
		},
		editDaiyu(row) {
			// 打开编辑对话框
			this.$prompt('请输入养老金基数和月养老金', '更新待遇', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				inputType: 'textarea',
				inputPlaceholder: '格式：基数,月养老金\n例如：5000,3000'
			}).then(({ value }) => {
				let parts = value.split(',');
				if (parts.length !== 2) {
					this.$message.error('格式错误，请输入：基数,月养老金');
					return;
				}
				let daiyuData = {
					tuixiuId: row.tuixiuId,
					yanglaojinBase: parseFloat(parts[0].trim()),
					yanglaojinMonthly: parseFloat(parts[1].trim()),
					yiliaoStatus: row.yiliaoStatus || '未办理',
					shebaoClearStatus: row.shebaoClearStatus || '未清算',
					gongjijinClearStatus: row.gongjijinClearStatus || '未清算'
				};
				if (row.id) {
					daiyuData.id = row.id;
				}
				this.$http({ url: "tuixiuxinxi/daiyu/update", method: "post", data: daiyuData }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success("更新成功");
						this.searchDaiyu();
					} else {
						this.$message.error(data.msg || "更新失败");
					}
				});
			}).catch(() => {});
		},
		handleYujing(id) {
			this.$confirm('确定处理该预警?', "提示", {
				confirmButtonText: "确定", cancelButtonText: "取消", type: "warning"
			}).then(() => {
				this.$http({ url: `tuixiuxinxi/yujing/handle/${id}`, method: "post" }).then(({ data }) => {
					if (data && data.code === 0) {
						this.$message.success(data.msg || "操作成功");
						this.searchYujing();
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

