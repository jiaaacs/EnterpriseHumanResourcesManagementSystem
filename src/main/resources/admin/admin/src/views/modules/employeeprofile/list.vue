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
						<div id="tagDistributionChart" 
							:style='{"width":"100%","height":"400px","minHeight":"400px","display":"block","position":"relative"}' 
							ref="tagDistributionChartRef">
						</div>
					</el-card>
				</el-col>
			</el-row>

			<!-- 员工画像列表 -->
			<div :style='{"width":"100%","padding":"10px"}'>
				<!-- 调试信息：显示权限检查结果和数据列表长度 -->
				<!-- <div style="padding: 10px; background: #f0f0f0; margin-bottom: 10px;">
					权限检查结果: {{ isAuth('employeeprofile','查看') }}, 数据列表长度: {{ dataList.length }}, 总数: {{ totalPage }}
				</div> -->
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
		// 延迟加载图表，确保DOM完全渲染
		this.$nextTick(() => {
			setTimeout(() => {
				this.loadHeatmapData()
				this.loadTagDistribution()
			}, 1000)
		})
		// 监听窗口大小改变事件
		window.addEventListener('resize', this.handleResize)
		// 添加一个强制初始化机制，确保图表能显示
		setTimeout(() => {
			if (!this.tagDistributionChart) {
				console.warn('图表未初始化，尝试强制初始化')
				this.loadTagDistribution()
			}
		}, 2000)
	},
	watch: {
		showFlag(newVal) {
			// 当显示列表页时，确保图表已初始化
			if (newVal) {
				this.$nextTick(() => {
					setTimeout(() => {
						if (!this.tagDistributionChart) {
							console.log('检测到图表未初始化，重新加载')
							this.loadTagDistribution()
						} else {
							// 如果图表已存在，调整大小
							this.tagDistributionChart.resize()
						}
					}, 500)
				})
			}
		}
	},
	updated() {
		// 当组件更新时，如果图表已创建，重新调整大小
		if (this.tagDistributionChart && this.showFlag) {
			this.$nextTick(() => {
				setTimeout(() => {
					if (this.tagDistributionChart) {
						this.tagDistributionChart.resize()
					}
				}, 100)
			})
		}
	},
	methods: {
		handleResize() {
			// 窗口大小改变时，调整图表大小
			if (this.tagDistributionChart) {
				this.tagDistributionChart.resize()
			}
			if (this.heatmapChart) {
				this.heatmapChart.resize()
			}
		},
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
					console.log('获取到的数据列表:', this.dataList)
					console.log('数据总数:', this.totalPage)
					// 获取员工详细信息
					this.dataList.forEach(item => {
						if (item.yuangongId) {
							this.getYuangongInfo(item.yuangongId, item)
						}
					})
					// 更新标签分布图（延迟调用，确保数据加载完成）
					this.$nextTick(() => {
						setTimeout(() => {
							this.loadTagDistribution()
						}, 300)
					})
				} else {
					console.log('API返回错误:', data)
					this.dataList = []
					this.totalPage = 0
				}
				this.dataListLoading = false
			}).catch((error) => {
				console.error('获取数据失败:', error)
				this.dataList = []
				this.totalPage = 0
				this.dataListLoading = false
				this.$message.error('获取数据失败，请检查网络连接')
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
						// 延迟刷新图表，确保数据已更新
						this.$nextTick(() => {
							setTimeout(() => {
								this.loadHeatmapData()
								this.loadTagDistribution()
							}, 500)
						})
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
					this.$nextTick(() => {
						this.initHeatmapChart(data.data)
					})
				}
			}).catch(() => {
				// 如果请求失败，初始化空图表
				this.$nextTick(() => {
					if (document.getElementById('heatmapChart')) {
						this.initHeatmapChart({ departments: [], tags: [], data: [] })
					}
				})
			})
		},
		loadTagDistribution() {
			// 从后端获取标签分布统计数据
			const apiUrl = this.$base.url + '/employeeprofile/tagDistribution'
			console.log('请求标签分布数据，URL:', apiUrl)
			
			this.$http({
				url: apiUrl,
				method: 'get'
			}).then((response) => {
				console.log('标签分布API完整响应:', response)
				const data = response.data || response
				console.log('标签分布API返回数据:', data)
				
				if (data && data.code === 0) {
					let tagCount = data.data || {}
					console.log('标签统计数据:', tagCount, '标签数量:', Object.keys(tagCount).length)
					
					// 如果数据为空，使用测试数据（仅用于调试）
					if (Object.keys(tagCount).length === 0) {
						console.warn('数据库中没有标签数据，使用空图表显示')
					}
					
					// 确保DOM完全准备好后再初始化图表
					this.$nextTick(() => {
						setTimeout(() => {
							this.initTagDistributionChart(tagCount)
						}, 300)
					})
				} else {
					console.warn('获取标签分布数据失败或数据为空，code:', data?.code, 'data:', data)
					// 即使没有数据，也初始化空图表
					this.$nextTick(() => {
						setTimeout(() => {
							this.initTagDistributionChart({})
						}, 300)
					})
				}
			}).catch((error) => {
				console.error('获取标签分布数据出错:', error)
				console.error('错误详情:', error.response || error.message)
				// 如果请求失败，初始化空图表
				this.$nextTick(() => {
					setTimeout(() => {
						this.initTagDistributionChart({})
					}, 300)
				})
			})
		},
		initHeatmapChart(heatmapData) {
			const chartDom = document.getElementById('heatmapChart')
			if (!chartDom) {
				return
			}
			if (!this.heatmapChart) {
				this.heatmapChart = this.$echarts.init(chartDom)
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
					max: data.length > 0 ? Math.max(...data.map(d => d.count || 0), 1) : 1,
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
			console.log('开始初始化标签分布图表, tagCount:', tagCount)
			console.log('当前showFlag状态:', this.showFlag)
			
			// 如果不在列表页，不初始化图表
			if (!this.showFlag) {
				console.warn('当前不在列表页，跳过图表初始化')
				return
			}
			
			// 多次尝试获取DOM元素，最多尝试10次
			let retryCount = 0
			const maxRetries = 10
			
			const tryInit = () => {
				// 再次检查是否在列表页
				if (!this.showFlag) {
					console.warn('页面已切换，停止初始化图表')
					return
				}
				
				let chartDom = document.getElementById('tagDistributionChart')
				if (!chartDom) {
					retryCount++
					if (retryCount < maxRetries) {
						console.warn(`第${retryCount}次尝试：找不到标签分布图表容器元素，300ms后重试`)
						setTimeout(tryInit, 300)
					} else {
						console.error('多次重试后仍然找不到标签分布图表容器元素')
						// 最后一次尝试使用ref
						if (this.$refs.tagDistributionChartRef) {
							console.log('使用ref找到容器元素')
							this.doInitTagChart(this.$refs.tagDistributionChartRef, tagCount)
						}
					}
					return
				}
				
				// 找到DOM元素后，检查是否可见
				if (chartDom.offsetWidth === 0 || chartDom.offsetHeight === 0) {
					retryCount++
					if (retryCount < maxRetries) {
						console.warn(`第${retryCount}次尝试：图表容器尺寸为0 (${chartDom.offsetWidth}x${chartDom.offsetHeight})，300ms后重试`)
						setTimeout(tryInit, 300)
					} else {
						console.error('多次重试后图表容器尺寸仍为0，强制初始化')
						// 即使尺寸为0也尝试初始化
						this.doInitTagChart(chartDom, tagCount)
					}
					return
				}
				
				// DOM元素和尺寸都准备好了，开始初始化图表
				console.log('DOM元素准备就绪，尺寸:', chartDom.offsetWidth, 'x', chartDom.offsetHeight)
				this.doInitTagChart(chartDom, tagCount)
			}
			
			tryInit()
		},
		doInitTagChart(chartDom, tagCount) {
			console.log('开始创建标签分布图表实例, tagCount:', tagCount, '容器尺寸:', chartDom.offsetWidth, 'x', chartDom.offsetHeight)
			
			// 检查ECharts是否可用
			if (!this.$echarts) {
				console.error('ECharts未初始化，无法创建图表')
				return
			}
			
			// 如果图表已存在，先销毁
			if (this.tagDistributionChart) {
				try {
					this.tagDistributionChart.dispose()
				} catch (e) {
					console.warn('销毁旧图表实例时出错:', e)
				}
				this.tagDistributionChart = null
			}
			
			try {
				// 初始化图表
				this.tagDistributionChart = this.$echarts.init(chartDom)
				console.log('图表实例创建成功')
			} catch (e) {
				console.error('创建图表实例失败:', e)
				return
			}
			
			let tags = Object.keys(tagCount || {})
			let values = Object.values(tagCount || {})
			
			console.log('标签数量:', tags.length, '标签列表:', tags, '标签值:', values)
			
			// 如果没有数据，显示空状态
			if (tags.length === 0 || values.length === 0 || values.every(v => v === 0)) {
				console.log('没有标签数据，显示空状态')
				try {
					const emptyOption = {
						title: {
							text: '暂无数据',
							left: 'center',
							top: 'center',
							textStyle: {
								color: '#999',
								fontSize: 16
							}
						},
						graphic: {
							elements: [{
								type: 'text',
								left: 'center',
								top: 'middle',
								style: {
									text: '暂无标签分布数据',
									fontSize: 14,
									fill: '#999'
								}
							}]
						}
					}
					this.tagDistributionChart.setOption(emptyOption, true)
					console.log('空状态图表设置成功')
					// 确保图表渲染
					setTimeout(() => {
						if (this.tagDistributionChart) {
							this.tagDistributionChart.resize()
							console.log('空状态图表resize完成')
						}
					}, 100)
				} catch (e) {
					console.error('设置空状态失败:', e)
				}
				return
			}
			
			// 构建饼图数据
			let pieData = tags.map((tag, index) => ({
				value: values[index] || 0,
				name: tag
			})).filter(item => item.value > 0) // 过滤掉值为0的数据
			
			console.log('饼图数据:', pieData)
			
			// 如果没有有效数据，显示空状态
			if (pieData.length === 0) {
				console.log('饼图数据为空，显示空状态')
				try {
					const emptyOption = {
						title: {
							text: '暂无数据',
							left: 'center',
							top: 'center',
							textStyle: {
								color: '#999',
								fontSize: 16
							}
						},
						graphic: {
							elements: [{
								type: 'text',
								left: 'center',
								top: 'middle',
								style: {
									text: '暂无标签分布数据',
									fontSize: 14,
									fill: '#999'
								}
							}]
						}
					}
					this.tagDistributionChart.setOption(emptyOption, true)
					console.log('空状态图表设置成功')
					setTimeout(() => {
						if (this.tagDistributionChart) {
							this.tagDistributionChart.resize()
							console.log('空状态图表resize完成')
						}
					}, 100)
				} catch (e) {
					console.error('设置空状态失败:', e)
				}
				return
			}
			
			// 定义标签颜色映射
			const tagColors = {
				'高潜力': '#67C23A',
				'技术骨干': '#409EFF',
				'稳定型': '#909399',
				'管理型': '#E6A23C',
				'风险关注': '#F56C6C'
			}
			
			// 使用更简单的配置确保图表能显示
			let option = {
				tooltip: {
					trigger: 'item',
					formatter: '{a} <br/>{b}: {c} ({d}%)'
				},
				legend: {
					orient: 'vertical',
					left: 'left',
					top: 'middle',
					itemWidth: 14,
					itemHeight: 14,
					textStyle: {
						fontSize: 12
					},
					data: tags.filter((tag, index) => values[index] > 0)
				},
				series: [
					{
						name: '标签分布',
						type: 'pie',
						radius: ['40%', '70%'],
						center: ['60%', '50%'],
						avoidLabelOverlap: true,
						itemStyle: {
							borderRadius: 8,
							borderColor: '#fff',
							borderWidth: 2,
							color: function(params) {
								return tagColors[params.name] || '#409EFF'
							}
						},
						label: {
							show: true,
							formatter: '{b}\n{c} ({d}%)',
							fontSize: 12
						},
						labelLine: {
							show: true,
							length: 15,
							length2: 10
						},
						emphasis: {
							itemStyle: {
								shadowBlur: 10,
								shadowOffsetX: 0,
								shadowColor: 'rgba(0, 0, 0, 0.5)'
							}
						},
						data: pieData
					}
				]
			}
			
			try {
				this.tagDistributionChart.setOption(option, true)
				console.log('图表配置设置成功，数据点数量:', pieData.length)
				
				// 确保图表渲染
				setTimeout(() => {
					if (this.tagDistributionChart) {
						this.tagDistributionChart.resize()
						console.log('图表resize完成')
					}
				}, 100)
			} catch (e) {
				console.error('设置图表配置失败:', e)
			}
		},
		initRadarChart() {
			if (!this.detailData || !this.detailData.profile) return
			
			const chartDom = document.getElementById('radarChart')
			if (!chartDom) {
				return
			}
			if (!this.radarChart) {
				this.radarChart = this.$echarts.init(chartDom)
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
		}
		// isAuth方法已在main.js中注册为全局方法(Vue.prototype.isAuth)，直接使用即可
	},
	beforeDestroy() {
		// 移除窗口resize监听
		window.removeEventListener('resize', this.handleResize)
		// 销毁图表实例
		if (this.heatmapChart) {
			this.heatmapChart.dispose()
			this.heatmapChart = null
		}
		if (this.tagDistributionChart) {
			this.tagDistributionChart.dispose()
			this.tagDistributionChart = null
		}
		if (this.radarChart) {
			this.radarChart.dispose()
			this.radarChart = null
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

