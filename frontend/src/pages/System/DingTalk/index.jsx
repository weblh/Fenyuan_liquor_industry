import { useEffect, useState } from 'react'
import {
  Table,
  Form,
  Input,
  Button,
  Space,
  Select,
  Tag,
  message,
  Popconfirm,
  Avatar,
} from 'antd'
import {
  CloudSyncOutlined,
  SearchOutlined,
  ReloadOutlined,
  CheckOutlined,
  StopOutlined,
  CrownOutlined,
} from '@ant-design/icons'
import {
  getDingtalkContacts,
  syncDingtalkContacts,
  authorizeDingtalkContact,
  batchAuthorizeDingtalkContacts,
} from '@/api/modules/dingtalk'
import Permission from '@/components/Permission'

export default function DingTalkContactPage() {
  const [loading, setLoading] = useState(false)
  const [syncing, setSyncing] = useState(false)
  const [data, setData] = useState([])
  const [total, setTotal] = useState(0)
  const [selectedRowKeys, setSelectedRowKeys] = useState([])
  const [query, setQuery] = useState({ current: 1, size: 10, active: 1 })
  const [searchForm] = Form.useForm()

  const fetchList = async (params = query) => {
    setLoading(true)
    try {
      const res = await getDingtalkContacts(params)
      const list = res?.records || res?.list || (Array.isArray(res) ? res : [])
      setData(list)
      setTotal(res?.total ?? list.length)
      setQuery(params)
    } catch {
      setData([])
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchList()
  }, [])

  const onSearch = () => {
    const values = searchForm.getFieldsValue()
    fetchList({ ...query, current: 1, ...values })
  }

  const onSync = async () => {
    setSyncing(true)
    try {
      const res = await syncDingtalkContacts()
      message.success(
        `同步完成：部门 ${res?.deptCount ?? 0}，人员 ${res?.userCount ?? 0}（新增 ${res?.inserted ?? 0}，更新 ${res?.updated ?? 0}）`,
      )
      fetchList({ ...query, current: 1 })
    } catch {
      // request 已提示
    } finally {
      setSyncing(false)
    }
  }

  const setAuth = async (record, patch) => {
    await authorizeDingtalkContact(record.id, patch)
    message.success('已更新授权')
    fetchList()
  }

  const batchAuth = async (patch) => {
    if (!selectedRowKeys.length) {
      message.warning('请先勾选人员')
      return
    }
    await batchAuthorizeDingtalkContacts({ ids: selectedRowKeys, ...patch })
    message.success('批量更新成功')
    setSelectedRowKeys([])
    fetchList()
  }

  const columns = [
    {
      title: '姓名',
      dataIndex: 'name',
      key: 'name',
      width: 160,
      render: (v, r) => (
        <Space>
          <Avatar src={r.avatar} size="small">
            {(v || '?').slice(0, 1)}
          </Avatar>
          <span>{v || '—'}</span>
        </Space>
      ),
    },
    { title: '部门', dataIndex: 'deptName', key: 'deptName', ellipsis: true },
    { title: '职位', dataIndex: 'title', key: 'title', width: 120, ellipsis: true },
    { title: '手机', dataIndex: 'mobile', key: 'mobile', width: 130 },
    {
      title: 'userid',
      dataIndex: 'dingUserId',
      key: 'dingUserId',
      width: 160,
      ellipsis: true,
    },
    {
      title: '登录授权',
      dataIndex: 'loginAllowed',
      key: 'loginAllowed',
      width: 100,
      render: (v) =>
        v === 1 ? <Tag color="success">已授权</Tag> : <Tag>未授权</Tag>,
    },
    {
      title: '超管',
      dataIndex: 'isAdmin',
      key: 'isAdmin',
      width: 80,
      render: (v) => (v === 1 ? <Tag color="gold">超管</Tag> : <Tag>—</Tag>),
    },
    {
      title: '状态',
      dataIndex: 'active',
      key: 'active',
      width: 90,
      render: (v) =>
        v === 1 ? <Tag color="blue">在册</Tag> : <Tag color="default">已离册</Tag>,
    },
    {
      title: '操作',
      key: 'action',
      width: 280,
      fixed: 'right',
      render: (_, record) => (
        <Permission permission="system:dingtalk:authorize">
          <Space size="small" wrap>
            {record.loginAllowed === 1 ? (
              <Popconfirm title="取消该人员登录权限？" onConfirm={() => setAuth(record, { loginAllowed: 0 })}>
                <Button size="small" icon={<StopOutlined />}>
                  取消授权
                </Button>
              </Popconfirm>
            ) : (
              <Button
                size="small"
                type="primary"
                icon={<CheckOutlined />}
                onClick={() => setAuth(record, { loginAllowed: 1 })}
              >
                授权登录
              </Button>
            )}
            {record.isAdmin === 1 ? (
              <Button size="small" onClick={() => setAuth(record, { isAdmin: 0, loginAllowed: 1 })}>
                取消超管
              </Button>
            ) : (
              <Button
                size="small"
                icon={<CrownOutlined />}
                disabled={record.loginAllowed !== 1 && record.active !== 1}
                onClick={() => setAuth(record, { loginAllowed: 1, isAdmin: 1 })}
              >
                设为超管
              </Button>
            )}
          </Space>
        </Permission>
      ),
    },
  ]

  return (
    <div className="page-container">
      <Form form={searchForm} layout="inline" style={{ marginBottom: 16 }} initialValues={{ active: 1 }}>
        <Form.Item name="name" label="姓名">
          <Input allowClear placeholder="姓名" style={{ width: 160 }} />
        </Form.Item>
        <Form.Item name="loginAllowed" label="授权">
          <Select
            allowClear
            placeholder="全部"
            style={{ width: 120 }}
            options={[
              { value: 1, label: '已授权' },
              { value: 0, label: '未授权' },
            ]}
          />
        </Form.Item>
        <Form.Item name="active" label="在册">
          <Select
            allowClear
            placeholder="全部"
            style={{ width: 120 }}
            options={[
              { value: 1, label: '在册' },
              { value: 0, label: '已离册' },
            ]}
          />
        </Form.Item>
        <Form.Item>
          <Space>
            <Button type="primary" icon={<SearchOutlined />} onClick={onSearch}>
              查询
            </Button>
            <Button
              icon={<ReloadOutlined />}
              onClick={() => {
                searchForm.resetFields()
                fetchList({ current: 1, size: query.size, active: 1 })
              }}
            >
              重置
            </Button>
          </Space>
        </Form.Item>
      </Form>

      <Space style={{ marginBottom: 16 }} wrap>
        <Permission permission="system:dingtalk:sync">
          <Button type="primary" icon={<CloudSyncOutlined />} loading={syncing} onClick={onSync}>
            同步钉钉通讯录
          </Button>
        </Permission>
        <Permission permission="system:dingtalk:authorize">
          <Button icon={<CheckOutlined />} onClick={() => batchAuth({ loginAllowed: 1 })}>
            批量授权
          </Button>
          <Button icon={<StopOutlined />} onClick={() => batchAuth({ loginAllowed: 0 })}>
            批量取消
          </Button>
          <Button icon={<CrownOutlined />} onClick={() => batchAuth({ loginAllowed: 1, isAdmin: 1 })}>
            批量设超管
          </Button>
        </Permission>
      </Space>

      <Table
        rowKey="id"
        loading={loading}
        columns={columns}
        dataSource={data}
        scroll={{ x: 1100 }}
        rowSelection={{
          selectedRowKeys,
          onChange: setSelectedRowKeys,
        }}
        pagination={{
          current: query.current,
          pageSize: query.size,
          total,
          showSizeChanger: true,
          showTotal: (t) => `共 ${t} 条`,
          onChange: (current, size) => fetchList({ ...query, current, size }),
        }}
      />
    </div>
  )
}
