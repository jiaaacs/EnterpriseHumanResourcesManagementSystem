<template>
	<div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
		<el-form :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}' 
			class="add-update-preview" ref="ruleForm" :model="ruleForm" :rules="rules" label-width="120px">
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="风险记录" prop="fengxianId">
				<el-select v-model="ruleForm.fengxianId" placeholder="请选择风险记录" @change="onFengxianChange" filterable>
					<el-option v-for="item in fengxianList" :key="item.id" :label="item.xingming + '(' + item.bumen + ' - ' + item.fengxianDengji + ')'" :value="item.id"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工姓名" prop="xingming">
				<el-input v-model="ruleForm.xingming" placeholder="员工姓名" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="所属部门" prop="bumen">
				<el-input v-model="ruleForm.bumen" placeholder="所属部门" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="风险等级" prop="fengxianDengji">
				<el-input v-model="ruleForm.fengxianDengji" placeholder="风险等级" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="方案类型" prop="fanganType">
				<el-select v-model="ruleForm.fanganType" placeholder="请选择方案类型">
					<el-option label="薪资调整" value="薪资调整"></el-option>
					<el-option label="岗位晋升" value="岗位晋升"></el-option>
					<el-option label="福利优化" value="福利优化"></el-option>
					<el-option label="其他" value="其他"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="方案类型" prop="fanganType">
				<el-input v-model="ruleForm.fanganType" placeholder="方案类型" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="方案内容" prop="fanganNeirong">
				<el-input type="textarea" :rows="4" placeholder="方案内容" v-model="ruleForm.fanganNeirong"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.fanganNeirong" label="方案内容" prop="fanganNeirong">
				<span>{{ruleForm.fanganNeirong}}</span>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="预期目标" prop="yuqiMubiao">
				<el-input v-model="ruleForm.yuqiMubiao" placeholder="预期目标"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.yuqiMubiao" label="预期目标" prop="yuqiMubiao">
				<el-input v-model="ruleForm.yuqiMubiao" placeholder="预期目标" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="执行时间" prop="zhixingShijian">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.zhixingShijian" type="date" placeholder="执行时间"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.zhixingShijian" label="执行时间" prop="zhixingShijian">
				<el-input v-model="ruleForm.zhixingShijian" placeholder="执行时间" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="负责人" prop="fuzeren">
				<el-input v-model="ruleForm.fuzeren" placeholder="负责人"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.fuzeren" label="负责人" prop="fuzeren">
				<el-input v-model="ruleForm.fuzeren" placeholder="负责人" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="执行状态" prop="zhixingStatus">
				<el-select v-model="ruleForm.zhixingStatus" placeholder="请选择执行状态">
					<el-option label="待执行" value="待执行"></el-option>
					<el-option label="执行中" value="执行中"></el-option>
					<el-option label="已完成" value="已完成"></el-option>
					<el-option label="执行失败" value="执行失败"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="执行状态" prop="zhixingStatus">
				<el-input v-model="ruleForm.zhixingStatus" placeholder="执行状态" readonly></el-input>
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
				fengxianId: [{ required: true, message: '风险记录不能为空', trigger: 'change' }],
				fanganType: [{ required: true, message: '方案类型不能为空', trigger: 'change' }],
				fanganNeirong: [{ required: true, message: '方案内容不能为空', trigger: 'blur' }],
				fuzeren: [{ required: true, message: '负责人不能为空', trigger: 'blur' }],
				zhixingStatus: [{ required: true, message: '执行状态不能为空', trigger: 'change' }],
			},
			fengxianList: []
		};
	},
	mounted() {
		this.getFengxianList();
	},
	methods: {
		init(id, type) {
			if (id) {
				this.id = id;
				this.type = type;
				this.getInfo(id);
			} else {
				this.ruleForm = {
					zhixingStatus: '待执行'
				};
			}
		},
		getFengxianList() {
			this.$http({ url: "lizhifengxian/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.fengxianList = data.data || [];
				}
			});
		},
		getInfo(id) {
			this.$http({ url: `ganyufangan/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.ruleForm = data.data;
				}
			});
		},
		onFengxianChange(val) {
			let fengxian = this.fengxianList.find(item => item.id === val);
			if (fengxian) {
				this.ruleForm.fengxianId = fengxian.id;
				this.ruleForm.yuangongId = fengxian.yuangongId;
				this.ruleForm.xingming = fengxian.xingming;
				this.ruleForm.bumen = fengxian.bumen;
				this.ruleForm.fengxianDengji = fengxian.fengxianDengji;
			}
		},
		onSubmit() {
			this.$refs["ruleForm"].validate(valid => {
				if (valid) {
					let url = this.id ? "ganyufangan/update" : "ganyufangan/save";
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

