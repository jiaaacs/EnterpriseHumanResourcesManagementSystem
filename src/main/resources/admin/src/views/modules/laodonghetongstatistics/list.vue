<template>
  <div class="main-content" :style='{"padding":"30px","margin":"0"}'>
    <div class="filters" :style='{"margin":"0 0 20px"}'>
      <el-date-picker v-model="dateRange" type="daterange" start-placeholder="开始日期" end-placeholder="结束日期" value-format="yyyy-MM-dd" />
      <el-button type="success" style="margin-left:10px" @click="loadCharts">筛选</el-button>
    </div>
    <el-row :gutter="20">
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">按部门合同数量</div>
          <div ref="deptChart" class="chart-box"></div>
        </div>
      </el-col>
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">按月份合同数量</div>
          <div ref="monthChart" class="chart-box"></div>
        </div>
      </el-col>
    </el-row>
    <el-row :gutter="20" style="margin-top:20px">
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">续签状态分布</div>
          <div ref="renewalChart" class="chart-box"></div>
        </div>
      </el-col>
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">预警状态分布</div>
          <div ref="warningChart" class="chart-box"></div>
        </div>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import * as echarts from 'echarts'
export default {
  data() {
    return {
      dateRange: []
    }
  },
  mounted() {
    this.initCharts()
    this.loadCharts()
    window.addEventListener('resize', this.resizeCharts)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.resizeCharts)
    this.disposeCharts()
  },
  methods: {
    initCharts() {
      this.deptChart = echarts.init(this.$refs.deptChart)
      this.monthChart = echarts.init(this.$refs.monthChart)
      this.renewalChart = echarts.init(this.$refs.renewalChart)
      this.warningChart = echarts.init(this.$refs.warningChart)
    },
    disposeCharts() {
      ;[this.deptChart, this.monthChart, this.renewalChart, this.warningChart].forEach(c => c && c.dispose && c.dispose())
    },
    resizeCharts() {
      ;[this.deptChart, this.monthChart, this.renewalChart, this.warningChart].forEach(c => c && c.resize && c.resize())
    },
    loadCharts() {
      const params = {}
      if (this.dateRange && this.dateRange.length === 2) {
        params.startDate = this.dateRange[0]
        params.endDate = this.dateRange[1]
      }
      // 综合统计
      this.$http({ url: 'laodonghetongstatistics/comprehensive', method: 'get', params }).then(({ data }) => {
        if (data && data.code === 0) {
          const result = data.data || {}
          // 按部门统计
          if (result.deptCount) {
            const deptData = Object.keys(result.deptCount).map(key => ({
              name: key,
              value: result.deptCount[key]
            }))
            this.deptChart.setOption({
              tooltip: { trigger: 'axis' },
              xAxis: { type: 'category', data: deptData.map(i => i.name) },
              yAxis: { type: 'value' },
              series: [{ type: 'bar', data: deptData.map(i => i.value), itemStyle: { color: '#4771db' } }]
            })
          }
          // 按月份统计
          if (result.monthCount) {
            const monthData = Object.keys(result.monthCount).sort().map(key => ({
              month: key,
              count: result.monthCount[key]
            }))
            this.monthChart.setOption({
              tooltip: { trigger: 'axis' },
              xAxis: { 
                type: 'category', 
                data: monthData.map(i => i.month),
                axisLabel: { rotate: 45 }
              },
              yAxis: { type: 'value', minInterval: 1 },
              series: [{ 
                type: 'line', 
                data: monthData.map(i => i.count), 
                smooth: true, 
                itemStyle: { color: '#2ddcd3' },
                areaStyle: { color: 'rgba(45, 220, 211, 0.2)' },
                label: { show: true, position: 'top' }
              }]
            })
          }
        }
      })
      // 状态统计
      this.$http({ url: 'laodonghetongstatistics/countByStatus', method: 'get', params }).then(({ data }) => {
        if (data && data.code === 0) {
          const result = data.data || {}
          // 续签状态
          if (result.renewalStatus) {
            const renewalData = Object.keys(result.renewalStatus).map(key => ({
              name: key,
              value: result.renewalStatus[key]
            }))
            this.renewalChart.setOption({
              tooltip: { trigger: 'item' },
              legend: { top: '5%' },
              series: [{
                type: 'pie',
                radius: ['30%', '60%'],
                data: renewalData
              }]
            })
          }
          // 预警状态
          if (result.warningStatus) {
            const warningData = Object.keys(result.warningStatus).map(key => ({
              name: key,
              value: result.warningStatus[key]
            }))
            this.warningChart.setOption({
              tooltip: { trigger: 'item' },
              legend: { top: '5%' },
              series: [{
                type: 'pie',
                radius: ['30%', '60%'],
                data: warningData
              }]
            })
          }
        }
      })
    }
  }
}
</script>

<style scoped>
.chart-card {
  background: #fff;
  border: 1px solid #eee;
  border-radius: 6px;
  padding: 10px;
}
.chart-title {
  font-weight: 600;
  margin: 6px 0 10px;
}
.chart-box {
  width: 100%;
  height: 320px;
}
</style>
