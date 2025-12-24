<template>
  <div class="peixun-wrapper">
    <el-card shadow="never">
      <div class="header">
        <div class="header-left">
          <el-input
            v-model="searchName"
            placeholder="按培训名称搜索"
            clearable
            class="search-input"
            @keyup.enter.native="handleSearch"
          />
          <el-select v-model="searchStatus" placeholder="培训状态" clearable style="width: 140px;">
            <el-option label="未开始" value="未开始" />
            <el-option label="进行中" value="进行中" />
            <el-option label="已完成" value="已完成" />
          </el-select>
          <el-button type="primary" @click="handleSearch">筛选</el-button>
        </div>
        <div>
          <el-button
            type="success"
            icon="el-icon-plus"
            v-if="canManage"
            @click="openDialog()"
          >
            发布培训
          </el-button>
        </div>
      </div>

      <el-table :data="filteredList" v-loading="loading" style="width: 100%;">
        <el-table-column prop="peixunName" label="培训名称" min-width="180" />
        <el-table-column prop="peixunType" label="培训类型" width="120" />
        <el-table-column prop="peixunObject" label="培训对象" min-width="200" />
        <el-table-column label="开始时间" width="170">
          <template slot-scope="scope">
            {{ formatDateTime(scope.row.peixunTime) }}
          </template>
        </el-table-column>
        <el-table-column prop="peixunDuration" label="时长" width="120" />
        <el-table-column prop="peixunDidian" label="地点" min-width="150" />
        <el-table-column prop="peixunTeacher" label="讲师" width="120" />
        <el-table-column prop="peixunNum" label="计划人数" width="100" />
        <el-table-column prop="actualNum" label="实际人数" width="100" />
        <el-table-column prop="peixunStatus" label="状态" width="100" />
        <el-table-column label="操作" width="200" fixed="right">
          <template slot-scope="scope">
            <el-button type="text" @click="openDialog(scope.row, true)">查看</el-button>
            <template v-if="canManage">
              <el-button type="text" @click="openDialog(scope.row)">编辑</el-button>
              <el-button type="text" style="color:#f56c6c" @click="handleDelete(scope.row)">
                删除
              </el-button>
            </template>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <el-dialog
      :title="viewMode ? '查看培训' : (form.id ? '编辑培训' : '发布培训')"
      :visible.sync="dialogVisible"
      width="700px"
      :close-on-click-modal="false"
    >
      <el-form :model="form" :rules="rules" ref="form" label-width="110px" :disabled="viewMode">
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="培训名称" prop="peixunName">
              <el-input v-model="form.peixunName" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="培训类型" prop="peixunType">
              <el-input v-model="form.peixunType" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="培训对象" prop="peixunObject">
          <el-input
            type="textarea"
            v-model="form.peixunObject"
            :rows="2"
          />
        </el-form-item>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="开始时间" prop="peixunTime">
              <el-date-picker
                type="datetime"
                v-model="form.peixunTime"
                value-format="yyyy-MM-dd HH:mm:ss"
                style="width: 100%;"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="培训时长" prop="peixunDuration">
              <el-input v-model="form.peixunDuration" placeholder="如：2天 / 3小时" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="培训地点" prop="peixunDidian">
              <el-input v-model="form.peixunDidian" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="培训讲师" prop="peixunTeacher">
              <el-input v-model="form.peixunTeacher" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="计划人数" prop="peixunNum">
              <el-input-number v-model="form.peixunNum" :min="0" :max="9999" style="width: 100%;" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="实际人数" prop="actualNum">
              <el-input-number v-model="form.actualNum" :min="0" :max="9999" style="width: 100%;" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="培训状态" prop="peixunStatus">
          <el-select v-model="form.peixunStatus" style="width: 200px;">
            <el-option label="未开始" value="未开始" />
            <el-option label="进行中" value="进行中" />
            <el-option label="已完成" value="已完成" />
          </el-select>
        </el-form-item>
        <el-form-item label="培训内容" prop="peixunContent">
          <el-input
            type="textarea"
            v-model="form.peixunContent"
            :rows="4"
          />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer" v-if="!viewMode && canManage">
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitForm">保存</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: "PeixunjihuaList",
  data() {
    return {
      list: [],
      loading: false,
      role: this.$storage.get("role") || "",
      searchName: "",
      searchStatus: "",
      dialogVisible: false,
      viewMode: false,
      form: this.getEmptyForm(),
      rules: {
        peixunName: [{ required: true, message: "请输入培训名称", trigger: "blur" }],
        peixunObject: [{ required: true, message: "请输入培训对象", trigger: "blur" }],
        peixunTime: [{ required: true, message: "请选择开始时间", trigger: "change" }],
      },
    };
  },
  computed: {
    canManage() {
      return this.role === "管理员" || this.role === "普管";
    },
    filteredList() {
      return this.list.filter((item) => {
        const nameOk = !this.searchName || (item.peixunName || "").includes(this.searchName);
        const statusOk = !this.searchStatus || item.peixunStatus === this.searchStatus;
        return nameOk && statusOk;
      });
    },
  },
  created() {
    this.fetchList();
  },
  methods: {
    getEmptyForm() {
      return {
        id: null,
        peixunName: "",
        peixunType: "",
        peixunObject: "",
        peixunTime: "",
        peixunDuration: "",
        peixunDidian: "",
        peixunTeacher: "",
        peixunContent: "",
        peixunNum: 0,
        actualNum: 0,
        peixunStatus: "未开始",
      };
    },
    fetchList() {
      this.loading = true;
      this.$http
        .get("/api/peixun/admin/list")
        .then((res) => {
          if (res.data.code === 0) {
            this.list = res.data.data || [];
          } else {
            this.$message.error(res.data.msg || "加载失败");
          }
        })
        .catch(() => {
          this.$message.error("加载失败");
        })
        .finally(() => {
          this.loading = false;
        });
    },
    handleSearch() {
      // 只是触发 computed 过滤
    },
    openDialog(row, onlyView = false) {
      this.viewMode = !!onlyView;
      if (row) {
        this.form = {
          ...row,
          peixunTime: row.peixunTime ? this.formatDateTime(row.peixunTime, true) : "",
        };
      } else {
        this.form = this.getEmptyForm();
      }
      this.dialogVisible = true;
    },
    submitForm() {
      this.$refs.form.validate((valid) => {
        if (!valid) return;
        const data = { ...this.form };
        const method = data.id ? "put" : "post";
        const url = data.id ? "/api/peixun/admin/update" : "/api/peixun/admin/add";
        this.$http[method](url, data)
          .then((res) => {
            if (res.data.code === 0) {
              this.$message.success("保存成功");
              this.dialogVisible = false;
              this.fetchList();
            } else {
              this.$message.error(res.data.msg || "保存失败");
            }
          })
          .catch(() => this.$message.error("保存失败，请稍后重试"));
      });
    },
    handleDelete(row) {
      this.$confirm(`确定删除【${row.peixunName}】这条培训计划吗？`, "提示", { type: "warning" })
        .then(() => {
          this.$http
            .delete(`/api/peixun/admin/delete/${row.id}`)
            .then((res) => {
              if (res.data.code === 0) {
                this.$message.success("删除成功");
                this.fetchList();
              } else {
                this.$message.error(res.data.msg || "删除失败");
              }
            })
            .catch(() => this.$message.error("删除失败，请稍后重试"));
        })
        .catch(() => {});
    },
    formatDateTime(val, keepTime = false) {
      if (!val) return "-";
      const d = new Date(val);
      if (isNaN(d.getTime())) return val;
      const p2 = (n) => n.toString().padStart(2, "0");
      const dateStr = `${d.getFullYear()}-${p2(d.getMonth() + 1)}-${p2(d.getDate())}`;
      if (!keepTime) return dateStr;
      return `${dateStr} ${p2(d.getHours())}:${p2(d.getMinutes())}:00`;
    },
  },
};
</script>

<style scoped>
.peixun-wrapper {
  padding: 20px;
}
.header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
  gap: 10px;
  flex-wrap: wrap;
}
.header-left {
  display: flex;
  gap: 10px;
  align-items: center;
}
.search-input {
  width: 260px;
}
</style>





























