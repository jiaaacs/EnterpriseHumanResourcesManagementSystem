<template>
	<div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
		<el-form :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}' 
			class="add-update-preview" ref="ruleForm" :model="ruleForm" :rules="rules" label-width="120px">
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工姓名" prop="xingming">
				<el-input v-model="ruleForm.xingming" placeholder="员工姓名" :readonly="type=='info'"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="所属部门" prop="bumen">
				<el-input v-model="ruleForm.bumen" placeholder="所属部门" :readonly="type=='info'"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="岗位名称" prop="gangwei">
				<el-input v-model="ruleForm.gangwei" placeholder="岗位名称" :readonly="type=='info'"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="入职年限" prop="ruzhiNianxian">
				<el-input v-model="ruleForm.ruzhiNianxian" placeholder="入职年限" :readonly="type=='info'"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="离职概率" prop="lizhiGailv">
				<el-input v-model="ruleForm.lizhiGailv" placeholder="离职概率" :readonly="type=='info'">
					<template slot="append">%</template>
				</el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="风险等级" prop="fengxianDengji">
				<el-select v-model="ruleForm.fengxianDengji" placeholder="请选择风险等级">
					<el-option label="高风险" value="高风险"></el-option>
					<el-option label="中风险" value="中风险"></el-option>
					<el-option label="低风险" value="低风险"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="风险等级" prop="fengxianDengji">
				<el-input v-model="ruleForm.fengxianDengji" placeholder="风险等级" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="datetime" v-if="type!='info'" label="预测时间" prop="yuceShijian">
				<el-date-picker format="yyyy-MM-dd HH:mm:ss" value-format="yyyy-MM-dd HH:mm:ss" v-model="ruleForm.yuceShijian" type="datetime" placeholder="预测时间"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.yuceShijian" label="预测时间" prop="yuceShijian">
				<el-input v-model="ruleForm.yuceShijian" placeholder="预测时间" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="预警状态" prop="yujingStatus">
				<el-select v-model="ruleForm.yujingStatus" placeholder="请选择预警状态">
					<el-option label="未干预" value="未干预"></el-option>
					<el-option label="干预中" value="干预中"></el-option>
					<el-option label="已完成" value="已完成"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="预警状态" prop="yujingStatus">
				<el-input v-model="ruleForm.yujingStatus" placeholder="预警状态" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="特征信息" prop="tezhengInfo">
				<el-input type="textarea" :rows="4" placeholder="特征信息（JSON格式）" v-model="ruleForm.tezhengInfo"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.tezhengInfo" label="特征信息" prop="tezhengInfo">
				<span>{{ruleForm.tezhengInfo}}</span>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="备注" prop="beizhu">
				<el-input type="textarea" :rows="3" placeholder="备注" v-model="ruleForm.beizhu"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.beizhu" label="备注" prop="beizhu">
				<span>{{ruleForm.beizhu}}</span>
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
				fengxianDengji: [{ required: true, message: '风险等级不能为空', trigger: 'change' }],
			}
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
			}
		},
		getInfo(id) {
			this.$http({ url: `lizhifengxian/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.ruleForm = data.data;
				}
			});
		},
		onSubmit() {
			this.$refs["ruleForm"].validate(valid => {
				if (valid) {
					let url = "lizhifengxian/update";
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

