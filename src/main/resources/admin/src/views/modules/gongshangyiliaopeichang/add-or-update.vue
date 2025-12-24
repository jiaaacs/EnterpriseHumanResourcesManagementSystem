<template>
  <div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
    <el-form
      :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}'
      class="add-update-preview"
      ref="ruleForm"
      :model="ruleForm"
      :rules="rules"
      label-width="120px"
    >
      <el-form-item class="input" label="工伤记录ID" prop="gongshangId" :style='itemStyle'>
        <el-select v-model="ruleForm.gongshangId" placeholder="请选择工伤记录" filterable>
          <el-option v-for="item in gongshangOptions" :key="item.value" :label="item.label" :value="item.value"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item class="input" label="医疗机构" prop="yiliaoJigou" :style='itemStyle'>
        <el-input v-model="ruleForm.yiliaoJigou" placeholder="医疗机构" clearable></el-input>
      </el-form-item>
      <el-form-item class="input" label="医疗费用" prop="yiliaoFeiyong" :style='itemStyle'>
        <el-input-number v-model="ruleForm.yiliaoFeiyong" :min="0" :step="0.01" :precision="2"></el-input-number>
      </el-form-item>
      <el-form-item class="textarea" label="医疗明细" prop="yiliaoMingxi" :style='itemStyle'>
        <el-input type="textarea" v-model="ruleForm.yiliaoMingxi" :rows="3" placeholder="医疗处理及费用明细"></el-input>
      </el-form-item>
      <el-form-item class="input" label="赔偿金额" prop="peichangJine" :style='itemStyle'>
        <el-input-number v-model="ruleForm.peichangJine" :min="0" :step="0.01" :precision="2"></el-input-number>
      </el-form-item>
      <el-form-item class="input" label="赔偿方式" prop="peichangFangshi" :style='itemStyle'>
        <el-input v-model="ruleForm.peichangFangshi" placeholder="一次性/按月等" clearable></el-input>
      </el-form-item>
      <el-form-item class="textarea" label="赔偿说明" prop="peichangShuoming" :style='itemStyle'>
        <el-input type="textarea" v-model="ruleForm.peichangShuoming" :rows="3"></el-input>
      </el-form-item>
      <el-form-item class="select" label="赔偿状态" prop="peichangZhuangtai" :style='itemStyle'>
        <el-select v-model="ruleForm.peichangZhuangtai" placeholder="请选择">
          <el-option label="待处理" value="待处理"></el-option>
          <el-option label="已赔偿" value="已赔偿"></el-option>
          <el-option label="已结案" value="已结案"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item class="input" label="办理人" prop="banliRen" :style='itemStyle'>
        <el-input v-model="ruleForm.banliRen" placeholder="办理人" clearable></el-input>
      </el-form-item>
      <el-form-item class="textarea" label="备注" prop="remark" :style='itemStyle'>
        <el-input type="textarea" v-model="ruleForm.remark" :rows="2"></el-input>
      </el-form-item>

      <el-form-item class="btn" :style='{"padding":"0","margin":"0"}'>
        <el-button class="btn3" v-if="type!=='info'" type="success" @click="onSubmit">
          <span class="icon iconfont icon-tijiao20" :style='btnIconStyle'></span>提交
        </el-button>
        <el-button class="btn4" v-if="type!=='info'" type="success" @click="back">
          <span class="icon iconfont icon-quxiao16" :style='btnIconStyle'></span>取消
        </el-button>
        <el-button class="btn5" v-if="type==='info'" type="success" @click="back">
          <span class="icon iconfont icon-fanhui21" :style='btnIconStyle'></span>返回
        </el-button>
      </el-form-item>
    </el-form>
  </div>
</template>

<script>
export default {
  props: ['parent'],
  data() {
    return {
      id: '',
      type: '',
      gongshangOptions: [],
      ruleForm: {
        gongshangId: '',
        yiliaoJigou: '',
        yiliaoFeiyong: 0,
        yiliaoMingxi: '',
        peichangJine: 0,
        peichangFangshi: '',
        peichangShuoming: '',
        peichangZhuangtai: '待处理',
        banliRen: '',
        remark: ''
      },
      rules: {
        gongshangId: [{ required: true, message: '请选择工伤记录', trigger: 'change' }]
      },
      itemStyle: {"margin":"0 0 20px 0"},
      btnIconStyle: {"margin":"0 2px","fontSize":"14px","color":"#fff","height":"40px"}
    }
  },
  created() {
    this.loadGongshangOptions()
  },
  methods: {
    init(id, type, row) {
      if (id) {
        this.id = id
        this.type = type
        if (row) {
          this.ruleForm = Object.assign({}, this.ruleForm, row)
        } else if (this.type === 'info' || this.type === 'else') {
          this.info(id)
        }
      } else {
        this.type = type || ''
      }
    },
    loadGongshangOptions() {
      this.$http({
        url: 'gongshangxinxi/lists',
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.gongshangOptions = (data.data || []).map(i => ({ value: i.id, label: `${i.xingming || ''}(${i.id})` }))
        }
      })
    },
    info(id) {
      this.$http({
        url: `gongshang_yiliao_peichang/info/${id}`,
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.ruleForm = data.data
        } else {
          this.$message.error(data.msg)
        }
      })
    },
    onSubmit() {
      this.$refs['ruleForm'].validate(valid => {
        if (!valid) return
        this.$http({
          url: `gongshang_yiliao_peichang/${!this.ruleForm.id ? 'save' : 'update'}`,
          method: 'post',
          data: this.ruleForm
        }).then(({ data }) => {
          if (data && data.code === 0) {
            this.$message({
              message: '操作成功',
              type: 'success',
              duration: 1500,
              onClose: () => {
                this.parent.showFlag = true
                this.parent.addOrUpdateFlag = false
                this.parent.search()
              }
            })
          } else {
            this.$message.error(data.msg)
          }
        })
      })
    },
    back() {
      this.parent.showFlag = true
      this.parent.addOrUpdateFlag = false
      this.parent.search()
    }
  }
}
</script>

<style lang="scss" scoped>
.add-update-preview .el-form-item ::v-deep .el-form-item__label {
  padding: 0 10px 0 0;
  color: #374254;
  font-weight: 600;
  width: 120px;
  font-size: 14px;
  line-height: 40px;
  text-align: right;
}
.add-update-preview .el-form-item ::v-deep .el-form-item__content {
  margin-left: 120px;
}
.add-update-preview .el-input ::v-deep .el-input__inner,
.add-update-preview .el-select ::v-deep .el-input__inner,
.add-update-preview .el-textarea ::v-deep .el-textarea__inner {
  border: 1px solid rgba(167, 180, 201, .3);
  border-radius: 4px;
  padding: 0 12px;
  color: #a7b4c9;
  width: 400px;
  font-size: 14px;
}
.add-update-preview .el-textarea ::v-deep .el-textarea__inner {
  padding: 12px;
  height: 120px;
}
.btn .btn3, .btn .btn4, .btn .btn5 {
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
</style>

