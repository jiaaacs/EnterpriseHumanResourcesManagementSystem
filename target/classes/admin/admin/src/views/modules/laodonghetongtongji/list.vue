<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
			<el-row :style='{"display":"block"}' >
				<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
					<label class="item-label">开始日期</label>
					<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.startDate" type="date" placeholder="开始日期"></el-date-picker>
				</div>
				<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
					<label class="item-label">结束日期</label>
					<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.endDate" type="date" placeholder="结束日期"></el-date-picker>
				</div>
				<el-button class="search" type="success" @click="search()">查询</el-button>
			</el-row>
		</el-form>

		<el-tabs v-model="activeTab" type="card" @tab-click="handleTabClick">
			<el-tab-pane label="合同数量统计" name="count">
				<div :style='{"padding":"20px"}'>
					<h3>按部门统计</h3>
					<el-table :data="bumenCountData" border style="width: 100%; margin-top: 20px;">
						<el-table-column prop="bumen" label="部门" width="200"></el-table-column>
						<el-table-column prop="count" label="合同数量"></el-table-column>
					</el-table>
					<div id="bumenChart" :style='{"width":"100%","height":"400px","marginTop":"30px"}'></div>

					<h3 :style='{"marginTop":"50px"}'>按月份统计</h3>
					<el-table :data="monthCountData" border style="width: 100%; margin-top: 20px;">
						<el-table-column prop="month" label="月份" width="200"></el-table-column>
						<el-table-column prop="count" label="合同数量"></el-table-column>
					</el-table>
					<div id="monthChart" :style='{"width":"100%","height":"400px","marginTop":"30px"}'></div>
				</div>
			</el-tab-pane>
			<el-tab-pane label="状态统计" name="status">
				<div :style='{"padding":"20px"}'>
					<h3>续签状态统计</h3>
					<el-table :data="renewalStatusData" border style="width: 100%; margin-top: 20px;">
						<el-table-column prop="status" label="续签状态" width="200"></el-table-column>
						<el-table-column prop="count" label="数量"></el-table-column>
					</el-table>
					<div id="renewalChart" :style='{"width":"100%","height":"400px","marginTop":"30px"}'></div>

					<h3 :style='{"marginTop":"50px"}'>到期预警状态统计</h3>
					<el-table :data="warningStatusData" border style="width: 100%; margin-top: 20px;">
						<el-table-column prop="status" label="预警状态" width="200"></el-table-column>
						<el-table-column prop="count" label="数量"></el-table-column>
					</el-table>
					<div id="warningChart" :style='{"width":"100%","height":"400px","marginTop":"30px"}'></div>
				</div>
			</el-tab-pane>
		</el-tabs>
	</div>
