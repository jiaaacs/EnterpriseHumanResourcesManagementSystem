<template>
	<div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
		<el-form :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}' 
			class="add-update-preview" ref="ruleForm" :model="ruleForm" :rules="rules" label-width="120px">
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="合同" prop="hetongId">
				<el-select v-model="ruleForm.hetongId" placeholder="请选择合同" @change="onHetongChange" filterable>
					<el-option v-for="item in hetongList" :key="item.id" :label="item.hetongNum + '(' + (item.yuangongName || '') + ')'" :value="item.id"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="合同编号" prop="hetongNum">
				<el-input v-model="ruleForm.hetongNum" placeholder="合同编号" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工姓名" prop="yuangongName">
				<el-input v-model="ruleForm.yuangongName" placeholder="员工姓名" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="所属部门" prop="bumen">
				<el-input v-model="ruleForm.bumen" placeholder="所属部门" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="变更类型" prop="biangengType">
				<el-select v-model="ruleForm.biangengType" placeholder="请选择变更类型">
					<el-option v-for="(item,index) in biangengTypeOptions" :key="index" :label="item" :value="item"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="变更类型" prop="biangengType">
				<el-input v-model="ruleForm.biangengType" placeholder="变更类型" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="变更日期" prop="biangengDate">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.biangengDate" type="date" placeholder="变更日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.biangengDate" label="变更日期" prop="biangengDate">
				<el-input v-model="ruleForm.biangengDate" placeholder="变更日期" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="变更原因" prop="biangengReason">
				<el-input type="textarea" :rows="3" placeholder="变更原因" v-model="ruleForm.biangengReason"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.biangengReason" label="变更原因" prop="biangengReason">
				<span>{{ruleForm.biangengReason}}</span>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type!='info'" label="变更内容" prop="biangengContent">
				<el-input type="textarea" :rows="4" placeholder="变更内容" v-model="ruleForm.biangengContent"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.biangengContent" label="变更内容" prop="biangengContent">
				<span>{{ruleForm.biangengContent}}</span>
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
				hetongId: [{ required: true, message: '合同不能为空', trigger: 'change' }],
				biangengType: [{ required: true, message: '变更类型不能为空', trigger: 'change' }],
				biangengDate: [{ required: true, message: '变更日期不能为空', trigger: 'change' }],
			},
			biangengTypeOptions: ["续签", "终止", "其他"],
			hetongList: []
		};
	},
	mounted() {
		this.getHetongList();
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
		getHetongList() {
			this.$http({ url: "laodonghetong/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.hetongList = data.data || [];
				}
			});
		},
		getInfo(id) {
			this.$http({ url: `laodonghetong/biangeng/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.ruleForm = data.data.biangeng || data.data;
					this.ruleForm.hetongNum = data.data.hetongNum || '';
					this.ruleForm.yuangongName = data.data.yuangongName || '';
					this.ruleForm.bumen = data.data.bumen || '';
				}
			});
		},
		onHetongChange(val) {
			let hetong = this.hetongList.find(item => item.id === val);
			if (hetong) {
				this.ruleForm.hetongId = hetong.id;
				this.ruleForm.hetongNum = hetong.hetongNum;
				// 需要查询员工信息
				if (hetong.yuangongId) {
					this.$http({ url: `yuangong/info/${hetong.yuangongId}`, method: "get" }).then(({ data }) => {
						if (data && data.code === 0) {
							this.ruleForm.yuangongName = data.data.yuangongxingming || '';
							this.ruleForm.bumen = data.data.bumen || '';
						}
					});
				}
			}
		},
		onSubmit() {
			this.$refs["ruleForm"].validate(valid => {
				if (valid) {
					let url = "laodonghetong/biangeng/save";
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

