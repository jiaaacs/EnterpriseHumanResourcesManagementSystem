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
          {
            menu: '普管管理',
            child: [
              {
                menu: '普管',
                tableName: 'puguan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-medal',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '员工管理',
            child: [
              {
                menu: '员工',
                tableName: 'yuangong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '职位管理',
            child: [
              {
                menu: '职位',
                tableName: 'zhiwei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-skin',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '部门管理',
            child: [
              {
                menu: '部门',
                tableName: 'bumen',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-camera',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '考勤信息管理',
            child: [
              {
                menu: '考勤信息',
                tableName: 'kaoqinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shop',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '员工考核管理',
            child: [
              {
                menu: '员工考核',
                tableName: 'yuangongkaohe',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-album',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '工资信息管理',
            child: [
              {
                menu: '工资信息',
                tableName: 'gongzixinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '工伤管理',
            child: [
              {
                menu: '工伤信息',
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
              }
            ]
          },
          {
            menu: '请假申请管理',
            child: [
              {
                menu: '请假申请',
                tableName: 'qingjiashenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pic',
                allButtons: ['新增', '查看', '修改', '删除', '审核'],
                buttons: ['查看', '修改', '删除', '审核']
              }
            ]
          },
          {
            menu: '打卡登记管理',
            child: [
              {
                menu: '打卡登记',
                tableName: 'dakadengji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-clothes',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '奖惩信息管理',
            child: [
              {
                menu: '奖惩信息',
                tableName: 'jiangchengxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-circle',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '人事调动管理',
            child: [
              {
                menu: '人事调动',
                tableName: 'renshidiaodong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '文件分类管理',
            child: [
              {
                menu: '文件分类',
                tableName: 'wenjianfenlei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-medal',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '文件信息管理',
            child: [
              {
                menu: '文件信息',
                tableName: 'wenjianxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-paint',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '员工档案管理',
            child: [
              {
                menu: '员工档案',
                tableName: 'yuangongdangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '招聘培训管理',
            child: [
              {
                menu: '招聘信息',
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
          {
            menu: '退休管理',
            child: [
              {
                menu: '退休信息列表',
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
              }
            ]
          },
          {
            menu: '劳务合同管理',
            child: [
              {
                menu: '合同信息',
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
              }
            ]
          },
          {
            menu: '离职管理',
            child: [
              {
                menu: '离职申请',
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
          {
            menu: '数据可视化',
            child: [
              {
                menu: '数据分析',
                tableName: 'datavisualization',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '员工画像分析',
            child: [
              {
                menu: '员工画像',
                tableName: 'employeeprofile',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-profile',
                allButtons: ['查看', '训练模型', '更新画像'],
                buttons: ['查看', '训练模型', '更新画像']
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
          {
            menu: '员工管理',
            child: [
              {
                menu: '员工',
                tableName: 'yuangong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '考勤信息管理',
            child: [
              {
                menu: '考勤信息',
                tableName: 'kaoqinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shop',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '员工考核管理',
            child: [
              {
                menu: '员工考核',
                tableName: 'yuangongkaohe',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-album',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '工资信息管理',
            child: [
              {
                menu: '工资信息',
                tableName: 'gongzixinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '工伤管理',
            child: [
              {
                menu: '工伤信息',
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
              }
            ]
          },
          {
            menu: '请假申请管理',
            child: [
              {
                menu: '请假申请',
                tableName: 'qingjiashenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pic',
                allButtons: ['新增', '查看', '修改', '删除', '审核'],
                buttons: ['查看', '修改', '删除', '审核']
              }
            ]
          },
          {
            menu: '打卡登记管理',
            child: [
              {
                menu: '打卡登记',
                tableName: 'dakadengji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-clothes',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '奖惩信息管理',
            child: [
              {
                menu: '奖惩信息',
                tableName: 'jiangchengxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-circle',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '人事调动管理',
            child: [
              {
                menu: '人事调动',
                tableName: 'renshidiaodong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '文件分类管理',
            child: [
              {
                menu: '文件分类',
                tableName: 'wenjianfenlei',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-medal',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '文件信息管理',
            child: [
              {
                menu: '文件信息',
                tableName: 'wenjianxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-paint',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '员工档案管理',
            child: [
              {
                menu: '员工档案',
                tableName: 'yuangongdangan',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pay',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '招聘培训管理',
            child: [
              {
                menu: '招聘信息',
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
          {
            menu: '退休管理',
            child: [
              {
                menu: '退休信息列表',
                tableName: 'tuixiuxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除', '审批'],
                buttons: ['查看', '修改', '审批']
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
              }
            ]
          },
          {
            menu: '劳务合同管理',
            child: [
              {
                menu: '合同信息',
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
              }
            ]
          },
          {
            menu: '离职管理',
            child: [
              {
                menu: '离职申请',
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
          {
            menu: '数据可视化',
            child: [
              {
                menu: '数据分析',
                tableName: 'datavisualization',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-chart',
                allButtons: ['查看'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '员工画像分析',
            child: [
              {
                menu: '员工画像',
                tableName: 'employeeprofile',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-profile',
                allButtons: ['查看', '训练模型', '更新画像'],
                buttons: ['查看', '训练模型', '更新画像']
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
          {
            menu: '考勤信息管理',
            child: [
              {
                menu: '考勤信息',
                tableName: 'kaoqinxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-shop',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '员工考核管理',
            child: [
              {
                menu: '员工考核',
                tableName: 'yuangongkaohe',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-album',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '工资信息管理',
            child: [
              {
                menu: '工资信息',
                tableName: 'gongzixinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vip',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '工伤管理',
            child: [
              {
                menu: '工伤信息',
                tableName: 'gongshangxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-safe',
                allButtons: ['新增', '查看', '修改', '删除', '审核', '导出'],
                buttons: ['新增', '查看']
              }
            ]
          },
          {
            menu: '请假申请管理',
            child: [
              {
                menu: '请假申请',
                tableName: 'qingjiashenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-pic',
                allButtons: ['新增', '查看', '修改', '删除', '审核'],
                buttons: ['新增', '查看', '修改', '删除']
              }
            ]
          },
          {
            menu: '打卡登记管理',
            child: [
              {
                menu: '打卡登记',
                tableName: 'dakadengji',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-clothes',
                allButtons: ['新增', '查看', '修改', '删除', '导出'],
                buttons: ['新增', '查看', '修改', '删除', '导出']
              }
            ]
          },
          {
            menu: '奖惩信息管理',
            child: [
              {
                menu: '奖惩信息',
                tableName: 'jiangchengxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-circle',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '人事调动管理',
            child: [
              {
                menu: '人事调动',
                tableName: 'renshidiaodong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '文件信息管理',
            child: [
              {
                menu: '文件信息',
                tableName: 'wenjianxinxi',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-paint',
                allButtons: ['新增', '查看', '修改', '删除'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '招聘培训管理',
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
          {
            menu: '退休管理',
            child: [
              {
                menu: '退休信息列表',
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
              }
            ]
          },
          {
            menu: '劳务合同管理',
            child: [
              {
                menu: '合同信息',
                tableName: 'laodonghetong',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-file',
                allButtons: ['新增', '查看', '修改', '删除', '预警设置'],
                buttons: ['查看']
              }
            ]
          },
          {
            menu: '离职管理',
            child: [
              {
                menu: '离职申请',
                tableName: 'lizhishenqing',
                menuJump: '列表',
                appFrontIcon: 'cuIcon-vipcard',
                allButtons: ['新增', '查看', '修改', '删除', '审批'],
                buttons: ['新增', '查看', '修改']
              }
            ]
          }
        ]
      }
    ];
  }
};

export default menu;
