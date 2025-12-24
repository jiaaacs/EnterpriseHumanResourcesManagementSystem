const menu = {
    list() {
    return [
      {
        roleName: '管理员',
        tableName: 'users',
        hasBackLogin: '是',
        hasBackRegister: '否',
        hasFrontLogin: '否',
        hasFrontRegister: '否',
        frontMenu: [],
        backMenu: [
          // 1. 员工信息管理模块
          {
            menu: '员工信息管理模块',
            child: [
              {
                menu: '员工信息管理',
                tableName: 'yuangong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '人事调动管理',
                tableName: 'renshidiaodong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '员工档案管理',
                tableName: 'yuangongdangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '工伤信息管理',
                tableName: 'gongshangxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-safe',
                allButtons: ['新增', '查看', '修改', '删除', '审核', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '审核', '导出']
              },
              {
                menu: '工伤医疗与赔偿',
                tableName: 'gongshang_yiliao_peichang',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '工伤统计分析',
                tableName: 'gongshangtongji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '退休信息管理',
                tableName: 'tuixiuxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除', '审批'],
                buttons: ['新增', '查看', '修改', '删除', '审批']
              },
              {
                menu: '退休审批管理',
                tableName: 'tuixiushenpi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shenhe',
                allButtons: ['查看', '审批'],
                buttons: ['查看', '审批']
              },
              {
                menu: '退休待遇与预警',
                tableName: 'tuixiudaiyuyujing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看', '修改'],
                buttons: ['查看', '修改']
              },
              {
                menu: '劳务合同管理',
                tableName: 'laodonghetong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-file',
                allButtons: ['新增', '查看', '修改', '删除', '预警设置'],
                buttons: ['新增', '查看', '修改', '删除', '预警设置']
              },
              {
                menu: '合同变更管理',
                tableName: 'laodonghetongbiangeng',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-edit',
                allButtons: ['新增', '查看', '删除'],
                buttons: ['新增', '查看', '删除']
              },
              {
                menu: '合同统计分析',
                tableName: 'laodonghetongtongji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '离职信息管理',
                tableName: 'lizhishenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除', '审批'],
                buttons: ['新增', '查看', '修改', '删除', '审批']
              },
              {
                menu: '离职审批',
                tableName: 'lizhishenpi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shenhe',
                allButtons: ['查看', '审批'],
                buttons: ['查看', '审批']
              },
              {
                menu: '交接管理',
                tableName: 'lizhijiaojie',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-edit',
                allButtons: ['查看', '修改'],
                buttons: ['查看', '修改']
              },
              {
                menu: '离职结算',
                tableName: 'lizhijiesuan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看', '修改'],
                buttons: ['查看', '修改']
              }
            ]
          },
          // 2. 部门职位管理模块
          {
            menu: '部门职位管理模块',
            child: [
              {
                menu: '普通管理员管理',
                tableName: 'puguan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-medal',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '部门管理',
                tableName: 'bumen',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-camera',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '职位管理',
                tableName: 'zhiwei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-skin',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          // 3. 考勤绩效模块
          {
            menu: '考勤绩效模块',
            child: [
              {
                menu: '考勤信息管理',
                tableName: 'kaoqinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shop',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              },
              {
                menu: '员工考核管理',
                tableName: 'yuangongkaohe',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-album',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '请假申请管理',
                tableName: 'qingjiashenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pic',
                allButtons: ['新增', '查看', '修改', '删除', '审核'],
                buttons: ['新增', '查看', '修改', '删除', '审核']
              },
              {
                menu: '打卡登记管理',
                tableName: 'dakadengji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-clothes',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              },
              {
                menu: '奖惩信息管理',
                tableName: 'jiangchengxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-circle',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          // 4. 招聘培训模块
          {
            menu: '招聘培训模块',
            child: [
              {
                menu: '招聘信息管理',
                tableName: 'zhaopinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-people',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '投递信息',
                tableName: 'zhaopintoudi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-people',
                allButtons: ['查看', '删除'],
                buttons: ['查看', '删除']
              },
              {
                menu: '培训管理',
                tableName: 'peixunjihua',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-read',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          // 5. 薪酬福利模块
          {
            menu: '薪酬福利模块',
            child: [
              {
                menu: '工资信息管理',
                tableName: 'gongzixinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              }
            ]
          },
          // 6. 智能分析模块
          {
            menu: '智能分析模块',
            child: [
              {
                menu: '员工智能画像分析',
                tableName: 'employeeprofile',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-profile',
                allButtons: ['查看', '训练模型', '更新画像'],
                buttons: ['查看', '训练模型', '更新画像']
              },
              {
                menu: '离职预测分析',
                tableName: 'lizhifengxian',
                menuJump: 'predict',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '风险列表',
                tableName: 'lizhifengxian',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-list',
                allButtons: ['查看', '修改', '删除', '生成干预方案'],
                buttons: ['查看', '修改', '删除', '生成干预方案']
              },
              {
                menu: '干预方案管理',
                tableName: 'ganyufangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-edit',
                allButtons: ['新增', '查看', '删除'],
                buttons: ['新增', '查看', '删除']
              },
              {
                menu: '数据分析可视化',
                tableName: 'datavisualization',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          // 7. 文件数据模块
          {
            menu: '文件数据模块',
            child: [
              {
                menu: '文件信息管理',
                tableName: 'wenjianxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-paint',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '文件分类管理',
                tableName: 'wenjianfenlei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-medal',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          }
        ]
      },
      {
        roleName: '普管',
        tableName: 'puguan',
        hasBackLogin: '是',
        hasBackRegister: '否',
        hasFrontLogin: '是',
        hasFrontRegister: '是',
        frontMenu: [],
        backMenu: [
          // 1. 员工信息管理模块
          {
            menu: '员工信息管理模块',
            child: [
              {
                menu: '员工信息管理',
                tableName: 'yuangong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '人事调动管理',
                tableName: 'renshidiaodong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '员工档案管理',
                tableName: 'yuangongdangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '工伤信息管理',
                tableName: 'gongshangxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-safe',
                allButtons: ['新增', '查看', '修改', '删除', '审核', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '审核', '导出']
              },
              {
                menu: '工伤医疗与赔偿',
                tableName: 'gongshang_yiliao_peichang',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '工伤统计分析',
                tableName: 'gongshangtongji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '退休信息管理',
                tableName: 'tuixiuxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除', '审批'],
                buttons: ['新增', '查看', '修改', '删除', '审批']
              },
              {
                menu: '退休审批管理',
                tableName: 'tuixiushenpi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shenhe',
                allButtons: ['查看', '审批'],
                buttons: ['查看', '审批']
              },
              {
                menu: '退休待遇与预警',
                tableName: 'tuixiudaiyuyujing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看', '修改'],
                buttons: ['查看']
              },
              {
                menu: '劳务合同管理',
                tableName: 'laodonghetong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-file',
                allButtons: ['新增', '查看', '修改', '删除', '预警设置'],
                buttons: ['新增', '查看', '修改', '删除', '预警设置']
              },
              {
                menu: '合同变更管理',
                tableName: 'laodonghetongbiangeng',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-edit',
                allButtons: ['新增', '查看', '删除'],
                buttons: ['新增', '查看', '删除']
              },
              {
                menu: '合同统计分析',
                tableName: 'laodonghetongtongji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '离职信息管理',
                tableName: 'lizhishenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除', '审批'],
                buttons: ['新增', '查看', '修改', '删除', '审批']
              },
              {
                menu: '离职审批',
                tableName: 'lizhishenpi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shenhe',
                allButtons: ['查看', '审批'],
                buttons: ['查看', '审批']
              },
              {
                menu: '交接管理',
                tableName: 'lizhijiaojie',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-edit',
                allButtons: ['查看', '修改'],
                buttons: ['查看', '修改']
              },
              {
                menu: '离职结算',
                tableName: 'lizhijiesuan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看', '修改'],
                buttons: ['查看', '修改']
              }
            ]
          },
          // 2. 部门职位管理模块
          {
            menu: '部门职位管理模块',
            child: [
              {
                menu: '部门管理',
                tableName: 'bumen',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-camera',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '职位管理',
                tableName: 'zhiwei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-skin',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          // 3. 考勤绩效模块
          {
            menu: '考勤绩效模块',
            child: [
              {
                menu: '考勤信息管理',
                tableName: 'kaoqinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shop',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              },
              {
                menu: '员工考核管理',
                tableName: 'yuangongkaohe',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-album',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '请假申请管理',
                tableName: 'qingjiashenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pic',
                allButtons: ['新增', '查看', '修改', '删除', '审核'],
                buttons: ['新增', '查看', '修改', '删除', '审核']
              },
              {
                menu: '打卡登记管理',
                tableName: 'dakadengji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-clothes',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              },
              {
                menu: '奖惩信息管理',
                tableName: 'jiangchengxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-circle',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          // 4. 招聘培训模块
          {
            menu: '招聘培训模块',
            child: [
              {
                menu: '招聘信息管理',
                tableName: 'zhaopinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-people',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '投递信息',
                tableName: 'zhaopintoudi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-people',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '培训管理',
                tableName: 'peixunjihua',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-read',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          // 5. 薪酬福利模块
          {
            menu: '薪酬福利模块',
            child: [
              {
                menu: '工资信息管理',
                tableName: 'gongzixinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              }
            ]
          },
          // 6. 智能分析模块
          {
            menu: '智能分析模块',
            child: [
              {
                menu: '员工智能画像分析',
                tableName: 'employeeprofile',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-profile',
                allButtons: ['查看', '训练模型', '更新画像'],
                buttons: ['查看', '训练模型', '更新画像']
              },
              {
                menu: '离职预测分析',
                tableName: 'lizhifengxian',
                menuJump: 'predict',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '风险列表',
                tableName: 'lizhifengxian',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-list',
                allButtons: ['查看', '修改', '删除', '生成干预方案'],
                buttons: ['查看', '修改', '删除', '生成干预方案']
              },
              {
                menu: '干预方案管理',
                tableName: 'ganyufangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-edit',
                allButtons: ['新增', '查看', '删除'],
                buttons: ['新增', '查看', '删除']
              },
              {
                menu: '数据分析可视化',
                tableName: 'datavisualization',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          // 7. 文件数据模块
          {
            menu: '文件数据模块',
            child: [
              {
                menu: '文件信息管理',
                tableName: 'wenjianxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-paint',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '文件分类管理',
                tableName: 'wenjianfenlei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-medal',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          }
        ]
      },
      {
        roleName: '员工',
        tableName: 'yuangong',
        hasBackLogin: '是',
        hasBackRegister: '是',
        hasFrontLogin: '是',
        hasFrontRegister: '是',
        frontMenu: [],
        backMenu: [
          // 1. 员工信息管理模块（只读）
          {
            menu: '员工信息管理模块',
            child: [
              {
                menu: '员工信息管理',
                tableName: 'yuangong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '人事调动管理',
                tableName: 'renshidiaodong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '员工档案管理',
                tableName: 'yuangongdangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '工伤信息管理',
                tableName: 'gongshangxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-safe',
                allButtons: ['新增', '查看'],
                buttons: ['新增', '查看']
              },
              {
                menu: '退休信息管理',
                tableName: 'tuixiuxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '退休待遇与预警',
                tableName: 'tuixiudaiyuyujing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '劳务合同管理',
                tableName: 'laodonghetong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-file',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '离职信息管理',
                tableName: 'lizhishenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改'],
                buttons: ['新增', '查看', '修改']
              }
            ]
          },
          // 3. 考勤绩效模块
          {
            menu: '考勤绩效模块',
            child: [
              {
                menu: '考勤信息管理',
                tableName: 'kaoqinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shop',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '员工考核管理',
                tableName: 'yuangongkaohe',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-album',
                allButtons: ['查看'],
                buttons: ['查看']
              },
              {
                menu: '请假申请管理',
                tableName: 'qingjiashenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pic',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              },
              {
                menu: '打卡登记管理',
                tableName: 'dakadengji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-clothes',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              },
              {
                menu: '奖惩信息管理',
                tableName: 'jiangchengxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-circle',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          // 4. 招聘培训模块
          {
            menu: '招聘培训模块',
            child: [
              {
                menu: '培训管理',
                tableName: 'peixunjihua',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-read',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          // 5. 薪酬福利模块
          {
            menu: '薪酬福利模块',
            child: [
              {
                menu: '工资信息管理',
                tableName: 'gongzixinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          // 6. 智能分析模块
          {
            menu: '智能分析模块',
            child: [
              {
                menu: '风险列表',
                tableName: 'lizhifengxian',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-list',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          // 7. 文件数据模块
          {
            menu: '文件数据模块',
            child: [
              {
                menu: '文件信息管理',
                tableName: 'wenjianxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-paint',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          }
        ]
      }
    ];
  }
};

export default menu;
