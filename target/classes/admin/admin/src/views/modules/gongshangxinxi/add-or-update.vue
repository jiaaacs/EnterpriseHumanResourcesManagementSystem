<template>
  <div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
    <el-form
      :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}'
      class="add-update-preview"
      ref="ruleForm"
      :model="ruleForm"
      :rules="rules"
      label-width="100px"
    >
      <el-form-item class="select" label="员工ID" prop="yuangongId" :style='itemStyle'>
        <el-select v-model="ruleForm.yuangongId" placeholder="请选择员工" @change="yuangongChange" filterable>
          <el-option v-for="item in yuangongOptions" :key="item.value" :label="item.label" :value="item.value"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item class="input" label="员工姓名" prop="xingming" :style='itemStyle'>
        <el-input v-model="ruleForm.xingming" placeholder="员工姓名" readonly></el-input>
      </el-form-item>
      <el-form-item class="input" label="部门" prop="bumen" :style='itemStyle'>
        <el-input v-model="ruleForm.bumen" placeholder="部门" readonly></el-input>
      </el-form-item>
      <el-form-item class="date" label="事故时间" prop="shiguShijian" :style='itemStyle'>
        <el-date-picker v-model="ruleForm.shiguShijian" type="datetime" value-format="yyyy-MM-dd HH:mm:ss" placeholder="请选择时间"></el-date-picker>
      </el-form-item>
      <el-form-item class="input" label="事故地点" prop="shiguDidian" :style='itemStyle'>
        <el-input v-model="ruleForm.shiguDidian" placeholder="事故地点" clearable></el-input>
      </el-form-item>
      <el-form-item class="textarea" label="事故原因" prop="shiguYuanyin" :style='itemStyle'>
        <el-input type="textarea" v-model="ruleForm.shiguYuanyin" placeholder="事故原因" :rows="3"></el-input>
      </el-form-item>
      <el-form-item class="textarea" label="伤情描述" prop="shangqingMiaoshu" :style='itemStyle'>
        <el-input type="textarea" v-model="ruleForm.shangqingMiaoshu" placeholder="伤情描述" :rows="3"></el-input>
      </el-form-item>
      <el-form-item class="input" label="申报人" prop="shenbaoRen" :style='itemStyle'>
        <el-input v-model="ruleForm.shenbaoRen" placeholder="申报人" clearable></el-input>
      </el-form-item>
      <el-form-item class="date" label="申报时间" prop="shenbaoShijian" :style='itemStyle'>
        <el-date-picker v-model="ruleForm.shenbaoShijian" type="datetime" value-format="yyyy-MM-dd HH:mm:ss" placeholder="申报时间"></el-date-picker>
      </el-form-item>
      <el-form-item class="input" label="审核状态" prop="status" v-if="type==='info'" :style='itemStyle'>
        <el-input v-model="ruleForm.status" readonly></el-input>
      </el-form-item>
      <el-form-item class="textarea" label="审核备注" prop="remark" v-if="type==='info'" :style='itemStyle'>
        <el-input type="textarea" v-model="ruleForm.remark" readonly></el-input>
      </el-form-item>
      <el-form-item class="input" label="医疗费用" prop="yiliaoFeiyong" :style='itemStyle'>
        <el-input-number v-model="ruleForm.yiliaoFeiyong" :precision="2" :min="0" placeholder="医疗费用" :disabled="type==='info'"></el-input-number>
      </el-form-item>
      <el-form-item class="input" label="赔偿金额" prop="peichangJine" :style='itemStyle'>
        <el-input-number v-model="ruleForm.peichangJine" :precision="2" :min="0" placeholder="赔偿金额" :disabled="type==='info'"></el-input-number>
      </el-form-item>
      <el-form-item class="upload" label="诊断证明" prop="zhengming" :style='itemStyle'>
        <el-upload
          v-if="type!=='info'"
          :action="`${$base.url}file/upload`"
          :headers="{ token: $storage.get('Token') }"
          :on-success="zhengmingUploadSuccess"
          :on-remove="zhengmingRemove"
          :file-list="zhengmingFileList"
          :limit="1"
          accept=".pdf,.doc,.docx,.jpg,.jpeg,.png"
        >
          <el-button size="small" type="primary">点击上传</el-button>
          <div slot="tip" class="el-upload__tip">支持PDF、Word、图片格式，最多上传1个文件</div>
        </el-upload>
        <div v-else>
          <el-button v-if="ruleForm.zhengming" type="text" @click="previewFile(ruleForm.zhengming)">查看文件</el-button>
          <span v-else>-</span>
        </div>
      </el-form-item>

      <el-form-item class="btn" :style='{"padding":"0","margin":"0"}'>
        <el-button class="btn3" v-if="type!=='info'" type="success" @click="onSubmit">
          <span class="icon iconfont icon-tijiao20" :style='btnIconStyle'></span>
          提交
        </el-button>
        <el-button class="btn4" v-if="type!=='info'" type="success" @click="back">
          <span class="icon iconfont icon-quxiao16" :style='btnIconStyle'></span>
          取消
        </el-button>
        <el-button class="btn5" v-if="type==='info'" type="success" @click="back">
          <span class="icon iconfont icon-fanhui21" :style='btnIconStyle'></span>
          返回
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
      ruleForm: {
        yuangongId: '',
        xingming: '',
        bumen: '',
        shiguShijian: '',
        shiguDidian: '',
        shiguYuanyin: '',
        shangqingMiaoshu: '',
        shenbaoRen: '',
        shenbaoShijian: '',
        status: '',
        remark: '',
        yiliaoFeiyong: 0,
        peichangJine: 0,
        zhengming: ''
      },
      zhengmingFileList: [],
      yuangongOptions: [],
      rules: {
        yuangongId: [{ required: true, message: '请选择员工', trigger: 'change' }],
        shiguShijian: [{ required: true, message: '请选择事故时间', trigger: 'change' }],
        shiguDidian: [{ required: true, message: '请输入事故地点', trigger: 'blur' }]
      },
      itemStyle: {"margin":"0 0 20px 0"},
      btnIconStyle: {"margin":"0 2px","fontSize":"14px","color":"#fff","height":"40px"}
    }
  },
  created() {
    this.ruleForm.shenbaoShijian = this.getCurDateTime()
    this.initEmployeeOptions()
  },
  methods: {
    init(id, type, row) {
      if (id) {
        this.id = id
        this.type = type
        if (row) {
          // 直接使用列表行数据，避免再次请求失败导致表单为空
          this.ruleForm = Object.assign({}, this.ruleForm, row)
          this.initZhengmingFileList()
        } else if (this.type === 'info' || this.type === 'else') {
          this.info(id)
        }
      } else {
        this.type = type || ''
        this.zhengmingFileList = []
      }
    },
    initZhengmingFileList() {
      if (this.ruleForm.zhengming) {
        this.zhengmingFileList = [{
          name: this.ruleForm.zhengming.split('/').pop(),
          url: this.ruleForm.zhengming.startsWith('http') ? this.ruleForm.zhengming : (this.$base.url + this.ruleForm.zhengming)
        }]
      } else {
        this.zhengmingFileList = []
      }
    },
    initEmployeeOptions() {
      // 取员工 id + 姓名
      this.$http({
        url: 'yuangong/list',
        method: 'get',
        params: { page: 1, limit: 1000 }
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.yuangongOptions = (data.data.list || []).map(i => ({ value: i.id, label: `${i.yuangongxingming}(${i.yuangonggonghao})` }))
        }
      })
    },
    yuangongChange(val) {
      if (!val) return
      this.$http({
        url: `yuangong/info/${val}`,
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          const info = data.data
          this.ruleForm.xingming = info.yuangongxingming
          this.ruleForm.bumen = info.bumen
          this.ruleForm.shenbaoRen = info.yuangonggonghao
        }
      })
    },
    info(id) {
      this.$http({
        url: `gongshangxinxi/info/${id}`,
        method: 'get'
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.ruleForm = data.data
          this.initZhengmingFileList()
        } else {
          this.$message.error(data.msg)
        }
      })
    },
    zhengmingUploadSuccess(res, file) {
      if (res && res.code === 0) {
        this.ruleForm.zhengming = res.url
        this.$message.success('上传成功')
      } else {
        this.$message.error(res.msg || '上传失败')
      }
    },
    zhengmingRemove() {
      this.ruleForm.zhengming = ''
    },
    previewFile(file) {
      if (!file) return
      const fileUrl = file.startsWith('http') ? file : (this.$base.url + file)
      window.open(fileUrl, '_blank')
    },
    onSubmit() {
      this.$refs['ruleForm'].validate(valid => {
        if (!valid) return
        this.$http({
          url: `gongshangxinxi/${!this.ruleForm.id ? 'save' : 'update'}`,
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
    },
    getCurDateTime() {
      let currentTime = new Date()
      let year = currentTime.getFullYear()
      let month = currentTime.getMonth() + 1 < 10 ? '0' + (currentTime.getMonth() + 1) : currentTime.getMonth() + 1
      let day = currentTime.getDate() < 10 ? '0' + currentTime.getDate() : currentTime.getDate()
      let hour = currentTime.getHours()
      let minute = currentTime.getMinutes()
      let second = currentTime.getSeconds()
      return year + '-' + month + '-' + day + ' ' + hour + ':' + minute + ':' + second
    }
  }
}
</script>

<style lang="scss" scoped>
.add-update-preview .el-form-item ::v-deep .el-form-item__label {
  padding: 0 10px 0 0;
  color: #374254;
  font-weight: 600;
  width: 100px;
  font-size: 14px;
  line-height: 40px;
  text-align: right;
}
.add-update-preview .el-form-item ::v-deep .el-form-item__content {
  margin-left: 100px;
}
.add-update-preview .el-input ::v-deep .el-input__inner,
.add-update-preview .el-select ::v-deep .el-input__inner,
.add-update-preview .el-date-editor ::v-deep .el-input__inner,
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

