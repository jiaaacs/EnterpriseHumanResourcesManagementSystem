<template>
  <div class="main-content" :style='{"padding":"30px","margin":"0"}'>
    <template v-if="showFlag">
      <el-form class="center-form-pv" :inline="true" :model="searchForm" :style='{"margin":"0 0 20px"}'>
        <el-row :style='{"display":"block"}'>
          <div class="input" :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
            <label class="item-label" :style='labelStyle'>员工姓名</label>
            <el-input v-model="searchForm.xingming" placeholder="员工姓名" @keydown.enter.native="search" clearable></el-input>
          </div>
          <div class="input" :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
            <label class="item-label" :style='labelStyle'>部门</label>
            <el-input v-model="searchForm.bumen" placeholder="所属部门" @keydown.enter.native="search" clearable></el-input>
          </div>
          <div class="select" :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
            <label class="item-label" :style='labelStyle'>审核状态</label>
            <el-select v-model="searchForm.status" placeholder="请选择状态" clearable>
              <el-option v-for="(item,index) in statusOptions" :key="index" :label="item" :value="item"></el-option>
            </el-select>
          </div>
          <el-button class="search" type="success" @click="search">
            <span class="icon iconfont icon-chakan14" :style='btnIconStyle'></span>
            查询
          </el-button>
        </el-row>

        <el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
          <el-button class="add" v-if="isAuth('gongshangxinxi','新增')" type="success" @click="addOrUpdateHandler()">
            <span class="icon iconfont icon-tianjia1" :style='btnIconStyle'></span>
            添加
          </el-button>
          <el-button class="del" v-if="isAuth('gongshangxinxi','删除')" :disabled="!dataListSelections.length" type="danger" @click="deleteHandler()">
            <span class="icon iconfont icon-shanchu15" :style='btnIconStyle'></span>
            删除
          </el-button>
          <download-excel v-if="isAuth('gongshangxinxi','导出')" class="export-excel-wrapper" :data="dataList" :fields="json_fields" name="工伤信息.xls">
            <el-button class="btn18" type="success">
              <span class="icon iconfont icon-daochu4" :style='btnIconStyle'></span>
              导出
            </el-button>
          </download-excel>
        </el-row>
      </el-form>

      <div :style='{"width":"100%","padding":"10px"}'>
        <el-table class="tables"
                  :stripe="false"
                  :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}'
                  :border="true"
                  v-if="isAuth('gongshangxinxi','查看')"
                  :data="dataList"
                  v-loading="dataListLoading"
                  @selection-change="selectionChangeHandler">
          <el-table-column type="selection" align="center" width="50"></el-table-column>
          <el-table-column type="index" label="序号" width="50"></el-table-column>
          <el-table-column prop="xingming" label="员工姓名"></el-table-column>
          <el-table-column prop="bumen" label="部门"></el-table-column>
          <el-table-column prop="shiguShijian" label="事故时间"></el-table-column>
          <el-table-column prop="shiguDidian" label="事故地点"></el-table-column>
          <el-table-column prop="status" label="审核状态"></el-table-column>
          <el-table-column prop="shenbaoRen" label="申报人"></el-table-column>
          <el-table-column prop="shenbaoShijian" label="申报时间"></el-table-column>
          <el-table-column prop="yiliaoFeiyong" label="医疗费用">
            <template slot-scope="scope">
              {{ scope.row.yiliaoFeiyong ? '¥' + scope.row.yiliaoFeiyong.toFixed(2) : '¥0.00' }}
            </template>
          </el-table-column>
          <el-table-column prop="peichangJine" label="赔偿金额">
            <template slot-scope="scope">
              {{ scope.row.peichangJine ? '¥' + scope.row.peichangJine.toFixed(2) : '¥0.00' }}
            </template>
          </el-table-column>
          <el-table-column prop="zhengming" label="诊断证明" width="120">
            <template slot-scope="scope">
              <el-button v-if="scope.row.zhengming" type="text" @click="previewFile(scope.row.zhengming)">查看</el-button>
              <span v-else>-</span>
            </template>
          </el-table-column>
          <el-table-column width="320" label="操作">
            <template slot-scope="scope">
              <el-button class="view" v-if="isAuth('gongshangxinxi','查看')" type="success" @click="addOrUpdateHandler(scope.row,'info')">
                <span class="icon iconfont icon-chakan2" :style='btnIconStyle'></span>查看
              </el-button>
              <el-button class="edit" v-if="isAuth('gongshangxinxi','修改')" type="success" @click="addOrUpdateHandler(scope.row)">
                <span class="icon iconfont icon-bianji" :style='btnIconStyle'></span>修改
              </el-button>
              <el-button class="edit" v-if="isAuth('gongshangxinxi','审核') && scope.row.status==='待审核'" type="primary" @click="openAudit(scope.row)">
                <span class="icon iconfont icon-shenhe" :style='btnIconStyle'></span>审核
              </el-button>
              <el-button class="del" v-if="isAuth('gongshangxinxi','删除')" type="danger" @click="deleteHandler(scope.row.id)">
                <span class="icon iconfont icon-shanchu6" :style='btnIconStyle'></span>删除
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>

      <el-pagination
        @size-change="sizeChangeHandle"
        @current-change="currentChangeHandle"
        :current-page="pageIndex"
        background
        :page-sizes="[10, 50, 100, 200]"
        :page-size="pageSize"
        :layout="layouts.join()"
        :total="totalPage"
        prev-text="< "
        next-text="> "
        :hide-on-single-page="true"
        :style='{"width":"100%","padding":"0","margin":"20px 0 0","whiteSpace":"nowrap","color":"#333","fontWeight":"500"}'
      ></el-pagination>
    </template>

    <add-or-update v-if="addOrUpdateFlag" :parent="this" ref="addOrUpdate"></add-or-update>

    <el-dialog title="审核" :visible.sync="auditDialog" width="450px">
      <el-form :model="shForm" label-width="90px">
        <el-form-item label="审核状态">
          <el-select v-model="shForm.status" placeholder="请选择">
            <el-option label="已通过" value="已通过"></el-option>
            <el-option label="未通过" value="未通过"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="审核备注">
          <el-input type="textarea" v-model="shForm.remark" placeholder="备注"></el-input>
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="auditDialog=false">取消</el-button>
        <el-button type="primary" @click="submitAudit">确定</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import axios from 'axios'
