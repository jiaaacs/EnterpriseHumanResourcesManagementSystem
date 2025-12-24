<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<!-- 列表页 -->
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 0 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"display":"block"}' >
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
						<label :style='{"margin":"0 10px 0 0","color":"#374254","display":"inline-block","lineHeight":"40px","fontSize":"14px","fontWeight":"600","height":"40px"}' class="item-label">群体标签</label>
						<el-select v-model="searchForm.groupTag" placeholder="请选择标签" clearable style="width: 200px;">
							<el-option label="高潜力" value="高潜力"></el-option>
							<el-option label="技术骨干" value="技术骨干"></el-option>
							<el-option label="稳定型" value="稳定型"></el-option>
							<el-option label="管理型" value="管理型"></el-option>
							<el-option label="风险关注" value="风险关注"></el-option>
						</el-select>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
						<label :style='{"margin":"0 10px 0 0","color":"#374254","display":"inline-block","lineHeight":"40px","fontSize":"14px","fontWeight":"600","height":"40px"}' class="item-label">员工姓名</label>
						<el-input v-model="searchForm.yuangongxingming" placeholder="员工姓名" @keydown.enter.native="search()" clearable style="width: 200px;"></el-input>
					</div>
					<el-button class="search" type="success" @click="search()">
						<span class="icon iconfont icon-chakan14" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","height":"40px"}'></span>
						查询
					</el-button>
					<el-button class="add" type="primary" @click="trainModel()" :loading="training">
						<span class="icon iconfont icon-shezhi" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff"}'></span>
						训练模型
					</el-button>
					<el-button class="add" type="warning" @click="updateAllProfiles()" :loading="updating">
						<span class="icon iconfont icon-refresh" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff"}'></span>
						更新所有画像
					</el-button>
				</el-row>
			</el-form>

			<!-- 统计图表区域 -->
			<el-row :gutter="20" :style='{"margin":"0 0 20px"}'>
				<el-col :span="12">
					<el-card shadow="hover">
						<div slot="header">
							<span>部门人才分布热力图</span>
						</div>
						<div id="heatmapChart" :style='{"width":"100%","height":"400px"}'></div>
					</el-card>
				</el-col>
				<el-col :span="12">
					<el-card shadow="hover">
						<div slot="header">
							<span>群体标签分布</span>
						</div>
						<div id="tagDistributionChart" :style='{"width":"100%","height":"400px"}'></div>
					</el-card>
				</el-col>
			</el-row>

			<!-- 员工画像列表 -->
			<div :style='{"width":"100%","padding":"10px"}'>
				<el-table class="tables"
					:stripe='false'
					:style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}' 
					:border='true'
					v-if="isAuth('employeeprofile','查看')"
					:data="dataList"
					v-loading="dataListLoading">
					<el-table-column :resizable='true' :sortable='false' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='false'  
						prop="yuangongxingming"
						label="员工姓名">
						<template slot-scope="scope">
							{{scope.row.yuangong ? scope.row.yuangong.yuangongxingming : '-'}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false'  
						prop="bumen"
						label="部门">
						<template slot-scope="scope">
							{{scope.row.yuangong ? scope.row.yuangong.bumen : '-'}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false'  
						prop="groupTag"
						label="群体标签">
						<template slot-scope="scope">
							<el-tag :type="getTagType(scope.row.groupTag)" size="small">{{scope.row.groupTag}}</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false'  
						prop="detailTags"
						label="细分标签">
						<template slot-scope="scope">
							<el-tag v-for="(tag, index) in getDetailTags(scope.row.detailTags)" :key="index" 
								size="small" :style='{"margin":"0 5px 5px 0"}' type="info">
								{{tag}}
							</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false'  
						prop="lastUpdateTime"
						label="最后更新时间">
						<template slot-scope="scope">
							{{scope.row.lastUpdateTime}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='false' label="操作" width="200" fixed="right">
						<template slot-scope="scope">
							<el-button class="view" v-if="isAuth('employeeprofile','查看')" type="success" size="mini" @click="viewHandler(scope.row)">
								查看详情
							</el-button>
							<el-button class="update" v-if="isAuth('employeeprofile','更新画像')" type="warning" size="mini" @click="updateProfile(scope.row.yuangongId)" :loading="updatingSingle === scope.row.yuangongId">
								更新画像
							</el-button>
						</template>
					</el-table-column>
				</el-table>
			</div>

			<!-- 分页组件 -->
			<el-pagination
				@size-change="sizeChangeHandler"
				@current-change="currentChangeHandler"
				:current-page="pageIndex"
				:page-sizes="[10, 20, 50, 100]"
				:page-size="pageSize"
				layout="total, sizes, prev, pager, next, jumper"
				:total="totalPage"
				:style='{"margin":"20px 0","textAlign":"center"}'
				v-if="totalPage > 0">
			</el-pagination>
		</template>

		<!-- 详情页 -->
		<template v-else>
			<el-card shadow="hover">
				<div slot="header">
					<el-button type="primary" @click="back()" size="small">返回</el-button>
					<span style="margin-left: 20px; font-size: 18px; font-weight: bold;">员工画像详情</span>
				</div>
				<div v-if="detailData">
					<!-- 基本信息 -->
					<el-row :gutter="20" :style='{"margin":"0 0 20px"}'>
						<el-col :span="12">
							<el-descriptions title="员工基本信息" :column="2" border>
								<el-descriptions-item label="员工姓名">{{detailData.yuangong ? detailData.yuangong.yuangongxingming : '-'}}</el-descriptions-item>
								<el-descriptions-item label="员工工号">{{detailData.yuangong ? detailData.yuangong.yuangonggonghao : '-'}}</el-descriptions-item>
								<el-descriptions-item label="部门">{{detailData.yuangong ? detailData.yuangong.bumen : '-'}}</el-descriptions-item>
								<el-descriptions-item label="职位">{{detailData.yuangong ? detailData.yuangong.zhiwei : '-'}}</el-descriptions-item>
							</el-descriptions>
						</el-col>
						<el-col :span="12">
							<el-descriptions title="画像信息" :column="2" border>
								<el-descriptions-item label="群体标签">
									<el-tag :type="getTagType(detailData.profile.groupTag)" size="medium">{{detailData.profile.groupTag}}</el-tag>
								</el-descriptions-item>
								<el-descriptions-item label="更新周期">{{detailData.profile.updateCycle}}</el-descriptions-item>
								<el-descriptions-item label="最后更新">{{detailData.profile.lastUpdateTime}}</el-descriptions-item>
								<el-descriptions-item label="创建时间">{{detailData.profile.createTime}}</el-descriptions-item>
							</el-descriptions>
						</el-col>
					</el-row>

					<!-- 细分标签 -->
					<el-card shadow="hover" :style='{"margin":"0 0 20px"}'>
						<div slot="header">
							<span>细分标签</span>
						</div>
						<div>
							<el-tag v-for="(tag, index) in getDetailTags(detailData.profile.detailTags)" :key="index" 
								size="medium" :style='{"margin":"0 10px 10px 0"}' type="info">
								{{tag}}
							</el-tag>
							<div v-if="getDetailTags(detailData.profile.detailTags).length === 0" style="color: #999;">暂无标签</div>
						</div>
					</el-card>

					<!-- 能力得分雷达图 -->
					<el-card shadow="hover" :style='{"margin":"0 0 20px"}'>
						<div slot="header">
							<span>能力得分雷达图</span>
						</div>
						<div id="radarChart" :style='{"width":"100%","height":"400px"}'></div>
					</el-card>
				</div>
			</el-card>
		</template>
	</div>
</template>

<script>
export default {
	data() {
		return {
			showFlag: true,
			dataList: [],
			dataListLoading: false,
			pageIndex: 1,
			pageSize: 10,
			totalPage: 0,
			searchForm: {
				groupTag: '',
				yuangongxingming: ''
			},
			training: false,
			updating: false,
			updatingSingle: null,
			detailData: null,
			heatmapChart: null,
			tagDistributionChart: null,
			radarChart: null
		}
	},
	mounted() {
		this.getDataList()
		this.$nextTick(() => {
			this.loadHeatmapData()
		})
	},
	methods: {
		getDataList() {
			this.dataListLoading = true
			let params = {
				page: this.pageIndex,
				limit: this.pageSize
			}
			if (this.searchForm.groupTag) {
				params.groupTag = this.searchForm.groupTag
			}
			if (this.searchForm.yuangongxingming) {
				params.yuangongxingming = this.searchForm.yuangongxingming
			}
			this.$http({
				url: this.$base.url + '/employeeprofile/page',
				method: 'get',
				params: params
			}).then(({data}) => {
				if (data && data.code === 0) {
					this.dataList = data.data.list || []
					this.totalPage = data.data.total || 0
					// 获取员工详细信息
					this.dataList.forEach(item => {
						if (item.yuangongId) {
							this.getYuangongInfo(item.yuangongId, item)
						}
					})
					// 更新标签分布图
					this.$nextTick(() => {
						this.loadTagDistribution()
					})
				} else {
					this.dataList = []
					this.totalPage = 0
				}
				this.dataListLoading = false
			})
		},
		getYuangongInfo(yuangongId, profileItem) {
			this.$http({
				url: this.$base.url + '/yuangong/info/' + yuangongId,
				method: 'get'
			}).then(({data}) => {
				if (data && data.code === 0) {
					this.$set(profileItem, 'yuangong', data.data)
				}
			})
		},
		search() {
			this.pageIndex = 1
			this.getDataList()
		},
		sizeChangeHandler(val) {
			this.pageSize = val
			this.pageIndex = 1
			this.getDataList()
		},
		currentChangeHandler(val) {
			this.pageIndex = val
			this.getDataList()
		},
		viewHandler(row) {
			this.$http({
				url: this.$base.url + '/employeeprofile/detail/' + row.id,
				method: 'get'
			}).then(({data}) => {
				if (data && data.code === 0) {
					this.detailData = data.data
					this.showFlag = false
					this.$nextTick(() => {
						this.initRadarChart()
					})
				} else {
					this.$message.error(data.msg)
				}
			})
		},
		back() {
			this.showFlag = true
			this.detailData = null
		},
		trainModel() {
			this.$confirm('确定要重新训练模型吗？这可能需要几分钟时间。', '提示', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				type: 'warning'
			}).then(() => {
				this.training = true
				this.$http({
					url: this.$base.url + '/employeeprofile/train',
					method: 'post'
				}).then(({data}) => {
					this.training = false
					if (data && data.code === 0) {
						this.$message.success('模型训练成功')
						// 训练完成后自动更新所有画像
						setTimeout(() => {
							this.updateAllProfiles()
						}, 2000)
					} else {
						this.$message.error(data.msg || '模型训练失败')
					}
				}).catch(() => {
					this.training = false
					this.$message.error('模型训练失败，请查看日志')
				})
			})
		},
		updateAllProfiles() {
			this.$confirm('确定要更新所有员工画像吗？这可能需要几分钟时间。', '提示', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				type: 'warning'
			}).then(() => {
				this.updating = true
				this.$http({
					url: this.$base.url + '/employeeprofile/updateAll',
					method: 'post'
				}).then(({data}) => {
					this.updating = false
					if (data && data.code === 0) {
						this.$message.success('员工画像更新成功')
						this.getDataList()
						this.loadHeatmapData()
						this.loadTagDistribution()
					} else {
						this.$message.error(data.msg || '员工画像更新失败')
					}
				}).catch(() => {
					this.updating = false
					this.$message.error('员工画像更新失败，请查看日志')
				})
			})
		},
		updateProfile(yuangongId) {
			this.updatingSingle = yuangongId
			this.$http({
				url: this.$base.url + '/employeeprofile/update/' + yuangongId,
				method: 'post'
			}).then(({data}) => {
				this.updatingSingle = null
				if (data && data.code === 0) {
					this.$message.success('员工画像更新成功')
					this.getDataList()
				} else {
					this.$message.error(data.msg || '员工画像更新失败')
				}
			}).catch(() => {
				this.updatingSingle = null
				this.$message.error('员工画像更新失败')
			})
		},
		loadHeatmapData() {
			this.$http({
				url: this.$base.url + '/employeeprofile/departmentHeatmap',
				method: 'get'
			}).then(({data}) => {
				if (data && data.code === 0 && data.data) {
					this.initHeatmapChart(data.data)
				}
			})
		},
		loadTagDistribution() {
			// 从后端获取所有标签分布数据
			this.$http({
				url: this.$base.url + '/employeeprofile/list',
				method: 'get',
				params: { limit: 1000 }
			}).then(({data}) => {
				if (data && data.code === 0) {
					let tagCount = {}
					(data.data || []).forEach(item => {
						if (item.groupTag) {
							tagCount[item.groupTag] = (tagCount[item.groupTag] || 0) + 1
						}
					})
					this.initTagDistributionChart(tagCount)
				}
			})
		},
		initHeatmapChart(heatmapData) {
			if (!this.heatmapChart) {
				this.heatmapChart = this.$echarts.init(document.getElementById('heatmapChart'))
			}
			
			let departments = heatmapData.departments || []
			let tags = heatmapData.tags || []
			let data = heatmapData.data || []
			
			// 构建热力图数据
			let heatmapDataArray = []
			data.forEach(item => {
				let deptIndex = departments.indexOf(item.department)
				let tagIndex = tags.indexOf(item.tag)
				if (deptIndex >= 0 && tagIndex >= 0) {
					heatmapDataArray.push([tagIndex, deptIndex, item.count])
				}
			})
			
			let option = {
				tooltip: {
					position: 'top',
					formatter: function(params) {
						return tags[params.data[0]] + '<br/>' + departments[params.data[1]] + '<br/>人数: ' + params.data[2]
					}
				},
				grid: {
					height: '50%',
					top: '10%'
				},
				xAxis: {
					type: 'category',
					data: tags,
					splitArea: {
						show: true
					}
				},
				yAxis: {
					type: 'category',
					data: departments,
					splitArea: {
						show: true
					}
				},
				visualMap: {
					min: 0,
					max: Math.max(...data.map(d => d.count), 1),
					calculable: true,
					orient: 'horizontal',
					left: 'center',
					bottom: '15%',
					inRange: {
						color: ['#50a3ba', '#eac736', '#d94e5d']
					}
				},
				series: [{
					name: '人才分布',
					type: 'heatmap',
					data: heatmapDataArray,
					label: {
						show: true
					},
					emphasis: {
						itemStyle: {
							shadowBlur: 10,
							shadowColor: 'rgba(0, 0, 0, 0.5)'
						}
					}
				}]
			}
			
			this.heatmapChart.setOption(option)
		},
		initTagDistributionChart(tagCount) {
			if (!this.tagDistributionChart) {
				this.tagDistributionChart = this.$echarts.init(document.getElementById('tagDistributionChart'))
			}
			
			let tags = Object.keys(tagCount)
			let values = Object.values(tagCount)
			
			let option = {
				tooltip: {
					trigger: 'item',
					formatter: '{a} <br/>{b}: {c} ({d}%)'
				},
				legend: {
					orient: 'vertical',
					left: 'left'
				},
				series: [
					{
						name: '标签分布',
						type: 'pie',
						radius: ['40%', '70%'],
						avoidLabelOverlap: false,
						itemStyle: {
							borderRadius: 10,
							borderColor: '#fff',
							borderWidth: 2
						},
						label: {
							show: false,
							position: 'center'
						},
						emphasis: {
							label: {
								show: true,
								fontSize: '30',
								fontWeight: 'bold'
							}
						},
						labelLine: {
							show: false
						},
						data: tags.map((tag, index) => ({
							value: values[index],
							name: tag
						}))
					}
				]
			}
			
			this.tagDistributionChart.setOption(option)
		},
		initRadarChart() {
			if (!this.detailData || !this.detailData.profile) return
			
			if (!this.radarChart) {
				this.radarChart = this.$echarts.init(document.getElementById('radarChart'))
			}
			
			try {
				let competencyScores = JSON.parse(this.detailData.profile.competencyScores || '{}')
				let indicators = []
				let values = []
				
				for (let key in competencyScores) {
					indicators.push({
						name: key,
						max: 100
					})
					values.push(competencyScores[key])
				}
				
				let option = {
					tooltip: {},
					radar: {
						indicator: indicators,
						center: ['50%', '50%'],
						radius: '70%',
						name: {
							textStyle: {
								color: '#333',
								fontSize: 14
							}
						},
						splitArea: {
							areaStyle: {
								color: ['rgba(250,250,250,0.3)', 'rgba(200,200,200,0.3)']
							}
						},
						axisLine: {
							lineStyle: {
								color: 'rgba(211, 253, 250, 0.8)'
							}
						},
						splitLine: {
							lineStyle: {
								color: 'rgba(211, 253, 250, 0.8)'
							}
						}
					},
					series: [{
						name: '能力得分',
						type: 'radar',
						data: [
							{
								value: values,
								name: '能力评估',
								areaStyle: {
									color: 'rgba(255, 200, 0, 0.4)'
								},
								lineStyle: {
									color: '#ffc800',
									width: 2
								},
								itemStyle: {
									color: '#ffc800'
								}
							}
						]
					}]
				}
				
				this.radarChart.setOption(option)
			} catch (e) {
				console.error('解析能力得分失败:', e)
			}
		},
		getTagType(tag) {
			const tagTypes = {
				'高潜力': 'success',
				'技术骨干': 'primary',
				'稳定型': 'info',
				'管理型': 'warning',
				'风险关注': 'danger'
			}
			return tagTypes[tag] || 'info'
		},
		getDetailTags(tagsStr) {
			if (!tagsStr) return []
			return tagsStr.split(',').filter(tag => tag.trim())
		},
		isAuth(tablename, button) {
			return this.$storage.getSessionStorage(tablename + '_' + button) == 'true'
		}
	},
	beforeDestroy() {
		if (this.heatmapChart) {
			this.heatmapChart.dispose()
		}
		if (this.tagDistributionChart) {
			this.tagDistributionChart.dispose()
		}
		if (this.radarChart) {
			this.radarChart.dispose()
		}
	}
}
</script>

<style lang="scss" scoped>
.tables {
	.el-table__body-wrapper {
		.el-table__body {
			tbody {
				tr {
					background-color: #fff;
					&:hover {
						background-color: #f5f7fa;
					}
				}
			}
		}
	}
}
</style>

