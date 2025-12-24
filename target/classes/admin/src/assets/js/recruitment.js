$(function() {
    // 加载招聘信息
    loadRecruitmentInfo();

    // 部门筛选
    $('#departmentFilter').change(function() {
        loadRecruitmentInfo();
    });
});

function loadRecruitmentInfo() {
    $.ajax({
        url: '/api/recruitment/list',
        type: 'GET',
        data: {
            department: $('#departmentFilter').val()
        },
        success: function(data) {
            if (data.code === 200) {
                renderRecruitmentList(data.data);
            } else {
                alert('加载招聘信息失败：' + data.msg);
            }
        },
        error: function() {
            alert('网络错误，请重试');
        }
    });
}

function renderRecruitmentList(list) {
    const $list = $('#recruitmentList');
    $list.empty();

    if (list.length === 0) {
        $list.html('<div class="no-data">暂无招聘信息</div>');
        return;
    }

    list.forEach(item => {
        const statusLabel = item.zhaopin_status === 1 ?
            '<span class="status-recruiting">招聘中</span>' :
            '<span class="status-closed">已截止</span>';

        const itemHtml = `
            <div class="recruitment-item">
                <div class="item-header">
                    <h3>${item.zhiwei_name} ${statusLabel}</h3>
                    <div class="item-meta">
                        <span>招聘人数：${item.zhaopin_num}人</span>
                        <span>工作地点：${item.gongzuo_didian}</span>
                        <span>发布时间：${formatDate(item.create_time)}</span>
                    </div>
                </div>
                <div class="item-content">
                    <div class="section">
                        <h4>岗位职责</h4>
                        <p>${item.zhiwei_desc}</p>
                    </div>
                    <div class="section">
                        <h4>任职要求</h4>
                        <p>${item.renzhi_yaojian}</p>
                    </div>
                    <div class="section contact-info">
                        <h4>联系方式</h4>
                        <p>联系人：${item.contact_person || '未提供'}</p>
                        <p>联系电话：${item.contact_phone || '未提供'}</p>
                        <p>投递邮箱：${item.contact_email || '未提供'}</p>
                    </div>
                </div>
            </div>
        `;
        $list.append(itemHtml);
    });
}

function formatDate(dateStr) {
    const date = new Date(dateStr);
    return `${date.getFullYear()}-${(date.getMonth() + 1).toString().padStart(2, '0')}-${date.getDate().toString().padStart(2, '0')}`;
}