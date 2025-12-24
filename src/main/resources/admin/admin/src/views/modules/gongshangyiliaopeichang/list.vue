<template>
  <div class="main-content" :style='{"padding":"30px","margin":"0"}'>
    <template v-if="showFlag">
      <el-form class="center-form-pv" :inline="true" :model="searchForm" :style='{"margin":"0 0 20px"}'>
        <el-row :style='{"display":"block"}'>
          <div class="input" :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
            <label class="item-label" :style='labelStyle'>医疗机构</label>
            <el-input v-model="searchForm.yiliaoJigou" placeholder="医疗机构" @keydown.enter.native="search" clearable></el-input>
          </div>
          <div class="select" :style='{"margin":"0 10px 0 0","display":"inline-block"}'>
            <label class="item-label" :style='labelStyle'>赔偿状态</label>
            <el-select v-model="searchForm.peichangZhuangtai" placeholder="请选择" clearable>
              <el-option v-for="(item,index) in zhuangtaiOptions" :key="index" :label="item" :value="item"></el-option>
            </el-select>
          </div>
          <el-button class="search" type="success" @click="search">
            <span class="icon iconfont icon-chakan14" :style='btnIconStyle'></span>
            查询
          </el-button>
        </el-row>

        <el-row class="actions" :style='{"flexWrap":"wrap","margin":"20px 0","display":"flex"}'>
          <el-button class="add" v-if="isAuth('gongshang_yiliao_peichang','新增')" type="success" @click="addOrUpdateHandler()">
            <span class="icon iconfont icon-tianjia1" :style='btnIconStyle'></span>
            添加
          </el-button>
          <el-button class="del" v-if="isAuth('gongshang_yiliao_peichang','删除')" :disabled="!dataListSelections.length" type="danger" @click="deleteHandler()">
            <span class="icon iconfont icon-shanchu15" :style='btnIconStyle'></span>
            删除
          </el-button>
        </el-row>
      </el-form>

      <div :style='{"width":"100%","padding":"10px"}'>
        <el-table class="tables"
                  :stripe="false"
                  :style='{"width":"100%","padding":"0","borderColor":"#eee","borderStyle":"solid","borderWidth":"1px 0 0 1px","background":"#fff"}'
                  :border="true"
                  v-if="isAuth('gongshang_yiliao_peichang','查看')"
                  :data="dataList"
                  v-loading="dataListLoading"
                  @selection-change="selectionChangeHandler">
          <el-table-column type="selection" align="center" width="50"></el-table-column>
          <el-table-column type="index" label="序号" width="50"></el-table-column>
          <el-table-column prop="gongshangId" label="工伤记录ID"></el-table-column>
          <el-table-column prop="yiliaoJigou" label="医疗机构"></el-table-column>
          <el-table-column prop="yiliaoFeiyong" label="医疗费用"></el-table-column>
          <el-table-column prop="peichangJine" label="赔偿金额"></el-table-column>
          <el-table-column prop="peichangFangshi" label="赔偿方式"></el-table-column>
          <el-table-column prop="peichangZhuangtai" label="赔偿状态"></el-table-column>
          <el-table-column prop="banliRen" label="办理人"></el-table-column>
          <el-table-column width="260" label="操作">
            <template slot-scope="scope">
              <el-button class="view" v-if="isAuth('gongshang_yiliao_peichang','查看')" type="success" @click="addOrUpdateHandler(scope.row,'info')">
                <span class="icon iconfont icon-chakan2" :style='btnIconStyle'></span>查看
              </el-button>
              <el-button class="edit" v-if="isAuth('gongshang_yiliao_peichang','修改')" type="success" @click="addOrUpdateHandler(scope.row)">
                <span class="icon iconfont icon-bianji" :style='btnIconStyle'></span>修改
              </el-button>
              <el-button class="del" v-if="isAuth('gongshang_yiliao_peichang','删除')" type="danger" @click="deleteHandler(scope.row.id)">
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
  </div>
</template>

<script>
import AddOrUpdate from './add-or-update'
export default {
  components: { AddOrUpdate },
  data() {
    return {
      searchForm: {
        yiliaoJigou: '',
        peichangZhuangtai: ''
      },
      zhuangtaiOptions: ['待处理', '已赔偿', '已结案'],
      dataList: [],
      pageIndex: 1,
      pageSize: 10,
      totalPage: 0,
      dataListLoading: false,
      dataListSelections: [],
      showFlag: true,
      addOrUpdateFlag: false,
      layouts: ['total', 'prev', 'pager', 'next', 'sizes', 'jumper'],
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
      if (this.searchForm.yiliaoJigou) params['yiliaoJigou'] = '%' + this.searchForm.yiliaoJigou + '%'
      if (this.searchForm.peichangZhuangtai) params['peichangZhuangtai'] = this.searchForm.peichangZhuangtai
      this.$http({
        url: 'gongshang_yiliao_peichang/page',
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
      }).catch(() => {
        this.dataList = []
        this.totalPage = 0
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
          this.$http({ url: 'gongshang_yiliao_peichang/delete', method: 'post', data: ids }).then(({ data }) => {
            if (data && data.code === 0) {
              this.$message.success('操作成功')
              this.search()
            } else {
              this.$message.error(data.msg)
            }
          })
        })
        .catch(() => {})
    }
  }
}
</script>

<style lang="scss" scoped>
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
.center-form-pv .el-select ::v-deep .el-input__inner {
  border: 1px solid rgba(167, 180, 201, 0.3);
  border-radius: 4px;
  padding: 0 12px;
  color: #a7b4c9;
  width: 170px;
  font-size: 14px;
  height: 40px;
}
.center-form-pv .search,
.center-form-pv .actions .add,
.center-form-pv .actions .del {
  border: 0;
  cursor: pointer;
  border-radius: 4px;
  padding: 0 24px;
  margin: 4px;
  outline: none;
  color: #fff;
  font-size: 14px;
  height: 40px;
}
.center-form-pv .search { background: #2ddcd3; }
.center-form-pv .actions .add { background: #ffa22b; }
.center-form-pv .actions .del { background: #ff382b; }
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