</template>
<script>
export default {
	data() {
		return {
			searchForm: {
				startDate: '',
				endDate: ''
			},
			activeTab: 'count',
			bumenCountData: [],
			monthCountData: [],
			renewalStatusData: [],
			warningStatusData: [],
			bumenChart: null,
			monthChart: null,
			renewalChart: null,
			warningChart: null
		};
	},
	mounted() {
		this.search();
	},
	methods: {
		search() {
			this.getCountData();
			this.getStatusData();
		},
		handleTabClick(tab) {
			this.$nextTick(() => {
				if (tab.name === 'count') {
					this.initCountCharts();
				} else if (tab.name === 'status') {
					this.initStatusCharts();
				}
			});
		},
		getCountData() {
			let params = {};
			if(this.searchForm.startDate) params['startDate'] = this.searchForm.startDate;
			if(this.searchForm.endDate) params['endDate'] = this.searchForm.endDate;
			this.$http({ url: "laodonghetong/statistics/count", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					let countData = data.data;
					// 处理部门统计
					this.bumenCountData = [];
					if (countData.bumenCount) {
						for (let key in countData.bumenCount) {
							this.bumenCountData.push({
								bumen: key,
								count: countData.bumenCount[key]
							});
						}
					}
					// 处理月份统计
					this.monthCountData = [];
					if (countData.monthCount) {
						for (let key in countData.monthCount) {
							this.monthCountData.push({
								month: key,
								count: countData.monthCount[key]
							});
						}
						// 按月份排序
						this.monthCountData.sort((a, b) => a.month.localeCompare(b.month));
					}
					this.$nextTick(() => {
						this.initCountCharts();
					});
				}
			});
		},
		getStatusData() {
			let params = {};
			if(this.searchForm.startDate) params['startDate'] = this.searchForm.startDate;
			if(this.searchForm.endDate) params['endDate'] = this.searchForm.endDate;
			this.$http({ url: "laodonghetong/statistics/status", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					let statusData = data.data;
					// 处理续签状态统计
					this.renewalStatusData = [];
					if (statusData.renewalStatus) {
						for (let key in statusData.renewalStatus) {
							this.renewalStatusData.push({
								status: key,
								count: statusData.renewalStatus[key]
							});
						}
					}
					// 处理预警状态统计
					this.warningStatusData = [];
					if (statusData.warningStatus) {
						for (let key in statusData.warningStatus) {
							this.warningStatusData.push({
								status: key,
								count: statusData.warningStatus[key]
							});
						}
					}
					this.$nextTick(() => {
						this.initStatusCharts();
					});
				}
			});
		},
		initCountCharts() {
			// 部门统计柱状图
			if (this.bumenCountData.length > 0 && document.getElementById('bumenChart')) {
				if (this.bumenChart) {
					this.bumenChart.dispose();
				}
				this.bumenChart = this.$echarts.init(document.getElementById('bumenChart'));
				let option = {
					title: { text: '按部门统计合同数量' },
					tooltip: {},
					xAxis: {
						type: 'category',
						data: this.bumenCountData.map(item => item.bumen)
					},
					yAxis: { type: 'value' },
					series: [{
						data: this.bumenCountData.map(item => item.count),
						type: 'bar'
					}]
				};
				this.bumenChart.setOption(option);
			}
			// 月份统计折线图
			if (this.monthCountData.length > 0 && document.getElementById('monthChart')) {
				if (this.monthChart) {
					this.monthChart.dispose();
				}
				this.monthChart = this.$echarts.init(document.getElementById('monthChart'));
				let option = {
					title: { text: '按月份统计合同数量' },
					tooltip: {},
					xAxis: {
						type: 'category',
						data: this.monthCountData.map(item => item.month)
					},
					yAxis: { type: 'value' },
					series: [{
						data: this.monthCountData.map(item => item.count),
						type: 'line',
						smooth: true
					}]
				};
				this.monthChart.setOption(option);
			}
		},
		initStatusCharts() {
			// 续签状态饼图
			if (this.renewalStatusData.length > 0 && document.getElementById('renewalChart')) {
				if (this.renewalChart) {
					this.renewalChart.dispose();
				}
				this.renewalChart = this.$echarts.init(document.getElementById('renewalChart'));
				let option = {
					title: { text: '续签状态统计', left: 'center' },
					tooltip: {
						trigger: 'item',
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					series: [{
						name: '续签状态',
						type: 'pie',
						radius: '50%',
						data: this.renewalStatusData.map(item => ({
							value: item.count,
							name: item.status
						}))
					}]
				};
				this.renewalChart.setOption(option);
			}
			// 预警状态饼图
			if (this.warningStatusData.length > 0 && document.getElementById('warningChart')) {
				if (this.warningChart) {
					this.warningChart.dispose();
				}
				this.warningChart = this.$echarts.init(document.getElementById('warningChart'));
				let option = {
					title: { text: '到期预警状态统计', left: 'center' },
					tooltip: {
						trigger: 'item',
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					series: [{
						name: '预警状态',
						type: 'pie',
						radius: '50%',
						data: this.warningStatusData.map(item => ({
							value: item.count,
							name: item.status
						}))
					}]
				};
				this.warningChart.setOption(option);
			}
		}
	}
};
</script>
<style scoped>
.item-label { margin: 0 10px 0 0; color: #374254; display: inline-block; lineHeight: 40px; fontSize: 14px; fontWeight: 600; height: 40px; }
h3 { margin: 20px 0 10px 0; color: #333; font-size: 18px; }
</style>

