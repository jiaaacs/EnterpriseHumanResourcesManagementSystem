<template>
	<el-dialog title="离职审批" :visible.sync="dialogVisible" width="600px">
		<el-form :model="form" label-width="100px">
			<el-form-item label="审批结果" required>
				<el-radio-group v-model="form.shenpiJieguo">
					<el-radio label="通过">通过</el-radio>
					<el-radio label="驳回">驳回</el-radio>
				</el-radio-group>
			</el-form-item>
			<el-form-item label="审批意见">
				<el-input type="textarea" :rows="4" v-model="form.shenpiYijian" placeholder="请输入审批意见"></el-input>
			</el-form-item>
		</el-form>
		<div slot="footer" class="dialog-footer">
			<el-button @click="dialogVisible = false">取消</el-button>
			<el-button type="primary" @click="submit">确定</el-button>
		</div>
	</el-dialog>
</template>
<script>
export default {
	data() {
		return {
			dialogVisible: false,
			lizhiId: null,
			form: {
				shenpiJieguo: '通过',
				shenpiYijian: ''
			}
		};
	},
	methods: {
		init(id) {
			this.lizhiId = id;
			this.form.shenpiJieguo = '通过';
			this.form.shenpiYijian = '';
			this.dialogVisible = true;
		},
		submit() {
			if (!this.form.shenpiJieguo) {
				this.$message.warning('请选择审批结果');
				return;
			}
			this.$http({
				url: 'lizhishenqing/shenpi/approve',
				method: 'post',
				data: {
					lizhiId: this.lizhiId,
					shenpiJieguo: this.form.shenpiJieguo,
					shenpiYijian: this.form.shenpiYijian
				}
			}).then(({ data }) => {
				if (data && data.code === 0) {
					this.$message.success('审批成功');
					this.dialogVisible = false;
					this.$parent.getDataList();
				} else {
					this.$message.error(data.msg || '审批失败');
				}
			});
		}
	}
};
</script>

