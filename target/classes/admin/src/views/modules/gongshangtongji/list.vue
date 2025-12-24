<template>
  <div class="main-content" :style='{"padding":"30px","margin":"0"}'>
    <div class="filters" :style='{"margin":"0 0 20px"}'>
      <el-date-picker v-model="dateRange" type="daterange" start-placeholder="开始日期" end-placeholder="结束日期" value-format="yyyy-MM-dd" />
      <el-button type="success" style="margin-left:10px" @click="loadCharts">筛选</el-button>
    </div>
    <el-row :gutter="20">
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">按部门工伤数量</div>
          <div ref="deptChart" class="chart-box"></div>
        </div>
      </el-col>
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">按月份工伤数量</div>
          <div ref="monthChart" class="chart-box"></div>
        </div>
      </el-col>
    </el-row>
    <el-row :gutter="20" style="margin-top:20px">
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">审核状态分布</div>
          <div ref="statusChart" class="chart-box"></div>
        </div>
      </el-col>
      <el-col :span="12">
        <div class="chart-card">
          <div class="chart-title">赔偿状态分布</div>
          <div ref="compChart" class="chart-box"></div>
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
      this.statusChart = echarts.init(this.$refs.statusChart)
      this.compChart = echarts.init(this.$refs.compChart)
    },
    disposeCharts() {
      ;[this.deptChart, this.monthChart, this.statusChart, this.compChart].forEach(c => c && c.dispose && c.dispose())
    },
    resizeCharts() {
      ;[this.deptChart, this.monthChart, this.statusChart, this.compChart].forEach(c => c && c.resize && c.resize())
    },
    loadCharts() {
      const params = {}
      if (this.dateRange && this.dateRange.length === 2) {
        params.remindstart = this.dateRange[0]
        params.remindend = this.dateRange[1]
      }
      // 部门数量
      this.$http({ url: 'group/gongshangxinxi/bumen', method: 'get', params }).then(({ data }) => {
        if (data && data.code === 0) {
          const list = data.data || []
          this.deptChart.setOption({
            tooltip: { trigger: 'axis' },
            xAxis: { type: 'category', data: list.map(i => i.bumen || '未知') },
            yAxis: { type: 'value' },
            series: [{ type: 'bar', data: list.map(i => i.total || 0), itemStyle: { color: '#4771db' } }]
          })
        }
      })
      // 月份数量 - 直接从列表接口获取数据，然后按月份分组统计
      const monthParams = { page: 1, limit: 10000, sort: 'shigu_shijian', order: 'asc' }
      if (this.dateRange && this.dateRange.length === 2) {
        // 添加时间范围过滤 - 使用 between 参数格式：{column}_start 和 {column}_end
        monthParams['shigu_shijian_start'] = this.dateRange[0] + ' 00:00:00'
        monthParams['shigu_shijian_end'] = this.dateRange[1] + ' 23:59:59'
      }
      this.$http({ url: 'gongshangxinxi/page', method: 'get', params: monthParams }).then(({ data }) => {
        if (data && data.code === 0 && data.data && data.data.list) {
          let list = data.data.list || []
          
          // 如果设置了时间范围，在前端再次过滤（确保准确性）
          // 注意：后端已经通过 shigu_shijian_start 和 shigu_shijian_end 参数过滤了，这里可以不再过滤
          // 但为了确保准确性，还是在前端再次过滤一次
          if (this.dateRange && this.dateRange.length === 2) {
            const startDate = new Date(this.dateRange[0] + ' 00:00:00')
            const endDate = new Date(this.dateRange[1] + ' 23:59:59')
            list = list.filter(item => {
              if (!item.shiguShijian) return false
              const itemDate = new Date(item.shiguShijian)
              return itemDate >= startDate && itemDate <= endDate
            })
          }
          
          // 按月份分组统计
          const monthMap = {}
          list.forEach(item => {
            if (item.shiguShijian) {
              const date = new Date(item.shiguShijian)
              const year = date.getFullYear()
              const month = date.getMonth() + 1
              const monthKey = year + '-' + (month < 10 ? '0' + month : month)
              monthMap[monthKey] = (monthMap[monthKey] || 0) + 1
            }
          })
          
          // 转换为数组并排序
          const monthData = Object.keys(monthMap).sort().map(key => ({
            month: key,
            count: monthMap[key]
          }))
          
          if (monthData.length > 0) {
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
          } else {
            // 没有数据时显示提示
            this.monthChart.setOption({
              tooltip: { trigger: 'axis' },
              xAxis: { type: 'category', data: [] },
              yAxis: { type: 'value' },
              series: [{ type: 'line', data: [], smooth: true, itemStyle: { color: '#2ddcd3' } }],
              graphic: [{
                type: 'text',
                left: 'center',
                top: 'middle',
                style: { text: '暂无数据', fontSize: 16, fill: '#999' }
              }]
            })
          }
        } else {
          // 如果接口失败，显示空图表
          this.monthChart.setOption({
            tooltip: { trigger: 'axis' },
            xAxis: { type: 'category', data: [] },
            yAxis: { type: 'value' },
            series: [{ type: 'line', data: [], smooth: true, itemStyle: { color: '#2ddcd3' } }],
            graphic: [{
              type: 'text',
              left: 'center',
              top: 'middle',
              style: { text: '数据加载失败', fontSize: 16, fill: '#999' }
            }]
          })
        }
      }).catch((err) => {
        // 错误处理
        console.error('加载月份统计数据失败:', err)
        this.monthChart.setOption({
          tooltip: { trigger: 'axis' },
          xAxis: { type: 'category', data: [] },
          yAxis: { type: 'value' },
          series: [{ type: 'line', data: [], smooth: true, itemStyle: { color: '#2ddcd3' } }],
          graphic: [{
            type: 'text',
            left: 'center',
            top: 'middle',
            style: { text: '数据加载失败', fontSize: 16, fill: '#999' }
          }]
        })
      })
      // 审核状态
      this.$http({ url: 'group/gongshangxinxi/status', method: 'get', params }).then(({ data }) => {
        if (data && data.code === 0) {
          const list = data.data || []
          this.statusChart.setOption({
            tooltip: { trigger: 'item' },
            legend: { top: '5%' },
            series: [{
              type: 'pie',
              radius: ['30%', '60%'],
              data: list.map(i => ({ name: i.status || '未知', value: i.total || 0 }))
            }]
          })
        }
      })
      // 赔偿状态
      this.$http({ url: 'group/gongshangyiliaopeichang/peichang_zhuangtai', method: 'get', params }).then(({ data }) => {
        if (data && data.code === 0) {
          const list = data.data || []
          this.compChart.setOption({
            tooltip: { trigger: 'item' },
            legend: { top: '5%' },
            series: [{
              type: 'pie',
              radius: ['30%', '60%'],
              data: list.map(i => ({ name: i.peichangZhuangtai || i.peichang_zhuangtai || '未知', value: i.total || 0 }))
            }]
          })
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

