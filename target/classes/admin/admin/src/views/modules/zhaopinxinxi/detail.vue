<template>
  <div class="zhaopin-detail">
    <el-card shadow="never">
      <el-page-header @back="goBack" content="岗位详情"></el-page-header>

      <el-descriptions title="职位信息" column="2" border style="margin-top: 20px">
        <el-descriptions-item label="岗位名称">
          {{ detail.zhiweiMingcheng || detail.zhiweiName || detail.zhiweiDesc || "未命名岗位" }}
        </el-descriptions-item>
        <el-descriptions-item label="部门">
          {{ detail.bumen || "-" }}
        </el-descriptions-item>
        <el-descriptions-item label="招聘人数">
          {{ detail.zhaopinNum || "-" }} 人
        </el-descriptions-item>
        <el-descriptions-item label="工作地点">
          {{ detail.gongzuoDidian || "-" }}
        </el-descriptions-item>
        <el-descriptions-item label="招聘状态">
          <el-tag :type="Number(detail.zhaopinStatus) === 1 ? 'success' : 'info'">
            {{ Number(detail.zhaopinStatus) === 1 ? "招聘中" : "已截止" }}
          </el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="开始时间">
          {{ formatDate(detail.startTime) }}
        </el-descriptions-item>
        <el-descriptions-item label="截止时间">
          {{ formatDate(detail.endTime) }}
        </el-descriptions-item>
      </el-descriptions>

      <el-descriptions title="岗位职责" :column="1" border class="block">
        <el-descriptions-item>
          <div class="text-block">{{ detail.zhiweiDesc || "暂无描述" }}</div>
        </el-descriptions-item>
      </el-descriptions>

      <el-descriptions title="任职要求" :column="1" border class="block">
        <el-descriptions-item>
          <div class="text-block">{{ detail.renzhiYaojian || "暂无描述" }}</div>
        </el-descriptions-item>
      </el-descriptions>

      <el-descriptions title="联系信息" column="2" border class="block">
        <el-descriptions-item label="联系人">
          {{ detail.contactPerson || "未提供" }}
        </el-descriptions-item>
        <el-descriptions-item label="联系电话">
          {{ detail.contactPhone || "未提供" }}
        </el-descriptions-item>
        <el-descriptions-item label="投递邮箱" :span="2">
          {{ detail.contactEmail || "未提供" }}
        </el-descriptions-item>
      </el-descriptions>
    </el-card>
  </div>
</template>

<script>
export default {
  name: "ZhaopinDetail",
  data() {
    return {
      detail: {},
    };
  },
  created() {
    const id = this.$route.params.id;
    this.fetchDetail(id);
  },
  methods: {
    fetchDetail(id) {
      this.$http.get(`/api/recruitment/detail/${id}`).then((res) => {
        if (res.data.code === 0) {
          this.detail = res.data.data || {};
        } else {
          this.$message.error(res.data.msg || "加载失败");
        }
      });
    },
    goBack() {
      this.$router.push("/zhaopinxinxi");
    },
    formatDate(value) {
      if (!value) return "-";
      const date = new Date(value);
      if (isNaN(date.getTime())) return value;
      const m = (date.getMonth() + 1).toString().padStart(2, "0");
      const d = date.getDate().toString().padStart(2, "0");
      return `${date.getFullYear()}-${m}-${d}`;
    },
  },
};
</script>

<style scoped>
.zhaopin-detail {
  padding: 20px;
}
.block {
  margin-top: 20px;
}
.text-block {
  white-space: pre-wrap;
  line-height: 1.8;
}
.apply {
  margin-top: 30px;
  text-align: right;
}
</style>
