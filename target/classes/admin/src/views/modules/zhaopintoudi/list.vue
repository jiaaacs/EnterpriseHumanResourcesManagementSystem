<template>
  <div class="toudi-wrapper">
    <el-card shadow="never">
      <el-table :data="list" v-loading="loading" style="width: 100%;">
        <el-table-column prop="zhiwei" label="岗位" min-width="160"></el-table-column>
        <el-table-column prop="bumen" label="部门" width="120"></el-table-column>
        <el-table-column prop="xingming" label="姓名" width="120"></el-table-column>
        <el-table-column prop="xingbie" label="性别" width="80"></el-table-column>
        <el-table-column prop="lianxidianhua" label="电话" width="140"></el-table-column>
        <el-table-column prop="email" label="邮箱" min-width="160"></el-table-column>
        <el-table-column prop="xueli" label="学历" width="100"></el-table-column>
        <el-table-column prop="zhuanye" label="专业" width="140"></el-table-column>
        <el-table-column prop="gongzuojingli" label="工作经历" min-width="180"></el-table-column>
        <el-table-column label="简历" width="160">
          <template slot-scope="scope">
            <el-button v-if="scope.row.jianli" type="text" @click="download(scope.row.jianli)">下载</el-button>
            <span v-else>无</span>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="状态" width="120"></el-table-column>
        <el-table-column prop="remark" label="备注" min-width="160"></el-table-column>
        <el-table-column label="投递时间" width="180">
          <template slot-scope="scope">
            {{ formatDateTime(scope.row.addtime) }}
          </template>
        </el-table-column>
        <el-table-column label="操作" fixed="right" width="260">
          <template slot-scope="scope">
            <el-button type="text" size="mini" @click="handleApprove(scope.row)">通过</el-button>
            <el-button type="text" size="mini" @click="handleReject(scope.row)">不通过</el-button>
            <el-button type="text" size="mini" style="color:#f56c6c" @click="handleDelete(scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script>
export default {
  name: "ZhaopinToudiList",
  data() {
    return {
      list: [],
      loading: false,
      role: this.$storage.get("role") || "",
      myBumen: "",
    };
  },
  created() {
    this.fetchMyDept();
    this.fetchList();
  },
  methods: {
    fetchMyDept() {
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
    fetchList() {
      this.loading = true;
      this.$http.get("/api/recruitment/toudi/admin/list").then((res) => {
        if (res.data.code === 0) {
          this.list = res.data.data || [];
        } else {
          this.$message.error(res.data.msg || "加载失败");
        }
      }).catch(() => {
        this.$message.error("加载失败");
      }).finally(() => {
        this.loading = false;
      });
    },
    download(fileName) {
      window.open(this.$base.url + "/file/download?fileName=" + fileName);
    },
    formatDateTime(val) {
      if (!val) return "-";
      const d = new Date(val);
      if (isNaN(d.getTime())) return val;
      const p2 = (n) => n.toString().padStart(2, "0");
      return `${d.getFullYear()}-${p2(d.getMonth() + 1)}-${p2(d.getDate())} ${p2(d.getHours())}:${p2(d.getMinutes())}`;
    },
    handleDelete(row) {
      if (!this.canOperate(row)) {
        this.$message.warning("只能操作本部门的投递信息");
        return;
      }
      this.$confirm("确定删除这条投递记录吗？", "提示", { type: "warning" })
        .then(() => {
          return this.$http.delete(`/api/recruitment/toudi/admin/delete/${row.id}`);
        })
        .then((res) => {
          if (res.data.code === 0) {
            this.$message.success("删除成功");
            this.fetchList();
          } else {
            this.$message.error(res.data.msg || "删除失败");
          }
        })
        .catch(() => {});
    },
    handleReject(row) {
      if (!this.canOperate(row)) {
        this.$message.warning("只能操作本部门的投递信息");
        return;
      }
      this.$prompt("请输入不通过原因（可选）", "不通过", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        inputPlaceholder: "例如：不符合岗位要求",
        closeOnClickModal: false
      }).then(({ value }) => {
        const remark = value || "";
        this.$http.post("/api/recruitment/toudi/admin/updateStatus", null, {
          params: { id: row.id, status: "未通过" }
        }).then((res) => {
          if (res.data.code === 0) {
            if (remark) {
              row.remark = remark;
            }
            this.$message.success("已标记为不通过");
            this.fetchList();
          } else {
            this.$message.error(res.data.msg || "操作失败");
          }
        });
      }).catch(() => {});
    },
    handleApprove(row) {
      if (!this.canOperate(row)) {
        this.$message.warning("只能操作本部门的投递信息");
        return;
      }
      this.$confirm("确定通过该候选人并生成员工账号吗？默认密码：123456", "通过确认", {
        type: "warning",
        closeOnClickModal: false
      }).then(() => {
        this.$http.post("/api/recruitment/toudi/admin/approveAndCreateEmployee", null, {
          params: { id: row.id }
        }).then((res) => {
          if (res.data.code === 0) {
            this.$message.success(res.data.msg || "已通过并生成员工");
            this.fetchList();
          } else {
            this.$message.error(res.data.msg || "操作失败");
          }
        });
      }).catch(() => {});
    },
    canOperate(row) {
      if (this.role === "管理员") return true;
      if (this.role === "普管") {
        return row.bumen && this.myBumen && row.bumen === this.myBumen;
      }
      return false;
    }
  }
};
</script>

<style scoped>
.toudi-wrapper {
  padding: 20px;
}
</style>

