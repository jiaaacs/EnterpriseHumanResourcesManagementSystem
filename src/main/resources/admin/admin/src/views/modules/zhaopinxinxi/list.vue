<template>
  <div class="zhaopin-wrapper">
    <el-card shadow="never">
      <div class="header">
        <div class="header-left">
          <el-select
            v-model="searchZhiweiId"
            filterable
            clearable
            placeholder="请选择岗位"
            class="search-input"
          >
            <el-option
              v-for="opt in zhiweiOptions"
              :key="opt.id"
              :label="opt.name"
              :value="opt.id"
            />
          </el-select>
          <el-button type="primary" @click="handleSearch">筛选</el-button>
        </div>
        <div class="header-right" v-if="isManager">
          <el-button type="success" icon="el-icon-plus" @click="openDialog()">
            发布岗位
          </el-button>
        </div>
      </div>

      <el-table
        :data="pagedList"
        v-loading="loading"
        style="width: 100%; margin-top: 20px"
      >
        <el-table-column
          prop="zhiweiName"
          label="岗位名称"
          min-width="180"
        >
          <template slot-scope="scope">
            {{ scope.row.zhiweiName || scope.row.zhiweiDesc || "未命名岗位" }}
          </template>
        </el-table-column>
        <el-table-column
          prop="gongzuoDidian"
          label="工作地点"
          min-width="160"
        />
        <el-table-column
          prop="bumen"
          label="部门"
          min-width="140"
        />
        <el-table-column prop="zhaopinNum" label="招聘人数" width="120">
          <template slot-scope="scope">
            {{ scope.row.zhaopinNum || "-" }}
          </template>
        </el-table-column>
        <el-table-column prop="contactPhone" label="联系电话" width="160">
          <template slot-scope="scope">
            {{ scope.row.contactPhone || "未提供" }}
          </template>
        </el-table-column>
        <el-table-column label="状态" width="110">
          <template slot-scope="scope">
            <el-tag
              :type="Number(scope.row.zhaopinStatus) === 1 ? 'success' : 'info'"
              disable-transitions
            >
              {{ Number(scope.row.zhaopinStatus) === 1 ? "招聘中" : "已截止" }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="截止日期" width="150">
          <template slot-scope="scope">
            {{ formatDate(scope.row.endTime) }}
          </template>
        </el-table-column>
        <el-table-column label="操作" width="220" fixed="right">
          <template slot-scope="scope">
            <el-button type="text" @click="toDetail(scope.row.id)">查看</el-button>
            <template v-if="canEdit(scope.row)">
              <el-button type="text" @click="openDialog(scope.row)">编辑</el-button>
              <el-button type="text" @click="handleDelete(scope.row)" style="color:#f56c6c">
                删除
            </el-button>
            </template>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination">
        <el-pagination
          background
            @current-change="handlePageChange"
            :current-page="page"
            :page-size="limit"
          :total="filteredList.length"
            layout="prev, pager, next"
        />
      </div>

      <div class="helper">
        <span>温馨提示：岗位投递请通过联系方式发送简历，面试通过后由管理员在系统中录入员工信息。</span>
      </div>
    </el-card>

    <el-dialog
      title="招聘信息"
      :visible.sync="dialogVisible"
      width="600px"
      :close-on-click-modal="false"
    >
      <el-form :model="form" :rules="rules" ref="form" label-width="110px">
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="岗位名称" prop="zhiweiId">
              <el-select v-model="form.zhiweiId" filterable placeholder="请选择岗位">
                <el-option
                  v-for="opt in zhiweiOptions"
                  :key="opt.id"
                  :label="opt.name"
                  :value="opt.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="招聘人数" prop="zhaopinNum">
              <el-input-number
                v-model="form.zhaopinNum"
                :min="1"
                :max="999"
                controls-position="right"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="工作地点" prop="gongzuoDidian">
              <el-input v-model="form.gongzuoDidian" placeholder="如：广州·天河区" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="部门" prop="bumen">
              <el-select v-model="form.bumen" filterable placeholder="请选择部门">
                <el-option
                  v-for="opt in bumenOptions"
                  :key="opt.id"
                  :label="opt.name"
                  :value="opt.name"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="招聘状态" prop="zhaopinStatus">
              <el-select v-model="form.zhaopinStatus">
                <el-option :value="1" label="招聘中" />
                <el-option :value="0" label="已截止" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="开始日期" prop="startTime">
              <el-date-picker
                type="date"
                placeholder="请选择"
                v-model="form.startTime"
                value-format="yyyy-MM-dd"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="截止日期" prop="endTime">
              <el-date-picker
                type="date"
                placeholder="请选择"
                v-model="form.endTime"
                value-format="yyyy-MM-dd"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="12">
          <el-col :span="12">
            <el-form-item label="联系人" prop="contactPerson">
              <el-input v-model="form.contactPerson" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="联系电话" prop="contactPhone">
              <el-input v-model="form.contactPhone" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="投递邮箱" prop="contactEmail">
          <el-input v-model="form.contactEmail" placeholder="hr@example.com" />
        </el-form-item>
        <el-form-item label="岗位职责" prop="zhiweiDesc">
          <el-input
            type="textarea"
            v-model="form.zhiweiDesc"
            :rows="3"
            placeholder="描述岗位日常工作、承担任务等"
          />
        </el-form-item>
        <el-form-item label="任职要求" prop="renzhiYaojian">
          <el-input
            type="textarea"
            v-model="form.renzhiYaojian"
            :rows="3"
            placeholder="专业、经验、技能等要求"
          />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitForm">保存</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: "ZhaopinList",
  data() {
    return {
      rawList: [],
      page: 1,
      limit: 10,
      searchZhiweiId: "",
      loading: false,
      dialogVisible: false,
      form: this.getEmptyForm(),
      role: this.$storage.get("role") || "",
      myBumen: "",
      zhiweiOptions: [],
      bumenOptions: [],
      rules: {
        zhiweiId: [{ required: true, message: "请选择岗位", trigger: "change" }],
        zhaopinNum: [{ required: true, message: "请输入招聘人数", trigger: "change" }],
        gongzuoDidian: [{ required: true, message: "请输入工作地点", trigger: "blur" }],
        bumen: [{ required: true, message: "请选择部门", trigger: "change" }],
        contactPhone: [{ required: true, message: "请输入联系电话", trigger: "blur" }],
        contactEmail: [
          {
            type: "email",
            message: "请输入正确的邮箱地址",
            trigger: "blur",
            required: false,
          },
        ],
        zhiweiDesc: [{ required: true, message: "请填写岗位职责", trigger: "blur" }],
        renzhiYaojian: [{ required: true, message: "请填写任职要求", trigger: "blur" }],
      },
    };
  },
  computed: {
    // 是否为可以发布招聘的角色（管理员 / 普管）
    isManager() {
      return this.role === "管理员" || this.role === "普管";
    },
    filteredList() {
      if (!this.searchZhiweiId) return this.rawList;
      return this.rawList.filter((item) => String(item.zhiweiId) === String(this.searchZhiweiId));
    },
    pagedList() {
      const start = (this.page - 1) * this.limit;
      return this.filteredList.slice(start, start + this.limit);
    },
  },
  created() {
    this.fetchList();
    this.fetchZhiweiOptions();
    this.fetchBumenOptions();
    this.fetchMyDept();
  },
  methods: {
    fetchMyDept() {
      // 普管获取自己的部门，用于按钮权限控制
      if (this.role === "普管") {
        this.$http
          .get("/puguan/session")
          .then((res) => {
            if (res.data.code === 0 && res.data.data) {
              this.myBumen = res.data.data.bumen || "";
            }
          })
          .catch(() => {});
      }
    },
    fetchZhiweiOptions() {
      // 職位下拉
      this.$http
        .get("/zhiwei/list", { params: { page: 1, limit: 100 } })
        .then((res) => {
          if (res.data.code === 0 && res.data.data && res.data.data.list) {
            this.zhiweiOptions = res.data.data.list.map((i) => ({
              id: i.id,
              name: i.zhiwei,
            }));
          }
        })
        .catch(() => {});
    },
    fetchBumenOptions() {
      // 部门下拉
      this.$http
        .get("/bumen/list", { params: { page: 1, limit: 100 } })
        .then((res) => {
          if (res.data.code === 0 && res.data.data && res.data.data.list) {
            this.bumenOptions = res.data.data.list.map((i) => ({
              id: i.id,
              name: i.bumen,
            }));
          }
        })
        .catch(() => {});
    },
    getEmptyForm() {
      return {
        id: null,
        zhiweiId: "",
        zhiweiMingcheng: "",
        bumen: "",
        zhaopinNum: 1,
        zhaopinStatus: 1,
        gongzuoDidian: "",
        zhiweiDesc: "",
        renzhiYaojian: "",
        contactPerson: "",
        contactPhone: "",
        contactEmail: "",
        startTime: "",
        endTime: "",
      };
    },
    fetchList() {
      this.loading = true;
      // 后台统一使用 admin/list，具体能否编辑由部门+角色控制
      const url = "/api/zhaopin/admin/list";
      this.$http
        .get(url)
          .then((res) => {
          if (res.data.code === 0) {
            const now = new Date();
            this.rawList = (res.data.data || []).map((item) => {
              const end = item.endTime ? new Date(item.endTime) : null;
              if (end && !isNaN(end.getTime()) && end < now) {
                item.zhaopinStatus = 0; // 超過截止時間自動標記為已截止
              }
              return item;
            });
          } else {
            this.$message.error(res.data.msg || "加载失败");
          }
        })
        .catch(() => {
          this.$message.error("请求失败，请稍后重试");
        })
        .finally(() => {
          this.loading = false;
        });
    },
    handleSearch() {
      this.page = 1;
    },
    handlePageChange(p) {
      this.page = p;
    },
    toDetail(id) {
      this.$router.push({ path: `/zhaopinxinxi/detail/${id}` });
    },
    openDialog(row) {
      if (row) {
        this.form = {
          ...row,
          zhiweiMingcheng: row.zhiweiMingcheng || row.zhiweiName || "",
          bumen: row.bumen || "",
          startTime: row.startTime ? this.formatDate(row.startTime) : "",
          endTime: row.endTime ? this.formatDate(row.endTime) : "",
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
        // 同步职位名称冗余字段
        const sel = this.zhiweiOptions.find((i) => String(i.id) === String(data.zhiweiId));
        if (sel) {
          data.zhiweiMingcheng = sel.name;
        }
        // 若設為已截止且未填截止時間，默認為當前時間
        if (Number(data.zhaopinStatus) === 0 && !data.endTime) {
          data.endTime = this.formatDate(new Date());
        }
        const method = data.id ? "put" : "post";
        const url = data.id ? "/api/zhaopin/update" : "/api/zhaopin/add";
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
          .catch(() => {
            this.$message.error("保存失败，请稍后重试");
          });
      });
    },
    handleDelete(row) {
      this.$confirm(`确定删除【${row.zhiweiName || row.zhiweiDesc}】吗？`, "提示", {
        type: "warning",
      })
        .then(() => {
          this.$http
            .delete(`/api/zhaopin/delete/${row.id}`)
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
    formatDate(val) {
      if (!val) return "-";
      const date = new Date(val);
      if (isNaN(date.getTime())) return val;
      const month = (date.getMonth() + 1).toString().padStart(2, "0");
      const day = date.getDate().toString().padStart(2, "0");
      return `${date.getFullYear()}-${month}-${day}`;
    },
    // 是否允许当前用户对该行进行编辑/删除
    canEdit(row) {
      if (this.role === "管理员") return true;
      if (this.role === "普管") {
        return row.bumen && this.myBumen && row.bumen === this.myBumen;
      }
      return false;
    }
  },
};
</script>

<style scoped>
.zhaopin-wrapper {
  padding: 20px;
}
.header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-wrap: wrap;
  gap: 10px;
}
.header-left {
  display: flex;
  gap: 10px;
  align-items: center;
}
.search-input {
  width: 260px;
}
.pagination {
  margin-top: 20px;
  text-align: center;
}
.helper {
  margin-top: 16px;
  color: #909399;
  font-size: 13px;
}
</style>