import AddOrUpdate from './add-or-update'
export default {
  components: { AddOrUpdate },
  data() {
    return {
      searchForm: {
        xingming: '',
        bumen: '',
        status: ''
      },
      statusOptions: ['待审核', '已通过', '未通过'],
      dataList: [],
      pageIndex: 1,
      pageSize: 10,
      totalPage: 0,
      dataListLoading: false,
      dataListSelections: [],
      showFlag: true,
      addOrUpdateFlag: false,
      layouts: ['total', 'prev', 'pager', 'next', 'sizes', 'jumper'],
      json_fields: {
        '员工姓名': 'xingming',
        '部门': 'bumen',
        '事故时间': 'shiguShijian',
        '事故地点': 'shiguDidian',
        '事故原因': 'shiguYuanyin',
        '伤情描述': 'shangqingMiaoshu',
        '申报人': 'shenbaoRen',
        '申报时间': 'shenbaoShijian',
        '审核状态': 'status',
        '审核备注': 'remark',
        '医疗费用': 'yiliaoFeiyong',
        '赔偿金额': 'peichangJine',
        '诊断证明': 'zhengming'
      },
      auditDialog: false,
      shForm: { id: '', status: '已通过', remark: '' },
      labelStyle: {"margin":"0 10px 0 0","color":"#374254","display":"inline-block","lineHeight":"40px","fontSize":"14px","fontWeight":"600","height":"40px"},
      btnIconStyle: {"margin":"0 2px","fontSize":"14px","color":"#fff","height":"40px"}
    }
  },
  created() {
    this.getDataList()
  },
  methods: {
    search() {
      this.pageIndex = 1
      this.getDataList()
    },
    getDataList() {
      this.dataListLoading = true
      let params = {
        page: this.pageIndex,
        limit: this.pageSize,
        sort: 'id',
        order: 'desc'
      }
      if (this.searchForm.xingming) params['xingming'] = '%' + this.searchForm.xingming + '%'
      if (this.searchForm.bumen) params['bumen'] = '%' + this.searchForm.bumen + '%'
      if (this.searchForm.status) params['status'] = this.searchForm.status
      this.$http({
        url: 'gongshangxinxi/page',
        method: 'get',
        params
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.dataList = data.data.list
          this.totalPage = data.data.total
        } else {
          this.dataList = []
          this.totalPage = 0
        }
        this.dataListLoading = false
      })
    },
    sizeChangeHandle(val) {
      this.pageSize = val
      this.pageIndex = 1
      this.getDataList()
    },
    currentChangeHandle(val) {
      this.pageIndex = val
      this.getDataList()
    },
    selectionChangeHandler(val) {
      this.dataListSelections = val
    },
    addOrUpdateHandler(row, type) {
      const id = row && row.id ? row.id : row
      this.showFlag = false
      this.addOrUpdateFlag = true
      if (type !== 'info') type = 'else'
      this.$nextTick(() => {
        this.$refs.addOrUpdate.init(id, type, row && row.id ? row : null)
      })
    },
    deleteHandler(id) {
      const ids = id ? [Number(id)] : this.dataListSelections.map(i => Number(i.id))
      this.$confirm(`确定进行[${id ? '删除' : '批量删除'}]操作?`, '提示', { type: 'warning' })
        .then(() => {
          this.$http({ url: 'gongshangxinxi/delete', method: 'post', data: ids }).then(({ data }) => {
            if (data && data.code === 0) {
              this.$message.success('操作成功')
              this.search()
            } else {
              this.$message.error(data.msg)
            }
          })
        })
        .catch(() => {})
    },
    openAudit(row) {
      this.shForm = { id: row.id, status: '已通过', remark: '' }
      this.auditDialog = true
    },
    submitAudit() {
      this.$http({
        url: 'gongshangxinxi/update',
        method: 'post',
        data: { id: this.shForm.id, status: this.shForm.status, remark: this.shForm.remark }
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.$message.success('审核成功')
          this.auditDialog = false
          this.search()
        } else {
          this.$message.error(data.msg)
        }
      })
    },
    download(file) {
      const arr = file.replace(new RegExp('upload/', 'g'), '')
      axios.get(this.$base.url + 'file/download?fileName=' + arr, {
        headers: { token: this.$storage.get('Token') },
        responseType: 'blob'
      }).then(({ data }) => {
        const objectUrl = window.URL.createObjectURL(new Blob([data]))
        const a = document.createElement('a')
        a.href = objectUrl
        a.download = arr
        a.dispatchEvent(new MouseEvent('click', { bubbles: true, cancelable: true, view: window }))
        window.URL.revokeObjectURL(data)
      })
    },
    previewFile(file) {
      if (!file) return
      const fileUrl = file.startsWith('http') ? file : (this.$base.url + file)
      window.open(fileUrl, '_blank')
    }
  }
}
</script>

