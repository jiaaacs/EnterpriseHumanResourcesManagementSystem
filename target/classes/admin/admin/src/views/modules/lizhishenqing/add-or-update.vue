<template>
	<div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
		<el-form :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}' 
			class="add-update-preview" ref="ruleForm" :model="ruleForm" :rules="rules" label-width="120px">
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工工号" prop="yuangonggonghao">
				<el-input v-model="ruleForm.yuangonggonghao" placeholder="员工工号" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工姓名" prop="xingming">
				<el-input v-model="ruleForm.xingming" placeholder="员工姓名" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="所属部门" prop="bumen">
				<el-input v-model="ruleForm.bumen" placeholder="所属部门" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="职位" prop="zhiwei">
				<el-input v-model="ruleForm.zhiwei" placeholder="职位" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="离职类型" prop="lizhiType">
				<el-select v-model="ruleForm.lizhiType" placeholder="请选择离职类型">
					<el-option v-for="(item,index) in lizhiTypeOptions" :key="index" :label="item" :value="item"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="离职类型" prop="lizhiType">
				<el-input v-model="ruleForm.lizhiType" placeholder="离职类型" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="离职原因" prop="lizhiReason">
				<el-input type="textarea" :rows="4" placeholder="离职原因说明" v-model="ruleForm.lizhiReason"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.lizhiReason" label="离职原因" prop="lizhiReason">
				<span>{{ruleForm.lizhiReason}}</span>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="申请日期" prop="applyDate">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.applyDate" type="date" placeholder="申请日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.applyDate" label="申请日期" prop="applyDate">
				<el-input v-model="ruleForm.applyDate" placeholder="申请日期" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="计划离职日期" prop="planLizhiDate">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.planLizhiDate" type="date" placeholder="计划离职日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.planLizhiDate" label="计划离职日期" prop="planLizhiDate">
				<el-input v-model="ruleForm.planLizhiDate" placeholder="计划离职日期" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type=='info'" label="审批状态" prop="approvalStatus">
				<el-tag v-if="ruleForm.approvalStatus=='待审批'" type="info">待审批</el-tag>
				<el-tag v-if="ruleForm.approvalStatus=='已通过'" type="success">已通过</el-tag>
				<el-tag v-if="ruleForm.approvalStatus=='已驳回'" type="danger">已驳回</el-tag>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type=='info'" label="交接状态" prop="handoverStatus">
				<el-tag v-if="ruleForm.handoverStatus=='未交接'" type="warning">未交接</el-tag>
				<el-tag v-if="ruleForm.handoverStatus=='已交接'" type="success">已交接</el-tag>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="备注说明" prop="remark">
				<el-input type="textarea" :rows="4" placeholder="备注说明" v-model="ruleForm.remark"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.remark" label="备注说明" prop="remark">
				<span>{{ruleForm.remark}}</span>
			</el-form-item>
			<el-form-item :style='{"padding":"0","margin":"0"}' class="btn">
				<el-button class="btn3" v-if="type!='info'" type="success" @click="onSubmit">提交</el-button>
				<el-button class="btn4" v-if="type!='info'" type="success" @click="back()">取消</el-button>
				<el-button class="btn5" v-if="type=='info'" type="success" @click="back()">返回</el-button>
			</el-form-item>
		</el-form>
	</div>
</template>
<script>
export default {
	data() {
		return {
			id: '',
			type: '',
			ruleForm: {},
			rules: {
				lizhiType: [{ required: true, message: '离职类型不能为空', trigger: 'blur' }],
				lizhiReason: [{ required: true, message: '离职原因不能为空', trigger: 'blur' }],
				applyDate: [{ required: true, message: '申请日期不能为空', trigger: 'blur' }],
				planLizhiDate: [{ required: true, message: '计划离职日期不能为空', trigger: 'blur' }],
			},
			lizhiTypeOptions: ["主动离职", "辞退", "合同到期", "试用期不通过"]
		};
	},
	methods: {
		init(id, type) {
			if (id) {
				this.id = id;
				this.type = type;
				this.getInfo(id);
			} else {
				this.ruleForm = {};
				let userId = this.$storage.get('userId');
				if (userId) {
					this.$http({ url: `yuangong/info/${userId}`, method: "get" }).then(({ data }) => {
						if (data && data.code === 0) {
							let yuangong = data.data;
							this.ruleForm.yuangongId = yuangong.id;
							this.ruleForm.yuangonggonghao = yuangong.yuangonggonghao;
							this.ruleForm.xingming = yuangong.yuangongxingming;
							this.ruleForm.bumen = yuangong.bumen;
							this.ruleForm.zhiwei = yuangong.zhiwei;
						}
					});
				}
			}
		},
		getInfo(id) {
			this.$http({ url: `lizhishenqing/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.ruleForm = data.data.lizhiShenqing || data.data;
				}
			});
		},
		onSubmit() {
			this.$refs["ruleForm"].validate(valid => {
				if (valid) {
					let url = this.id ? "lizhishenqing/update" : "lizhishenqing/save";
					this.$http({ url: url, method: "post", data: this.ruleForm }).then(({ data }) => {
						if (data && data.code === 0) {
							this.$message.success("操作成功");
							this.back();
						} else {
							this.$message.error(data.msg);
						}
					});
				}
			});
		},
		back() {
			this.$parent.showFlag = true;
			this.$parent.addOrUpdateFlag = false;
			this.$parent.getDataList();
		}
	}
};
</script>

