import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);

//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'

import puguan from '@/views/modules/puguan/list'
import yuangong from '@/views/modules/yuangong/list'
import qingjiashenqing from '@/views/modules/qingjiashenqing/list'
import wenjianfenlei from '@/views/modules/wenjianfenlei/list'
import jiangchengxinxi from '@/views/modules/jiangchengxinxi/list'
import yuangongkaohe from '@/views/modules/yuangongkaohe/list'
import wenjianxinxi from '@/views/modules/wenjianxinxi/list'
import gongzixinxi from '@/views/modules/gongzixinxi/list'
import gongshangxinxi from '@/views/modules/gongshangxinxi/list'
import gongshangyiliaopeichang from '@/views/modules/gongshangyiliaopeichang/list'
import gongshangtongji from '@/views/modules/gongshangtongji/list'
import dakadengji from '@/views/modules/dakadengji/list'
import renshidiaodong from '@/views/modules/renshidiaodong/list'
import bumen from '@/views/modules/bumen/list'
import yuangongdangan from '@/views/modules/yuangongdangan/list'
import zhiwei from '@/views/modules/zhiwei/list'
import kaoqinxinxi from '@/views/modules/kaoqinxinxi/list'
// 培训计划
import peixunjihua from '@/views/modules/peixunjihua/list'

// ⭐⭐ 新增招聘信息模块 ⭐⭐
import zhaopinxinxi from '@/views/modules/zhaopinxinxi/list'
import zhaopinxinxiDetail from '@/views/modules/zhaopinxinxi/detail'
import zhaopintoudi from '@/views/modules/zhaopintoudi/list'

// ⭐⭐ 新增退休管理模块 ⭐⭐
import tuixiuxinxi from '@/views/modules/tuixiuxinxi/list'
import tuixiushenpi from '@/views/modules/tuixiushenpi/list'
import tuixiudaiyuyujing from '@/views/modules/tuixiudaiyuyujing/list'

// ⭐⭐ 新增劳务合同管理模块 ⭐⭐
import laodonghetong from '@/views/modules/laodonghetong/list'
import laodonghetongbiangeng from '@/views/modules/laodonghetongbiangeng/list'
import laodonghetongtongji from '@/views/modules/laodonghetongtongji/list'

// ⭐⭐ 新增数据可视化模块 ⭐⭐
import datavisualization from '@/views/modules/datavisualization/list'
// ⭐⭐ 新增员工画像分析模块 ⭐⭐
import employeeprofile from '@/views/modules/employeeprofile/list'

// ⭐⭐ 新增离职管理模块 ⭐⭐
import lizhishenqing from '@/views/modules/lizhishenqing/list'
import lizhishenpi from '@/views/modules/lizhishenpi/list'
import lizhijiaojie from '@/views/modules/lizhijiaojie/list'
import lizhijiesuan from '@/views/modules/lizhijiesuan/list'

// ⭐⭐ 新增离职风险预警模块 ⭐⭐
import lizhifengxian from '@/views/modules/lizhifengxian/list'
import lizhifengxianPredict from '@/views/modules/lizhifengxian/predict'
import ganyufangan from '@/views/modules/ganyufangan/list'

