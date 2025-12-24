<template>
  <div>
    <div class="container" :style='{"minHeight":"100vh","padding":"100px  180px  0 0","alignItems":"center","background":"url(http://codegen.caihongy.cn/20240127/c69581b3923448a1bec896fd2013b84c.png) no-repeat","display":"flex","width":"100%","backgroundSize":"cover","justifyContent":"flex-end"}'>
      <el-form :style='{"padding":"40px 20px 20px","boxShadow":"0 1px 20px rgba( 255,  255, 255, .8)","margin":"0","borderRadius":"4px","background":"#fff","width":"400px","height":"auto"}'>

        <div :style='{"width":"100%","margin":"0 0 10px 0","lineHeight":"44px","fontSize":"20px","color":"#374254","textAlign":"center"}'>
          企业人事信息管理系统登录
        </div>

        <!-- 用户名 -->
        <div v-if="loginType==1" class="list-item" :style='{"width":"80%","margin":"0 auto 10px","alignItems":"center","flexWrap":"wrap","display":"flex"}'>
          <div class="lable" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":" #374254","fontWeight":"600"}'>用户名：</div>
          <input :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"0 10px","color":" #a7b4c9","outlineOffset":"4px","width":"100%","fontSize":"14px","height":"44px"}'
                 placeholder="请输入用户名"
                 v-model="rulesForm.username">
        </div>

        <!-- 密码 -->
        <div v-if="loginType==1" class="list-item" :style='{"width":"80%","margin":"0 auto 10px","alignItems":"center","flexWrap":"wrap","display":"flex"}'>
          <div class="lable" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":" #374254","fontWeight":"600"}'>密码：</div>
          <input :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"0 10px","color":" #a7b4c9","outlineOffset":"4px","width":"100%","fontSize":"14px","height":"44px"}'
                 placeholder="请输入密码" type="password"
                 v-model="rulesForm.password">
        </div>

        <!-- 多角色选择 -->
        <div v-if="roles.length>1" :style='{"width":"80%","margin":"20px auto"}'>
          <el-radio v-for="item in roles"
                    v-if="loginType==1 || (loginType==2 && item.roleName!='管理员')"
                    :key="item.roleName"
                    v-model="rulesForm.role"
                    :label="item.roleName">
            {{item.roleName}}
          </el-radio>
        </div>

        <!-- 按钮 -->
        <div :style='{"width":"80%","margin":"20px auto","alignItems":"center","flexWrap":"wrap","display":"flex"}'>
          <el-button v-if="loginType==1"
                     :style='{"border":"0","cursor":"pointer","padding":"0 24px","margin":"10px","outline":"none","color":"#fff","borderRadius":"4px","background":"rgb(45, 220, 211)","width":"auto","fontSize":"14px","height":"44px"}'
                     type="primary"
                     @click="login"
                     class="loginInBt">
            登录
          </el-button>

          <!-- 加入我们按钮（替代注册） -->
          <el-button
              :style='{"cursor":"pointer","border":"0","padding":"0 24px","margin":"10px","outline":"none","color":"#fff","borderRadius":"4px","background":"rgb(15, 116, 253)","width":"auto","fontSize":"14px","height":"44px"}'
              type="primary"
              @click="goJoin"
              class="register">
            加入我们
          </el-button>
        </div>

      </el-form>
    </div>
  </div>
</template>

<script>
import menu from "@/utils/menu";

export default {
  data() {
    return {
      baseUrl: this.$base.url,
      loginType: 1,
      rulesForm: {
        username: "",
        password: "",
        role: "",
      },
      menus: [],
      roles: [],
      tableName: "",
    };
  },
  mounted() {
    let menus = menu.list();
    this.menus = menus;

    for (let i = 0; i < this.menus.length; i++) {
      if (this.menus[i].hasBackLogin === "是") {
        this.roles.push(this.menus[i])
      }
    }
  },

  methods: {
    // ⭐ 加入我们：跳转到打包前端中的招聘静态页（相对路径，避免双斜杠和后端映射问题）
    goJoin() {
      // 当前页面在 /EHRMS/dist/index.html 下，相对路径 recruitment.html 即 /EHRMS/dist/recruitment.html
      window.location.href = "recruitment.html";
    },

    // ⭐ 登录逻辑
    login() {
      if (!this.rulesForm.username) {
        this.$message.error("请输入用户名");
        return;
      }
      if (!this.rulesForm.password) {
        this.$message.error("请输入密码");
        return;
      }
      if (this.roles.length > 1 && !this.rulesForm.role) {
        this.$message.error("请选择角色");
        return;
      }

      if (this.roles.length > 1) {
        for (let i = 0; i < this.menus.length; i++) {
          if (this.menus[i].roleName === this.rulesForm.role) {
            this.tableName = this.menus[i].tableName;
          }
        }
      } else {
        this.tableName = this.roles[0].tableName;
        this.rulesForm.role = this.roles[0].roleName;
      }

      this.loginPost();
    },

    loginPost() {
      this.$http({
        url: `${this.tableName}/login?username=${this.rulesForm.username}&password=${this.rulesForm.password}`,
        method: "post"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.$storage.set("Token", data.token);
          this.$storage.set("role", this.rulesForm.role);
          this.$storage.set("sessionTable", this.tableName);
          this.$storage.set("adminName", this.rulesForm.username);
          this.$router.replace({ path: "/" });
        } else {
          this.$message.error(data.msg);
        }
      });
    },
  }
};
</script>

<style lang="scss" scoped>
.container {
  min-height: 100vh;
  position: relative;
  background-repeat: no-repeat;
  background-position: center center;
  background-size: cover;
  background: url(http://codegen.caihongy.cn/20240127/c69581b3923448a1bec896fd2013b84c.png) no-repeat;
}
</style>