<style lang="scss" scoped>
.export-excel-wrapper {
  display: inline-block;
}
.item-label {
  margin: 0 10px 0 0;
  color: #374254;
  display: inline-block;
  line-height: 40px;
  font-size: 14px;
  font-weight: 600;
  height: 40px;
}
.center-form-pv .el-input ::v-deep .el-input__inner,
.center-form-pv .el-select ::v-deep .el-input__inner,
.center-form-pv .el-date-editor ::v-deep .el-input__inner {
  border: 1px solid rgba(167, 180, 201, 0.3);
  border-radius: 4px;
  padding: 0 12px;
  color: #a7b4c9;
  width: 170px;
  font-size: 14px;
  height: 40px;
}
.center-form-pv .search {
  border: 0;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 24px;
  outline: none;
  color: #fff;
  background: #2ddcd3;
  width: auto;
  font-size: 14px;
  height: 40px;
}
.center-form-pv .actions .add {
  border: 0;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 24px;
  margin: 4px;
  outline: none;
  color: #fff;
  background: #ffa22b;
  font-size: 14px;
  height: 40px;
}
.center-form-pv .actions .del {
  border: 0;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 24px;
  margin: 4px;
  outline: none;
  color: #fff;
  background: #ff382b;
  font-size: 14px;
  height: 40px;
}
.center-form-pv .actions .btn18 {
  border: 0;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 24px;
  margin: 4px;
  outline: none;
  color: #fff;
  background: #ff2b88;
  font-size: 14px;
  height: 40px;
}
.el-table ::v-deep .el-table__header-wrapper thead tr th {
  padding: 12px 0;
  border-color: rgba(167, 180, 201, 0.3);
  border-width: 2px 1px 1px 0;
  border-style: solid;
  text-align: left;
}
.el-table ::v-deep .el-table__body-wrapper tbody tr td {
  padding: 12px 0;
  color: #999;
  background: #fff;
  border-color: rgba(167, 180, 201, 0.3);
  border-width: 0 1px 1px 0;
  border-style: solid;
  text-align: left;
}
.el-table ::v-deep .el-table__body-wrapper tbody tr td .view,
.el-table ::v-deep .el-table__body-wrapper tbody tr td .edit,
.el-table ::v-deep .el-table__body-wrapper tbody tr td .del {
  border: 0;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 24px;
  margin: 0 10px 10px 0;
  outline: none;
  color: #fff;
  font-size: 14px;
  height: 32px;
}
.el-table ::v-deep .el-table__body-wrapper tbody tr td .view { background: #2ddcd3; }
.el-table ::v-deep .el-table__body-wrapper tbody tr td .edit { background: #4771db; }
.el-table ::v-deep .el-table__body-wrapper tbody tr td .del { background: #ff382b; }
</style>