//2.配置路由   注意：名字
export const routes = [{
    path: '/',
    name: '系统首页',
    component: Index,
    children: [
        {
            path: '/',
            name: '系统首页',
            component: Home,
            meta: {icon:'', title:'center', affix: true}
        },
        {
            path: '/updatePassword',
            name: '修改密码',
            component: UpdatePassword
        },
        {
            path: '/pay',
            name: '支付',
            component: pay
        },
        {
            path: '/center',
            name: '个人信息',
            component: center
        },
        {
            path: '/puguan',
            name: '普管',
            component: puguan
        },
        {
            path: '/yuangong',
            name: '员工',
            component: yuangong
        },
        {
            path: '/qingjiashenqing',
            name: '请假申请',
            component: qingjiashenqing
        },
        {
            path: '/wenjianfenlei',
            name: '文件分类',
            component: wenjianfenlei
        },
        {
            path: '/jiangchengxinxi',
            name: '奖惩信息',
            component: jiangchengxinxi
        },
        {
            path: '/yuangongkaohe',
            name: '员工考核',
            component: yuangongkaohe
        },
        {
            path: '/wenjianxinxi',
            name: '文件信息',
            component: wenjianxinxi
        },
        {
            path: '/gongzixinxi',
            name: '工资信息',
            component: gongzixinxi
        },
        {
            path: '/gongshangxinxi',
            name: '工伤信息',
            component: gongshangxinxi
        },
        {
            path: '/gongshang_yiliao_peichang',
            name: '工伤医疗与赔偿',
            component: gongshangyiliaopeichang
        },
        {
            path: '/gongshangtongji',
            name: '工伤统计分析',
            component: gongshangtongji
        },
        {
            path: '/dakadengji',
            name: '打卡登记',
            component: dakadengji
        },
        {
            path: '/renshidiaodong',
            name: '人事调动',
            component: renshidiaodong
        },
        {
            path: '/bumen',
            name: '部门',
            component: bumen
        },
        {
            path: '/yuangongdangan',
            name: '员工档案',
            component: yuangongdangan
        },
        {
            path: '/zhiwei',
            name: '职位',
            component: zhiwei
        },
        {
            path: '/kaoqinxinxi',
            name: '考勤信息',
            component: kaoqinxinxi
        },
        {
            path: '/peixunjihua',
            name: '培训管理',
            component: peixunjihua
        },

        // ⭐⭐ 新增：招聘信息相关路由 ⭐⭐
        {
            path: '/zhaopinxinxi',
            name: '招聘信息',
            component: zhaopinxinxi
        },
        {
            path: '/zhaopinxinxi/detail/:id',
            name: '招聘信息详情',
            component: zhaopinxinxiDetail
        },
        {
            path: '/zhaopintoudi',
            name: '投递信息',
            component: zhaopintoudi
        },

        // ⭐⭐ 新增：退休管理相关路由 ⭐⭐
        {
            path: '/tuixiuxinxi',
            name: '退休信息列表',
            component: tuixiuxinxi
        },
        {
            path: '/tuixiushenpi',
            name: '退休审批管理',
            component: tuixiushenpi
        },
        {
            path: '/tuixiudaiyuyujing',
            name: '退休待遇与预警',
            component: tuixiudaiyuyujing
        },

        // ⭐⭐ 新增：劳务合同管理相关路由 ⭐⭐
        {
            path: '/laodonghetong',
            name: '合同信息',
            component: laodonghetong
        },
        {
            path: '/laodonghetongbiangeng',
            name: '合同变更管理',
            component: laodonghetongbiangeng
        },
        {
            path: '/laodonghetongtongji',
            name: '合同统计分析',
            component: laodonghetongtongji
        },

        // ⭐⭐ 新增：数据可视化路由 ⭐⭐
        {
            path: '/datavisualization',
            name: '数据可视化',
            component: datavisualization
        },
        // ⭐⭐ 新增：员工画像分析路由 ⭐⭐
        {
            path: '/employeeprofile',
            name: '员工画像分析',
            component: employeeprofile
        },

        // ⭐⭐ 新增：离职管理相关路由 ⭐⭐
        {
            path: '/lizhishenqing',
            name: '离职申请',
            component: lizhishenqing
        },
        {
            path: '/lizhishenpi',
            name: '离职审批',
            component: lizhishenpi
        },
        {
            path: '/lizhijiaojie',
            name: '交接管理',
            component: lizhijiaojie
        },
        {
            path: '/lizhijiesuan',
            name: '离职结算',
            component: lizhijiesuan
        },

        // ⭐⭐ 新增：离职风险预警相关路由 ⭐⭐
        {
            path: '/lizhifengxian',
            name: '风险列表',
            component: lizhifengxian
        },
        {
            path: '/lizhifengxian/predict',
            name: '风险预测',
            component: lizhifengxianPredict
        },
        {
            path: '/ganyufangan',
            name: '干预方案管理',
            component: ganyufangan
        }

    ]
},

    {
        path: '/login',
        name: 'login',
        component: Login
    },
    {
        path: '/register',
        name: 'register',
        component: register
    },
    {
        path: '*',
        component: NotFound
    }
]

//3.实例化VueRouter
const router = new VueRouter({
    mode: 'hash',
    routes
})

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
    return originalPush.call(this, location).catch(err => err)
}

export default router;
