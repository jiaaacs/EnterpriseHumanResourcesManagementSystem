<template>
	<div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
		<el-form :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}' 
			class="add-update-preview" ref="ruleForm" :model="ruleForm" :rules="rules" label-width="120px">
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="员工" prop="yuangongId">
				<el-select v-model="ruleForm.yuangongId" placeholder="请选择员工" @change="onYuangongChange" filterable>
					<el-option v-for="item in yuangongList" :key="item.id" :label="item.yuangongxingming + '(' + item.yuangonggonghao + ')'" :value="item.id"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工工号" prop="yuangonggonghao">
				<el-input v-model="ruleForm.yuangonggonghao" placeholder="员工工号" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工姓名" prop="xingming">
				<el-input v-model="ruleForm.xingming" placeholder="员工姓名" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="所属部门" prop="bumen">
				<el-input v-model="ruleForm.bumen" placeholder="所属部门" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="身份证号" prop="idCard">
				<el-input v-model="ruleForm.idCard" placeholder="身份证号" :readonly="type=='info'"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="出生日期" prop="chushengriqi">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.chushengriqi" type="date" placeholder="出生日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.chushengriqi" label="出生日期" prop="chushengriqi">
				<el-input v-model="ruleForm.chushengriqi" placeholder="出生日期" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="退休类型" prop="retirementType">
				<el-select v-model="ruleForm.retirementType" placeholder="请选择退休类型">
					<el-option v-for="(item,index) in retirementTypeOptions" :key="index" :label="item" :value="item"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="退休类型" prop="retirementType">
				<el-input v-model="ruleForm.retirementType" placeholder="退休类型" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="退休日期" prop="retirementDate">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.retirementDate" type="date" placeholder="退休日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.retirementDate" label="退休日期" prop="retirementDate">
				<el-input v-model="ruleForm.retirementDate" placeholder="退休日期" readonly></el-input>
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
				retirementType: [{ required: true, message: '退休类型不能为空', trigger: 'blur' }],
				retirementDate: [{ required: true, message: '退休日期不能为空', trigger: 'blur' }],
			},
			retirementTypeOptions: ["正常退休", "提前退休", "延迟退休"],
			yuangongList: []
		};
	},
	mounted() {
		this.getYuangongList();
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
		getYuangongList() {
			this.$http({ url: "yuangong/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.yuangongList = data.data;
				}
			});
		},
		getInfo(id) {
			this.$http({ url: `tuixiuxinxi/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.ruleForm = data.data.tuixiuxinxi || data.data;
				}
			});
		},
		onYuangongChange(val) {
			let yuangong = this.yuangongList.find(item => item.id === val);
			if (yuangong) {
				this.ruleForm.yuangongId = yuangong.id;
				this.ruleForm.yuangonggonghao = yuangong.yuangonggonghao;
				this.ruleForm.xingming = yuangong.yuangongxingming;
				this.ruleForm.bumen = yuangong.bumen;
				this.ruleForm.xingbie = yuangong.xingbie;
			}
		},
		onSubmit() {
			this.$refs["ruleForm"].validate(valid => {
				if (valid) {
					let url = this.id ? "tuixiuxinxi/update" : "tuixiuxinxi/save";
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


