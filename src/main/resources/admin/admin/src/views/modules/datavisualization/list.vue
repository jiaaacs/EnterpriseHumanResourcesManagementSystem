<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<!-- 顶部筛选栏 -->
		<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
			<el-row :style='{"display":"flex","flexWrap":"wrap"}' >
				<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
					<label class="item-label">部门</label>
					<el-select clearable v-model="searchForm.bumen" placeholder="请选择部门">
						<el-option v-for="(item,index) in bumenOptions" :key="index" :label="item" :value="item"></el-option>
					</el-select>
				</div>
				<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="select">
					<label class="item-label">员工状态</label>
					<el-select clearable v-model="searchForm.status" placeholder="请选择状态">
						<el-option label="在职" value="在职"></el-option>
						<el-option label="离职" value="离职"></el-option>
						<el-option label="退休" value="退休"></el-option>
					</el-select>
				</div>
				<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
					<label class="item-label">开始日期</label>
					<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.startDate" type="date" placeholder="开始日期"></el-date-picker>
				</div>
				<div :style='{"margin":"0 10px 0 0","display":"inline-block"}' class="date">
					<label class="item-label">结束日期</label>
					<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="searchForm.endDate" type="date" placeholder="结束日期"></el-date-picker>
				</div>
				<el-button class="search" type="success" @click="search()">查询</el-button>
				<el-button class="search" type="primary" @click="exportExcel()" style="margin-left: 10px;">导出Excel</el-button>
				<el-button class="search" type="warning" @click="exportPDF()" style="margin-left: 10px;">导出PDF</el-button>
			</el-row>
		</el-form>

		<!-- 关键指标卡片 -->
		<el-row :gutter="20" :style='{"marginBottom":"20px"}'>
			<el-col :span="6" v-for="(item, index) in summaryData" :key="index">
				<el-card :style='{"textAlign":"center"}'>
					<div :style='{"fontSize":"24px","fontWeight":"bold","color":"#409EFF"}'>{{ item.value }}</div>
					<div :style='{"marginTop":"10px","color":"#666"}'>{{ item.label }}</div>
				</el-card>
			</el-col>
		</el-row>

		<!-- 维度导航和图表区 -->
		<el-tabs v-model="activeTab" type="card" @tab-click="handleTabClick" style="width: 100%;">
			<!-- 人员结构分析 -->
			<el-tab-pane label="人员结构" name="renyuan">
				<div :style='{"padding":"20px"}'>
					<h3>部门人员分布</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="bumenBarChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="bumenPieChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>学历分布</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="xueliPieChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>年龄分布</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="nianlingBarChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>岗位分布</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="zhiweiPieChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
				</div>
			</el-tab-pane>

			<!-- 考勤绩效分析 -->
			<el-tab-pane label="考勤绩效" name="kaoqin">
				<div :style='{"padding":"20px"}'>
					<h3>整体考勤概览</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="kaoqinLineChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="kaoqinPieChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>全公司考勤达标率</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="kaoqinStandardRateChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>部门绩效等级分布</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="jixiaoBumenLevelChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>员工绩效趋势</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="jixiaoTrendChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
				</div>
			</el-tab-pane>

			<!-- 薪资成本分析 -->
			<el-tab-pane label="薪资成本" name="gongzi">
				<div :style='{"padding":"20px"}'>
					<h3>月度薪资趋势</h3>
					<div id="gongziTrendChart" :style='{"width":"100%","height":"400px","marginBottom":"30px"}'></div>
					<h3>各部门平均薪资</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="bumenAvgSalaryChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3 :style='{"marginTop":"30px"}'>岗位薪资区间分布</h3>
					<el-table :data="zhiweiSalaryRangeData" border :style='{"marginTop":"20px"}'>
						<el-table-column prop="zhiwei" label="岗位" width="150"></el-table-column>
						<el-table-column prop="min" label="最低薪资(元)"></el-table-column>
						<el-table-column prop="max" label="最高薪资(元)"></el-table-column>
						<el-table-column prop="avg" label="平均薪资(元)"></el-table-column>
						<el-table-column prop="count" label="人数"></el-table-column>
					</el-table>
				</div>
			</el-tab-pane>

			<!-- 合同离职分析 -->
			<el-tab-pane label="合同离职" name="hetong">
				<div :style='{"padding":"20px"}'>
					<h3>合同状态分析</h3>
					<div id="hetongPieChart" :style='{"width":"100%","height":"400px","marginBottom":"30px"}'></div>
					<h3>离职趋势分析</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="lizhiLineChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="lizhiPieChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
				</div>
			</el-tab-pane>

			<!-- 招聘培训分析 -->
			<el-tab-pane label="招聘培训" name="zhaopin">
				<div :style='{"padding":"20px"}'>
					<h3>招聘分析</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="zhaopinBumenChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="zhaopinStatusChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3>培训分析</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="peixunTypeChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="peixunStatusChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
				</div>
			</el-tab-pane>

			<!-- 工伤退休分析 -->
			<el-tab-pane label="工伤退休" name="gongshang">
				<div :style='{"padding":"20px"}'>
					<h3>工伤分析</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="gongshangStatusChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="gongshangBumenChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
					<h3>退休分析</h3>
					<el-row :gutter="20">
						<el-col :span="12">
							<div id="tuixiuTypeChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
						<el-col :span="12">
							<div id="tuixiuYearChart" :style='{"width":"100%","height":"400px"}'></div>
						</el-col>
					</el-row>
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
				bumen: '',
				status: '',
				startDate: '',
				endDate: ''
			},
			bumenOptions: [],
			activeTab: 'renyuan',
			summaryData: [
				{ label: '总员工数', value: 0 },
				{ label: '在职员工数', value: 0 },
				{ label: '本月离职率', value: '0%' },
				{ label: '合同到期数', value: 0 }
			],
			charts: {},
			zhiweiSalaryRangeData: []
		};
	},
	mounted() {
		this.init();
	},
	methods: {
		init() {
			this.getBumenList();
			this.getSummary();
			this.loadRenyuanData();
		},
		getBumenList() {
			this.$http({ url: "bumen/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.bumenOptions = [...new Set(data.data.map(item => item.bumen))];
				}
			});
		},
		getSummary() {
			this.$http({ url: "datavisualization/summary", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					let summary = data.data;
					console.log('Summary data:', summary); // 调试日志
					this.summaryData[0].value = summary.totalYuangong != null ? summary.totalYuangong : 0;
					this.summaryData[1].value = summary.zaizhiCount != null ? summary.zaizhiCount : 0;
					// lizhiRate可能是字符串，需要处理
					let lizhiRate = summary.lizhiRate;
					if (typeof lizhiRate === 'string') {
						this.summaryData[2].value = lizhiRate + '%';
					} else {
						this.summaryData[2].value = (lizhiRate || 0) + '%';
					}
					this.summaryData[3].value = summary.hetongDaoqi != null ? summary.hetongDaoqi : 0;
				} else {
					console.error('Failed to get summary:', data);
				}
			}).catch(error => {
				console.error('Error getting summary:', error);
			});
		},
		search() {
			if (this.activeTab === 'renyuan') {
				this.loadRenyuanData();
			} else if (this.activeTab === 'kaoqin') {
				this.loadKaoqinData();
			} else if (this.activeTab === 'gongzi') {
				this.loadGongziData();
			} else if (this.activeTab === 'hetong') {
				this.loadHetongData();
			} else if (this.activeTab === 'zhaopin') {
				this.loadZhaopinData();
			} else if (this.activeTab === 'gongshang') {
				this.loadGongshangData();
			}
		},
		handleTabClick(tab) {
			this.$nextTick(() => {
				if (tab.name === 'renyuan') {
					this.loadRenyuanData();
				} else if (tab.name === 'kaoqin') {
					this.loadKaoqinData();
				} else if (tab.name === 'gongzi') {
					this.loadGongziData();
				} else if (tab.name === 'hetong') {
					this.loadHetongData();
				} else if (tab.name === 'zhaopin') {
					this.loadZhaopinData();
				} else if (tab.name === 'gongshang') {
					this.loadGongshangData();
				}
			});
		},
		loadRenyuanData() {
			let params = {};
			if(this.searchForm.status) params['status'] = this.searchForm.status;
			if(this.searchForm.bumen) params['bumen'] = this.searchForm.bumen;
			this.$http({ url: "datavisualization/renyuan/bumen", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initBumenCharts(result.barData, result.pieData);
				}
			});
			// 加载学历分布
			this.$http({ url: "datavisualization/renyuan/xueli", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initXueliChart(data.data);
				}
			});
			// 加载年龄分布
			this.$http({ url: "datavisualization/renyuan/nianling", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initNianlingChart(data.data);
				}
			});
			// 加载岗位分布
			this.$http({ url: "datavisualization/renyuan/zhiwei", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initZhiweiChart(data.data);
				}
			});
		},
		loadKaoqinData() {
			let params = {};
			if(this.searchForm.startDate) params['startDate'] = this.searchForm.startDate;
			if(this.searchForm.endDate) params['endDate'] = this.searchForm.endDate;
			if(this.searchForm.bumen) params['bumen'] = this.searchForm.bumen;
			this.$http({ url: "datavisualization/kaoqin/overview", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initKaoqinCharts(result.lineData, result.pieData);
				}
			});
			// 加载考勤达标率
			this.$http({ url: "datavisualization/kaoqin/standardRate", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initKaoqinStandardRateChart(data.data);
				}
			});
			// 加载部门绩效等级分布
			this.$http({ url: "datavisualization/jixiao/bumenLevel", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initJixiaoBumenLevelChart(data.data);
				}
			});
			// 加载员工绩效趋势
			this.$http({ url: "datavisualization/jixiao/trend", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initJixiaoTrendChart(data.data);
				}
			});
		},
		loadGongziData() {
			let params = {};
			if(this.searchForm.startDate) params['startDate'] = this.searchForm.startDate;
			if(this.searchForm.endDate) params['endDate'] = this.searchForm.endDate;
			this.$http({ url: "datavisualization/gongzi/trend", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initGongziChart(result.months, result.totalSalary, result.avgSalary);
				}
			});
			// 加载各部门平均薪资
			this.$http({ url: "datavisualization/gongzi/bumenAvg", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initBumenAvgSalaryChart(data.data);
				}
			});
			// 加载岗位薪资区间分布
			this.$http({ url: "datavisualization/gongzi/zhiweiRange", method: "get", params: params }).then(({ data }) => {
				if (data && data.code === 0) {
					this.zhiweiSalaryRangeData = data.data;
				}
			});
		},
		loadHetongData() {
			this.$http({ url: "datavisualization/hetong/status", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.initHetongPieChart(data.data.pieData);
				}
			});
			this.$http({ url: "datavisualization/lizhi/trend", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initLizhiCharts(result.lineData, result.pieData);
				}
			});
		},
		loadZhaopinData() {
			this.$http({ url: "datavisualization/zhaopin/analysis", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initZhaopinCharts(result.bumenData, result.statusData);
				}
			});
			this.$http({ url: "datavisualization/peixun/analysis", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initPeixunCharts(result.typeData, result.statusData);
				}
			});
		},
		loadGongshangData() {
			this.$http({ url: "datavisualization/gongshang/analysis", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initGongshangCharts(result.statusData, result.bumenData);
				}
			});
			this.$http({ url: "datavisualization/tuixiu/analysis", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					let result = data.data;
					this.initTuixiuCharts(result.typeData, result.yearData);
				}
			});
		},
		initBumenCharts(barData, pieData) {
			// 部门人员柱状图
			if (document.getElementById('bumenBarChart')) {
				if (this.charts.bumenBar) {
					this.charts.bumenBar.dispose();
				}
				this.charts.bumenBar = this.$echarts.init(document.getElementById('bumenBarChart'));
				let option = {
					title: { text: '部门人员分布', left: 'center' },
					tooltip: {},
					xAxis: {
						type: 'category',
						data: barData.map(item => item.name)
					},
					yAxis: { type: 'value' },
					series: [{
						name: '在职人数',
						data: barData.map(item => item.value),
						type: 'bar',
						itemStyle: { color: '#409EFF' }
					}]
				};
				this.charts.bumenBar.setOption(option);
			}
			
			// 部门人员环形图
			if (document.getElementById('bumenPieChart')) {
				if (this.charts.bumenPie) {
					this.charts.bumenPie.dispose();
				}
				this.charts.bumenPie = this.$echarts.init(document.getElementById('bumenPieChart'));
				let option = {
					title: { text: '部门人员占比', left: 'center' },
					tooltip: {
						trigger: 'item',
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					series: [{
						name: '部门',
						type: 'pie',
						radius: ['40%', '70%'],
						data: pieData,
						emphasis: {
							itemStyle: {
								shadowBlur: 10,
								shadowOffsetX: 0,
								shadowColor: 'rgba(0, 0, 0, 0.5)'
							}
						}
					}]
				};
				this.charts.bumenPie.setOption(option);
			}
		},
		initKaoqinCharts(lineData, pieData) {
			// 考勤趋势折线图
			if (document.getElementById('kaoqinLineChart')) {
				if (this.charts.kaoqinLine) {
					this.charts.kaoqinLine.dispose();
				}
				this.charts.kaoqinLine = this.$echarts.init(document.getElementById('kaoqinLineChart'));
				let option = {
					title: { text: '近6个月平均出勤率', left: 'center' },
					tooltip: {},
					xAxis: {
						type: 'category',
						data: lineData.map(item => item.name)
					},
					yAxis: {
						type: 'value',
						max: 100,
						axisLabel: { formatter: '{value}%' }
					},
					series: [{
						data: lineData.map(item => item.value),
						type: 'line',
						smooth: true,
						itemStyle: { color: '#67C23A' }
					}]
				};
				this.charts.kaoqinLine.setOption(option);
			}
			
			// 请假类型饼图
			if (document.getElementById('kaoqinPieChart')) {
				if (this.charts.kaoqinPie) {
					this.charts.kaoqinPie.dispose();
				}
				this.charts.kaoqinPie = this.$echarts.init(document.getElementById('kaoqinPieChart'));
				let option = {
					title: { text: '请假类型分布', left: 'center' },
					tooltip: {
						trigger: 'item',
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					series: [{
						name: '请假类型',
						type: 'pie',
						radius: '60%',
						data: pieData,
						emphasis: {
							itemStyle: {
								shadowBlur: 10,
								shadowOffsetX: 0,
								shadowColor: 'rgba(0, 0, 0, 0.5)'
							}
						}
					}]
				};
				this.charts.kaoqinPie.setOption(option);
			}
		},
		initGongziChart(months, totalSalary, avgSalary) {
			if (document.getElementById('gongziTrendChart')) {
				if (this.charts.gongziTrend) {
					this.charts.gongziTrend.dispose();
				}
				this.charts.gongziTrend = this.$echarts.init(document.getElementById('gongziTrendChart'));
				let option = {
					title: { text: '月度薪资趋势', left: 'center' },
					tooltip: { trigger: 'axis' },
					legend: {
						data: ['企业总薪资支出', '人均实发工资'],
						top: 30
					},
					xAxis: {
						type: 'category',
						data: months
					},
					yAxis: [
						{
							type: 'value',
							name: '总薪资(元)',
							position: 'left'
						},
						{
							type: 'value',
							name: '人均工资(元)',
							position: 'right'
						}
					],
					series: [
						{
							name: '企业总薪资支出',
							type: 'line',
							data: totalSalary,
							yAxisIndex: 0,
							itemStyle: { color: '#409EFF' }
						},
						{
							name: '人均实发工资',
							type: 'line',
							data: avgSalary,
							yAxisIndex: 1,
							itemStyle: { color: '#67C23A' }
						}
					]
				};
				this.charts.gongziTrend.setOption(option);
			}
		},
		initHetongPieChart(pieData) {
			if (document.getElementById('hetongPieChart')) {
				if (this.charts.hetongPie) {
					this.charts.hetongPie.dispose();
				}
				this.charts.hetongPie = this.$echarts.init(document.getElementById('hetongPieChart'));
				let option = {
					title: { text: '合同类型分布', left: 'center' },
					tooltip: {
						trigger: 'item',
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					series: [{
						name: '合同类型',
						type: 'pie',
						radius: '60%',
						data: pieData,
						emphasis: {
							itemStyle: {
								shadowBlur: 10,
								shadowOffsetX: 0,
								shadowColor: 'rgba(0, 0, 0, 0.5)'
							}
						}
					}]
				};
				this.charts.hetongPie.setOption(option);
			}
		},
		initLizhiCharts(lineData, pieData) {
			// 离职趋势折线图
			if (document.getElementById('lizhiLineChart')) {
				if (this.charts.lizhiLine) {
					this.charts.lizhiLine.dispose();
				}
				this.charts.lizhiLine = this.$echarts.init(document.getElementById('lizhiLineChart'));
				let option = {
					title: { text: '近6个月离职人数趋势', left: 'center' },
					tooltip: {},
					xAxis: {
						type: 'category',
						data: lineData.map(item => item.name)
					},
					yAxis: { type: 'value' },
					series: [{
						data: lineData.map(item => item.value),
						type: 'line',
						smooth: true,
						itemStyle: { color: '#E6A23C' }
					}]
				};
				this.charts.lizhiLine.setOption(option);
			}
			
			// 离职类型饼图
			if (document.getElementById('lizhiPieChart')) {
				if (this.charts.lizhiPie) {
					this.charts.lizhiPie.dispose();
				}
				this.charts.lizhiPie = this.$echarts.init(document.getElementById('lizhiPieChart'));
				let option = {
					title: { text: '离职类型分布', left: 'center' },
					tooltip: {
						trigger: 'item',
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					series: [{
						name: '离职类型',
						type: 'pie',
						radius: '60%',
						data: pieData,
						emphasis: {
							itemStyle: {
								shadowBlur: 10,
								shadowOffsetX: 0,
								shadowColor: 'rgba(0, 0, 0, 0.5)'
							}
						}
					}]
				};
				this.charts.lizhiPie.setOption(option);
			}
		},
		initZhaopinCharts(bumenData, statusData) {
			// 招聘部门分布柱状图
			if (document.getElementById('zhaopinBumenChart')) {
				if (this.charts.zhaopinBumen) {
					this.charts.zhaopinBumen.dispose();
				}
				this.charts.zhaopinBumen = this.$echarts.init(document.getElementById('zhaopinBumenChart'));
				let option = {
					title: { text: '各部门招聘岗位数', left: 'center' },
					tooltip: {},
					xAxis: { type: 'category', data: bumenData.map(item => item.name) },
					yAxis: { type: 'value' },
					series: [{
						name: '岗位数',
						data: bumenData.map(item => item.value),
						type: 'bar',
						itemStyle: { color: '#409EFF' }
					}]
				};
				this.charts.zhaopinBumen.setOption(option);
			}
			// 招聘状态饼图
			if (document.getElementById('zhaopinStatusChart')) {
				if (this.charts.zhaopinStatus) {
					this.charts.zhaopinStatus.dispose();
				}
				this.charts.zhaopinStatus = this.$echarts.init(document.getElementById('zhaopinStatusChart'));
				let option = {
					title: { text: '招聘状态分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '状态',
						type: 'pie',
						radius: '60%',
						data: statusData
					}]
				};
				this.charts.zhaopinStatus.setOption(option);
			}
		},
		initPeixunCharts(typeData, statusData) {
			// 培训类型饼图
			if (document.getElementById('peixunTypeChart')) {
				if (this.charts.peixunType) {
					this.charts.peixunType.dispose();
				}
				this.charts.peixunType = this.$echarts.init(document.getElementById('peixunTypeChart'));
				let option = {
					title: { text: '培训类型分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '类型',
						type: 'pie',
						radius: '60%',
						data: typeData
					}]
				};
				this.charts.peixunType.setOption(option);
			}
			// 培训状态饼图
			if (document.getElementById('peixunStatusChart')) {
				if (this.charts.peixunStatus) {
					this.charts.peixunStatus.dispose();
				}
				this.charts.peixunStatus = this.$echarts.init(document.getElementById('peixunStatusChart'));
				let option = {
					title: { text: '培训状态分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '状态',
						type: 'pie',
						radius: '60%',
						data: statusData
					}]
				};
				this.charts.peixunStatus.setOption(option);
			}
		},
		initGongshangCharts(statusData, bumenData) {
			// 工伤状态饼图
			if (document.getElementById('gongshangStatusChart')) {
				if (this.charts.gongshangStatus) {
					this.charts.gongshangStatus.dispose();
				}
				this.charts.gongshangStatus = this.$echarts.init(document.getElementById('gongshangStatusChart'));
				let option = {
					title: { text: '工伤状态分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '状态',
						type: 'pie',
						radius: '60%',
						data: statusData
					}]
				};
				this.charts.gongshangStatus.setOption(option);
			}
			// 工伤部门分布柱状图
			if (document.getElementById('gongshangBumenChart')) {
				if (this.charts.gongshangBumen) {
					this.charts.gongshangBumen.dispose();
				}
				this.charts.gongshangBumen = this.$echarts.init(document.getElementById('gongshangBumenChart'));
				let option = {
					title: { text: '各部门工伤数量', left: 'center' },
					tooltip: {},
					xAxis: { type: 'category', data: bumenData.map(item => item.name) },
					yAxis: { type: 'value' },
					series: [{
						name: '数量',
						data: bumenData.map(item => item.value),
						type: 'bar',
						itemStyle: { color: '#F56C6C' }
					}]
				};
				this.charts.gongshangBumen.setOption(option);
			}
		},
		initTuixiuCharts(typeData, yearData) {
			// 退休类型饼图
			if (document.getElementById('tuixiuTypeChart')) {
				if (this.charts.tuixiuType) {
					this.charts.tuixiuType.dispose();
				}
				this.charts.tuixiuType = this.$echarts.init(document.getElementById('tuixiuTypeChart'));
				let option = {
					title: { text: '退休类型分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '类型',
						type: 'pie',
						radius: '60%',
						data: typeData
					}]
				};
				this.charts.tuixiuType.setOption(option);
			}
			// 退休年份柱状图
			if (document.getElementById('tuixiuYearChart')) {
				if (this.charts.tuixiuYear) {
					this.charts.tuixiuYear.dispose();
				}
				this.charts.tuixiuYear = this.$echarts.init(document.getElementById('tuixiuYearChart'));
				let option = {
					title: { text: '退休年份分布', left: 'center' },
					tooltip: {},
					xAxis: { type: 'category', data: yearData.map(item => item.name) },
					yAxis: { type: 'value' },
					series: [{
						name: '人数',
						data: yearData.map(item => item.value),
						type: 'bar',
						itemStyle: { color: '#909399' }
					}]
				};
				this.charts.tuixiuYear.setOption(option);
			}
		},
		initXueliChart(pieData) {
			if (document.getElementById('xueliPieChart')) {
				if (this.charts.xueliPie) {
					this.charts.xueliPie.dispose();
				}
				this.charts.xueliPie = this.$echarts.init(document.getElementById('xueliPieChart'));
				let option = {
					title: { text: '学历分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '学历',
						type: 'pie',
						radius: '60%',
						data: pieData
					}]
				};
				this.charts.xueliPie.setOption(option);
			}
		},
		initNianlingChart(barData) {
			if (document.getElementById('nianlingBarChart')) {
				if (this.charts.nianlingBar) {
					this.charts.nianlingBar.dispose();
				}
				this.charts.nianlingBar = this.$echarts.init(document.getElementById('nianlingBarChart'));
				let option = {
					title: { text: '年龄分布', left: 'center' },
					tooltip: {},
					xAxis: { type: 'category', data: barData.map(item => item.name) },
					yAxis: { type: 'value' },
					series: [{
						name: '人数',
						data: barData.map(item => item.value),
						type: 'bar',
						itemStyle: { color: '#67C23A' }
					}]
				};
				this.charts.nianlingBar.setOption(option);
			}
		},
		initZhiweiChart(pieData) {
			if (document.getElementById('zhiweiPieChart')) {
				if (this.charts.zhiweiPie) {
					this.charts.zhiweiPie.dispose();
				}
				this.charts.zhiweiPie = this.$echarts.init(document.getElementById('zhiweiPieChart'));
				let option = {
					title: { text: '岗位分布', left: 'center' },
					tooltip: { trigger: 'item', formatter: '{a} <br/>{b}: {c} ({d}%)' },
					series: [{
						name: '岗位',
						type: 'pie',
						radius: '60%',
						data: pieData
					}]
				};
				this.charts.zhiweiPie.setOption(option);
			}
		},
		initBumenAvgSalaryChart(barData) {
			if (document.getElementById('bumenAvgSalaryChart')) {
				if (this.charts.bumenAvgSalary) {
					this.charts.bumenAvgSalary.dispose();
				}
				this.charts.bumenAvgSalary = this.$echarts.init(document.getElementById('bumenAvgSalaryChart'));
				let option = {
					title: { text: '各部门平均薪资', left: 'center' },
					tooltip: { formatter: '{b}: {c}元' },
					xAxis: { type: 'category', data: barData.map(item => item.name) },
					yAxis: { type: 'value', name: '薪资(元)' },
					series: [{
						name: '平均薪资',
						data: barData.map(item => item.value),
						type: 'bar',
						itemStyle: { color: '#E6A23C' }
					}]
				};
				this.charts.bumenAvgSalary.setOption(option);
			}
		},
		initKaoqinStandardRateChart(data) {
			if (document.getElementById('kaoqinStandardRateChart')) {
				if (this.charts.kaoqinStandardRate) {
					this.charts.kaoqinStandardRate.dispose();
				}
				this.charts.kaoqinStandardRate = this.$echarts.init(document.getElementById('kaoqinStandardRateChart'));
				let option = {
					title: { text: '考勤达标率', left: 'center' },
					tooltip: {},
					xAxis: { type: 'category', data: data.bumenRateData.map(item => item.bumen) },
					yAxis: { type: 'value', name: '达标率(%)', max: 100 },
					series: [{
						name: '达标率',
						data: data.bumenRateData.map(item => item.rate),
						type: 'bar',
						itemStyle: { color: '#409EFF' },
						label: {
							show: true,
							position: 'top',
							formatter: '{c}%'
						}
					}]
				};
				this.charts.kaoqinStandardRate.setOption(option);
			}
		},
		initJixiaoBumenLevelChart(data) {
			if (document.getElementById('jixiaoBumenLevelChart')) {
				if (this.charts.jixiaoBumenLevel) {
					this.charts.jixiaoBumenLevel.dispose();
				}
				this.charts.jixiaoBumenLevel = this.$echarts.init(document.getElementById('jixiaoBumenLevelChart'));
				let categories = ['优秀', '良好', '及格', '不及格'];
				let bumenNames = data.map(item => item.bumen);
				let series = categories.map(level => ({
					name: level,
					type: 'bar',
					stack: 'total',
					data: data.map(item => item.levels[level] || 0)
				}));
				let option = {
					title: { text: '部门绩效等级分布', left: 'center' },
					tooltip: { trigger: 'axis' },
					legend: { data: categories },
					xAxis: { type: 'category', data: bumenNames },
					yAxis: { type: 'value' },
					series: series
				};
				this.charts.jixiaoBumenLevel.setOption(option);
			}
		},
		initJixiaoTrendChart(lineData) {
			if (document.getElementById('jixiaoTrendChart')) {
				if (this.charts.jixiaoTrend) {
					this.charts.jixiaoTrend.dispose();
				}
				this.charts.jixiaoTrend = this.$echarts.init(document.getElementById('jixiaoTrendChart'));
				let option = {
					title: { text: '员工绩效趋势', left: 'center' },
					tooltip: { trigger: 'axis' },
					xAxis: { type: 'category', data: lineData.map(item => item.month) },
					yAxis: { type: 'value', name: '平均考核率(%)', max: 100 },
					series: [{
						name: '平均考核率',
						data: lineData.map(item => item.avgKaohelv),
						type: 'line',
						smooth: true,
						itemStyle: { color: '#F56C6C' }
					}]
				};
				this.charts.jixiaoTrend.setOption(option);
			}
		},
		exportExcel() {
			this.$message.info('Excel导出功能开发中...');
		},
		exportPDF() {
			this.$message.info('PDF导出功能开发中...');
		}
	},
	beforeDestroy() {
		// 销毁所有图表实例
		for (let key in this.charts) {
			if (this.charts[key]) {
				this.charts[key].dispose();
			}
		}
	}
};
</script>
<style scoped>
.item-label { margin: 0 10px 0 0; color: #374254; display: inline-block; lineHeight: 40px; fontSize: 14px; fontWeight: 600; height: 40px; }
/* 确保所有tab都能显示，支持横向滚动 */
::v-deep .el-tabs {
	width: 100%;
}
::v-deep .el-tabs__header {
	margin: 0 0 20px 0;
	width: 100%;
}
::v-deep .el-tabs__nav-wrap {
	overflow: hidden !important;
	position: relative;
	width: 100%;
}
::v-deep .el-tabs__nav-scroll {
	overflow-x: auto !important;
	overflow-y: hidden !important;
	-webkit-overflow-scrolling: touch;
	width: 100% !important;
	white-space: nowrap !important;
}
::v-deep .el-tabs__nav-scroll::-webkit-scrollbar {
	height: 8px;
}
::v-deep .el-tabs__nav-scroll::-webkit-scrollbar-thumb {
	background: #c0c4cc;
	border-radius: 4px;
}
::v-deep .el-tabs__nav-scroll::-webkit-scrollbar-track {
	background: #f5f5f5;
}
::v-deep .el-tabs__nav {
	white-space: nowrap !important;
	display: inline-block;
}
::v-deep .el-tabs__item {
	padding: 0 15px !important;
	font-size: 14px !important;
	white-space: nowrap !important;
	min-width: 80px !important;
	height: 40px;
	line-height: 40px;
	display: inline-block !important;
}
/* 确保tab内容区域正常显示 */
::v-deep .el-tabs__content {
	overflow: visible;
}
/* 确保筛选栏元素正常显示 */
.center-form-pv .el-row {
	width: 100% !important;
	display: flex !important;
	flex-wrap: wrap !important;
	align-items: center !important;
	overflow: visible !important;
}
.center-form-pv .el-row > div {
	flex-shrink: 0 !important;
	margin-bottom: 10px !important;
	display: inline-block !important;
	visibility: visible !important;
}
/* 确保日期选择器和按钮可见 */
.center-form-pv .date {
	display: inline-block !important;
	visibility: visible !important;
	opacity: 1 !important;
	width: auto !important;
	min-width: 200px !important;
}
.center-form-pv .el-button {
	display: inline-block !important;
	visibility: visible !important;
	opacity: 1 !important;
	margin-left: 10px !important;
}
</style>

