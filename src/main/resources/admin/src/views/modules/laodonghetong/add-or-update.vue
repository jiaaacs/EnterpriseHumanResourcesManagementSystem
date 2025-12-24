<template>
	<div class="addEdit-block" :style='{"padding":"30px","margin":"0"}'>
		<el-form :style='{"border":"1px solid rgba(167, 180, 201,.3)","padding":"30px","borderRadius":"6px","background":"#fff"}' 
			class="add-update-preview" ref="ruleForm" :model="ruleForm" :rules="rules" label-width="120px">
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="员工" prop="yuangongId">
				<el-select v-model="ruleForm.yuangongId" placeholder="请选择员工" @change="onYuangongChange" filterable>
					<el-option v-for="item in yuangongList" :key="item.id" :label="item.yuangongxingming + '(' + item.yuangonggonghao + ')'" :value="item.id"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工工号" prop="yuangongGonghao">
				<el-input v-model="ruleForm.yuangongGonghao" placeholder="员工工号" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="员工姓名" prop="yuangongName">
				<el-input v-model="ruleForm.yuangongName" placeholder="员工姓名" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" label="所属部门" prop="bumen">
				<el-input v-model="ruleForm.bumen" placeholder="所属部门" :readonly="true"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="合同类型" prop="hetongType">
				<el-select v-model="ruleForm.hetongType" placeholder="请选择合同类型">
					<el-option v-for="(item,index) in hetongTypeOptions" :key="index" :label="item" :value="item"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="合同类型" prop="hetongType">
				<el-input v-model="ruleForm.hetongType" placeholder="合同类型" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="合同编号" prop="hetongNum">
				<el-input v-model="ruleForm.hetongNum" placeholder="合同编号"></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="合同编号" prop="hetongNum">
				<el-input v-model="ruleForm.hetongNum" placeholder="合同编号" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info'" label="合同生效日期" prop="startDate">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.startDate" type="date" placeholder="合同生效日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.startDate" label="合同生效日期" prop="startDate">
				<el-input v-model="ruleForm.startDate" placeholder="合同生效日期" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="date" v-if="type!='info' && ruleForm.hetongType=='固定期限'" label="合同到期日期" prop="endDate">
				<el-date-picker format="yyyy-MM-dd" value-format="yyyy-MM-dd" v-model="ruleForm.endDate" type="date" placeholder="合同到期日期"></el-date-picker>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-else-if="ruleForm.endDate" label="合同到期日期" prop="endDate">
				<el-input v-model="ruleForm.endDate" placeholder="合同到期日期（无固定期限合同无到期日期）" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="试用期（月）" prop="shiyongqi">
				<el-input-number v-model="ruleForm.shiyongqi" :min="0" :max="12" placeholder="试用期（月）"></el-input-number>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.shiyongqi !== undefined && ruleForm.shiyongqi !== null" label="试用期（月）" prop="shiyongqi">
				<el-input v-model="ruleForm.shiyongqi" placeholder="试用期（月）" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="input" v-if="type!='info'" label="合同约定薪资" prop="hetongSalary">
				<el-input-number v-model="ruleForm.hetongSalary" :min="0" :precision="2" placeholder="合同约定薪资"></el-input-number>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else-if="ruleForm.hetongSalary !== undefined && ruleForm.hetongSalary !== null" label="合同约定薪资" prop="hetongSalary">
				<el-input v-model="ruleForm.hetongSalary" placeholder="合同约定薪资" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="select" v-if="type!='info'" label="续签状态" prop="renewalStatus">
				<el-select v-model="ruleForm.renewalStatus" placeholder="请选择续签状态">
					<el-option v-for="(item,index) in renewalStatusOptions" :key="index" :label="item" :value="item"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' v-else class="input" label="续签状态" prop="renewalStatus">
				<el-input v-model="ruleForm.renewalStatus" placeholder="续签状态" readonly></el-input>
			</el-form-item>
			<el-form-item :style='{"margin":"0 0 20px 0"}' class="textarea" v-if="type=='info' && ruleForm.biangengList && ruleForm.biangengList.length > 0" label="变更记录">
				<el-table :data="ruleForm.biangengList" border style="width: 100%">
					<el-table-column prop="biangengType" label="变更类型" width="120"></el-table-column>
					<el-table-column prop="biangengDate" label="变更日期" width="120"></el-table-column>
					<el-table-column prop="biangengReason" label="变更原因"></el-table-column>
					<el-table-column prop="biangengContent" label="变更内容"></el-table-column>
				</el-table>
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
				yuangongId: [{ required: true, message: '员工不能为空', trigger: 'change' }],
				hetongType: [{ required: true, message: '合同类型不能为空', trigger: 'change' }],
				hetongNum: [{ required: true, message: '合同编号不能为空', trigger: 'blur' }],
				startDate: [{ required: true, message: '合同生效日期不能为空', trigger: 'change' }],
				hetongSalary: [{ required: true, message: '合同约定薪资不能为空', trigger: 'blur' }],
			},
			hetongTypeOptions: ["固定期限", "无固定期限"],
			renewalStatusOptions: ["未续签", "已续签", "到期终止"],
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
				this.ruleForm = {
					renewalStatus: '未续签',
					warningStatus: 0,
					shiyongqi: 0
				};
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
			this.$http({ url: `laodonghetong/info/${id}`, method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.ruleForm = data.data.laodonghetong || data.data;
					this.ruleForm.yuangongGonghao = data.data.yuangongGonghao || '';
					this.ruleForm.yuangongName = data.data.yuangongName || '';
					this.ruleForm.bumen = data.data.bumen || '';
					this.ruleForm.biangengList = data.data.biangengList || [];
				}
			});
		},
		onYuangongChange(val) {
			let yuangong = this.yuangongList.find(item => item.id === val);
			if (yuangong) {
				this.ruleForm.yuangongId = yuangong.id;
				this.ruleForm.yuangongGonghao = yuangong.yuangonggonghao;
				this.ruleForm.yuangongName = yuangong.yuangongxingming;
				this.ruleForm.bumen = yuangong.bumen;
			}
		},
		onSubmit() {
			this.$refs["ruleForm"].validate(valid => {
				if (valid) {
					// 如果是固定期限合同，到期日期必填
					if (this.ruleForm.hetongType === '固定期限' && !this.ruleForm.endDate) {
						this.$message.error('固定期限合同的到期日期不能为空');
						return;
					}
					// 如果是无固定期限合同，清空到期日期
					if (this.ruleForm.hetongType === '无固定期限') {
						this.ruleForm.endDate = null;
					}
					let url = this.id ? "laodonghetong/update" : "laodonghetong/save";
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

