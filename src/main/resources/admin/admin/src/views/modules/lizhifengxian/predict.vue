<template>
	<div class="main-content" :style='{"padding":"30px","margin":"0"}'>
		<el-form class="center-form-pv" :style='{"margin":"0 0 20px","padding":"20px","border":"1px solid #eee","borderRadius":"6px","background":"#fff"}' 
			:model="predictForm" label-width="120px">
			<el-row>
				<el-col :span="12">
					<el-form-item label="部门筛选">
						<el-select clearable v-model="predictForm.bumen" placeholder="请选择部门" filterable>
							<el-option v-for="item in bumenOptions" :key="item" :label="item" :value="item"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="岗位筛选">
						<el-select clearable v-model="predictForm.gangwei" placeholder="请选择岗位" filterable>
							<el-option v-for="item in gangweiOptions" :key="item" :label="item" :value="item"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row>
				<el-col :span="12">
					<el-form-item label="入职年限">
						<el-select clearable v-model="predictForm.ruzhiNianxian" placeholder="请选择入职年限">
							<el-option label="1年以内" value="1年以内"></el-option>
							<el-option label="1-3年" value="1-3年"></el-option>
							<el-option label="3-5年" value="3-5年"></el-option>
							<el-option label="5年以上" value="5年以上"></el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="12">
					<el-form-item label="核心岗位">
						<el-checkbox v-model="predictForm.hexinGangwei">仅预测核心岗位员工</el-checkbox>
					</el-form-item>
				</el-col>
			</el-row>
			<el-row>
				<el-col :span="24">
					<el-form-item label="特征维度">
						<el-checkbox-group v-model="predictForm.selectedFeatures">
							<el-checkbox label="薪资涨幅">薪资涨幅</el-checkbox>
							<el-checkbox label="岗位变动频率">岗位变动频率</el-checkbox>
							<el-checkbox label="考勤达标率">考勤达标率</el-checkbox>
							<el-checkbox label="绩效评级">绩效评级</el-checkbox>
							<el-checkbox label="工作压力">工作压力</el-checkbox>
							<el-checkbox label="工作内容匹配度">工作内容匹配度</el-checkbox>
							<el-checkbox label="福利满意度">福利满意度</el-checkbox>
							<el-checkbox label="培训机会">培训机会</el-checkbox>
							<el-checkbox label="晋升机会">晋升机会</el-checkbox>
							<el-checkbox label="团队氛围">团队氛围</el-checkbox>
							<el-checkbox label="工作环境">工作环境</el-checkbox>
							<el-checkbox label="薪资竞争力">薪资竞争力</el-checkbox>
						</el-checkbox-group>
						<div style="margin-top: 10px;">
							<el-button size="mini" @click="selectAllFeatures">全选</el-button>
							<el-button size="mini" @click="clearAllFeatures">清空</el-button>
						</div>
					</el-form-item>
				</el-col>
			</el-row>
			<el-form-item>
				<el-button type="primary" @click="triggerPrediction" :loading="predicting">触发预测</el-button>
				<el-button @click="resetForm">重置</el-button>
			</el-form-item>
		</el-form>

		<!-- 预测结果预览 -->
		<div v-if="predictionResults.length > 0" :style='{"margin":"20px 0","padding":"20px","border":"1px solid #eee","borderRadius":"6px","background":"#fff"}'>
			<h3>预测结果预览（共{{predictionResults.length}}条）</h3>
			<el-table :data="predictionResults" border style="width: 100%">
				<el-table-column prop="xingming" label="员工姓名" width="120"></el-table-column>
				<el-table-column prop="bumen" label="所属部门" width="120"></el-table-column>
				<el-table-column prop="gangwei" label="岗位" width="120"></el-table-column>
				<el-table-column prop="lizhiGailv" label="离职概率" width="100">
					<template slot-scope="scope">
						{{scope.row.lizhiGailv}}%
					</template>
				</el-table-column>
				<el-table-column prop="fengxianDengji" label="风险等级" width="100">
					<template slot-scope="scope">
						<el-tag v-if="scope.row.fengxianDengji=='高风险'" type="danger">高风险</el-tag>
						<el-tag v-else-if="scope.row.fengxianDengji=='中风险'" type="warning">中风险</el-tag>
						<el-tag v-else type="success">低风险</el-tag>
					</template>
				</el-table-column>
				<el-table-column prop="yuceShijian" label="预测时间" width="180"></el-table-column>
			</el-table>
			<div style="margin-top: 20px; text-align: center;">
				<el-button type="success" @click="goToRiskList">查看风险列表</el-button>
			</div>
		</div>
	</div>
</template>
<script>
export default {
	data() {
		return {
			predictForm: {
				bumen: '',
				gangwei: '',
				ruzhiNianxian: '',
				hexinGangwei: false,
				selectedFeatures: ['薪资涨幅', '岗位变动频率', '考勤达标率', '绩效评级']
			},
			bumenOptions: [],
			gangweiOptions: [],
			predicting: false,
			predictionResults: []
		};
	},
	created() {
		this.getBumenOptions();
		this.getGangweiOptions();
	},
	methods: {
		getBumenOptions() {
			this.$http({ url: "bumen/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.bumenOptions = data.data.map(item => item.bumen).filter((value, index, self) => self.indexOf(value) === index);
				}
			});
		},
		getGangweiOptions() {
			this.$http({ url: "zhiwei/lists", method: "get" }).then(({ data }) => {
				if (data && data.code === 0) {
					this.gangweiOptions = data.data.map(item => item.zhiwei).filter((value, index, self) => self.indexOf(value) === index);
				}
			});
		},
		selectAllFeatures() {
			this.predictForm.selectedFeatures = ['薪资涨幅', '岗位变动频率', '考勤达标率', '绩效评级', '工作压力', '工作内容匹配度', '福利满意度', '培训机会', '晋升机会', '团队氛围', '工作环境', '薪资竞争力'];
		},
		clearAllFeatures() {
			this.predictForm.selectedFeatures = [];
		},
		triggerPrediction() {
			if (this.predictForm.selectedFeatures.length === 0) {
				this.$message.warning('请至少选择一个特征维度');
				return;
			}
			this.predicting = true;
			this.predictionResults = [];
			this.$http({
				url: "lizhifengxian/triggerPrediction",
				method: "post",
				data: this.predictForm
			}).then(({ data }) => {
				this.predicting = false;
				if (data && data.code === 0) {
					this.$message.success(`预测完成，共生成${data.count || 0}条风险记录`);
					this.predictionResults = data.data || [];
				} else {
					this.$message.error(data.msg || '预测失败');
				}
			}).catch(() => {
				this.predicting = false;
				this.$message.error('预测失败');
			});
		},
		resetForm() {
			this.predictForm = {
				bumen: '',
				gangwei: '',
				ruzhiNianxian: '',
				hexinGangwei: false,
				selectedFeatures: ['薪资涨幅', '岗位变动频率', '考勤达标率', '绩效评级']
			};
			this.predictionResults = [];
		},
		goToRiskList() {
			this.$router.push('/lizhifengxian');
		}
	}
};
</script>
<style scoped>
.item-label { margin: 0 10px 0 0; color: #374254; display: inline-block; lineHeight: 40px; fontSize: 14px; fontWeight: 600; height: 40px; }
</style>

