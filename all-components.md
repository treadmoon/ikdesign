# _utils
# alert
---
category: Components
type: 反馈
order: 0
title: Alert
subtitle: 警告提示
---

警告提示是一种用于页面中展示提示信息的组件。

## 使用场景

需要用户关注提示信息时。

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| banner | 是否悬浮在顶部 | boolean | `false` | `true` `false` | 1.0.0 |
| bannerOffset | 悬浮在顶部时的位置设置 | Array<left: number, top: number> | `[0, 0]` | - | 1.0.0 |
| className | 传入反馈浮层组件的样式 | String | - | - | 1.0.0 |
| closable | 是否可以手动关闭反馈浮层 | boolean | `false` | `true` `false` | 1.0.0 |
| closeNode | 自定义的关闭元素 | ReactNode | - | - | 1.0.0 |
| delayOffTime | 反馈浮层显示的时间 | number | `5000` | - | 1.0.0 |
| extra | 关闭按钮前自定义元素 | ReactNode | - | - | 1.0.0 |
| icon | 反馈浮层的自定义信息标识 | ReactNode | - | - | 1.0.0 |
| message | 反馈浮层的显示文本/自定义元素 | ReactNode | - | - | 1.0.0 |
| onClose | 反馈浮层关闭回调 | Function | - | - | 1.0.0 |
| showIcon | 反馈浮层是否显示信息标识图标 | boolean | `false` |  `true` `false` | 1.0.0 |
| type | 反馈浮层的类型 | string | `warning` | `success` `warning` `error` `info` | 1.0.0 |
## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-alert-color-background-success | --kd-g-color-background-success | #f2fff5 |
|  | --kd-c-alert-color-background-warning | --kd-g-color-background-warning | #fffbf2 |
|  | --kd-c-alert-color-background-error | --kd-g-color-background-error | #fff2f4 |
|  | --kd-c-alert-color-background-info | --kd-g-color-background-ongoing | #f2f9ff |
|  | --kd-c-alert-color-text-success | --kd-g-color-success | #1ba854 |
|  | --kd-c-alert-color-text-warning | --kd-g-color-warning | #ff991c |
|  | --kd-c-alert-color-text-error | --kd-g-color-error | #fb2323 |
|  | --kd-c-alert-color-text-info | --kd-g-color-ongoing | #276ff5 |
|  | --kd-c-alert-close-icon-color-text | --kd-g-color-text-secondary | #666 |
|  | --kd-c-alert-close-icon-color-text-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
| font | --kd-c-alert-message-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-alert-message-icon-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-alert-close-icon-font-size | --kd-g-font-size-middle | 14px |
| spacing | --kd-c-alert-sizing-padding-top | - | 8px |
|  | --kd-c-alert-sizing-padding-bottom | - | 12px |
|  | --kd-c-alert-sizing-padding-horizontal | - | 12px |
|  | --kd-c-alert-message-icon-sizing-margin-right | - | 8px |
|  | --kd-c-alert-close-icon-sizing-margin-left | - | 8px |
\n## 示例\n
\n### banner\n
---
title: 设置浮在顶部
order: 4
---

反馈浮层可以设置显示的持续时间

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber, Input, Button, Alert } from '@kdcloudjs/kdesign'
import type { IAlertProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [delayTime, setDelayTime] = React.useState<IAlertProps['delayOffTime']>(0)
  const [banner, setBanner] = React.useState<IAlertProps['banner']>(false)
  const ref = React.createRef<HTMLInputElement>()
  const inputRef = React.createRef<HTMLInputElement>()
  const map = {
    success: '成功提示',
    warning: '警告提示',
    error: '错误提示',
    info: '信息通知',
  }
  type Itype = Exclude<IAlertProps['type'], undefined>
  const getMessage = (type: Itype) => {
    return `这是${map[type]}类型的反馈浮层`
  }
  const [msg, setMsg] = React.useState<IAlertProps['message']>(getMessage('success'))
  const demoButtonStyle = { margin: '0px 8px 8px 0' }
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  const handleTimeClick = () => {
    ref.current && setDelayTime((!isNaN(+ref.current.value) && +ref.current.value) || 0)
  }
  const handleMsgClick = () => {
    inputRef.current &&
      setMsg((msg) => {
        console.log(msg)
        return inputRef.current.value || ''
      })
  }
  const handleClick = () => {
    setBanner(!banner)
  }
  return (
    <>
      <InputNumber style={inputStyle} ref={ref} placeholder="这是反馈浮层消息持续时间, ms为单位" digitLength={5} />
      <Input style={inputStyle} ref={inputRef} placeholder="设置反馈浮层信息" defaultValue="成功提示" />
      <Button type="primary" style={demoButtonStyle} onClick={handleTimeClick}>
        设置反馈浮层消息持续时间
      </Button>
      <Button type="primary" style={demoButtonStyle} onClick={handleClick}>
        设置是否悬浮在顶部
      </Button>
      <Button type="primary" style={demoButtonStyle} onClick={handleMsgClick}>
        设置反馈浮层信息
      </Button>
      <Alert message={msg} type={'success'} delayOffTime={delayTime} banner={banner} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 反馈浮层类型
order: 0
---

反馈浮层有四种类型: 成功提示、警告提示、错误提示、信息通知（默认为警告提示）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Alert } from '@kdcloudjs/kdesign'
import type { IAlertProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  type Itype = Exclude<IAlertProps['type'], undefined>
  const map = {
    success: '成功提示',
    warning: '警告提示',
    error: '错误提示',
    info: '信息通知',
  }
  const getMessage = (type: Itype) => {
    return `这是${map[type]}类型的反馈浮层`
  }
  return (
    <>
      {Object.keys(map).map((type: Itype) => {
        return (
          <Alert key={type} message={getMessage(type)} type={type} delayOffTime={0} closable={true} showIcon={true} />
        )
      })}
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom\n
---
title: 自定义元素
order: 5
---

反馈浮层可以将一些位置显示为自定义元素

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Alert, Icon } from '@kdcloudjs/kdesign'
import type { IAlertProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [msgIdx, setMsgIdx] = React.useState<number>(0)
  const [msg, setMsg] = React.useState<IAlertProps['message']>('')
  const messages: Array<IAlertProps['message']> = ['这是第一条信息', '这是第二条信息', '这是第三条信息'].map(
    (msg) => `${msg}, 可以自定义设置显示的信息标识图标、关闭图标、关闭图标旁边区域的位置元素`,
  )
  const icon: IAlertProps['icon'] = (
    <div
      style={{
        display: 'flex',
      }}
    >
      {' '}
      <Icon type={'right'} />{' '}
    </div>
  )
  const closeNode: IAlertProps['closeNode'] = (
    <div
      onClick={() => setMsgIdx(-1)}
      style={{
        marginRight: 10,
        cursor: 'pointer',
      }}
    >
      <Icon type={'close-solid'} />
    </div>
  )
  const handleMessage = (direction: number) => {
    setMsgIdx((idx) => {
      const newIdx = idx + direction
      return newIdx >= 0 ? (newIdx < messages.length ? newIdx : idx) : idx
    })
  }
  const extra: IAlertProps['extra'] = (
    <div>
      <span
        style={{
          marginRight: 10,
          cursor: 'pointer',
        }}
        onClick={() => setMsg(messages[msgIdx])}
      >
        查看
      </span>
      <span
        style={{
          marginRight: 10,
          cursor: 'pointer',
        }}
        onClick={() => setMsgIdx(-1)}
      >
        忽略全部
      </span>
      <span
        onClick={() => handleMessage(-1)}
        style={{
          marginRight: 5,
          cursor: 'pointer',
        }}
      >
        <Icon type={'arrow-left'} />
      </span>
      <span>{`${msgIdx + 1}/${messages.length}`}</span>
      <span
        onClick={() => handleMessage(1)}
        style={{
          marginRight: 5,
          cursor: 'pointer',
        }}
      >
        <Icon type={'arrow-right'} />
      </span>
    </div>
  )
  return (
    <>
      <Alert
        message={messages[msgIdx]}
        type={'success'}
        delayOffTime={0}
        showIcon={true}
        icon={icon}
        closeNode={closeNode}
        extra={extra}
        closable={true}
      />
      <Alert message={msg} type={'success'} showIcon={true} closable={true} banner={true} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### icon\n
---
title: 是否显示图标
order: 1
---

反馈有两个图标：一个是显示在前面的信息标识图标，一个是显示在后面的关闭图标，可以设置是否显示

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Alert } from '@kdcloudjs/kdesign'
import type { IAlertProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  type IArr = boolean[][]
  type Itype = Exclude<IAlertProps['type'], undefined>

  function zip(...arrs: boolean[][]): IArr {
    return arrs.reduce(
      (prevArr, nextArr, index) => {
        const ret: IArr = []
        prevArr.forEach((el) => {
          nextArr.forEach((ele) => {
            if (index === 1) {
              ret.push([el as any, ele])
            } else {
              ret.push([...(el as boolean[]), ele])
            }
          })
        })
        return ret
      },
      [[]] as IArr,
    )
  }

  const map = {
    success: '成功提示',
    warning: '警告提示',
    error: '错误提示',
    info: '信息通知',
  }
  const getMessage = (type: Itype, showIcon: boolean, closable: boolean) => {
    return `这是${map[type]}类型的反馈浮层, ${showIcon ? '有' : '没有'}显示信息标识图标, ${
      closable ? '有' : '没有'
    }显示关闭图标`
  }
  return (
    <>
      {Object.keys(map).map((type: Itype) => {
        return zip([true, false], [true, false]).map(([showIcon, closable], index) => {
          return (
            <Alert
              key={type + index}
              message={getMessage(type, showIcon, closable)}
              showIcon={showIcon}
              closable={closable}
              type={type}
              delayOffTime={0}
            />
          )
        })
      })}
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### postion\n
---
title: 设置顶部浮层位置
order: 3
---

反馈浮层可以设置顶部显示的位置

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Alert, InputNumber, Button } from '@kdcloudjs/kdesign'
import type { IAlertProps } from '@kdcloudjs/kdesign'
import { debounce } from 'lodash'

const Demo: React.FC = () => {
  type Itype = Exclude<IAlertProps['type'], undefined>
  const [bannerOffset, setBannerOffset] = React.useState<Exclude<IAlertProps['bannerOffset'], undefined>>([0, 0])
  const [banner, setBanner] = React.useState<IAlertProps['banner']>(false)
  const map = {
    success: '成功提示',
    warning: '警告提示',
    error: '错误提示',
    info: '信息通知',
  }
  const getMessage = (type: Itype) => {
    return `这是${map[type]}类型的反馈浮层`
  }
  const demoButtonStyle = { margin: '0px 8px 8px 0' }
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  const handleChange = debounce((evt, postion) => {
    const value = +evt.target.value
    setBannerOffset(postion === 'left' ? [value, bannerOffset[1]] : [bannerOffset[0], value])
  }, 1000)
  const handleClick = () => {
    setBanner(!banner)
  }
  return (
    <>
      <InputNumber
        style={inputStyle}
        placeholder="反馈浮层的左边距离位置"
        digitLength={5}
        onChange={(evt) => handleChange(evt, 'left')}
      />
      <InputNumber style={inputStyle} placeholder="反馈浮层的顶部距离位置" digitLength={5} onChange={handleChange} />
      <Button type="primary" style={demoButtonStyle} onClick={handleClick}>
        设置是否悬浮在顶部
      </Button>
      <Alert
        message={getMessage('success')}
        type={'success'}
        bannerOffset={bannerOffset}
        banner={banner}
        delayOffTime={0}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### time\n
---
title: 持续时间
order: 2
---

反馈浮层可以设置显示的持续时间

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Alert, InputNumber, Button } from '@kdcloudjs/kdesign'
import type { IAlertProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  type Itype = Exclude<IAlertProps['type'], undefined>
  const [delayTime, setDelayTime] = React.useState<IAlertProps['delayOffTime']>(0)
  const ref = React.useRef<HTMLInputElement>(null)
  const map = {
    success: '成功提示',
    warning: '警告提示',
    error: '错误提示',
    info: '信息通知',
  }
  const getMessage = (type: Itype) => {
    return `这是${map[type]}类型的反馈浮层`
  }
  const demoButtonStyle = { margin: '0px 8px 8px 0' }
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  const handleTimeClick = () => {
    ref.current && setDelayTime((!isNaN(+ref.current.value) && +ref.current.value) || 0)
  }
  return (
    <>
      <InputNumber
        ref={ref}
        style={inputStyle}
        placeholder="反馈浮层消息持续时间, ms为单位"
        digitLength={5}
        defaultValue={'1000'}
      />
      <Button type="primary" style={demoButtonStyle} onClick={handleTimeClick}>
        设置反馈浮层消息持续时间
      </Button>
      {Object.keys(map).map((type: Itype) => {
        return <Alert key={type} message={getMessage(type)} type={type} delayOffTime={delayTime} />
      })}
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# anchor
---
category: Components
type: 导航
order: 0
title: Anchor
subtitle: 锚点
---

锚点是一种用于跳转到页面指定位置的组件，分为 2 种类型:
- 纵向锚点
- 横向锚点

## 使用场景

在以下情况使用锚点
- 需要对较长内容进行快速定位时

如果出现以下情况，请勿使用锚点
- 需要查看的内容相对独立时，请改用[页签](/components/tabs/)

## API

### Anchor Props

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| affix | 固定模式 | boolean | true | `true` `false` | 1.0.0 |
| bounds | 锚点区域边界 | number | 5 | - | 1.0.0
| dropdownStyle | 下拉面板的 style 属性(高级锚点有效) | CSSProperties | - |  | 1.0.0 |
| getContainer | 指定滚动的容器 | () => HTMLElement | () => window |  | 1.0.0 |
| getCurrentAnchor | 自定义高亮的锚点 | () => string | - |  | 1.0.0 |
| icon | 高级锚点显示图标 | ReactNode | - | - | 1.0.0
| lockedIcon | 自定义锁定图标：\[未锁定图标, 锁定后的图标]，为 false 时隐藏 | boolean \| \[ReactNode, ReactNode] | - |  | 1.0.0 |
| offsetTop | 距离窗口顶部指定偏移量后触发固定(affix为true时) | number |  |  | 1.0.0 |
| onChange | 监听锚点链接改变 | (currentActiveLink: string) => void | - |  | 1.0.0 |
| onClick | `click` 事件的 handler | function(e: Event, link: Object) | - |  | 1.0.0 |
| targetOffset | 锚点滚动偏移量，默认与 offsetTop 相同 | number | - | - | 1.5.1 |
| trigger | 触发行为(高级锚点有效)，可使用数组设置多个触发行为 | string \| string\[] | `hover` | `hover` \| `focus` \| `click` \| `contextMenu` | 1.0.0 |
| type | 锚点类型（类型为 `menu` 时只显示一级锚点） | string | `bookmarks` | `bookmarks` `menu` `advanced` | 1.0.0 |
| visible | 手动控制浮层显隐 | boolean | false | `true` `false` | 1.0.0 |

### Link Props

| 成员 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- |
| href | 锚点链接 | string | - |  | 1.0.0 |
| title | 文字内容 | ReactNode | - |  | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-anchor-color-background | --kd-g-color-background | #fff |
|  | --kd-c-anchor-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-anchor-advanced-arrows-color-text | - | #666 |
|  | --kd-c-anchor-color-theme | --kd-g-color-theme | #5582f3 |
|  | --kd-c-anchor-color-border-disabled | --kd-g-color-border-disabled | #ccc |
|  | --kd-c-anchor-color-text-primary | --kd-g-color-text-primary | #212121 |
|  | --kd-c-anchor-color-text-secondary | --kd-g-color-text-secondary | #666 |
| font | --kd-c-anchor-advanced-lock-font-size | - | 16px |
|  | --kd-c-anchor-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-anchor-icon-font-size | - | 16px |
|  | --kd-c-anchor-advanced-arrows-font-size | - | 24px |
| motion | --kd-c-anchor-duration-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-anchor-sizing-width | - | 120px |
|  | --kd-c-anchor-advanced-sizing-width | - | 160px |
|  | --kd-c-anchor-horizontal-link-sizing-max-width | - | 96px |
| spacing | --kd-c-anchor-spacing-vertical | - | 7px |
|  | --kd-c-anchor-spacing-horizontal | - | 7px |
|  | --kd-c-anchor-spacing-padding | - | 7px 8px |
|  | --kd-c-anchor-secondary-spacing-padding | - | 12px 8px |
|  | --kd-c-anchor-advanced-spacing-padding-top | - | 8px |
|  | --kd-c-anchor-advanced-spacing-padding-bottom | - | 7px |
|  | --kd-c-anchor-line-slider-spacing-width | - | 1px |
\n## 示例\n
\n### advanced\n
---
title: 折叠功能可配置
order: 2
---

当需要锚点的页面或容器中，信息较为密集，需要将锚点面板收起时。
开启折叠功能后，可配置固定功能。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Anchor } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Anchor type="advanced">
      <Anchor.Link href="#使用场景" title="使用场景" />
      <Anchor.Link href="#components-anchor-demo-basic" title="纵向锚点" />
      <Anchor.Link href="#components-anchor-demo-menu" title="横向锚点" />
      <Anchor.Link href="#components-anchor-demo-advanced" title="折叠功能可配置" />
      <Anchor.Link href="#API" title="API">
        <Anchor.Link href="#Anchor-Props" title="Anchor-Props" />
        <Anchor.Link href="#Link-Props" title="Link-Props" />
      </Anchor.Link>
      <Anchor.Link href="#Design-Token" title="Design-Token" />
    </Anchor>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 纵向锚点
order: 0
---

导航有多个层级时，常用于页面右侧。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Anchor, Switch } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [affix, setAffix] = React.useState<boolean>(false)

  function toggleAffix(checked) {
    setAffix(checked)
  }

  return (
    <>
      <Switch style={{ width: 60, marginBottom: 20 }} checked={affix} onChange={toggleAffix} checkedChildren="固定" unCheckedChildren="不固定"></Switch>
      <Anchor offsetTop={70} targetOffset={0} affix={affix}>
        <Anchor.Link href="#使用场景" title="使用场景" />
        <Anchor.Link href="#components-anchor-demo-basic" title="纵向锚点" />
        <Anchor.Link href="#components-anchor-demo-menu" title="横向锚点" />
        <Anchor.Link href="#components-anchor-demo-advanced" title="折叠功能可配置" />
        <Anchor.Link href="#API" title="API">
          <Anchor.Link href="#Anchor-Props" title="Anchor-Props" />
          <Anchor.Link href="#Link-Props" title="Link-Props" />
        </Anchor.Link>
        <Anchor.Link href="#Design-Token" title="Design-Token" />
      </Anchor>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### bounds\n
---
title: 锚点区域边界
order: 3
---

定义锚点区域边界。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Anchor, Row, Col } from '@kdcloudjs/kdesign'

function Demo() {
  const warpRef = React.useRef(null);
  return (
    <div style={{ height: '300px', width:'100%', position:'relative'}}>
      <Row>
        <Col span={18}>
        <div ref={warpRef}  style={{ height: '300px', overflow: 'scroll'}}>
          <div
            id="part-1"
            style={{ height: '200px', background: 'rgba(255,0,0,0.02)', marginTop: '30px' }}
          >
            Part 1
          </div>
          <div id="part-2" style={{ height: '400px', background: 'rgba(0,255,0,0.02)' }}>
            Part 2
          </div>
          <div id="part-3" style={{ height: '400px', background: 'rgba(0,0,255,0.02)' }}>
            Part 3
          </div>
        </div>
        </Col>
        <Col span={6}>
          <Anchor
            affix={false}
            bounds={30}
            getContainer={() => warpRef.current}
          >
            <Anchor.Link href="#part-1" title="Part 1" />
            <Anchor.Link href="#part-2" title="part-2" />
            <Anchor.Link href="#part-3" title="part-3" />
          </Anchor>
        </Col>
      </Row>

      <div
        style={{
          height: '30px',
          background: 'rgba(0,0,0,0.85)',
          position: 'absolute',
          top: 0,
          left: 0,
          width: '75%',
          color: '#FFF',
        }}
      >
        <div>30px height Block</div>
      </div>
    </div>
  );
}

ReactDOM.render(<Demo />, mountNode)
```
\n### menu\n
---
title: 横向锚点
order: 1
---

导航仅一个层级时，固定在页面顶部。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Anchor } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Anchor getCurrentAnchor={() => '#使用场景'} affix={false} offsetTop={70} style={{ width: 460 }} type="menu">
      <Anchor.Link href="#使用场景" title="使用场景" />
      <Anchor.Link href="#components-anchor-demo-basic" title="纵向锚点" />
      <Anchor.Link href="#components-anchor-demo-menu" title="横向锚点" />
      <Anchor.Link href="#components-anchor-demo-advanced" title="折叠功能可配置" />
      <Anchor.Link href="#API" title="API">
        <Anchor.Link href="#Anchor-Props" title="Anchor-Props" />
        <Anchor.Link href="#Link-Props" title="Link-Props" />
      </Anchor.Link>
      <Anchor.Link href="#Design-Token" title="Design-Token" />
    </Anchor>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### targetoffset\n
---
title: 锚点滚动触发偏移量
order: 5
---

锚点滚动触发偏移量, 不设置时，默认与offsetTop相同

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Anchor, Row, Col } from '@kdcloudjs/kdesign'

function Demo() {
  const topRef = React.useRef(null);
  const warpRef = React.useRef(null);
  const [targetOffset, setTargetOffset] = React.useState();
  React.useEffect(() => {
  setTargetOffset(topRef.current ? topRef.current.clientHeight : undefined);
  }, [])
  return (
    <div style={{ height: '300px', width:'100%', position:'relative'}}>
      <Row>
        <Col span={18}>
        <div ref={warpRef}  style={{ height: '300px', overflow: 'scroll'}}>
          <div
            id="part-111"
            style={{ height: '200px', background: 'rgba(255,0,0,0.02)', marginTop: '200px' }}
          >
            Part 1
          </div>
          <div id="part-211" style={{ height: '400px', background: 'rgba(0,255,0,0.02)' }}>
            Part 2
          </div>
          <div id="part-311" style={{ height: '400px', background: 'rgba(0,0,255,0.02)' }}>
            Part 3
          </div>
        </div>
        </Col>
        <Col span={6}>
          <Anchor
            affix={false}
            targetOffset={targetOffset}
            getContainer={() => warpRef.current}
          >
            <Anchor.Link href="#part-111" title="Part 1" />
            <Anchor.Link href="#part-211" title="part-2" />
            <Anchor.Link href="#part-311" title="part-3" />
          </Anchor>
        </Col>
      </Row>

      <div
        ref={topRef}
        style={{
          height: '100px',
          background: 'rgba(0,0,0,0.85)',
          position: 'absolute',
          top: 0,
          left: 0,
          width: '75%',
          color: '#FFF',
        }}
      >
        <div>100px height Block</div>
      </div>
    </div>
  );
}

ReactDOM.render(<Demo />, mountNode)
```
\n### trigger\n
---
title: trigger触发
order: 6
---

触发行为(高级锚点有效)，可使用数组设置多个触发行为

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Anchor } from '@kdcloudjs/kdesign'

function Demo() {
  return (
    <Anchor type="advanced" trigger="click">
      <Anchor.Link href="#使用场景" title="使用场景" />
      <Anchor.Link href="#components-anchor-demo-basic" title="纵向锚点" />
      <Anchor.Link href="#components-anchor-demo-menu" title="横向锚点" />
      <Anchor.Link href="#components-anchor-demo-advanced" title="折叠功能可配置" />
      <Anchor.Link href="#API" title="API">
        <Anchor.Link href="#Anchor-Props" title="Anchor-Props" />
        <Anchor.Link href="#Link-Props" title="Link-Props" />
      </Anchor.Link>
      <Anchor.Link href="#Design-Token" title="Design-Token" />
    </Anchor>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# avatar
---
category: Components
type: 展示
subtitle: 头像
title: Avatar
order: 0
---

头像是一种代表人或物的组件。

## 使用场景

需要代表某个人或物时使用，例如：用户、商家、店铺和企业等。

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| alt | 图像无法显示时的替代文本 | string | - | 1.0.0 |
| draggable | 图片是否允许拖动 | boolean \| `'true'` \| `'false'` | - | 1.0.0 |
| gap | 字符类型距离左右两侧边界单位像素 | number | 4 | 1.0.0 |
| icon | 设置头像的自定义图标 | ReactNode | - | 1.0.0 |
| onError | 图片加载失败的事件，返回 false 会关闭组件默认的 fallback 行为 | () => boolean | - | 1.0.0 |
| shape | 指定头像的形状 | `circle` \| `square` | `circle` | 1.0.0 |
| size | 设置头像的大小 | number \| `large` \| `middle` \| `small` \| `extra-small` | `middle` | 1.0.0 |
| src | 图片类头像的资源地址或者图片元素 | string \| ReactNode | - | 1.0.0 |
| srcSet | 设置图片类头像响应式资源地址 | string | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-avatar-color-background | - | #B2B2B2 |
| font | --kd-c-avatar-font-size-x-small | - | 14px |
|  | --kd-c-avatar-font-size-small | - | 18px |
|  | --kd-c-avatar-font-size-base | - | 22px |
|  | --kd-c-avatar-font-size-large | - | 36px |
| radius | --kd-c-avatar-border-radius | - | 2px |
| sizing | --kd-c-avatar-size-x-small | - | 24px |
|  | --kd-c-avatar-size-small | - | 32px |
|  | --kd-c-avatar-size-base | - | 40px |
|  | --kd-c-avatar-size-large | - | 60px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import { Avatar } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <Avatar src="https://kui.kingdee.com/assets/image/avatar_m.png" />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### gap\n
---
title: 调整字符大小
order: 3
---

对于字符型的头像，当字符串较长时，字体大小可以根据头像宽度自动调整。也可使用 gap 来设置字符距离左右两侧边界单位像素

```jsx
import React from 'react'
import { Avatar, Button } from '@kdcloudjs/kdesign'
import type { IAvatarProps } from '@kdcloudjs/kdesign'
function Demo() {
  const GapList = [4, 3, 2, 1]
  const [gap, setGap] = React.useState<IAvatarProps['gap']>(GapList[0])
  const changeGap = () => {
    const index = GapList.indexOf(gap)
    setGap(index < GapList.length - 1 ? GapList[index + 1] : GapList[0])
  }
  return (
    <div>
      <Avatar size="large" gap={gap}>
        Gap Avatar
      </Avatar>
      <Button size="small" onClick={changeGap}>
        changeGap
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### onError\n
---
title: 图片加载失败的事件
order: 4
---

，返回 false 会关闭组件默认的 fallback 行为

```jsx
import { Avatar } from '@kdcloudjs/kdesign'

function Demo() {
  return <Avatar src="https://kui.kingdee.com/assets/image/avatar_m2.png" onError={() => false} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
title: 尺寸可配置
order: 1
---

尺寸可根据需要进行配置，以 4px 的基础网格倍数调整，推荐使用以下几种尺寸：24px、32px、40px、60px。

```jsx
import React from 'react'
import { Avatar } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <div>
        <Avatar
          shape="square"
          size="extra-small"
          src="https://kui.kingdee.com/assets/image/avatar_m.png"
        />
        <Avatar shape="square" size="small" src="https://kui.kingdee.com/assets/image/avatar_m.png" />
        <Avatar shape="square" src="https://kui.kingdee.com/assets/image/avatar_m.png" />
        <Avatar shape="square" size="large" src="https://kui.kingdee.com/assets/image/avatar_m.png" />
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.kd-avatar {
  margin-top: 16px;
  margin-right: 16px;
}
```
\n### types\n
---
title: 缺省状态内容可配置
order: 2
---

缺省状态的内容可根据需要配置，可以填充字符或图标。
缺省状态配置为字符时，可自定义字符及背景颜色。

```jsx
import React from 'react'
import { Avatar, Icon, Image } from '@kdcloudjs/kdesign'
const Demo: React.FC = () => {
  return (
    <div>
      <Avatar src={<Image src="https://kui.kingdee.com/assets/image/avatar_m.png" />} />
      <Avatar icon={<Icon type="avatar-solid" />} style={{ color: '#ffffff',fontSize: '32px' }} />
      <Avatar icon={<Icon type="loadding" spin />}  style={{ color: '#ffffff'}}/>
      <Avatar style={{ color: '#ffffff', backgroundColor: '#D35353' }}>LD</Avatar>
      <Avatar style={{ color: '#ffffff', backgroundColor: '#1890ff' }}>KD</Avatar>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# badge
---
category: Components
type: 展示
title: Badge
subtitle: 徽标数
order: 1
---
徽标是一种用于引导用户处理的组件，常见于图标或头像右上角。包含 2 种类型：
- 数字徽标
- 状态徽标

## 使用场景

需要引导用户关注内容时。
## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| color | 自定义小圆点的颜色 | string | - | 1.0.0 |
| count | 展示的数字，大于 overflowCount 时显示为 `${overflowCount}+`，为 0 时隐藏 | ReactNode | - | 1.0.0 |
| dot | 不展示数字，只有一个小红点 | boolean | false | 1.0.0 |
| offset | 设置状态点的位置偏移 | \[number, number] | - | 1.0.0 |
| overflowCount | 展示封顶的数字值 | number | 99 | 1.0.0 |
| showZero | 当数值为 0 时，是否展示 Badge | boolean | false | 1.0.0 |
| size | 在设置了 `count` 的前提下有效，设置小圆点的大小 | `default` \| `small` | - | 1.0.0 |
| status | 设置 Badge 为状态点 | `success` \| `processing` \| `default` \| `error` \| `warning` | - | 1.0.0 |
| text | 在设置了 `status` 的前提下有效，设置状态点的文本 | ReactNode | - | 1.0.0 |
| title | 设置鼠标放在状态点上时显示的文字 | string | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-badge-color-background | - | #fb2323 |
|  | --kd-c-badge-color | --kd-g-color-background | #fff |
|  | --kd-c-badge-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-badge-color-success | --kd-g-color-success | #1ba854 |
|  | --kd-c-badge-color-ongoing | --kd-g-color-ongoing | #276ff5 |
|  | --kd-c-badge-color-warning | --kd-g-color-warning | #ff991c |
|  | --kd-c-badge-color-error | --kd-g-color-error | #fb2323 |
|  | --kd-c-badge-color-default | - | #d9d9d9 |
| font | --kd-c-badge-font-weight | - | 400 |
|  | --kd-c-badge-font-size-base | --kd-g-font-size-middle | 14px |
|  | --kd-c-badge-font-size-small | --kd-g-font-size-small | 12px |
| sizing | --kd-c-badge-sizing-base | - | 16px |
|  | --kd-c-badge-sizing-small | - | 14px |
|  | --kd-c-badge-sizing-dot | - | 8px |
|  | --kd-c-badge-sizing-status | - | 8px |
\n## 示例\n
\n### basic\n
---
title: 数字徽标
order: 0
---

提示用户有消息更新并包含提示数字。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Badge } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Badge count={5}>
      <span className="head-example" />
    </Badge>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.head {
  width: 200px;
  display: flex;
  justify-content: space-between;
}
.head-example {
  width: 42px;
  height: 42px;
  border-radius: 2px;
  background: #eee;
  display: inline-block;
  vertical-align: middle;
}
```
\n### dot\n
---
title: 状态徽标
order: 1
---

提示用户有内容更新。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Badge } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Badge dot>
      <span className="head-example" />
    </Badge>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.kdicon-notice {
  width: 16px;
  height: 16px;
  line-height: 16px;
  font-size: 16px;
}
```
\n### no-wrapper\n
---
title: 独立使用
order: 4
---

不包裹任何元素

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Badge, Icon } from '@kdcloudjs/kdesign'

function Demo() {
  const style = { width: 100, display: 'flex', alignItems: 'center' }
  return (
    <div style={style} className="head">
      <Badge count={25} />
      <Badge count={<Icon type="notice" style={{ fontSize: 16, color: '#f5222d' }} />} />
      <Badge count={100} style={{ backgroundColor: '#52c41a' }} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### offset\n
---
title: 位置偏移可配置
order: 3
---

位置可根据需要进行配置

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Badge } from '@kdcloudjs/kdesign'

function Demo() {
  return (
    <>
      <Badge count={5} offset={[10,10]}>
        <span className="head-example" />
      </Badge>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

\n### overflow\n
---
title: 封顶数字
order: 2
---

数字徽标默认不超过 2 位数，超出时结尾显示“+”。
数字徽标极限值可根据需要进行配置。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Badge } from '@kdcloudjs/kdesign'

function Demo() {
  return (
    <div className="head">
      <Badge count={100}>
        <span className="head-example" />
      </Badge>
      <Badge count={100} overflowCount={10}>
        <span className="head-example" />
      </Badge>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.head {
  width: 200px;
  display: flex;
  justify-content: space-between;
}
.head-example {
  width: 42px;
  height: 42px;
  border-radius: 2px;
  background: #eee;
  display: inline-block;
  vertical-align: middle;
}
```
\n### size\n
---
title: 大小
order: 6
---

可设置数字徽标的大小

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Badge } from '@kdcloudjs/kdesign'

function Demo() {
  return (
    <div className="head">
      <Badge count={5} >
        <span className="head-example" />
      </Badge>
      <Badge count={5} size="small">
        <span className="head-example" />
      </Badge>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# base-data
---
category: Components
type: 表单
title: BaseData
subtitle: 基础资料选择
order: 0
---
基础资料选择是一种从结构化数据列表中选择数据的组件，如：人员选择、组织选择等；包含 2 种类型：
- 单选基础资料选择
- 多选基础资料选择
## 使用场景

需要从结构化数据列表中选择数据时。

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| ---- | ---- | ---- | ------ | ------ | ---- |
| collectList | 收藏列表 | { label, value }[] | - | - | 1.0.0 |
| columns | 下拉列表的展示列 | { title, key }[] | - | - | 1.0.0 |
| dropdownFooterRender | 自定义下拉框footer内容 | ReactNode | - | - | 1.0.0 |
| disabled | 禁用状态 | boolean | `false` | `true` `false` | 1.0.0 |
| dropdownStyle | 下拉菜单的 style 属性 | CSSProperties | - | - | 1.0.0 |
| historyList | 我的历史列表 | { label, value }[] | - | - | 1.0.0 |
| loading | 加载中状态 | boolean | `false` | `true` `false` | 1.0.0 |
| mode | 下拉框模式（设置单选或多选） | string | `single` | `single` `multiple` | 1.0.0 |
| onChange | 选中项改变时调用此函数 | (string \| number \| string[] \| number[], options: { label, value }[]) => void | - | - | 1.0.0 |
| onCollect | 点击收藏调用此函数 | (boolean, { label, value }) => void | - | - | 1.0.0 |
| onSearch | 输入框的value变化时调用 | (value: string) => void | - | - | 1.0.0 |
| onSelect | 选中下拉项时调用此函数 | (string \| number, option: { label, value }) => void | - | - | 1.0.0 |
| onShowDetail | 点击详情图标调用此函数 | ({ label, value }[]) => void | - | - | 1.0.0 |
| onShowMore | 点击后缀图标调用此函数 | () => void | - | - | 1.0.0 |
| optionLabelProp | 回填到选择框的 Option 的属性值 | string | `label` | - | 1.0.0 |
| options | 数据化配置选项内容 | { label, value }[] | - | - | 1.0.0 |
| placeholder | 选择框默认文本 | string | `请选择` | - | 1.0.0 |
| searchField | 搜索字段 | string | `all`（全部字段） | - | 1.0.0 |
| showCollectIcon | 是否显示收藏按钮 | boolean | `false` | `true` `false` | 1.0.0 |
| showDetailIcon | 是否显示详情按钮 | boolean | `false` | `true` `false` | 1.0.0 |
| showFrequent | 是否显示历史记录及我的收藏面板 | boolean | `false` | `true` `false` | 1.0.0 |
| size | 下拉列表显示数量 | number | 10 | - | 1.0.0 |
| value | 指定选中的条目 | { label, value }[] | - | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-base-data-color-border | - | #999 |
|  | --kd-c-base-data-color-background-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-base-data-color-text | - | #212121 |
|  | --kd-c-base-data-border-color-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-base-data-dropdown-radius-border | --kd-g-color-background | #fff |
|  | --kd-c-base-data-dropdown-icon-color-text | --kd-g-color-warning | #ff991c |
|  | --kd-c-base-data-dropdown-icon-color-text-hover | --kd-g-color-warning | #ff991c |
|  | --kd-c-base-data-dropdown-color-text-hover | --kd-g-color-warning | #ff991c |
|  | --kd-c-base-data-dropdown-search-icon-color-text | --kd-g-color-text-link-hover | #3987ed |
|  | --kd-c-base-data-footer-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-base-data-icon-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-base-data-footer-btn-color-text | --kd-g-color-text-link | #0e5fd8 |
|  | --kd-c-base-data-option-color-text-active | --kd-g-color-theme | #5582f3 |
| radius | --kd-c-base-data-dropdown-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-base-data-sizing-width | - | 230px |
|  | --kd-c-base-data-dropdown-sizing-height | - | 400px |
|  | --kd-c-base-data-dropdown-options-sizing-height | - | 32px |
|  | --kd-c-base-data-dropdown-columns-height | - | 36px |
|  | --kd-c-base-data-dropdown-footer-height | - | 40px |
| spacing | --kd-c-base-data-option-spacing-padding-vertical | - | 12px |
| z-index | --kd-c-base-data-dropdown-z-index | --kd-g-z-index-popper | 1050 |
\n## 示例\n
\n### basic\n
---
title: 单选基础资料选择
order: 0
---

需要选择单个基础资料时。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleSingleSelect = (item, options) => {
    console.log('item', item)
    console.log('options', options)
  }

  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const data = [
    {
      value: 'CRMProvince000',
      label: '北京市',
    },
    {
      value: 'CRMProvince001',
      label: '甘肃省',
    },
    {
      value: 'CRMProvince002',
      label: '湖南省',
    },
    {
      value: 'CRMProvince003',
      label: '湖北省',
    },
    {
      value: 'CRMProvince004',
      label: '江西省',
    },
  ]
  return (
    <div>
      <BaseData columns={columns} options={data} onSelect={handleSingleSelect} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### collect\n
---
title: 可配置历史记录及收藏
order: 2
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [collectArr, setCollectArr] = React.useState([])
  const [historyList, setHistoryList] = React.useState([])
  const [value, setValue] = React.useState([])

  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const data = [
    {
      value: 'CRMProvince000',
      label: '北京市',
    },
    {
      value: 'CRMProvince001',
      label: '甘肃省',
    },
    {
      value: 'CRMProvince002',
      label: '湖南省',
    },
    {
      value: 'CRMProvince003',
      label: '湖北省',
    },
    {
      value: 'CRMProvince004',
      label: '江西省',
    },
  ]

  const handleCollect = (flag, item) => {
    if (flag) {
      setCollectArr([...collectArr, item])
    } else {
      setCollectArr(collectArr.filter((v) => v.value !== item.value))
    }
  }

  const handleChange = (value, list) => {
    setValue(list)
  }

  const handleSelect = (a, item) => {
    const index = historyList.findIndex(v => v.value === a)
    index > -1 && historyList.splice(index, 1)
    setHistoryList([item, ...historyList])
  }

  return (
    <div>
      <BaseData
        mode="multiple"
        // onSearch={handleSearch}
        showFrequent
        showCollectIcon
        options={data}
        collectList={collectArr}
        historyList={historyList}
        columns={columns}
        value={value}
        onCollect={handleCollect}
        onSelect={handleSelect}
        onChange={handleChange}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### detail\n
---
title: 显示更多
order: 6
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData, Modal, Input, Icon, Tree, Table, SplitPanel, Button, Pagination, Search, Spin, Checkbox, Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const modalRef = React.useRef()

  const [value, setValue] = React.useState([{ value: '1', label: '周韵冲', number: 54406, cure: 4793, code: 'rybm2021088001', department: '研发中心产品设计' },])
  const [visible, setVisible] = React.useState(false)
  const [expandedKeys, setExpandedKeys] = React.useState(['0-1', '0', '1'])
  const [selected, setSelected] = React.useState(['1'])
  const [selectedKeys, setSelectedKeys] = React.useState(['1-1'])
  const [loading, setLoading] = React.useState(false)

  const handleChange = (a, b) => {
    console.log('a', b)
    console.log('a', b)
    setValue(b)
  }
  const handleSearch = (val) => console.log('handleSearch', val)
  const handleShowMore = () => {
    setVisible(true)
  }
  const handleOk = () => {
    setVisible(false)
    const list = []
    for (let i = 0; i < selected.length; i++) {
      const item = dataSource.find((v) => v.value === selected[i])
      if (item) {
        list.push(item)
      }
    }
    setValue(list)
  }
  const handleSelect = (value, options) => {
    console.log('value', value)
    console.log('options', options)
  }

  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const options = [
    { value: '1', label: '周韵冲', number: 54406, cure: 4793, code: 'rybm2021088001', department: '研发中心产品设计' },
    { value: '2', label: '附旭东', number: 1294, cure: 409, code: 'rybm2021088002', department: '研发中心产品设计' },
    { value: '3', label: '周鑫冲', number: 1212, cure: 390, code: 'rybm2021088003', department: '研发中心产品设计' },
    { value: '4', label: '刘二星', number: 1162, cure: 428, code: 'rybm2021088004', department: '研发中心产品设计' },
  ]

  // Tree

  const treeData = [
    {
      key: '1',
      title: '环宇国际集团有限公司',
      children: [
        {
          key: '1-0',
          title: '环宇智能家电有限公司',
          children: [],
        },
        {
          key: '1-1',
          title: '环宇电商（中国）有限公司',
          children: [
            {
              key: '1-1-0',
              title: '电商营销部门',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '研发部门',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '环宇家电总部',
          children: [],
        },
        {
          key: '1-3',
          title: '环宇智能床有限公司',
          children: [],
        },
        {
          key: '1-4',
          title: '环宇机械集团',
          children: [],
        },
        {
          key: '1-5',
          title: '环宇机床深圳有限公司',
          children: [],
        },
        {
          key: '1-6',
          title: '环宇机床杭州有限公司',
          children: [],
        },
      ],
    },
  ]

  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
    console.log('info', info)
  }

  const onExpand = (expandedKeys) => {
    setExpandedKeys(expandedKeys)
  }

  const handleInputSearch = (e) => {
    console.log('handleSearch', e)
  }

  const renderTree = () => {
    return (
      <div className="left-content">
      <div style={{ margin: '8px 8px 0 8px', }}>
        <Input
          placeholder="请输入组织编号/名称"
          borderType="bordered"
          prefix={<Icon type="search" />}
          onChange={handleInputSearch}
        />
      </div>
        <Tree
          treeData={treeData}
          expandedKeys={expandedKeys}
          selectedKeys={selectedKeys}
          onSelect={onSelect}
          // onCheck={onCheck}
          onExpand={onExpand}
          virtual={false}
        />
      </div>
    )
  }

  // Table
  const tableColumns = [
    { code: 'value', name: '#', width: 60, features: { sortable: true, filterable: true } },
    { code: 'code', name: '编码', width: 130, align: 'right', features: { sortable: true, filterable: true } },
    { code: 'label', name: '姓名', width: 80, align: 'right', features: { sortable: true, filterable: false } },
    { code: 'number', name: '工号', width: 80, align: 'right', features: { sortable: false, filterable: true } },
    { code: 'department', name: '部门', width: 120, features: { sortable: true, filterable: true } },
  ]

  const dataSource = [
    { value: '1', label: '周韵冲', number: 54406, cure: 4793, code: 'rybm2021088001', department: '研发中心产品设计' },
    { value: '2', label: '附旭东', number: 1294, cure: 409, code: 'rybm2021088002', department: '研发中心产品设计' },
    { value: '3', label: '周鑫冲', number: 1212, cure: 390, code: 'rybm2021088003', department: '研发中心产品设计' },
    { value: '4', label: '刘二星', number: 1162, cure: 428, code: 'rybm2021088004', department: '研发中心产品设计' },
    { value: '5', label: '欧阳娜', number: 1001, cure: 417, code: 'rybm2021088005', department: '研发中心产品设计' },
    { value: '6', label: '谢铭心', number: 54406, cure: 4793, code: 'rybm2021088006', department: '研发中心产品设计' },
    { value: '7', label: '许子开', number: 1294, cure: 409, code: 'rybm2021088007', department: '研发中心产品设计' },
    { value: '8', label: '王建新', number: 1212, cure: 390, code: 'rybm2021088008', department: '研发中心产品设计' },
    { value: '9', label: '将星星', number: 1162, cure: 428, code: 'rybm2021088009', department: '研发中心产品设计' },
    { value: '10', label: '胡为一', number: 1001, cure: 417, code: 'rybm2021088010', department: '研发中心产品设计' },
  ]

  const rowSelection = {
    type: 'checkbox',
    value: selected,
    onChange: setSelected,
  }

  const handleSelectAll = () => {
    setSelected(dataSource.map((item) => item.value))
  }

  const handleEmpty = () => {
    setSelected([])
  }

  const handleDelete = (item) => {
    console.log(item)
    setSelected(selected.filter((v) => v !== item.value))
  }

  const handleSearchChange = () => {
    setLoading(true)
    setTimeout(() => {
      setLoading(false)
    }, 500)
  }

  const title = (
    <div className="modal-header">
      <span>人员</span>
      <div style={{ width: 400, fontSize: 12 }}>
        <Search
          style={{ float: 'right' }}
          type="quick-search"
          tags={[
            { value: 1, tag: '名称' },
            { value: 2, tag: '编号' },
          ]}
          onChange={handleSearchChange}
          getPopupContainer={() => document.getElementsByClassName("detail")[0] || document.body }
        />
      </div>
    </div>
  )

  const renderTable = () => {
    return (
      <div className="table">
        <div className="table-top">
          <div>
            <span>{`已选${selected.length}条数据，共200条（100张）`}</span>
            <Button type="text" onClick={handleSelectAll}>
              选择全部
            </Button>
          </div>
          <div>
          <Pagination pageType="simple" defaultCurrent={1} total={50} showQuickJumper={false} />
          </div>
        </div>
        <Table
          useOuterBorder={false}
          style={{ height: 400, overflow: 'auto' }}
          columns={tableColumns}
          dataSource={dataSource}
          rowSelection={rowSelection}
          primaryKey={'value'}
        />
      </div>
    )
  }

  const renderCollect = () => {
    const list = []
    for (let i = 0; i < selected.length; i++) {
      const item = dataSource.find((v) => v.value === selected[i])
      if (item) {
        list.push(item)
      }
    }
    return (
      <div className="collect">
        <div className="collect-top">
          <span>{`已选（${selected.length}）`}</span>
          <Button type="text" onClick={handleEmpty}>
            清空
          </Button>
        </div>
        {list.map((item) => (
          <div key={item.value} className="collect-list">
            <span>{item.label}</span>
            <Icon type="close" style={{ cursor: 'pointer' }} onClick={() => handleDelete(item)} />
          </div>
        ))}
      </div>
    )
  }

  const renderRightContent = () => {
    return (
      <div className="right-content">
        {renderTable()}
        {renderCollect()}
      </div>
    )
  }

  const body = (
    <>
      <Tabs type="card" defaultActiveKey="TabPane1" noContainer={true}>
          <Tabs.TabPane key="TabPane1" tab="全部" />
          <Tabs.TabPane key="TabPane2" tab="我的收藏" />
      </Tabs>
      <Spin type="page" spinning={loading}>
        <SplitPanel
          style={{ width: 960, height: 444 }}
          firstSlot={renderTree()}
          secondSlot={renderRightContent()}
          defaultSplit={0.25}
        />
      </Spin>
    </>
  )

  const footer = (
    <div className="detail-footer">
      <div className="footer-other">
        <Checkbox>包含下级</Checkbox>
        <Button style={{ marginLeft: 20 }} type="text">新增</Button>
      </div>
      <div className="footer-action">
        <Button style={{ marginRight: 12 }} onClick={() => setVisible(false)}>
          取消
        </Button>
        <Button type="primary" onClick={handleOk}>
          确定
        </Button>
      </div>
    </div>
  )

  return (
    <div ref={modalRef}>
      <BaseData
        mode="multiple"
        showDetailBtn
        onChange={handleChange}
        onSearch={handleSearch}
        options={options}
        columns={columns}
        value={value}
        onSelect={handleSelect}
        onShowMore={handleShowMore}
      />
      {visible && (
        <Modal
          body={body}
          bodyClassName="selector-detail"
          className="detail"
          type="normal"
          showLine
          closable={true}
          maskClosable
          onCancel={() => setVisible(false)}
          width={960}
          height={580}
          title={title}
          footer={footer}
        />
      )}
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.detail {
  --kd-c-tabs-pane-line-height: 36px;
  --kd-c-tabs-sizing-height: 36px;
  --kd-c-tabs-color-border: transparent;
  --kd-c-button-text-color-text: #0E5FD8;
}

.detail .kd-modal-header {
  padding: 0 20px;
  height: 50px;
}

.detail .kd-modal-header .kd-modal-title {
  width: 900px;
}

.detail .kd-modal-header .modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.detail .kd-modal-header .closable {
  position: absolute;
  right: 18px;
  top: 13px;
  font-size: 16px;
}

.selector-detail {
  padding: 0 !important;
  font-size: 12px !important;
}

.selector-detail .kd-split-wrapper {
  border: 0;
}

.selector-detail .right-content {
  display: flex;
  height: 100%;
}

.selector-detail .right-content .collect {
  flex: 1;
  border-left: 1px solid #ccc;
}

.selector-detail .right-content .collect-top {
  height: 40px;
  display: flex;
  align-items: end;
  justify-content: space-between;
  padding: 0 20px;
  margin-bottom: 20px;
}

.selector-detail .right-content .collect-list {
  line-height: 32px;
  padding: 0 12px;
  display: flex;
  justify-content: space-between;
}

.collect-list:hover {
  border-radius: 2px;
  background-color: #f5f5f5 !important;
}

.selector-detail .right-content .table {
  width: 520px;
}

.selector-detail .table .table-top {
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
}

.selector-detail .kd-pagination.simple .kd-pagination-item {
  line-height: 24px;
}

.detail .detail-footer {
  width: 100%;
  line-height: 1;
  position: relative;
}

.detail .detail-footer .footer-action {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 50px;
}

.detail .detail-footer .footer-other {
  position: absolute;
  left: 20px;
  top: 15px;
  display: flex;
  align-items: center;
}

.reminder-button {
  width: 90px;
  height: 32px;
}
.detail .kd-modal-footer {
  min-height: unset;
  height: 56px;
  align-items: flex-start;
}
```
\n### disbaled\n
---
title: 禁用
order: 3
---

禁用状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const data = [
    {
      value: 'CRMProvince000',
      label: '北京市',
    },
    {
      value: 'CRMProvince001',
      label: '甘肃省',
    },
    {
      value: 'CRMProvince002',
      label: '湖南省',
    },
    {
      value: 'CRMProvince003',
      label: '湖北省',
    },
    {
      value: 'CRMProvince004',
      label: '江西省',
    },
  ]
  return (
    <div>
      <BaseData columns={columns} options={data} placeholder="请选择" disabled />
      <BaseData
        mode="multiple"
        options={data}
        disabled
        columns={columns}
        value={[
          {
            value: 'CRMProvince000',
            label: '北京市',
          },
        ]}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### dropdownFooterRender\n
---
title: 扩展菜单
order: 4
---

使用 dropdownFooterRender 对下拉菜单底部进行自由扩展

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const data = [
    {
      value: 'CRMProvince000',
      label: '北京市',
    },
    {
      value: 'CRMProvince001',
      label: '甘肃省',
    },
    {
      value: 'CRMProvince002',
      label: '湖南省',
    },
    {
      value: 'CRMProvince003',
      label: '湖北省',
    },
    {
      value: 'CRMProvince004',
      label: '江西省',
    },
  ]

  const handleAdd = () => {
    console.log('add')
  }

  const handleShowMore = () => {
    console.log('showMore')
  }

  const footer = (
    <div className="advanced-selector-footer">
      <span onClick={handleAdd}>新增</span>
      <span onClick={handleShowMore}>显示更多</span>
    </div>
  )
  return (
    <div>
      <BaseData columns={columns} options={data} dropdownFooterRender={footer} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.advanced-selector-footer {
  color: #0e5fd8;
  height: 100%;
  display: flex;
  align-items: center;
}

.advanced-selector-footer span {
  flex: 1;
  text-align: center;
  cursor: pointer;
}
```
\n### multiple\n
---
title: 多选基础资料选择
order: 1
---

需要选择多个基础资料时使用

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [options, setOptions] = React.useState([])
  const [loading, setLoading] = React.useState(false)

  const handleChange = (values, options) => {
    console.log('a', values)
    console.log('b', options)
    // setValue(options)
  }

  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const data = [
    {
      value: 'CRMProvince000',
      label: '北京市',
    },
    {
      value: 'CRMProvince001',
      label: '甘肃省',
    },
    {
      value: 'CRMProvince002',
      label: '湖南省',
    },
    {
      value: 'CRMProvince003',
      label: '湖北省',
    },
    {
      value: 'CRMProvince004',
      label: '江西省',
    },
  ]

  const handleSearch = (val) => {
    setLoading(true)
    setTimeout(() => {
      setOptions(data)
      setLoading(false)
    }, 500)
  }
  return (
    <div>
      <BaseData
        mode="multiple"
        onChange={handleChange}
        onSearch={handleSearch}
        options={options}
        columns={columns}
        loading={loading}
        // value={value}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### searchField\n
---
title: 功能拓展
order: 5
---

可配置指定字段检索

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { BaseData, Dropdown, Icon } from '@kdcloudjs/kdesign'
const Demo: React.FC = () => {
  const [searchField, setSearchField] = React.useState('all')
  const columns = [
    { title: '解码', key: 'value' },
    { title: '名称', key: 'label' },
  ]

  const data = [
    {
      value: 'CRMProvince000',
      label: '北京市',
    },
    {
      value: 'CRMProvince001',
      label: '甘肃省',
    },
    {
      value: 'CRMProvince002',
      label: '湖南省',
    },
    {
      value: 'CRMProvince003',
      label: '湖北省',
    },
    {
      value: 'CRMProvince004',
      label: '江西省',
    },
  ]

  const menuList = [
    {
      key: 'all',
      label: '按全部字段',
    },
    {
      key: 'value',
      label: '按解码',
    },
    {
      key: 'label',
      label: '按名称',
    },
  ]

  const handleItemClick = (key) => {
    setSearchField(key)
  }

  const menu = (
    <Dropdown.Menu onClick={handleItemClick}>
      {menuList.map((item) => (
        <Dropdown.Item key={item.key}>{item.label}</Dropdown.Item>
      ))}
    </Dropdown.Menu>
  )

  const selectedSearchField = menuList.find((item) => item.key === searchField).label

  const footer = (
    <div className="baseData-footer">
      <Dropdown menu={menu} defaultKey="all">
        <a
          href="true"
          className="kd-dropdown-link"
          style={{ width: '100px', display: 'block' }}
          onClick={(e) => e.preventDefault()}>
          {selectedSearchField} <Icon type="arrow-down" />
        </a>
      </Dropdown>
      <div className="baseData-footer-action">
        <span>新增</span>
        <span>显示更多</span>
      </div>
    </div>
  )
  return (
    <div>
      <BaseData columns={columns} options={data} dropdownFooterRender={footer} searchField={searchField} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.baseData-footer {
  color: #0e5fd8;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px 0 12px;
}

.baseData-footer .baseData-footer-action span {
  margin-left: 20px;
}
```
# breadcrumb
---
category: Components
type: 导航
title: Breadcrumb
subtitle: 面包屑
---

## 介绍

面包屑是一种导航组件，用于显示当前页面在系统层级结构中的位置，并能按层级返回。

## 使用场景

在以下情况下使用面包屑

- 当系统内功能模块层级较多，且需要告知用户当前位置时，应当使用面包屑辅助用户进行页面之间的导航。

在以下情况下请勿使用面包屑

- 当系统内的不同功能模块，需要进行并行任务的操作与查看，建议使用页签。

## API

### Breadcrumb

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| className | 面包屑样式类名 | string | - | - | 1.7.47 |
| colorModel | 面包屑的模式 | string | `emphasize` | `emphasize` \| `weaken` | 1.7.47 |
| items | 面包屑节点配置数组 | [BreadcrumbItem](/components/breadcrumb#BreadcrumbItem)[] | - | - | 1.7.47 |
| onItemClick | 面包屑节点点击事件 | (item: [BreadcrumbItem](/components/breadcrumb#BreadcrumbItem), index: number) => void | - | - | 1.7.47 |
| separator | 分隔符自定义 | ReactNode | `/` | - | 1.7.47 |
| style | 面包屑样式对象 | CSSProperties | - | - | 1.7.47 |

### BreadcrumbItem

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| className | 面包屑节点样式类名 | string | - | - | 1.7.47 |
| dropdownProps | 面包屑节点下拉框配置 | [DropDownProps](/components/dropdown/#API) | - | - | 1.7.47 |
| href | 面包屑节点跳转链接，不能和 `path` 共用 | string | - | - | 1.7.47 |
| icon | 面包屑节点图标 | ReactNode | - | - | 1.7.47 |
| path | 面包屑节点拼接路径，不能和 `href` 共用 | string | - | - | 1.7.47 |
| title | 面包屑节点文本 | ReactNode | - | - | 1.7.47 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-breadcrumb-color-text | - | #737373 |
|  | --kd-c-breadcrumb-active-color-text | - | #111111 |
|  | --kd-c-breadcrumb-separator-color-text | - | #b2b2b2 |
| font | --kd-c-breadcrumb-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-breadcrumb-font-weight | --kd-g-font-weight | 400 |
| spacing | --kd-c-breadcrumb-separator-spacing-padding-horizontal | - | 8px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

基本面包屑

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      href: '#',
    },
    {
      title: 'KDesign React',
      href: '#',
    },
    {
      title: 'Breadcrumb',
    },
  ]
  return <Breadcrumb items={config} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### breadcrumb-adaptive\n
---
title: 自适应
order: 6
---

面包屑根据父节点的宽度自适应

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      href: 'https://kingdee.design/',
    },
    {
      title: 'KDesign React',
      href: 'https://react.kingdee.design/',
    },
    {
      title: 'KDesign React',
      href: 'https://react.kingdee.design/',
    },
    {
      title: 'KDesign React',
      href: 'https://react.kingdee.design/',
    },
    {
      title: 'Breadcrumb',
    },
  ]
  return (
    <div style={{ width: '340px' }}>
      <Breadcrumb items={config} />
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
\n### breadcrumb-color-model\n
---
title: 改变面包屑模式
order: 1
---

改变面包屑模式，默认为强调当前页面的模式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      href: '#',
    },
    {
      title: 'KDesign React',
      href: '#',
    },
    {
      title: 'Breadcrumb',
    },
  ]
  return (
    <>
      强调：
      <Breadcrumb items={config} colorModel="emphasize" />
      <br />
      弱化：
      <Breadcrumb items={config} colorModel="weaken" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### breadcrumb-icon\n
---
title: 配置节点图标
order: 2
---

配置面包屑节点的图标，默认无图标

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb, Icon } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      icon: <Icon type="workbench" />,
      href: '#',
    },
    {
      title: 'KDesign React',
      icon: <Icon type="star" />,
      href: '#',
    },
    {
      title: 'Breadcrumb',
      icon: <Icon type="sun-solid" />,
    },
  ]
  return <Breadcrumb items={config} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### breadcrumb-item-dropdown\n
---
title: 配置节点下拉框
order: 4
---

配置面包屑节点的下拉框

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      href: '#',
    },
    {
      title: 'KDesign React',
      href: '#',
      dropdownProps: {
        menu: [
          {
            key: 1,
            label: '按钮',
            href: 'https://react.kingdee.design/components/button',
          },
          {
            key: 2,
            label: '剪贴板',
            href: 'https://react.kingdee.design/components/clipboard',
          },
          {
            key: 3,
            label: '图标',
            href: 'https://react.kingdee.design/components/icon',
          },
        ],
      },
    },
    {
      title: 'Breadcrumb',
    },
  ]
  return <Breadcrumb items={config} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### breadcrumb-path-href\n
---
title: 配置链接和拼接路径
order: 5
---

配置链接 href 和拼接路径 path，注意 path 与 href 不能同时存在

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config1: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      href: 'https://kingdee.design/',
    },
    {
      title: 'KDesign React',
      href: 'https://react.kingdee.design/',
    },
    {
      title: 'Breadcrumb',
    },
  ]
  const config2: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      path: '/KUI',
    },
    {
      title: 'KDesign React',
      path: '/KUI',
    },
    {
      title: 'Breadcrumb',
    },
  ]
  return (
    <>
      配置href： <Breadcrumb items={config1} />
      <br />
      配置path： <Breadcrumb items={config2} />
    </>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
\n### breadcrumb-separator\n
---
title: 配置分隔符
order: 3
---

配置面包屑节点的分隔符，默认为 “/”

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Breadcrumb, Icon } from '@kdcloudjs/kdesign'
import type { IBreadcrumbProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  const config: IBreadcrumbProps['items'] = [
    {
      title: 'KDesign',
      href: '#',
    },
    {
      title: 'KDesign React',
      href: '#',
    },
    {
      title: 'Breadcrumb',
    },
  ]
  return (
    <>
      <Breadcrumb items={config} />
      <Breadcrumb separator=">" items={config} />
      <Breadcrumb separator={<Icon type="arrow-right-solid" />} items={config} />
    </>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
# button
---
category: Components
order: 0
type: 基础
title: Button
subtitle: 按钮
---

按钮是一种用于触发操作的组件。

## 使用场景

需要触发一个操作时。

## API

| 属性     | 说明                                           | 类型                              | 默认值   | 版本  |
| -------- | ----------------------------------------  | -------------------------------- | -------- | ----- |
| block    | 开启该属性按钮将撑满父元素                  | `true` `false`                    | `false`  | 1.0.0 |
| bordered | 是否带边框                               | `true` `false`                    | `true`   | 1.0.0 |
| disabled | 按钮禁用状态                             | `true` `false`                    | `false`  |1.0.0 |
| ghost    | 幽灵属性，使按钮背景透明                   | `true` `false`                    | `false`  | 1.0.0 |
| htmlType | 设置 button 原生的 type 值               | `submit` `button` `reset`         | `-`      | 1.0.0 |
| icon      | 自定义图标                               | ReactNode                         | `-`      | 1.0.0 |
| iconPlace  | 自定义图标位置                          | `left` `right`                    | `false`  | 1.0.0 |
| loading  | 按钮加载状态（加载中的按钮将不能触发点击事件） | `true` `false`                    | `false`  | 1.0.0 |
| shape    | 按钮形状                                 | `circle` `round` `none`           | `''`     | 1.0.0 |
| size     | 按钮尺寸                                 | `small` `middle` `large`          | `middle` | 1.0.0 |
| type     | 按钮类型                                 | `second` `primary` `ghost` `text` | `second` | 1.0.0 |
| onClick  | 点击按钮时的回调                          | (event) => void                   | `-`      | 1.0.0 |

### Button.Dropdown

| 属性        | 说明                                           | 类型                     | 默认值    | 版本   |
| ----------- | ---------------------------------------------- | ------------------------ | --------- | ------ |
| buttonType  | 按钮类型                                       | `primary` `second`       | `primary` | 1.2.0  |
| disabled    | 按钮禁用状态                                   | `true` `false`           | `false`   | 1.2.0  |
| loading     | 按钮加载状态（加载中的按钮将不能触发点击事件）       | `true` `false`           | `false`   | 1.7.16 |
| size        | 按钮尺寸                                       | `small` `middle` `large` | `middle`  | 1.2.0  |
| icon        | 自定义图标                                     | [ReactNode, ReactNode]   | -         | 1.2.0  |
| type        | 按钮类型                                       | `basic` `similar`        | `basic`   | 1.2.0  |
| overlay     | 数据化配置选项内容                             | { label, value }[]       | `-`       | 1.2.0  |
| onItemClick | 下拉菜单点击事件                               | ({value, label}) => void | `-`       | 1.2.0  |
| onClick     | 点击按钮时的回调                               | (event) => void          | `-`       | 1.2.0  |

更多属性请参考 [Tooltip](/components/tooltip/#API)。

## Design Token

| 分类 | 组件 token | 全局 token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-button-primary-color-background | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-primary-color-border | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-primary-color-text | --kd-g-color-white | #fff |
|  | --kd-c-button-primary-color-background-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-button-primary-color-border-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-button-primary-color-background-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-button-primary-color-border-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-primary-color-background-disabled | --kd-g-color-theme-4 | rgb(181, 207, 255) |
|  | --kd-c-button-primary-color-border-disabled | --kd-g-color-theme-4 | rgb(181, 207, 255) |
|  | --kd-c-button-ghost-color-background | - | transparent |
|  | --kd-c-button-ghost-color-border | --kd-g-color-theme-6 | rgb(85, 130, 243) |
|  | --kd-c-button-ghost-color-text | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-ghost-color-background-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-button-ghost-color-border-hover | - | transparent |
|  | --kd-c-button-ghost-color-text-hover | - | #ffffff |
|  | --kd-c-button-ghost-color-text-active | - | #ffffff |
|  | --kd-c-button-ghost-color-background-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-button-ghost-color-border-active | - | transparent |
|  | --kd-c-button-ghost-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-button-ghost-color-border-disabled | - | #D9D9D9 |
|  | --kd-c-button-ghost-color-text-disabled | - | #B2B2B2 |
|  | --kd-c-button-second-color-background | - | transparent |
|  | --kd-c-button-second-color-border | - | #D9D9D9 |
|  | --kd-c-button-second-color-text | - | #212121 |
|  | --kd-c-button-second-color-background-hover | --kd-g-color-white | #fff |
|  | --kd-c-button-second-color-border-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-second-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-second-color-background-active | --kd-g-color-white | #fff |
|  | --kd-c-button-second-color-border-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-button-second-color-text-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-button-second-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-button-second-color-border-disabled | - | #D9D9D9 |
|  | --kd-c-button-second-color-text-disabled | - | #B2B2B2 |
|  | --kd-c-button-text-color-text | --kd-g-color-theme-6 | rgb(85, 130, 243) |
|  | --kd-c-button-text-color-text-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-button-text-color-text-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-button-text-color-text-disabled | --kd-g-color-theme-4 | rgb(181, 207, 255) |
|  | --kd-c-button-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-button-color-border-disabled | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-button-text-color-disabled | --kd-g-color-white | #fff |
|  | --kd-c-button-danger-color-background | --kd-g-color-error | #fb2323 |
|  | --kd-c-button-danger-color-border | --kd-g-color-error | #fb2323 |
|  | --kd-c-button-danger-color-text | --kd-g-color-white | #fff |
|  | --kd-c-button-text-color-loading | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-primary-color-text-loading | --kd-g-color-white | #fff |
|  | --kd-c-button-background-ghost-color-text | --kd-g-color-theme | #5582f3 |
|  | --kd-c-button-background-ghost-color-text-hover | --kd-g-color-white | #fff |
|  | --kd-c-button-group-dropdown-item-border-color | - | #E5E5E5 |
|  | --kd-c-button-group-dropdown-item-color-background-hover | - | #F5F5F5 |
|  | --kd-c-button-group-dropdown-color-background | - | #fff |
|  | --kd-c-button-group-trigger-color-background | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-button-group-trigger-color-background-hover | --kd-g-color-theme-6 | rgb(85, 130, 243) |
|  | --kd-c-button-group-trigger-color-background-active | --kd-g-color-theme-8 | rgb(31, 59, 161) |
|  | --kd-c-button-group-trigger-color-background-disabled | --kd-g-color-theme-5 | rgb(135, 173, 255) |
| font | --kd-c-button-font-weight | --kd-g-font-weight | 400 |
|  | --kd-c-button-font-size-small | --kd-g-font-size-small | 12px |
|  | --kd-c-button-font-size-middle | --kd-g-font-size-small | 12px |
|  | --kd-c-button-font-size-large | --kd-g-font-size-large | 16px |
|  | --kd-c-button-icon-font-size-small | - | 14px |
|  | --kd-c-button-icon-font-size-middle | - | 16px |
|  | --kd-c-button-icon-font-size-large | - | 18px |
| motion | --kd-c-button-motion-timing-function | - | cubic-bezier(0.075, 0.82, 0.165, 1) |
|  | --kd-c-button-motion-duration-fade | --kd-g-duration-slowly | 0.4s |
|  | --kd-c-button-motion-duration-wave | --kd-g-duration-quickly | 0.2s |
| radius | --kd-c-button-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-button-sizing-border | - | 1px |
|  | --kd-c-button-sizing-height-small | - | 24px |
|  | --kd-c-button-sizing-min-width-small | - | 60px |
|  | --kd-c-button-sizing-max-width-small | - | - |
|  | --kd-c-button-sizing-height-middle | - | 28px |
|  | --kd-c-button-sizing-min-width-middle | - | 60px |
|  | --kd-c-button-sizing-max-width-middle | - | - |
|  | --kd-c-button-sizing-height-large | - | 32px |
|  | --kd-c-button-sizing-max-width-middle | - | - |
|  | --kd-c-button-sizing-min-width-large | - | 80px |
|  | --kd-c-button-sizing-max-width-large | - | - |
|  | --kd-c-button--group-dropdown-item-height | - | 30px |
|  | --kd-c-button-group-dropdown-min-width | - | 80px |
| spacing | --kd-c-button-spacing-padding-vertical-small | - | 3px |
|  | --kd-c-button-spacing-padding-horizontal-small | - | 8px |
|  | --kd-c-button-spacing-padding-vertical-middle | - | 5px |
|  | --kd-c-button-spacing-padding-horizontal-middle | - | 8px |
|  | --kd-c-button-spacing-padding-vertical-large | - | 6px |
|  | --kd-c-button-spacing-padding-horizontal-large | - | 8px |
|  | --kd-c-button-group-dropdown-item-horizonta | - | 12px |
|  | --kd-c-button-icon-spacing-padding-horizontal | - | 4px |
|  | --kd-c-button-text-icon-spacing-margin-right | - | 4px |
\n## 示例\n
\n### basic\n
---
title: 按钮类型
order: 0
---

按钮有四种风格：主要按钮、次要按钮、幽灵按钮、文本按钮

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div className="button-basic-warpper">
      <Button type="primary">主要按钮</Button>
      <Button icon={<Icon type="add" />} className="button-basic-left">
        次要按钮
      </Button>
      <Button type="ghost" className="button-basic-left">
        幽灵按钮
      </Button>
      <Button type="text" className="button-basic-left">
        text
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.button-basic-warpper {
  background: #fff;
  width: 400px;
}
.button-basic-left {
  margin-left: 10px;
}
```
\n### block\n
---
title: 撑满父元素
order: 6
---

添加 block 属性即可让按钮宽度撑满父元素。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button } from '@kdcloudjs/kdesign'
import type { IButtonProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoButtonStyle:IButtonProps['style'] = { margin: '0px 8px 8px 0' }
  return (
    <div>
      <Button type="primary" style={demoButtonStyle} block>
        主要按钮
      </Button>
      <Button style={demoButtonStyle} block>
        次要按钮
      </Button>
      <Button type="ghost" style={demoButtonStyle} block>
        幽灵按钮
      </Button>
      <Button type="text" style={demoButtonStyle} block>
        text
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 禁用状态
order: 3
---

添加 disabled 属性即可让按钮处于不可用状态，同时按钮样式也会改变。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import type { IButtonGroupProps,IButtonProps } from '@kdcloudjs/kdesign'
import { Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoButtonStyle:IButtonProps['style'] = { margin: '0px 8px 8px 0' }
  const overlay1:IButtonGroupProps['overlay']  = [
    { value: '1', label: '发布' },
    { value: '2', label: '生成凭证' },
    { value: '3', label: '打印' },
  ]
  return (
    <div style={{ width: '400px' }}>
      <Button type="primary" style={demoButtonStyle} disabled>
        主要按钮
      </Button>
      <Button style={demoButtonStyle} disabled>
        次要按钮
      </Button>
      <Button type="ghost" style={demoButtonStyle} disabled>
        幽灵按钮
      </Button>
      <Button shape="round" style={demoButtonStyle} disabled>
        椭圆
      </Button>
      <Button shape="circle" style={demoButtonStyle} disabled>
        圆
      </Button>
      <Button type="text" style={demoButtonStyle} disabled>
        text
      </Button>
      <Button.Dropdown overlay={overlay1} style={demoButtonStyle} disabled>
        更多
      </Button.Dropdown>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### ghost\n
---
title: 幽灵属性
order: 5
---

添加 ghost 属性即可让按钮处于幽灵状态（背景透明）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button } from '@kdcloudjs/kdesign'
import type { IButtonProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoButtonStyle:IButtonProps['style'] = { margin: '0px 8px 8px 0' }
  return (
    <div style={{ width: '400px', padding: '26px 16px 16px', backgroundColor: '#F5F5F5' }}>
      <Button type="primary" style={demoButtonStyle} ghost>
        主要按钮
      </Button>
      <Button style={demoButtonStyle} ghost>
        次要按钮
      </Button>
      <Button type="ghost" style={demoButtonStyle} ghost>
        幽灵按钮
      </Button>
      <Button shape="round" style={demoButtonStyle} ghost>
        椭圆
      </Button>
      <Button shape="circle" style={demoButtonStyle} ghost>
        圆
      </Button>
      <Button type="text" style={demoButtonStyle} ghost>
        text
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### group-buttonType\n
---
title: 不同类型集合按钮
order: 8
---

集合按钮有两种风格：主要集合按钮、次要集合按钮

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button } from '@kdcloudjs/kdesign'
import type { IButtonGroupProps } from '@kdcloudjs/kdesign'

function Demo() {
  const demoButtonStyle: IButtonGroupProps['style'] = { margin: '0px 8px 8px 0' }

  const overlay1: IButtonGroupProps['overlay'] = [
    { value: '1', label: '发布' },
    { value: '2', label: '生成凭证' },
    { value: '3', label: '打印' },
  ]

  const overlay2: IButtonGroupProps['overlay'] = [
    { value: '1', label: '暂存' },
    { value: '2', label: '撤销' },
    { value: '3', label: '废弃' },
  ]
  const handleItemClick: IButtonGroupProps['onItemClick'] = () => {
    console.log('onItemClick')
  }
  const handleClick: IButtonGroupProps['onClick'] = () => {
    console.log('onClick')
  }
  return (
    <div>
      <Button.Dropdown
        buttonType="primary"
        overlay={overlay1}
        style={demoButtonStyle}
        onItemClick={handleItemClick}>
        更多
      </Button.Dropdown>
      <Button.Dropdown
        buttonType="second"
        style={demoButtonStyle}
        overlay={overlay2}
        type="similar"
        onClick={handleClick}
        onItemClick={handleItemClick}>
        提交
      </Button.Dropdown>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### group\n
---
title: 集合按钮
order: 7
---

通过下拉形式收纳多个操作，样式与基础按钮一致。包含 2 种类型：

- • 基础集合按钮：可整合多个操作。
- • 同类集合按钮：整合相似的操作，且有一个命令需要被更频繁地使用时。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button } from '@kdcloudjs/kdesign'
import type { IButtonGroupProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoButtonStyle :IButtonGroupProps['style']= { margin: '0px 8px 8px 0' }

  const overlay1: IButtonGroupProps['overlay'] = [
    { value: '1', label: '发布' },
    { value: '2', label: '生成凭证' },
    { value: '3', label: '打印' },
  ]

  const overlay2: IButtonGroupProps['overlay'] = [
    { value: '1', label: '暂存' },
    { value: '2', label: '撤销' },
    { value: '3', label: '废弃' },
  ]

  return (
    <div>
      <Button.Dropdown overlay={overlay1} style={demoButtonStyle} onItemClick={() => console.log('onItemClick')}>
        更多
      </Button.Dropdown>
      <Button.Dropdown
        style={demoButtonStyle}
        overlay={overlay2}
        type="similar"
        onClick={() => console.log('onClick')}
        onItemClick={() => console.log('onItemClick')}>
        提交
      </Button.Dropdown>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### icon\n
---
title: 集合按钮自定义图标
order: 9
---

集合按钮有两种风格：主要集合按钮、次要集合按钮

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Icon } from '@kdcloudjs/kdesign'
import type { IButtonGroupProps } from '@kdcloudjs/kdesign'

function Demo() {
  const demoButtonStyle: IButtonGroupProps['style'] = { margin: '0px 8px 8px 0' }

  const overlay1: IButtonGroupProps['overlay'] = [
    { value: '1', label: '发布' },
    { value: '2', label: '生成凭证' },
    { value: '3', label: '打印' },
  ]

  return (
    <div>
      <Button.Dropdown
        icon={[<Icon type="arrow-up" key="arrow-up" />, <Icon type="arrow-down" key="arrow-down" />]}
        overlay={overlay1}
        style={demoButtonStyle}>
        更多
      </Button.Dropdown>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### loading\n
---
title: 加载中状态
order: 4
---

设置 loading 属性为 true 即可让按钮处于加载状态，加载中的按钮是无法触发点击事件的

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <div style={{ width: '200px' }}><Button loading>loading</Button></div>
}

ReactDOM.render(<Demo />, mountNode)
```
\n### shape\n
---
title: 按钮形状
order: 1
---

按钮有四种形状：带圆角的矩形、直角矩形、椭圆形和圆形（默认为带圆角的矩形）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button } from '@kdcloudjs/kdesign'
import type { IButtonProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoButtonStyle: IButtonProps['style'] = { margin: '0px 8px 8px 0' }
  return (
    <div style={{ marginTop: 16, width: '400px' }}>
      <Button type="primary" style={demoButtonStyle}>
        默认
      </Button>
      <Button type="primary" shape="none" style={demoButtonStyle}>
        直角
      </Button>
      <Button type="primary" shape="round" style={demoButtonStyle}>
        椭圆
      </Button>
      <Button type="primary" shape="circle" style={demoButtonStyle}>
        圆
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
title: 按钮尺寸 size
order: 2
---

按钮有三个尺寸：小号、中号、大号（默认为中号按钮）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Radio } from '@kdcloudjs/kdesign'
import type { IButtonProps,IButtonGroupProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoButtonStyle:IButtonProps['style'] = { margin: '0px 8px 8px 0' }
  const [size, setSize] = React.useState<IButtonProps['size']>('middle')
  const overlay1: IButtonGroupProps['overlay'] = [
    { value: '1', label: '发布' },
    { value: '2', label: '生成凭证' },
    { value: '3', label: '打印' },
  ]
  return (
    <div style={{ width: '400px' }}>
      <Radio.Group
        style={{ marginBottom: 32 }}
        onChange={(e) => {
          setSize(e.target.value as IButtonProps['size'])
        }}
        defaultValue={size}>
        <Radio value={'small'}>小</Radio>
        <Radio value={'middle'}>中</Radio>
        <Radio value={'large'}>大</Radio>
      </Radio.Group>
      <div>
        <Button type="primary" size={size} style={demoButtonStyle}>
          主要按钮
        </Button>
        <Button size={size} style={demoButtonStyle}>
          次要按钮
        </Button>
        <Button type="ghost" size={size} style={demoButtonStyle}>
          幽灵按钮
        </Button>
        <Button type="primary" shape="round" size={size} style={demoButtonStyle}>
          椭圆
        </Button>
        <Button type="primary" shape="circle" size={size} style={demoButtonStyle}>
          圆
        </Button>
        <Button type="text" size={size} style={demoButtonStyle}>
          text
        </Button>
        <Button.Dropdown size={size} overlay={overlay1} style={demoButtonStyle}>
          更多
        </Button.Dropdown>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# card
---
category: Components
type: 展示
order: 2
title: Card
subtitle: 卡片
---

通用卡片容器。

## 何时使用

最基础的卡片容器，可承载文字、列表、图片、段落，常用于后台概览页面。

## API

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| actions | 卡片操作组，位置在卡片底部 | Array&lt;ReactNode> | - | 1.0.0 |
| extra | 卡片右上角的操作区域 | Array&lt;ReactNode> | - | 1.0.0 |
| avatar | 头像配置，avatar有值时，只显示avatar, 不显示title | [Avatar](#Avatar) | - | 1.0.0 |
| bodyStyle | 内容区域自定义样式 | CSSProperties | - | 1.0.0 |
| checkboxProps | 选择框的属性对象 | [CheckboxProps](/components/checkbox/#API) | - | 1.0.0 |
| headStyle | 自定义标题区域样式 | CSSProperties | - | 1.0.0 |
| hoverable | 鼠标移过时可浮起 | boolean | false | 1.0.0 |
| selectable | 是否可被选中 | boolean | false | 1.0.0 |
| tags | 标签组，位置在标题下面 | Array&lt;ReactNode> | - | 1.0.0 |
| title | 卡片标题 | ReactNode | - | 1.0.0 |

### Avatar
```js
{
  src: string, // 头像地址
  title?: string, // 标题
  square?: boolean, // 是否是方块形
  description?: string, // 描述
}
```

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-card-color-background | --kd-g-color-white | #fff |
|  | --kd-c-card-actions-color | --kd-g-color-theme | #5582f3 |
|  | --kd-c-card-actions-color-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-card-actions-color-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-card-title-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-card-content-color | --kd-g-color-text-secondary | #666 |
| font | --kd-c-card-title-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-card-content-font-size | --kd-g-font-size-small | 12px |
| sizing | --kd-c-card-sizing-title-height | - | 40px |
| spacing | --kd-c-card-spacing-padding-horizontal | - | 12px |
|  | --kd-c-card-spacing-padding-vertical | - | 8px |
\n## 示例\n
\n### actions\n
---
order: 3
title: 操作卡片
---

可以配置操作栏

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Card
        title="标题文本"
        actions={[
          <a key="setting" href="true" onClick={(e) => e.preventDefault()}>
            配置
          </a>,
          <a key="edit" href="true" onClick={(e) => e.preventDefault()}>
            编辑
          </a>,
          <a key="disabled" href="true" onClick={(e) => e.preventDefault()}>
            禁用
          </a>,
        ]}
        style={{ width: 300 }}>
        <p>这是内容</p>
        <p>这是内容</p>
        <p>这是内容</p>
      </Card>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### avatar\n
---
order: 5
title: 头像卡片
---

显示头像、标题和描述

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Card
        avatar={{
          src: 'https://kui.kingdee.com/assets/image/avatar_m.png',
          title: '王可可',
          description: '视觉设计',
        }}
        style={{ width: 300 }}>
        <p>这是内容</p>
        <p>这是内容</p>
        <p>这是内容</p>
      </Card>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
order: 0
title: 典型卡片
---

包含标题、内容、操作区域。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Card title="标题文本" style={{ width: 300 }} >
        <p>这是内容</p>
        <p>这是内容</p>
        <p>这是内容</p>
      </Card>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### extra\n
---
order: 6
title: 右上角操作卡片
---

右上角的操作区域可配置

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card, Icon, Dropdown } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu = (
    <Dropdown.Menu>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kingdee.com/">
          数据过滤
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kdcloud.com/">
          数据编辑
        </a>
      </Dropdown.Item>
    </Dropdown.Menu>
  )
  return (
    <>
      <Card
        title="标题文本"
        style={{ width: 300 }}
        extra={[
          <Icon type="refresh" key="refresh" />,
          <Icon type="setting" key="setting" />,
          <Dropdown menu={menu} key="dropdown">
            <Icon type="more" />
          </Dropdown>,
        ]}>
        <p>这是内容</p>
        <p>这是内容</p>
        <p>这是内容</p>
      </Card>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### hover\n
---
order: 2
title: 鼠标进入
---

鼠标移过时可浮起

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Card title="标题文本" hoverable style={{ width: 300 }}>
      <p>这是内容</p>
      <p>这是内容</p>
      <p>这是内容</p>
    </Card>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### select\n
---
order: 1
title: 可选择
---

可供选择的卡片

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Card title="标题文本" selectable checkboxProps={{ onChange: () => console.log('select') }} style={{ width: 300 }}>
        <p>这是内容</p>
        <p>这是内容</p>
        <p>这是内容</p>
      </Card>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### tags\n
---
order: 3
title: 标签卡片
---

可以配置标签

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Card, Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Card
        title="标题文本"
        tags={[
          <Tag key="age" type="attribute" color="process">
            司龄8年
          </Tag>,
          <Tag key="constellation" type="attribute" color="success">
            狮子座
          </Tag>,
          <Tag key="city" type="attribute" color="warning">
            深圳
          </Tag>,
        ]}
        style={{ width: 300 }}>
        <p>这是内容</p>
        <p>这是内容</p>
        <p>这是内容</p>
      </Card>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# carousel
---
category: Components
order: 4
type: 展示
title: Carousel
subtitle: 走马灯
---

轮播容器是一种可以切换显示一组内容的容器。

## 使用场景

需要按顺序展示页面核心被关注的内容时。例如：运营广告等。

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| autoplay | 自动切换下一张 | boolean | false | true \| false | 1.0.0 |
| dotPosition | 面板指示点位置 | string | `bottom` | `top` \| `right` \| `bottom` \| `right` | 1.0.0 |
| dots | 控制是否显示面板指示点，当值为 object 时可指定面板指示点样式 | boolean \| {dotsClassName:string, activeDotsClassName:string} | true | - | 1.0.0 |
| easing | 滑动时动画效果 | string | `linear` | - | 1.0.0 |
| effect | 切换效果，滑动、渐显、无动画 | string | `scrollx` | `scrollx` \| `fade` \| `none` | 1.0.0 |
| intervalTime | 间隔时间， 单位 ms | number | 4000 | - | 1.0.0 |
| afterChange | 切换面板后的回调 | (currentIndex:number) => void | - | - | 1.0.0 |
| beforeChange | 切换前的回调 | (form:number, to:number) => void | - | - | 1.0.0 |
| jumpNode | 切换按钮 | boolean \| `[ReactNode, ReactNode] ` | false | - | 1.6.15 |

## 方法

| 名称                               | 描述                                                  |
| ---------------------------------- | ----------------------------------------------------- |
| getRef()                           | 获取对应 dom 元素                                     |
| jumpTo(slideNumber, needAnimation) | 切换到指定面板，needAnimation 为 false 时关闭动画效果 |
| next()                             | 切换到下一个面板                                      |
| prev()                             | 切换到上一个面板                                      |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-carousel-dots-color-background | - | #D8D8D8 |
|  | --kd-c-carousel-dots-color-hover | - | #666666 |
|  | --kd-c-carousel-jump-icon-color | - | #D9D9D9 |
|  | --kd-c-carousel-jump-icon-color-hover | - | #666666 |
| radius | --kd-c-carousel-dots-border-radius | - | 2px |
|  | --kd-c-carousel-border-radius | - | 0px |
| sizing | --kd-c-carousel-dots-sizing-width | - | 12px |
|  | --kd-c-carousel-dots-sizing-height | - | 4px |
| spacing | --kd-c-carousel-spacing-margin-top | - | 12px |
|  | --kd-c-carousel-spacing-margin-bottom | - | 12px |
|  | --kd-c-carousel-spacing-margin-left | - | 12px |
|  | --kd-c-carousel-spacing-margin-right | - | 12px |
|  | --kd-c-carousel-dots-spacing-margin | - | 4px |
\n## 示例\n
\n### autoplay\n
---
title: 自动切换面板
order: 1
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Carousel } from '@kdcloudjs/kdesign'
import type { ICarouselProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  const [dotPosition] = React.useState<ICarouselProps['dotPosition']>('bottom')
  React.useEffect(() => {
    if (!carouselRef.current) return
    carouselRef.current.getRef().parentNode.style.display = 'flex'
    carouselRef.current.getRef().parentNode.parentNode.style.display = 'flex'
  }, [carouselRef])
  const itemStyle = {
    backgroundColor: '#F2F2F2',
    height: '160px',
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
    color: '#212121',
  }
  const beforeChange: ICarouselProps['beforeChange'] = (from, to) => {
    console.log('beforeChange', { from, to })
  }
  const afterChange: ICarouselProps['afterChange'] = (index) => {
    console.log('afterChange', index)
  }
  return (
    <div style={{ display: 'flex', flexDirection: 'column', flex: '1' }}>
      <Carousel
        dotPosition={dotPosition}
        ref={carouselRef}
        autoplay={true}
        afterChange={afterChange}
        beforeChange={beforeChange}>
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Carousel } from '@kdcloudjs/kdesign'
import type { ICarouselProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  React.useEffect(() => {
    if (!carouselRef.current) return
    carouselRef.current.getRef().parentNode.style.display = 'flex'
    carouselRef.current.getRef().parentNode.parentNode.style.display = 'flex'
  }, [carouselRef])
  const itemStyle = {
    backgroundColor: '#F2F2F2',
    height: '160px',
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
    color: '#212121',
  }
  const style: ICarouselProps['style'] = { display: 'flex', flexDirection: 'column', flex: '1' }
  return (
    <div style={style}>
      <Carousel ref={carouselRef}>
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### dotPosition\n
---
title: 面板指示点位置
order: 2
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Carousel, Radio } from '@kdcloudjs/kdesign'
import type { ICarouselProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  const [dotPosition, setDotPosition] = React.useState<ICarouselProps['dotPosition']>('bottom')
  React.useEffect(() => {
    if (!carouselRef.current) return
    carouselRef.current.getRef().parentNode.style.display = 'flex'
    carouselRef.current.getRef().parentNode.parentNode.style.display = 'flex'
  }, [carouselRef])
  const itemStyle = {
    backgroundColor: '#F2F2F2',
    height: '160px',
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
    color: '#212121',
  }
  const beforeChange: ICarouselProps['beforeChange'] = (from, to) => {
    console.log('beforeChange', { from, to })
  }
  const afterChange: ICarouselProps['afterChange'] = (index) => {
    console.log('afterChange', index)
  }
  const onChange = (event) => {
    setDotPosition(event.target.value)
  }
  return (
    <div style={{ display: 'flex', flexDirection: 'column', flex: '1' }}>
      <Radio.Group onChange={onChange} defaultValue="bottom">
        <Radio.Button value="top">Top</Radio.Button>
        <Radio.Button value="bottom">Bottom</Radio.Button>
        <Radio.Button value="left">Left</Radio.Button>
        <Radio.Button value="right">Right</Radio.Button>
      </Radio.Group>

      <br />
      <Carousel dotPosition={dotPosition} ref={carouselRef} afterChange={afterChange} beforeChange={beforeChange}>
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### dots\n
---
title: 面板指示点样式
order: 3
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Carousel } from '@kdcloudjs/kdesign'
import type { ICarouselProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  const [dotPosition] = React.useState<ICarouselProps['dotPosition']>('bottom')
  React.useEffect(() => {
    if (!carouselRef.current) return
    carouselRef.current.getRef().parentNode.style.display = 'flex'
    carouselRef.current.getRef().parentNode.parentNode.style.display = 'flex'
  }, [carouselRef])
  const itemStyle = {
    backgroundColor: '#F2F2F2',
    height: '160px',
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
    color: '#212121',
  }
  const dots: ICarouselProps['dots'] = {
    dotsClassName: `kd-carousel-slidebar-dot`,
    activeDotsClassName: `kd-carousel-slidebar-dot-active`,
  }
  return (
    <div style={{ display: 'flex', flexDirection: 'column', flex: '1' }}>
      <p>隐藏面板指示点</p>
      <br />
      <Carousel dotPosition={dotPosition} ref={carouselRef} dots={false} autoplay={true}>
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
      <br />
      <p>自定义面板指示点样式</p>
      <br />
      <Carousel dotPosition={dotPosition} ref={carouselRef} dots={dots} autoplay={true}>
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### effect\n
---
title: 切换效果
order: 4
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Carousel } from '@kdcloudjs/kdesign'
import type { ICarouselProps } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  const [dotPosition] = React.useState<ICarouselProps['dotPosition']>('bottom')
  React.useEffect(() => {
    if (!carouselRef.current) return
    carouselRef.current.getRef().parentNode.style.display = 'flex'
    carouselRef.current.getRef().parentNode.parentNode.style.display = 'flex'
  }, [carouselRef])
  const itemStyle = {
    backgroundColor: '#F2F2F2',
    height: '160px',
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
    color: '#212121',
  }

  return (
    <div style={{ display: 'flex', flexDirection: 'column', flex: '1' }}>
      <p>滑动切换</p>
      <br />
      <Carousel dotPosition={dotPosition} ref={carouselRef}>
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
      <br />
      <p>渐显切换</p>
      <br />
      <Carousel dotPosition={dotPosition} ref={carouselRef} effect="fade">
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
      <br />
      <p>无切换动画</p>
      <br />
      <Carousel ref={carouselRef} effect="none">
        <div style={itemStyle}>
          <h3>1</h3>
        </div>
        <div style={itemStyle}>
          <h3>2</h3>
        </div>
        <div style={itemStyle}>
          <h3>3</h3>
        </div>
        <div style={itemStyle}>
          <h3>4</h3>
        </div>
      </Carousel>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### jumpNode\n
---
title: 切换按钮
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Carousel } from '@kdcloudjs/kdesign'
import type { ICarouselProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()

  React.useEffect(() => {
    if (!carouselRef.current) return
    carouselRef.current.getRef().parentNode.style.display = 'flex'
    carouselRef.current.getRef().parentNode.parentNode.style.display = 'flex'
  }, [carouselRef])
  const itemStyle = {
    backgroundColor: '#F2F2F2',
    height: '160px',
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
    color: '#212121',
  }

  const node: ICarouselProps['jumpNode'] = [
    <div key="1" class="jump-demo">
      上一页
    </div>,
    <div key="2" class="jump-demo">
      下一页
    </div>,
  ]

  return (
    <div style={{ display: 'flex', flexDirection: 'column', flex: '1' }}>
      <p>默认切换按钮</p>
      <br />
      <Carousel ref={carouselRef} dots={false} jumpNode>
        {Array(4)
          .fill(0)
          .map((_, i) => {
            return (
              <div style={itemStyle} key={i}>
                <h3>{i + 1}</h3>
              </div>
            )
          })}
      </Carousel>
      <br />
      <p>自定义切换按钮</p>
      <br />
      <Carousel jumpNode={node}>
        {Array(4)
          .fill(0)
          .map((_, i) => {
            return (
              <div style={itemStyle} key={i}>
                <h3>{i + 1}</h3>
              </div>
            )
          })}
      </Carousel>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.jump-demo {
  color: #d9d9d9;
}
.jump-demo:hover {
  color: #666;
}
```
# cascader
---
category: Components
type: 表单
order: 1
title: Cascader
subtitle: 级联选择
---

级联选择是一种选择多层级数据的组件。

## 何时使用

需要从一组多层级的数据中选择时。

## API

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| allowClear | 能否清除 | boolean | true | 1.0.0 |
| autoFocus | 自动焦点 | boolean | false | 1.0.0 |
| bordered | 是否加边框 | boolean | false | 1.0.0 |
| changeOnSelect | 此项为 true 时，每次点击选项值都会发生变化 | boolean | false | 1.0.0 |
| defaultValue | 默认的选中项的值 | string\[] \| number\[] | \[] | 1.0.0 |
| disabled | 禁用 | boolean | false | 1.0.0 |
| displayRender | 自定义展示选择结果 | (labels, selectedOptions) => ReactNode | labels => labels.join(`/`) | 1.0.0 |
| dropdownRender | 自定义下拉框内容 | (menus: ReactNode) => ReactNode | menus => menus | 1.0.0 |
| expandIcon | 次级菜单展开图标 | ReactNode | - | 1.0.0 |
| expandTrigger | 次级菜单的展开方式，可选 'click' 和 'hover' | string | `click` | 1.0.0 |
| fieldNames | 自定义 options 中 label name children 的字段名称 | object | { label: `label`, value: `value`, children: `children` } | 1.0.0 |
| getPopupContainer | 菜单渲染父节点。默认渲染到 body 上 | function(triggerNode) | () => document.body | 1.0.0 |
| loadData | 动态加载选项 | - | 1.0.0 |
| maxTagCount | 最多显示多少个 tag | number | - | 1.6.23 |
| maxTagPlaceholder | 隐藏 tag 时显示的内容 | ReactNode \| function(omittedValues) | - | 1.6.23 |
| mode | 下拉框模式（设置单选或多选） | `single` `multiple` | `single` | 1.6.23 |
| notFoundContent | 下拉列表为空时显示的内容 | string | `No Data` |  |
| options | 可选项数据源 | [Option](#Option)\[] | - |  1.0.0 |
| placeholder | 输入框占位文本 | string | - | 1.0.0 |
| popperClassName | 自定义浮层类名 | string | - | 1.0.0 |
| popperPlacement | 浮层预设位置：`bottomLeft` `bottomRight` `topLeft` `topRight` | string | `bottomLeft` |  1.0.0 |
| popperVisible | 控制浮层显隐 | boolean | - | 1.0.0 |
| suffixIcon | 自定义的选择框后缀图标 | ReactNode | - | 1.0.0 |
| value | 指定选中项 | string\[] \| number\[] | - | 1.0.0 |
| onChange | 选择完成后的回调 | (value, selectedOptions) => void | - | 1.0.0 |
| onPopperVisibleChange | 显示/隐藏浮层的回调 | (visible) => void | - | 1.0.0 |

更多属性请参考 [Tooltip](/components/tooltip/#API)。

### Option

```typescript
interface Option {
  value: string | number;
  label?: React.ReactNode;
  disabled?: boolean;
  children?: Option[];
}
```

## 方法

| 名称    | 描述     | 版本 |
| ------- | -------- | ---- |
| blur()  | 移除焦点 |      |
| focus() | 获取焦点 |      |

> 注意，如果需要获得中国省市区数据，可以参考 [china-division](https://gist.github.com/afc163/7582f35654fd03d5be7009444345ea17)。

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| colors | --kd-c-cascader-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-cascader-color-background | --kd-g-color-white | #fff |
|  | --kd-c-cascader-color-background-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-cascader-color-text-selected | --kd-g-color-theme | #5582f3 |
|  | --kd-c-cascader-color-background-selected | --kd-g-color-background-ongoing | #f2f9ff |
|  | --kd-c-cascader-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-cascader-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-cascader-clear-color-text | - | #d9d9d9 |
|  | --kd-c-cascader-icon-clear-color-text-hover | - | #999 |
|  | --kd-c-cascader-color-border-foucs | --kd-g-color-theme | #5582f3 |
|  | --kd-c-cascader-tag-disabled-color | - | #d9d9d9 |
|  | --kd-c-cascader-placeholder-color | --kd-g-color-text-placeholder | #ccc |
| font | --kd-c-cascader-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-cascader-font-weight | - | 'normal' |
| radius | --kd-c-cascader-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-cascader-sizing-height | - | 192px |
|  | --kd-c-cascader-menu-sizing-min-width | - | 116px |
|  | --kd-c-cascader-menu-item-sizing-height | - | 32px |
|  | --kd-c-cascader-menu-item-label-sizing-width | - | 72px |
| spacing | --kd-c-cascader-menu-spacing-padding-vertical | - | 8px |
|  | --kd-c-cascader-menu-item-spacing-padding-horizontal | - | 12px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本
---

最基本的使用，添加 `bordered` 属性可以加边框

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  return (
    <div style={{ width: '200px' }}>
      <Cascader options={options} autoFocus onChange={onChange} placeholder="Please select" />
      <br />
      <br />
      <Cascader options={options} onChange={onChange} placeholder="Please select" bordered />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### change-on-select\n
---
order: 5
title: 选择即改变
---

每次的点击选择都改变值。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  return (<div  style={{ width: '200px' }}><Cascader options={options} onChange={onChange} changeOnSelect placeholder="Please select" /></div>)
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-dropdown\n
---
order: 12
title: 扩展菜单
---

通过 `dropdownRender` 可以对下拉框进行自定义扩展。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function dropdownRender(menus) {
    return (
      <div>
        {menus}
        <div style={{ borderBottom: '1px solid #d9d9d9' }} />
        <div style={{ padding: 8 }}>这是自定义底部</div>
      </div>
    )
  }

  return (<div style={{ width: '200px' }}><Cascader style={{ width: '200px' }} options={options} dropdownRender={dropdownRender} placeholder="Please select" /></div>)
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-render\n
---
order: 6
title: 自定义结果显示
---

传入一个`displayRender`函数自定义显示选择结果。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
  {
    value: 'guangdong',
    label: 'Guangdong',
    children: [
      {
        value: 'guangzhou',
        label: 'Guangzhou',
        children: [
          {
            value: 'tianhe',
            label: 'Tian He',
            code: 440106,
          },
          {
            value: 'yuexiu',
            label: 'Yue Xiu',
            code: 440104,
          },
        ],
      },
      {
        value: 'shenzhen',
        label: 'Shenzhen',
        children: [
          {
            value: 'futian',
            label: 'Fu Tian',
            code: 440304,
          },
          {
            value: 'nanshan',
            label: 'Nan Shan',
            code: 440305,
          },
        ],
      },
    ],
  },
  {
    value: 'jiangxi',
    label: 'Jiangxi',
    children: [
      {
        value: 'nanchang',
        label: 'Nanchang',
        children: [
          {
            value: 'donghu',
            label: 'Dong Hu',
            code: 360102,
          },
          {
            value: 'qingshanhu',
            label: 'Qing Shan Hu',
            code: 360111,
          },
        ],
      },
      {
        value: 'ganzhou',
        label: 'Ganzhou',
        children: [
          {
            value: 'zhanggong',
            label: 'Zhang Gong',
            code: 360702,
          },
          {
            value: 'ningdu',
            label: 'Ning Du',
            code: 360730,
          },
        ],
      },
    ],
  },
]

function handleAreaClick(e, label, option) {
  e.stopPropagation()
  console.log('clicked', label, option)
}

const displayRender = (labels, selectedOptions) =>
  labels.map((label, i) => {
    const option = selectedOptions[i]
    if (i === labels.length - 1) {
      return (
        <span key={option.value}>
          {label} (
          <a href="true" onClick={(e) => handleAreaClick(e, label, option)}>
            {option.code}
          </a>
          )
        </span>
      )
    }
    return <span key={option.value}>{label} / </span>
  })

return (
  <div style={{ width: '200px' }}>
  <Cascader
    options={options}
    defaultValue={['guangdong', 'shenzhen', 'nanshan']}
    displayRender={displayRender}
    style={{ width: 400 }}
    placeholder="Please select"
  /></div>
)
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-trigger\n
---
order: 2
title: 自定义触发元素
---

传入子元素来自定义触发元素，默认触发元素是一个 `Input` 组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
        },
      ],
    },
  ]

  const [text, setText] = React.useState('Unselect')

  const onChange = (value, selectedOptions) => {
    setText(selectedOptions.map((o) => o.label).join(', '))
  }

  return (
    <div style={{ width: 300 }}>
      <span dangerouslySetInnerHTML={{ __html: `${text}&nbsp;` }} />
      <Cascader options={options} onChange={onChange}>
        <a href="true" onClick={(e) => e.preventDefault()}>
          Change city
        </a>
      </Cascader>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### default-value\n
---
order: 1
title: 默认值
---

设置一个数组给 `defaultValue`

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  return (
    <div style={{ width: '200px' }}>
      <Cascader
        defaultValue={['guangdong', 'shenzhen', 'nanshan']}
        options={options}
        onChange={onChange}
        placeholder="Please select"
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled-option\n
---
order: 4
title: 禁用选项
---

在 `options` 里的添加 `disabled` 字段。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      disabled: true,
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  return (<div style={{ width: '200px' }}><Cascader  style={{ width: '200px' }} options={options} onChange={onChange} placeholder="请选择" /></div>)
}

ReactDOM.render(<Demo />, mountNode)
```
\n### fields-name\n
---
order: 10
title: 自定义字段名
---

`fieldNames` 属性修改字段名。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      code: 'guangdong',
      name: 'Guangdong',
      items: [
        {
          code: 'guangzhou',
          name: 'Guangzhou',
          items: [
            {
              code: 'tianhe',
              name: 'Tian He',
            },
            {
              code: 'yuexiu',
              name: 'Yue Xiu',
            },
          ],
        },
        {
          code: 'shenzhen',
          name: 'Shenzhen',
          items: [
            {
              code: 'futian',
              name: 'Fu Tian',
            },
            {
              code: 'nanshan',
              name: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      code: 'jiangxi',
      name: 'Jiangxi',
      items: [
        {
          code: 'nanchang',
          name: 'Nanchang',
          items: [
            {
              code: 'donghu',
              name: 'Dong Hu',
            },
            {
              code: 'qingshanhu',
              name: 'Qing Shan Hu',
            },
          ],
        },
        {
          code: 'ganzhou',
          name: 'Ganzhou',
          items: [
            {
              code: 'zhanggong',
              name: 'Zhang Gong',
            },
            {
              code: 'ningdu',
              name: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  return (
    <div style={{ width: '200px' }}>
    <Cascader
    style={{ width: '200px' }}
      fieldNames={{ label: 'name', value: 'code', children: 'items' }}
      options={options}
      onChange={onChange}
      placeholder="Please select"
    /></div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### hover\n
---
order: 3
title: 移入展开
---

默认是点击展开，可以通过修改 `expandTrigger` 修改为移入展开下级菜单，点击完成选择。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  function displayRender(labels) {
    return labels[labels.length - 1]
  }

  return (
    <div style={{ width: '200px' }}>
      <Cascader
        style={{ width: '200px' }}
        options={options}
        expandTrigger="hover"
        displayRender={displayRender}
        onChange={onChange}
        placeholder="请选择"
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### lazy\n
---
order: 9
title: 动态加载选项
---

通过 `loadData` 属性动态的加载选项。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'
import type { CascaderOptionType } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const optionLists = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      isLeaf: false,
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      isLeaf: false,
    },
  ]

  const LazyOptions = () => {
    const [options, setOptions] = React.useState<CascaderOptionType>(optionLists)

    const onChange = (value, selectedOptions) => {
      console.log(value, selectedOptions)
    }

    const loadData = (selectedOptions) => {
      const targetOption = selectedOptions[selectedOptions.length - 1]
      targetOption.loading = true

      // load options lazily
      setTimeout(() => {
        targetOption.loading = false
        targetOption.children = [
          {
            label: `${targetOption.label} Dynamic 1`,
            value: 'dynamic1',
          },
          {
            label: `${targetOption.label} Dynamic 2`,
            value: 'dynamic2',
          },
        ]
        setOptions([...options])
      }, 1000)
    }

    return <div style={{ width: '200px' }}><Cascader style={{ width: '200px' }} options={options} loadData={loadData} onChange={onChange} changeOnSelect /></div>
  }

  return <LazyOptions />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### multiple\n
---
order: 0
title: 多选
---


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader } from '@kdcloudjs/kdesign'
import type { CascaderValueType } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  const [value, setValue] = React.useState<CascaderValueType>([['guangdong', 'shenzhen', 'nanshan']])

  function onChange(value) {
    console.log(value)
    setValue(value)
  }

  return (
    <div style={{ width: '200px' }}>
      <Cascader
        options={options}
        onChange={onChange}
        placeholder="Please select"
        mode="multiple"
        value={value}
        bordered
        maxTagCount={1}
        displayRender={(opts) => opts[opts.length - 1]}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### suffix\n
---
order: 11
title: 自定义图标
---

`suffixIcon` 自定义选择框后缀图标，`expandIcon` 自定义菜单展开图标。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Cascader, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const options = [
    {
      value: 'guangdong',
      label: 'Guangdong',
      children: [
        {
          value: 'guangzhou',
          label: 'Guangzhou',
          children: [
            {
              value: 'tianhe',
              label: 'Tian He',
            },
            {
              value: 'yuexiu',
              label: 'Yue Xiu',
            },
          ],
        },
        {
          value: 'shenzhen',
          label: 'Shenzhen',
          children: [
            {
              value: 'futian',
              label: 'Fu Tian',
            },
            {
              value: 'nanshan',
              label: 'Nan Shan',
            },
          ],
        },
      ],
    },
    {
      value: 'jiangxi',
      label: 'Jiangxi',
      children: [
        {
          value: 'nanchang',
          label: 'Nanchang',
          children: [
            {
              value: 'donghu',
              label: 'Dong Hu',
            },
            {
              value: 'qingshanhu',
              label: 'Qing Shan Hu',
            },
          ],
        },
        {
          value: 'ganzhou',
          label: 'Ganzhou',
          children: [
            {
              value: 'zhanggong',
              label: 'Zhang Gong',
            },
            {
              value: 'ningdu',
              label: 'Ning Du',
            },
          ],
        },
      ],
    },
  ]

  function onChange(value) {
    console.log(value)
  }

  return (
    <div style={{ width: '200px' }}>
      <Cascader suffixIcon={<Icon type="arrow-down-solid" style={{ fontSize: 20 }} />} options={options} onChange={onChange} placeholder="Please select" />
      <br />
      <br />
      <Cascader expandIcon={<Icon type="location-solid" />} options={options} onChange={onChange} placeholder="Please select" />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# checkbox
---
category: Components
type: 表单
order: 2
title: Checkbox
subtitle: 多选
---

多选是在一组备选项中进行选择的组件。

## 何时使用

在一组备选项中进行多项选择时。

## API

### Checkbox

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| checkboxType | 复选类型 | `default` \| `square` | `default` | 1.0.0 |
| checked | 指定当前是否选中 | boolean | false | 1.0.0 |
| defaultChecked | 初始是否选中 | boolean | false | 1.0.0 |
| disabled | 禁用 Checkbox | boolean | false | 1.0.0 |
| indeterminate | 半选状态 | boolean | false | 1.0.0 |
| value | 在 CheckboxGroup 组内是唯一，根据 value 进行比较，判断是否选中 | any | - | 1.0.0 |
| onChange | 变化时回调 | function(e:Event) | - | 1.0.0 |

### Checkbox.Group

复选框组合，用于包裹一组 `Checkbox`。

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| checkboxType | 用于设置 Checkbox 的类型 | `default` \| `square` \| `button` | `default` | 1.0.0 |
| defaultValue | 默认选中的值 | string[] \| string | - | 1.0.0 |
| disabled | 禁选所有子选项 | boolean | false | 1.0.0 |
| name | CheckboxGroup 下所有 `input[type="checkbox"]` 的 `name` 属性 | string | - | 1.0.0 |
| options | 以配置形式设置子元素 | string\[] \| Array&lt;{ label: string value: string disabled?: boolean }> | - | 1.0.0 |
| size | 大小，只对按钮样式生效 | `large` \| `middle` \| `small` | - | 1.0.0 |
| value | 用于设置当前选中的值 | string[] | - | 1.0.0 |
| onChange | 选项变化时的回调函数 | function(checkedValue, e:Event) | - | 1.6.26 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-checkbox-color-theme | --kd-g-color-theme | #5582f3 |
|  | --kd-c-checkbox-color-text-primary | - | #212121 |
|  | --kd-c-checkbox-color-border | - | #d9d9d9 |
|  | --kd-c-checkbox-color-border-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-checkbox-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-checkbox-default-input-icon-color | - | #fff |
|  | --kd-c-checkbox-square-input-icon-color | - | #fff |
|  | --kd-c-checkbox-color-background | --kd-g-color-background | #fff |
|  | --kd-c-checkbox-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-checkbox-color-border-disabled | --kd-g-color-border-disabled | #ccc |
|  | --kd-c-checkbox-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-checkbox-default-color-background-disabled | - | #e5e5e5 |
|  | --kd-c-checkbox-default-color-background-disabled | - | #d9d9d9 |
| font | --kd-c-checkbox-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-checkbox-default-input-icon-font-size | - | 12px |
|  | --kd-c-checkbox-default-input-icon-font-size | - | 12px |
| motion | --kd-c-checkbox-motion-duration | --kd-g-duration | 0.3s |
| radius | --kd-c-checkbox-default-input-radius-border | - | 2px |
| sizing | --kd-c-checkbox-border-width | - | 1px |
|  | --kd-c-checkbox-default-input-sizing-height | - | 14px |
|  | --kd-c-checkbox-default-input-sizing-width | - | 14px |
|  | --kd-c-checkbox-default-input-border-width | - | 1px |
|  | --kd-c-checkbox-default-input-label-max-width | - | - |
|  | --kd-c-checkbox-square-triangle-sizing-height | - | 18px |
|  | --kd-c-checkbox-square-triangle-sizing-width | - | 18px |
|  | --kd-c-checkbox-default-indeterminate-sizing-square | - | 6px |
| spacing | --kd-c-checkbox-group-spacing-margin-right | - | 12px |
|  | --kd-c-checkbox-default-spacing-padding | - | 0 |
|  | --kd-c-checkbox-default-input-spacing-margin-right | - | 4px |
|  | --kd-c-checkbox-square-spacing-padding-horizontal | - | 7px |
|  | --kd-c-checkbox-square-spacing-padding-vertical | - | 12px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 类型
---

复选类型有两种： 复选项 和 复选框。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '100px' }}>
      <div>
        <Checkbox>Default Checkbox</Checkbox>
        <br />
        <Checkbox
          checkboxType="square"
          value={1}
          onChange={(e) => {
            console.log(e.target.checked)
          }}>
          Square Checkbox
        </Checkbox>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### checkboxgroup-children\n
---
order: 5
title: Checkbox.Group 组合 - 内嵌Checkbox
---

内嵌 `Checkbox`

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox, Input } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  const onChange = (value, e) => {
    console.log('checkboxgroup:', value, e)
  }
  return (
    <div>
        <br />
        <Checkbox.Group onChange={onChange}  checkboxType={'default'}>
          <Checkbox value={1}>
            Option A
          </Checkbox>
          <Checkbox value={2}>
            Option B
          </Checkbox>
          <Checkbox value={3}>
            Option C
          </Checkbox>
          <Checkbox value={4}>
            More...
          </Checkbox>
        </Checkbox.Group>
      </div>
  )
}


ReactDOM.render(<Demo />, mountNode)
```
\n### checkboxgroup-control\n
---
order: 5
title: Checkbox.Group 组合 - 受控
---
受控组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox, Input,Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  const [value, setValue] = React.useState([])

  const onChange = (value, e) => {
    console.log('checkboxgroup:', value, e)
  }

  const onClick = () => {
     console.log('checkboxgroup checked:', [1, 2])
     setValue([1,2])
  }

  return (
    <div>
        <Button type="primary" onClick={onClick}>点击选择Option A&B</Button>
        <br />
        <br />
        <Checkbox.Group onChange={onChange} value={value} checkboxType={'default'}>
          <div>
          <Checkbox value={1}>
            Option A
          </Checkbox>
          <Checkbox value={2}>
            Option B
          </Checkbox>
          <Checkbox value={3}>
            Option C
          </Checkbox>
          <Checkbox value={4}>
            More...
            {value.includes(String(4)) ? <Input style={{ width: 100, marginLeft: 10, display: 'none' }} /> : null}
          </Checkbox>
          </div>
        </Checkbox.Group>
      </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### checkboxgroup-control1\n
---
order: 5
title: Checkbox.Group 组合 - 联动受控
---
受控组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox, Input,Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  const [value, setValue] = React.useState([])

  const onChange = (value, e) => {
    console.log('checkboxgroup checked',value, e)
    setValue(value)
  }

  return (
    <div>
        <div>已选择： {value}</div>
        <br />
        <br />
        <Checkbox.Group onChange={onChange}  checkboxType="square" size="small">
          <Checkbox value={"A"}>
            Option A
          </Checkbox>
          <Checkbox value={"B"}>
            Option B
          </Checkbox>
          <Checkbox value={"C"}>
            Option C
          </Checkbox>
          <Checkbox value={"More"}>
            More...
            {value.includes(String(4)) ? <Input style={{ width: 100, marginLeft: 10, display: 'none' }} /> : null}
          </Checkbox>
        </Checkbox.Group>
      </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### checkboxgroup-indeterminate\n
---
order: 2
title: Checkbox 选中状态
---

全选与半选

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox, Input } from '@kdcloudjs/kdesign'

const Demo = () => {

  const [value, setValue] = React.useState<Array<number>>([1])

  const onChange = (value, e) => {
    console.log('checkboxgroup checked', value, e)
    setValue(value)
  }

  const onChangeAll = (e) => {
    console.log('onChangeAll checked', e.target.checked)
    let newValue
    if (e.target.checked) {
      newValue = [1, 2, 3, 4]
    } else {
      newValue = []
    }
    onChange(newValue)
  }
  const checked = value.length === 4
  const indeterminate = value.length > 0 && value.length < 4

  return (
    <div style={{ width: 300 }}>
        <Checkbox checked={checked} indeterminate={indeterminate} onChange={onChangeAll}>
          Select ALL
        </Checkbox>
        <br />
        <Checkbox.Group onChange={onChange} value={value} checkboxType={'default'}>
          <Checkbox value={1}>
            Option A
          </Checkbox>
          <Checkbox value={2}>
            Option B
          </Checkbox>
          <Checkbox value={3}>
            Option C
          </Checkbox>
          <Checkbox value={4}>
            More...
            {value.includes(String(4)) ? <Input style={{ width: 100, marginLeft: 10, display: 'none' }} /> : null}
          </Checkbox>
        </Checkbox.Group>
      </div>
  )
}



ReactDOM.render(<Demo />, mountNode)
```
\n### checkboxgroup-more\n
---
order: 3
title: Checkbox.Group 垂直
---

垂直的 Checkbox.Group，配合更多输入框选项。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox, Input } from '@kdcloudjs/kdesign'

const checkboxStyle1 = {
  marginBottom: 12,
  marginRight: 12
}
const checkboxStyle2 = {
  marginBottom: 12,
  marginRight: 12
}

const Demo: React.FC = () => {

  const onChange1 = (value, e) => {
    console.log('checkbox1', value, e)
  }
  const onChange2 = (value, e) => {
    console.log('checkbox2 checked',value, e)
  }

  return (
    <div style={{ display: 'flex', width: 300 }}>
        <Checkbox.Group onChange={onChange1}  checkboxType={'default'}>
          <Checkbox style={checkboxStyle1} value={1}>
            Option A
          </Checkbox>
          <Checkbox style={checkboxStyle1} value={2}>
            Option B
          </Checkbox>
          <Checkbox style={checkboxStyle1} value={3}>
            Option C
          </Checkbox>
          <Checkbox style={checkboxStyle1} value={4}>
            More...
          </Checkbox>
        </Checkbox.Group>
        <br />
        <Checkbox.Group onChange={onChange2} checkboxType={'square'}>
          <Checkbox style={checkboxStyle2} value={1}>
            Option A
          </Checkbox>
          <Checkbox style={checkboxStyle2} value={2}>
            Option B
          </Checkbox>
          <Checkbox style={checkboxStyle2} value={3}>
            Option C
          </Checkbox>
          <Checkbox style={checkboxStyle2} value={4}>
            More...
          </Checkbox>
        </Checkbox.Group>
      </div>
  )
}


ReactDOM.render(<Demo />, mountNode)
```
\n### checkboxgroup-options\n
---
order: 4
title: Checkbox.Group 组合 - 配置方式
---

通过配置 `options` 参数来渲染复选框。也可通过 `checkboxType` 参数来设置 Checkbox 类型。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox } from '@kdcloudjs/kdesign'

const plainOptions = ['Apple', 'Pear', 'Orange']
const options = [
  { label: 'Apple', value: 'Apple' },
  { label: 'Pear', value: 'Pear' },
  { label: 'Orange', value: 'Orange' },
]
const optionsWithDisabled = [
  { label: 'Apple', value: 'Apple' },
  { label: 'Pear', value: 'Pear' },
  { label: 'Orange', value: 'Orange', disabled: true },
]

const Demo: React.FC = () => {
  const [value1, setValue1] = React.useState<Array<string>>(['Apple'])
  const [value2, setValue2] = React.useState<Array<string>>(['Apple'])
  const [value3, setValue3] = React.useState<Array<string>>(['Apple', 'Orange'])

  const onChange1 = (list, e) => {
    console.log('checkboxGroup1', list, e)
    setValue1(list)
  }

  const onChange2 = (list, e) => {
    console.log('checkboxGroup2', list)
    setValue2(list)
  }

  const onChange3 = (list, e) => {
    console.log('checkboxGroup3', list)
    setValue3(list)
  }
  return (
    <div  style={{ width: '300px' }}>
        <Checkbox.Group options={plainOptions} onChange={(list,e) => onChange1(list, e)} value={value1} />
        <br />
        <Checkbox.Group
          options={options}
          checkboxType="square"
          onChange={(list, e) => onChange2(list, e)}
          value={value2}
        />
        <br />
        <Checkbox.Group options={optionsWithDisabled} onChange={(list, e) => onChange3(list, e)} value={value3} />
        <br />
      </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
order: 1
title: 不可用
---

Checkbox 不可用

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Checkbox } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '100px' }}>
      <div>
        <Checkbox disabled>Checkbox</Checkbox>
        <br />
        <Checkbox disabled defaultChecked>
          Checkbox
        </Checkbox>
      </div>
      <div style={{ marginTop: 10 }}>
        <Checkbox checkboxType="square" disabled>
          Checkbox
        </Checkbox>
        <br />
        <br />
        <Checkbox checkboxType="square" disabled defaultChecked>
          Checkbox
        </Checkbox>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# city-picker
---
category: Components
type: 表单
title: CityPicker
subtitle: 城市选择
order: 3
---

城市选择是一种选择城市的组件。

## 使用场景

需要选择城市时。

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| allowClear | 支持清除 | boolean | false | 1.7.20 |
| borderType | 边框类型 | `underline` `bordered` `none` | `underline` | 1.7.20 |
| clearIcon | 自定义的清空图标 | ReactNode | - | 1.7.20 |
| commonList | 常用城市列表数据 | [City](#City)\[] | - | 1.7.20 |
| defaultOpen | 是否默认展开下拉菜单 | boolean | false | 1.7.20 |
| defaultValue | 指定默认选中的条目 | string \| string\[]<br />number \| number\[] | - | 1.7.20 |
| disabled | 是否禁用 | boolean | false | 1.7.20 |
| domesticList | 国内城市列表数据 | [City](#City)\[] | - | 1.7.20 |
| dropdownStyle | 下拉菜单的 style 属性 | CSSProperties | - | 1.7.20 |
| description | 描述内容 | ReactNode | - | 1.7.20 |
| foreignList | 国际城市列表数据 | [City](#City)\[] | - | 1.7.20 |
| getPopupContainer | 菜单渲染父节点。默认渲染到 body 上，如果你遇到菜单滚动定位问题，试试修改为滚动的区域，并相对其定位。[示例](https://codesandbox.io/s/4j168r7jw0) | function(triggerNode) | () => document.body | 1.7.20 |
| itemRender | 自定义下拉列表项 | (city: [City](#City)) => React.ReactNode | - | 1.7.20 |
| loading | 加载中状态 | boolean | false | 1.7.20 |
| notFoundContent | 当下拉列表为空时显示的内容 | ReactNode | `Not Found` | 1.7.20 |
| placeholder | 选择框默认文字 | string | - | 1.7.20 |
| showArrow | 是否显示下拉小箭头 | boolean | true | 1.7.20 |
| showDescription | 是否显示描述内容 | boolean | true | 1.7.20 |
| suffixIcon | 自定义的选择框后缀图标 | ReactNode | - | 1.7.20 |
| type | 城市选择组件类型 | `domestic`、`foreign` | `domestic` | 1.7.20 |
| value | 指定当前选中的条目 | string \| number \| [City](#City) | - | 1.7.20 |
| optionHighlightProps | 搜索时根据该属性值高亮城市名 | string | `highlightText` | 1.7.20 |
| onBlur | 失去焦点时回调 | function | - | 1.7.20 |
| onChange | 选中 option，或 input 的 value 变化时，调用此函数 | function(value: string \| number, city: [City](#City)) | - | 1.7.20 |
| onClear | 清除内容时回调 | function | - | 1.7.20 |
| onFocus | 获得焦点时回调 | function | - | 1.7.20 |
| onSearch | 文本框值变化时回调 | function(value: string) | - | 1.7.20 |
| onTabPaneChange | 切换页签时的回调 | function(value: string) | - | 1.7.24 |
| onVisibleChange | 显示隐藏的回调 | (id: string) => void | - | 1.7.20 |

### City

| 属性          | 说明                      | 类型                | 默认值 | 可选值               | 版本   |
| ------------- | ------------------------- | ------------------- | ------ | -------------------- | ------ |
| id            | 城市 Id                   | string \| number    | -      | -                    | 1.7.20 |
| country       | 国家                      | string              | -      | -                    | 1.7.20 |
| highlightText | 高亮下拉面板中的城市名    | string \| string\[] | -      | -                    | 1.7.20 |
| province      | 省份                      | string              | -      | -                    | 1.7.20 |
| name          | 城市名                    | string              | -      | -                    | 1.7.20 |
| type          | 当前城市类型（国内/国外） | string              | -      | `domestic` `foreign` | 1.7.20 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-city-picker-dropdown-color-background | --kd-g-color-background | #fff |
|  | --kd-c-city-picker-item-color-background-disabled | - | #fff |
|  | --kd-c-city-picker-color-background | - | #f5f5f5 |
|  | --kd-c-city-picker-color-background-selected | --kd-g-color-theme-3 | rgb(227, 238, 255) |
|  | --kd-c-city-picker-color-border | --kd-g-color-input | #999 |
|  | --kd-c-city-picker-color-border-foucs | --kd-g-color-theme | #5582f3 |
|  | --kd-c-city-picker-color-border-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-city-picker-border-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-city-picker-placeholder-color-text | - | #b2b2b2 |
|  | --kd-c-city-picker-footer-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-city-picker-item-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-city-picker-color-background-disabled | - | #fff |
|  | --kd-c-city-picker-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-city-picker-arrow-icon-color-text-disabled | - | #b2b2b2 |
|  | --kd-c-city-picker-icon-clear-color-text | - | #666666 |
|  | --kd-c-city-picker-icon-clear-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-city-picker-list-item-color-text-selected | --kd-g-color-theme | #5582f3 |
|  | --kd-c-city-picker-highlight-color-text | --kd-g-color-theme | #5582f3 |
| font | --kd-c-city-picker-dropdown-font-size | - | 12px |
|  | --kd-c-city-picker-font-size-large | - | 16px |
|  | --kd-c-city-picker-font-size-middle | - | 14px |
|  | --kd-c-city-picker-font-size-small | - | 12px |
|  | --kd-c-city-picker-icon-clear-font-size | - | 16px |
| line-height | --kd-c-city-picker-dropdown-line-height | - | 22px |
|  | --kd-c-city-picker-line-height-large | - | 28px |
|  | --kd-c-city-picker-line-height-middle | - | 22px |
|  | --kd-c-city-picker-line-height-small | - | 14px |
| radius | --kd-c-city-picker-radius-border | --kd-g-radius-border | 2px |
|  | --kd-c-city-picker-bordered-radius-border | - | 2px |
| sizing | --kd-c-city-picker-item-sizing-height | - | 22px |
|  | --kd-c-city-picker-sizing-height-large | - | 36px |
|  | --kd-c-city-picker-sizing-height-middle | - | 30px |
|  | --kd-c-city-picker-sizing-height-small | - | 24px |
| spacing | --kd-c-city-picker-bordered-spacing-padding-left | - | 8px |
|  | --kd-c-city-picker-wrapper-spacing-padding | - | 1px 24px 1px 0 |
| z-index | --kd-c-city-picker-z-index | --kd-g-z-index-popper | 1050 |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { CityPicker } from '@kdcloudjs/kdesign'
import type { City, CityList } from '@kdcloudjs/kdesign'


const domestic = [
  { id: 1, name: '北京', province: '北京市', country: '中国' },
  { id: 2, name: '上海', province: '上海市', country: '中国' },
  { id: 3, name: '广州', province: '广东省', country: '中国' },
  { id: 4, name: '深圳', province: '广东省', country: '中国' },
  { id: 5, name: '杭州', province: '浙江省 ', country: '中国' },
  { id: 6, name: '成都', province: '四川省', country: '中国' },
  { id: 7, name: '重庆', province: '重庆市 ', country: '中国' },
  { id: 8, name: '武汉', province: '湖北省', country: '中国' },
  { id: 9, name: '南京', province: '江苏省', country: '中国' },
  { id: 10, name: '西安', province: '陕西省', country: '中国' },
  { id: 11, name: '珠海', province: '广东', country: '中国' },
  { id: 12, name: '佛山', province: '广东', country: '中国' },
  { id: 13, name: '东莞', province: '广东 ', country: '中国' },
  { id: 14, name: '惠州', province: '广东 ', country: '中国' },
  { id: 15, name: '汕头', province: '广东 ', country: '中国' },
  { id: 16, name: '江门', province: '广东 ', country: '中国' },
  { id: 17, name: '湛江', province: '广东 ', country: '中国' },
  { id: 18, name: '肇庆', province: ' 广东 ', country: '中国' },
]

const foreign = [
  { id: 21, name: 'New York', province: 'New York', country: '美国' },
  { id: 22, name: 'London', province: 'Greater London', country: '英国' },
  { id: 23, name: 'Paris', province: 'Île-de-France ', country: '法国' },
  { id: 24, name: 'Tokyo ', province: '東京都', country: '日本' },
  { id: 25, name: 'Toronto', province: 'Ontario ', country: '加拿大' },
  { id: 26, name: 'Sydney', province: 'New South Wales ', country: '澳大利亚' },
  { id: 27, name: 'Dubai', province: 'Dubai ', country: '阿拉伯联合酋长国' },
  { id: 28, name: '柏林', province: '柏林', country: '德国' },
  { id: 29, name: '罗马', prvince: '拉齐奥', country: '意大利' },
  { id: 30, name: '开罗', prvince: '开罗', country: '埃及' },
]

const Demo: React.FC = () => {
  const [commonList, setCommonList] = React.useState([])
  const [domesticList, setDomesticList] = React.useState<CityList>(domestic)
  const [foreignList, setForeignList] = React.useState<CityList>(foreign)
  const [loading, setLoading] = React.useState<boolean>(false)
  const [value, setValue] = React.useState<City>()

  const ref = React.useRef()

  const findCurList = (data, str) => {
    const regex = new RegExp(str, 'i')
    return data.filter((item) => {
      return regex.test(item.name)
    })
  }

  const handleSearch = (value) => {
    setLoading(true)
    if (ref.current) {
      clearTimeout(ref.current)
    }
    ref.current = setTimeout(() => {
      setDomesticList(findCurList(domestic, value))
      setForeignList(findCurList(foreign, value))
      setLoading(false)
    }, 1000)
  }
  const handleChange = (value, city) => {
    console.log('onChange', value)
    setValue(value)
    if (value && !commonList.find((item) => item.id === value)) {
      setCommonList([...commonList, city])
    }
  }
  return (
    <div>
      <CityPicker
        style={{ width: 230 }}
        commonList={commonList}
        domesticList={domesticList}
        foreignList={foreignList}
        onSearch={handleSearch}
        loading={loading}
        onChange={handleChange}
        value={value}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### borderType\n
---
title: 边框类型
order: 3
---

我们提供带下边框、全边框和无边框三种边框类型的输入框，配置属性 borderType 即可在这三种类型间切换。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { CityPicker } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const style = {
    width: 230,
  }

  return (
    <>
      <CityPicker style={style} placeholder="默认边框" />
      <CityPicker style={style} borderType="bordered" placeholder="有边框" />
      <CityPicker style={style} borderType="none" placeholder="无边框" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 禁用
order: 4
---

禁用状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { CityPicker } from '@kdcloudjs/kdesign'

const domestic = [
  { id: 1, name: '北京', province: '北京市', country: '中国' },
  { id: 2, name: '上海', province: '上海市', country: '中国' },
  { id: 3, name: '广州', province: '广东省', country: '中国' },
  { id: 4, name: '深圳', province: '广东省', country: '中国' },
  { id: 5, name: '杭州', province: '浙江省 ', country: '中国' },
  { id: 6, name: '成都', province: '四川省', country: '中国' },
  { id: 7, name: '重庆', province: '重庆市 ', country: '中国' },
  { id: 8, name: '武汉', province: '湖北省', country: '中国' },
  { id: 9, name: '南京', province: '江苏省', country: '中国' },
  { id: 10, name: '西安', province: '陕西省', country: '中国' },
]

const Demo: React.FC = () => {
  return (
    <div>
      <CityPicker style={{ width: 230 }} domesticList={domestic} value={1} disabled />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### foreign\n
---
title: 国际版
order: 1
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { CityPicker } from '@kdcloudjs/kdesign'
import type { City, CityList } from '@kdcloudjs/kdesign'

const domestic = [
  { id: 1, name: 'New York', province: 'New York', country: '美国' },
  { id: 2, name: 'London', province: 'Greater London', country: '英国' },
  { id: 3, name: 'Paris', province: 'Île-de-France ', country: '法国' },
  { id: 4, name: 'Tokyo ', province: '東京都', country: '日本' },
  { id: 5, name: 'Toronto', province: 'Ontario ', country: '加拿大' },
  { id: 6, name: 'Sydney', province: 'New South Wales ', country: '澳大利亚' },
  { id: 7, name: 'Dubai', province: 'Dubai ', country: '阿拉伯联合酋长国' },
  { id: 8, name: '柏林', province: '柏林', country: '德国' },
  { id: 9, name: '罗马', province: '拉齐奥', country: '意大利' },
  { id: 10, name: '开罗', province: '开罗', country: '埃及' },
]

const Demo: React.FC = () => {
  const [domesticList, setDomesticList] = React.useState<CityList>(domestic)
  const [loading, setLoading] = React.useState<boolean>(false)

  const findCurList = (data, str) => {
    const regex = new RegExp(str, 'i')
    return data.filter((item) => {
      return regex.test(item.name)
    })
  }

  const handleSearch = (value) => {
    setLoading(true)
    setTimeout(() => {
      setDomesticList(findCurList(domestic, value))
      setLoading(false)
    }, 1000)
  }
  return (
    <div>
      <CityPicker
        style={{ width: 230 }}
        domesticList={domesticList}
        onSearch={handleSearch}
        description="国际版"
        type="foreign"
        loading={loading}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### itemRender\n
---
title: 自定义下拉列表项
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { CityPicker } from '@kdcloudjs/kdesign'

const commonList = [
  { id: 1, name: '北京', province: '北京市', country: '中国' },
  { id: 2, name: '上海', province: '上海市', country: '中国' },
  { id: 3, name: '广州', province: '广东省', country: '中国' },
  { id: 4, name: '深圳', province: '广东省', country: '中国' },
  { id: 5, name: '杭州', province: '浙江省 ', country: '中国' },
  { id: 6, name: '成都', province: '四川省', country: '中国' },
  { id: 7, name: '重庆', province: '重庆市 ', country: '中国' },
  { id: 8, name: '武汉', province: '湖北省', country: '中国' },
  { id: 9, name: '南京', province: '江苏省', country: '中国' },
  { id: 10, name: '西安', province: '陕西省', country: '中国' },
]

const Demo: React.FC = () => {
  return (
    <div>
      <CityPicker
        style={{ width: 230 }}
        commonList={commonList}
        itemRender={(city) => `${city.name}-${city.province}-${city.country}`}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### search\n
---
title: 设置高亮文字
order: 2
---

默认以搜索内容高亮城市名，当数据中设置了 highlightText 时，以 highlightText 的内容高亮默认值(用以当输入英文检索中文首字母时可用)

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { CityPicker } from '@kdcloudjs/kdesign'
import type { City, CityList } from '@kdcloudjs/kdesign'

const domestic = [
  { id: 1, name: 'New York', province: 'New York', country: '美国', highlightText: ['ne', 'rk'] },
  { id: 2, name: 'London', province: 'Greater London', country: '英国', highlightText: 'don' },
  { id: 3, name: 'Paris', province: 'Île-de-France ', country: '法国' },
  { id: 4, name: 'Tokyo ', province: '東京都', country: '日本' },
  { id: 5, name: 'Toronto', province: 'Ontario ', country: '加拿大' },
  { id: 6, name: 'Sydney', province: 'New South Wales ', country: '澳大利亚' },
  { id: 7, name: 'Dubai', province: 'Dubai ', country: '阿拉伯联合酋长国' },
  { id: 8, name: '柏林', province: '柏林', country: '德国' },
  { id: 9, name: '罗马', province: '拉齐奥', country: '意大利' },
  { id: 10, name: '开罗', province: '开罗', country: '埃及' },
]

const Demo: React.FC = () => {
  const [loading, setLoading] = React.useState<boolean>(false)
  const [value, setValue] = React.useState<City>()

  const handleSearch = () => {
    setLoading(true)
    setTimeout(() => {
      setLoading(false)
    }, 1000)
  }
  const handleChange = (value: City) => {
    console.log('onChange', value)
    setValue(value)
  }
  return (
    <div>
      <CityPicker
        style={{ width: 230 }}
        domesticList={domestic}
        onSearch={handleSearch}
        loading={loading}
        onChange={handleChange}
        value={value}
        type="foreign"
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# clipboard
---
category: Components
type: 基础
title: Clipboard
subtitle: 剪贴板
---

剪贴板是一种用于内容复制或剪贴的组件。

## 使用场景

需要复制或剪贴文本或元素内容时。

## API

| 属性      | 说明             | 类型                        | 默认值   | 可选值                   | 版本   |
| --------- | ---------------- | --------------------------- | -------- | ------------------------ | ------ |
| action    | 剪贴板动作       | string                      | `copy`   | `copy` `cut`             | 1.7.37 |
| content   | 剪贴内容         | string                      | `-`      | `-`                      | 1.7.37 |
| className | 样式名           | string                      | `-`      | `-`                      | 1.7.37 |
| disabled  | 剪贴板禁用状态   | boolean                     | `false`  | `true` `false`           | 1.7.37 |
| icon      | 自定义图标       | ReactNode \| false          | -        | -                        | 1.7.37 |
| size      | 剪贴板尺寸       | string                      | `middle` | `small` `middle` `large` | 1.7.37 |
| style     | 剪贴板样式       | CSSProperties               | -        | -                        | 1.7.37 |
| target    | 剪贴目标         | () => HTMLElement \| string | `-`      | `-`                      | 1.7.37 |
| onError   | 剪贴失败时的回调 | (error: Error) => void      | `-`      | `-`                      | 1.7.37 |
| onSuccess | 剪贴成功时的回调 | (content: string) => void   | `-`      | `-`                      | 1.7.37 |
\n## 示例\n
\n### basic\n
---
title: 复制文本内容
order: 0
---

`content` 属性不为空时，`action` 强制为 `copy`。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Clipboard, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ display: 'flex' }}>
      <Clipboard
        action="cut"
        content={'https://www.kingdee.design/'}
        onSuccess={(content) => {
          Message.success(`复制成功：${content}`)
        }}>
        复制
      </Clipboard>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### callback\n
---
title: 成功与失败的回调
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Clipboard, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoItemStyle = { display: 'flex', justifyContent: 'space-between' }
  const demoTextStyle = { lineHeight: '28px' }

  return (
    <div className="clipboard-target-warpper" style={{ width: '300px' }}>
      <div style={demoItemStyle}>
        <span id="clipboard-success" style={demoTextStyle}>
          这是一个正确的剪贴板
        </span>
        <Clipboard
          target="#clipboard-success"
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}>
          复制
        </Clipboard>
      </div>
      <div style={demoItemStyle}>
        <span id="clipboard-error" style={demoTextStyle}>
          这是一个错误的剪贴板
        </span>
        <Clipboard
          target=".clipboard-error"
          onError={(error) => {
            Message.error(`复制失败：${error}`)
          }}>
          复制
        </Clipboard>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### cut\n
---
title: 剪切元素内容
order: 2
---

用于剪切内容时，应该使用 `target` 属性传递目标元素，或者其 id 、className。

剪切被置为 `readonly` 或 `disabled` 的元素，将会触发错误的回调。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Clipboard, Message, Input, TextArea, ColorPicker, DatePicker } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [inputValue, setInputValue] = React.useState<string>('这是一个输入框的剪切操作')
  const [textAreaValue, setTextAreaValue] = React.useState<string>(
    '这是一个多行文本框的剪切操作\n这是一个多行文本框的剪切操作\n这是一个多行文本框的剪切操作',
  )

  const demoItemStyle = { display: 'flex', justifyContent: 'space-between', marginBottom: '5px' }
  const demoTextStyle = { lineHeight: '28px' }

  return (
    <div className="clipboard-target-warpper" style={{ width: '300px' }}>
      <div style={demoItemStyle}>
        <ColorPicker defaultValue="rgb(0, 204, 255)" className="color-input-to-cut" />
        <Clipboard
          action="cut"
          target=".color-input-to-cut"
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <DatePicker id="date-input-to-cut" defaultValue={new Date('2023-8-8')} disabled />
        <Clipboard
          action="cut"
          target="#date-input-to-cut"
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
          onError={(error) => {
            Message.error(`剪切失败：${error}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <Input
          className="input-to-cut"
          value={inputValue}
          onChange={(event) => {
            setInputValue(event.target.value)
          }}
        />
        <Clipboard
          action="cut"
          target=".input-to-cut"
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <TextArea
          id="textarea-to-cut"
          value={textAreaValue}
          onChange={(event) => {
            setTextAreaValue(event.target.value)
          }}
        />
        <Clipboard
          action="cut"
          target="#textarea-to-cut"
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <p id="p-to-cut" style={demoTextStyle}>
          这是一个行标签的剪切操作
        </p>
        <Clipboard
          action="cut"
          target="#p-to-cut"
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <span id="span-to-cut" style={demoTextStyle}>
          这是一个行内标签的剪切操作
        </span>
        <Clipboard
          action="cut"
          target="#span-to-cut"
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <div id="div-to-cut" style={demoTextStyle}>
          这是一个块标签的剪切操作
        </div>
        <Clipboard
          action="cut"
          target={() => document.getElementById('div-to-cut')}
          onSuccess={(content) => {
            content !== '' ? Message.success(`剪切成功：${content}`) : null
          }}
        />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 禁用状态
order: 3
---

添加 `disabled` 属性即可让剪切板处于不可用状态。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Clipboard, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ display: 'flex' }}>
      <Clipboard
        content={'https://www.kingdee.design/'}
        onSuccess={(content) => {
          Message.success(`复制成功：${content}`)
        }}>
        复制
      </Clipboard>
      <Clipboard
        disabled
        content={'https://www.kingdee.design/'}
        onSuccess={(content) => {
          Message.success(`复制成功：${content}`)
        }}>
        复制
      </Clipboard>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### style\n
---
title: 自定义样式与图标
order: 4
---

通过 `size` 属性设定尺寸，通过 `icon` 属性自定义图标或者不使用图标，通过 `style` 属性自定义样式。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Clipboard, Message, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoItemStyle = { display: 'flex', justifyContent: 'space-between' }

  return (
    <div className="clipboard-target-warpper" style={{ width: '300px' }}>
      <div style={demoItemStyle}>
        <span id="small-clipboard" style={{ lineHeight: '24px' }}>
          这是一个小号的剪贴板
        </span>
        <Clipboard
          size="small"
          target="#small-clipboard"
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <span id="middle-clipboard" style={{ lineHeight: '28px' }}>
          这是一个中号的剪贴板
        </span>
        <Clipboard
          size="middle"
          target="#middle-clipboard"
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <span id="large-clipboard" style={{ lineHeight: '32px' }}>
          这是一个大号的剪贴板
        </span>
        <Clipboard
          size="large"
          target="#large-clipboard"
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <span id="clipboard-style" style={{ lineHeight: '28px' }}>
          这是一个自定义样式的剪贴板
        </span>
        <Clipboard
          target="#clipboard-style"
          style={{ backgroundColor: 'lavender', borderRadius: '5px' }}
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}>
          复制
        </Clipboard>
      </div>
      <div style={demoItemStyle}>
        <span id="clipboard-noicon" style={{ lineHeight: '28px' }}>
          这是一个不带图标的剪贴板
        </span>
        <Clipboard
          target="#clipboard-noicon"
          icon={false}
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}>
          复制
        </Clipboard>
      </div>
      <div style={demoItemStyle}>
        <span id="clipboard-icon" style={{ lineHeight: '28px' }}>
          这是一个自定义图标的剪贴板
        </span>
        <Clipboard
          target="#clipboard-icon"
          icon={<Icon type="copy" />}
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}>
          复制
        </Clipboard>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### target\n
---
title: 复制元素内容
order: 1
---

复制被置为 `disabled` 的元素，将会触发错误的回调。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Clipboard, Message, Input, TextArea, ColorPicker, DatePicker } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoItemStyle = { display: 'flex', justifyContent: 'space-between', marginBottom: '5px' }
  const demoTextStyle = { lineHeight: '28px' }

  return (
    <div className="clipboard-target-warpper" style={{ width: '300px' }}>
      <div style={demoItemStyle}>
        <ColorPicker defaultValue="rgb(0, 204, 255)" className="color-input-to-copy" />
        <Clipboard
          target=".color-input-to-copy"
          onSuccess={(content) => {
            content !== '' ? Message.success(`复制成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <DatePicker id="date-input-to-copy" defaultValue={new Date('2023-8-8')} disabled />
        <Clipboard
          target="#date-input-to-copy"
          onError={(error) => {
            Message.error(`复制失败：${error}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <Input className="input-to-copy" defaultValue="这是一个输入框的复制操作" />
        <Clipboard
          target=".input-to-copy"
          onSuccess={(content) => {
            content !== '' ? Message.success(`复制成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <TextArea
          id="textarea-to-copy"
          defaultValue="这是一个多行文本框的复制操作\n这是一个多行文本框的复制操作\n这是一个多行文本框的复制操作"
        />
        <Clipboard
          target="#textarea-to-copy"
          onSuccess={(content) => {
            content !== '' ? Message.success(`复制成功：${content}`) : null
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <p className="p-to-copy" style={demoTextStyle}>
          这是一个行标签的复制操作
        </p>
        <Clipboard
          target=".p-to-copy"
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <span id="span-to-copy" style={demoTextStyle}>
          这是一个行内标签的复制操作
        </span>
        <Clipboard
          target="#span-to-copy"
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}
        />
      </div>
      <div style={demoItemStyle}>
        <div id="div-to-copy" style={demoTextStyle}>
          这是一个块标签的复制操作
        </div>
        <Clipboard
          target={() => document.getElementById('div-to-copy')}
          onSuccess={(content) => {
            Message.success(`复制成功：${content}`)
          }}
        />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# collapse
---
category: Components
type: 展示
order: 3
title: Collapse
subtitle: 折叠面板
---

折叠面板是一种对内容进行折叠和展开的容器。

## 使用场景

需要对复杂的内容进行分组和隐藏时，保证页面的整洁。

## API

### Collapse

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| accordion | 是否手风琴模式 | boolean | false | true \| false | 1.0.0 |
| activeKey | 当前激活 tab 面板的 key | string[] \| string \| number[] \| number | - | - | 1.0.0 |
| bordered | 是否边框风格折叠面板 | boolean | false | true \| false | 1.0.0 |
| defaultActiveKey | 初始化选中面板的 key | string[] \| string \| number[] \| number | - | - | 1.0.0 |
| expandIcon | 自定义切换图标 | (panelProps) => ReactNode | - | - | 1.0.0 |
| expandIconPosition | 设置切换图标位置 | string | `left` | `left` \| `right` | 1.0.0 |
| onChange           | 切换面板时的回调 | function | - | - | 1.0.0 |

### Collapse.Panel

| 属性     | 说明                           | 类型      | 默认值 | 可选值        | 版本   |
| -------- | ------------------------------ | --------- | ------ | ------------- | ------ |
| disabled | 禁用                           | boolean   | false  | true \| false | 1.0.0 |
| extra    | 自定义渲染每个面板右上角的内容     | ReactNode | -      | -             | 1.0.0 |
| header   | 折叠头内容                     | ReactNode | -      | -             | 1.0.0 |
| key      | 对应 Collapse 的 activeKey     | string \| number | -      | -             | 1.0.0 |
| title    | 对折叠头的描述性短语              | string           | -      | -             | 1.7.26 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-collapse-color-border-strong-2 | --kd-g-color-border-strong-2 | #d9d9d9 |
|  | --kd-c-collapse-header-color-text-primary | --kd-g-color-text-primary | #212121 |
|  | --kd-c-collapse-header-color-text-secondary | --kd-g-color-text-secondary | #666 |
|  | --kd-c-collapse-content-color-text-primary | --kd-g-color-text-primary | #212121 |
|  | --kd-c-collapse-color-disabled | - | raba(178, 178, 178, 1) |
|  | --kd-c-collapse-header-color-background | - | rgba(0, 0, 0, 0) |
|  | --kd-c-collapse-content-color-background | - | rgba(0, 0, 0, 0) |
|  | --kd-c-collapse-header-color-text-hover | - | #666666 |
| font | --kd-c-collapse-header-font-size | - | 16px |
|  | --kd-c-collapse-content-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-collapse-icon-font-size | - | 16px |
| motion | --kd-c-collapse-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-collapse-border-width | - | 1px |
|  | --kd-c-collapse-spacing-margin-right | - | 6px |
|  | --kd-c-collapse-header-spacing-padding | - | 8px 50px 8px 28px |
|  | --kd-c-collapse-content-bordered-spacing-padding | - | 12px |
|  | --kd-c-collapse-content-spacing-padding | - | 0 50px |
\n## 示例\n
\n### accordion\n
---
title: 手风琴模式
order: 1
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapsePanelProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const header1: ICollapsePanelProps['header'] = 'This is the header1'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse accordion ref={collapseRef}>
      <Collapse.Panel header={header1} panelKey="panel_1">
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel header={'This is the header2'} panelKey="panel_2">
        折叠面板内容2
      </Collapse.Panel>
      <Collapse.Panel header={'This is the header3'} panelKey="panel_3">
        折叠面板内容3
      </Collapse.Panel>
      <Collapse.Panel header={'This is the header4'} panelKey="panel_4">
        折叠面板内容4
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### assist\n
---
title: 辅助信息可配置
order: 6
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapsePanelProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const header: ICollapsePanelProps['header'] = '我的行程'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])

  const pStyle = { 'marginLeft': '12px' }

  return (
    <Collapse ref={collapseRef}>
      <Collapse.Panel
        header={header}
        panelKey="panel_1"
        assist={
          <div style={{ cursor: 'pointer', display: 'flex' }}>
            <span style={pStyle}>共计三段行程</span>
            <p style={pStyle}>|</p>
            <span style={pStyle}>
              费用合计： <span style={{ color: '#EE6723' }}>￥236</span>
            </span>
            <p style={pStyle}>|</p>
            <span style={pStyle}>摘要： 费用报销单</span>
          </div>
        }>
        折叠面板内容1
      </Collapse.Panel>
    </Collapse>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 基本使用
order: 0
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapseProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultActiveKey: ICollapseProps['defaultActiveKey'] = ['panel_1']
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse ref={collapseRef} defaultActiveKey={defaultActiveKey}>
      <Collapse.Panel header={'This is the header'} panelKey="panel_1">
        折叠面板内容
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### bordered\n
---
title: 带边框风格折叠面板
order: 2
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapseProps, ICollapsePanelProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const header1: ICollapsePanelProps['header'] = 'This is the header1'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  const collapseStyle = {
    backgroundColor: '#fafafa',
  }

  return (
    <Collapse bordered ref={collapseRef} style={collapseStyle}>
      <Collapse.Panel header={header1} panelKey="panel_1">
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel header={'This is the header2'} panelKey="panel_2">
        折叠面板内容2
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### control\n
---
title: 受控模式
order: 9
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapsePanelProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const header1: ICollapsePanelProps['header'] = 'This is the header1'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  const [activeKey, setActiveKey] = React.useState([])
  const onChange = (val) => {
    console.log('onChange', val)
    setActiveKey(val)
  }
  return (
    <Collapse ref={collapseRef} activeKey={activeKey} onChange={onChange}>
      <Collapse.Panel header={header1} panelKey="panel_1">
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel header={'This is the header2'} panelKey="panel_2">
        折叠面板内容2
      </Collapse.Panel>
      <Collapse.Panel header={'This is the header3'} panelKey="panel_3">
        折叠面板内容3
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-icon\n
---
title: 自定义切换图标
order: 3
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse, Icon } from '@kdcloudjs/kdesign'
import type { ICollapseProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const collapseRef = React.useRef()
  const expandIcon:ICollapseProps['expandIcon'] = () => {
    return <Icon type="arrow-right"></Icon>
  }
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse ref={collapseRef} expandIcon={expandIcon}>
      <Collapse.Panel header="This is the header1" panelKey="panel_1">
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel header="This is the header2" panelKey="panel_2">
        折叠面板内容2
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### default-active\n
---
title: 初始激活
order: 4
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapsePanelProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const header1: ICollapsePanelProps['header'] = 'This is the header1'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse defaultActiveKey={['panel_1', 'panel_2']} ref={collapseRef}>
      <Collapse.Panel header={header1} panelKey="panel_1">
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel header="This is the header2" panelKey="panel_2">
        折叠面板内容2
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 禁用
order: 5
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapseProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultActiveKey: ICollapseProps['defaultActiveKey'] = 'panel_1'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse defaultActiveKey={defaultActiveKey} ref={collapseRef}>
      <Collapse.Panel header="This is the header1" panelKey="panel_1" disabled>
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel header="This is the header2" panelKey="panel_2" disabled>
        折叠面板内容2
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### extra\n
---
title: 自定义面板右上角内容
order: 5
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse, Icon } from '@kdcloudjs/kdesign'
import type { ICollapseProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultActiveKey: ICollapseProps['defaultActiveKey'] = ['panel_1']
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  const handleClick = () => {
    window.alert('Click Setting Icon')
  }
  const buttonStyle = {
    listStyle: 'none',
    border: 'none',
    background: 'none',
    color: '#0E5FD8',
    cursor: 'pointer',
    outline: 'none',
    padding: '0',
    'marginLeft': '24px',
  }
  return (
    <Collapse ref={collapseRef} defaultActiveKey={defaultActiveKey}>
      <Collapse.Panel
        header="为右上角按钮添加样式"
        panelKey="panel_1"
        extra={
          <div style={{ cursor: 'pointer', display: 'flex' }}>
            <button style={buttonStyle}>按钮</button>
            <button style={buttonStyle}>按钮</button>
            <button style={buttonStyle}>按钮</button>
            <button style={buttonStyle}>按钮</button>
          </div>
        }>
        折叠面板内容1
      </Collapse.Panel>
      <Collapse.Panel
        header="为右上角按钮添加点击事件"
        panelKey="panel_2"
        extra={
          <div onClick={handleClick} style={{ cursor: 'pointer' }}>
            <Icon type="setting" style={{ cursor: 'pointer' }} />
          </div>
        }>
        折叠面板内容2
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### header\n
---
title: 折叠头内容
order: 6
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse, Icon } from '@kdcloudjs/kdesign'
import type { ICollapseProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultActiveKey: ICollapseProps['defaultActiveKey'] = ['panel_1']
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse ref={collapseRef} defaultActiveKey={defaultActiveKey}>
      <Collapse.Panel
        panelKey="panel_1"
        header={
          <div style={{ display: 'inline-block', whiteSpace: 'nowrap' }}>
            <p style={{ display: 'inline-block' }}>This is the header</p>
            <Icon type="warning-solid" style={{ color: 'red', marginLeft: '5px' }} />
          </div>
        }>
        折叠面板内容1
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### icon-position\n
---
title: 设置切换图标位置
order: 7
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse, Switch, Icon } from '@kdcloudjs/kdesign'
import type { IconPositionType, ICollapseProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bordered: ICollapseProps['bordered'] = true
  const [expandIconPosition, setExpandIconPosition] = React.useState<IconPositionType>('left')
  const collapseRef = React.useRef()
  const handleOnChange = React.useCallback((value) => {
    const expandIconPosition = value ? 'right' : 'left'
    setExpandIconPosition(expandIconPosition)
  }, [])
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText =
        'display:flex; flex:1; padding-left:20px;padding-right:20px; flex-direction: column;'
  }, [collapseRef.current])
  return (
    <>
      <p>展开按钮靠右</p>
      <br />
      <Switch onChange={handleOnChange} style={{ width: '30px' }} />
      <br />
      <Collapse expandIconPosition={expandIconPosition} ref={collapseRef} bordered={bordered}>
        <Collapse.Panel
          header="This is the header1"
          panelKey="panel_1"
          extra={<Icon type="setting" style={{ cursor: 'pointer' }} />}>
          折叠面板内容1
        </Collapse.Panel>
        <Collapse.Panel
          header="This is the header2"
          panelKey="panel_2"
          extra={<Icon type="setting" style={{ cursor: 'pointer' }} />}>
          折叠面板内容2
        </Collapse.Panel>
      </Collapse>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### nested\n
---
title: 嵌套折叠面板
order: 8
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Collapse } from '@kdcloudjs/kdesign'
import type { ICollapsePanelProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const header1: ICollapsePanelProps['header'] = '嵌套面板1'
  const collapseRef = React.useRef()
  React.useEffect(() => {
    if (collapseRef.current)
      collapseRef.current.parentNode.style.cssText = 'display:flex; flex:1; padding-left:20px;padding-right:20px;'
  }, [collapseRef.current])
  return (
    <Collapse expandIconPosition="left" ref={collapseRef} bordered>
      <Collapse.Panel header="折叠面板1" panelKey="panel_1">
        <Collapse expandIconPosition="left" bordered>
          <Collapse.Panel header={header1} panelKey="panel_1_1">
            嵌套面板内容1
          </Collapse.Panel>
          <Collapse.Panel header="嵌套面板2" panelKey="panel_1_2">
            嵌套面板内容2
          </Collapse.Panel>
        </Collapse>
      </Collapse.Panel>
      <Collapse.Panel header="折叠面板2" panelKey="panel_2">
        折叠面板内容1
      </Collapse.Panel>
    </Collapse>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# color-picker
---
category: Components
type: 表单
title: ColorPicker
subtitle: 颜色选择器
---

颜色选择器是一种允许用户选择色块或输入颜色色值的文本区域

## 使用场景

• 当用户需要设置对象颜色时

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| borderType | color-picker 输入框类型 | `underline` \| `bordered` | `bordered` | 1.7.0 |
| className | color-picker 输入框类名 | string | - | 1.7.0 |
| defaultOpen | 颜色面板展开配置 | boolean | false | 1.7.0 |
| defaultValue | 设置输入框的默认值，可以是十六进制、RGB 、HSB 、HSL 或者颜色英文名称 | string | - | 1.7.0 |
| disabled | 输入框禁用状态 | boolean | `false` | `true` `false` | 1.8.22 |
| format | 限制颜色选择器的输出格式，必须是 HEX、RGB 、HSB 、HSL 中的一种 | `HEX` \| `RGB` \| `HSB` \| `HSL` | `HEX` | 1.8.16 |
| functionalColor | 设置功能色色值，可以是十六进制、RGB 、HSB 、HSL 或者颜色英文名称 | string | - | 1.7.0 |
| functionalColorName | 设置功能色的名称 | string | #themeColor | 1.7.0 |
| historicalColor | 用户自定义的最近使用颜色，数组中支持十六进制、RGB 、HSB 、HSL 或者颜色英文名称，同时支持透明度，如:\['blue', '#0000FF', '#0000FFEE', 'RGB(0,0,255)', 'RGBA(0,0,200,0.5)', 'HSL(240,100%,50%)', 'HSLA(240,100%,50%,0.5)', 'HSB(240,100%,100%)', 'HSBA(240,100%,100%,0.5)'\] | string[] | - | 1.8.16 |
| panelFormatConfig | 配置颜色面板下拉颜色格式选项，**注意：default 的值必须是 show 中存在的值** | {show:('HEX' \| 'RGB' \| 'HSB' \| 'HSL')[], default:'HEX' \| 'RGB' \| 'HSB' \| 'HSL'} | { show: \['HEX', 'HSB', 'RGB', 'HSL'\], default: 'HEX' } | 1.8.16 |
| placeholder | 输入框内容为空时的输入提示 | string | # | 1.7.0 |
| popperClassName | 颜色选择面板的类名 | string | # | 1.8.21 |
| presetColor | 用户自定义的预设颜色，数组中支持十六进制、RGB 、HSB 、HSL 或者颜色英文名称，同时支持透明度，如:\['blue', '#0000FF', '#0000FFEE', 'RGB(0,0,255)', 'RGBA(0,0,200,0.5)', 'HSL(240,100%,50%)', 'HSLA(240,100%,50%,0.5)', 'HSB(240,100%,100%)', 'HSBA(240,100%,100%,0.5)'\] | string[] | - | 1.8.16 |
| pure | 纯色块模式 | boolean | false | 1.8.16 |
| switchName | 设置功能色开关的名称，**注意：如自定义的名称需支持国际化需要提供 internationalName** | { name: string; internationalName?: string } | { name: '跟随主题色'; internationalName:'followFunctionalColor' } | 1.7.0 |
| style | color-picker 输入框样式 | React.CSSProperties | - | 1.7.0 |
| showSwitch | 是否展示跟随功能色开关，**注意：设置了功能色才能显示跟随功能色开关** | boolean | false | 1.7.0 |
| showClear | 是否显示无颜色填充按钮 | boolean | true | 1.8.16 |
| showColorTransfer | 是否展示颜色格式转换下拉框及透明度输入框 | boolean | true | 1.7.0 |  |
| showPresetColor | 是否展示预设颜色 | boolean | true | 1.7.0 |
| showColorPickerBox | 是否展示拾色容器 | { showBox?: boolean; showHue?: boolean; showOpacity?: boolean } | { showBox: false, showHue: false, showOpacity: false } | 1.7.0 |
| suffixIcon | color-picker 输入框右侧图标(其中 rgbColor 为 RGB 格式的字符串，可以同步颜色选择面板的透明度) | (rgbColor: string) => React.ReactNode | - | 1.7.0 |
| scrollHidden | 滚动时浮层是否可关闭 | boolean | false | 1.8.22 |
| prefixIcon | color-picker 输入框左侧图标(其中 rgbColor 为 RGB 格式的字符串，可以同步颜色选择面板的透明度) | (rgbColor: string) => React.ReactNode | - | 1.8.16 |
| value | 设置输入框的值，可以是十六进制、RGB 、HSB 、HSL 或者颜色英文名称 | string | - | 1.7.0 |
| visible | 手动控制面板显隐 | boolean | - | 1.7.35 |
| onChange | 输入框颜色值发生变化时触发的回调函数 | (inputValue: string, colorObj:{type: `HEX` \| `HSB` \| `RGB` \| `HSL`, value: string}) => void | - | 1.7.0 |
| onVisibleChange | 面板显隐的回调 | (visible: boolean) => void | - | 1.7.35 |

## ColorPickerInstance

| 属性 | 说明       | 类型           | 版本   |
| ---- | ---------- | -------------- | ------ |
| dom  | 输入框容器 | HTMLDivElement | 1.8.22 |

## Design Token

| 分类    | 组件 token                                                 | 全局 token              | 默认值             |
| ------- | ---------------------------------------------------------- | ----------------------- | ------------------ |
| color   | --kd-c-color-picker-panel-option-color-background-selected | --kd-g-color-theme-3    | rgb(227, 238, 255) |
| font    | --kd-c-color-picker-input-font-size                        | --kd-g-font-size-middle | 14px               |
|         | --kd-c-color-picker-panel-select-font-size                 | --kd-g-font-size-middle | 14px               |
|         | --kd-c-color-picker-panel-alpha-font-size                  | --kd-g-font-size-middle | 14px               |
| sizing  | --kd-c-color-picker-input-sizing-width                     | -                       | 230px              |
|         | --kd-c-color-picker-input-sizing-height                    | -                       | 28px               |
|         | --kd-c-color-picker-input-prefix-sizing-width              | -                       | 16px               |
|         | --kd-c-color-picker-input-prefix-line-sizing-width         | -                       | 1px                |
|         | --kd-c-color-picker-input-prefix-line-sizing-height        | -                       | 22.6px             |
|         | --kd-c-color-picker-input-prefix-sizing-height             | -                       | 16px               |
|         | --kd-c-color-picker-panel-sizing-width                     | -                       | 304px              |
|         | --kd-c-color-picker-panel-select-sizing-width              | -                       | 212px              |
|         | --kd-c-color-picker-panel-select-sizing-height             | -                       | 28px               |
|         | --kd-c-color-picker-panel-preset-sizing-width              | -                       | 16px               |
|         | --kd-c-color-picker-panel-preset-sizing-height             | -                       | 16px               |
|         | --kd-c-color-picker-panel-historical-sizing-width          | -                       | 16px               |
|         | --kd-c-color-picker-panel-historical-sizing-height         | -                       | 16px               |
| z-index | --kd-c-color-picker-panel-z-index                          | --kd-g-z-index-popper   | 1050               |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

基本颜色选择器（注：IE 不支持 HEXA 格式的颜色值）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return <ColorPicker onChange={onChange} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-alpha\n
---
title: 透明度输入框可配置
order: 12
---

我们提供透明度输入的配置能力，可通过 showAlphaInput 控制透明度输入框的显隐

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return (
    <>
      <ColorPicker onChange={onChange} />
      <br />
      <ColorPicker onChange={onChange} showAlphaInput={false} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-border-type\n
---
title: 输入框类型
order: 1
---

我们提供下边框、全边框两种边框类型的输入框，配置属性 borderType 即可在这两种类型间切换

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return (
    <>
      <ColorPicker onChange={onChange} borderType="underline" />
      <br />
      <ColorPicker onChange={onChange} borderType="bordered" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-container\n
---
title: 配置拾色容器
order: 7
---

可配置属性 showColorPickerBox 控制拾色容器的显隐

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return (
    <>
      <ColorPicker onChange={onChange} showColorPickerBox={{ showBox: true, showHue: true, showOpacity: true }} />
      <br />
      <ColorPicker onChange={onChange} showColorPickerBox={{ showBox: false, showHue: true, showOpacity: true }} />
      <br />
      <ColorPicker onChange={onChange} showColorPickerBox={{ showBox: true, showHue: false, showOpacity: false }} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-controlled\n
---
title: 颜色值联动受控
order: 10
---

受控组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker, Button } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [color, setColor] = React.useState<string>('#FF0000')

  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('inputValue', inputValue)
    setColor(inputValue)
  }

  const handleClick = () => {
    setColor('green')
  }

  return (
    <>
      <Button style={{ marginBottom: '20px' }} onClick={handleClick}>
        改变颜色
      </Button>
      <ColorPicker onChange={onChange} value={color} showSwitch functionalColor="#0000FF" showColorPickerBox />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

受控
\n### color-picker-default-value\n
---
title: 设置默认值
order: 8
---

可配置属性 defaultValue 设置颜色面板的默认值

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return <ColorPicker onChange={onChange} defaultValue="#FF0000" />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-format\n
---
title: 输出颜色格式可配置
order: 13
---

可以通过 format 属性对输出的颜色格式进行限制

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return (
    <>
      <ColorPicker onChange={onChange} format="HEX" />
      <br />
      <ColorPicker onChange={onChange} format="RGB" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-function-color\n
---
title: 配置功能色
order: 5
---

可配置属性 functionalColor 自定义功能色，并通过跟随功能色开关进行切换

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return (
    <>
      <ColorPicker onChange={onChange} functionalColor={'RGB(55, 92, 202)'} showSwitch={true} />
      <br />
      <ColorPicker
        onChange={onChange}
        functionalColor={'RGB(55, 92, 202)'}
        showSwitch={true}
        functionalColorName="#lightColor"
        switchName={{ name: '跟随明亮色' }}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-historical-color\n
---
title: 面板最近使用颜色可配置
order: 15
---

可以通过 historicalColor 属性在颜色面板中进行最近使用颜色的配置，最近颜色支持透明度

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  const historicalColor = [
    'blue',
    '#0000FF',
    '#0000FFEE',
    'RGB(0,0,255)',
    'RGBA(0,0,200,0.5)',
    'HSL(240,100%,50%)',
    'HSLA(240,100%,50%,0.5)',
    'HSB(240,100%,100%)',
    'HSBA(240,100%,100%,0.5)',
  ]

  return <ColorPicker onChange={onChange} format="HEX" historicalColor={historicalColor} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-linked-controlled\n
---
title: 颜色值受控
order: 9
---

受控组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker, Button } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [color, setColor] = React.useState<string>('#FF0000')
  const functionalColor: IColorPickerProps['functionalColor'] = '#0000FF'
  const handleClick = () => {
    setColor('blue')
  }

  return (
    <>
      <Button style={{ marginBottom: '20px' }} onClick={handleClick}>
        改变颜色
      </Button>
      <ColorPicker value={color} showSwitch functionalColor={functionalColor} showColorPickerBox />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-open-panel\n
---
title: 面板默认展开
order: 2
---

可配置属性 defaultOpen 控制颜色面板的初始状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }
  return <ColorPicker onChange={onChange} defaultOpen={true} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-panel-color-format-config\n
---
title: 面板可显示颜色类型可配置
order: 14
---

可以通过 panelFormatConfig 属性对颜色面板中的默认颜色格式以及供选择的颜色格式进行配置

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  const config1 = { show: ['HEX', 'RGB'], default: 'RGB' }
  const config2 = { show: ['HEX', 'RGB', 'HSB'], default: 'HEX' }

  return (
    <>
      <ColorPicker onChange={onChange} format="HEX" panelFormatConfig={config1} />
      <br />
      <ColorPicker onChange={onChange} format="RGB" panelFormatConfig={config2} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-panel-show-controlled\n
---
title: 面板受控显示
order: 3
---

受控组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker, Button } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)

  const handleClick = () => {
    setVisible(!visible)
  }

  const handleVisibleChange:IColorPickerProps['handleVisibleChange'] = (vis) => {
    console.log(vis)
  }

  return (
    <>
      <Button style={{ marginBottom: '20px' }} onClick={handleClick}>
        切换面板
      </Button>
      <ColorPicker visible={visible} onVisibleChange={handleVisibleChange} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

受控
\n### color-picker-preset-color\n
---
title: 系统预设颜色
order: 6
---

可配置属性 presetColor 自定义预设颜色，并通过 showPresetColor 属性控制预设颜色容器的显隐

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const colorArr: IColorPickerProps['presetColor'] = [
    'blue',
    '#0000FF',
    '#0000FFEE',
    'RGB(0,0,255)',
    'RGBA(0,0,200,0.5)',
    'HSL(240,100%,50%)',
    'HSLA(240,100%,50%,0.5)',
    'HSB(240,100%,100%)',
    'HSBA(240,100%,100%,0.5)',
  ]
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return <ColorPicker onChange={onChange} showPresetColor={true} presetColor={colorArr} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-pure\n
---
title: 纯色块
order: 11
---

我们提供纯色块模式，配置属性 pure 即可开启，纯色块模式下 borderType 属性失效

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return <ColorPicker onChange={onChange} pure />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-scroll-hidden\n
---
title: 滚动时面板关闭可配置
order: 16
---

我们提供滚动时面板关闭的配置能力，可通过 scrollHidden 控制颜色面板在滚动时是否自动收起

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return <ColorPicker onChange={onChange} scrollHidden />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color-picker-suffix-prefix\n
---
title: 颜色展示色块样式
order: 4
---

可配置属性 prefixIcon、suffixIcon 自定义输入框内颜色展示色块样式及位置

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { ColorPicker, Icon } from '@kdcloudjs/kdesign'
import type { IColorPickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const homeIcon: IColorPickerProps['prefixIcon'] = (rgbColor) => {
    return (
      <>
        <Icon type="font-background-solid" style={{ fontSize: '18px', marginTop: '-4px', height: '18px' }} />
        <div
          style={{
            height: '2px',
            width: '15px',
            backgroundColor: rgbColor,
            marginBottom: '5px',
            border: '1px solid',
          }}
        />
      </>
    )
  }

  const onChange: IColorPickerProps['onChange'] = (inputValue: string) => {
    console.log('color', inputValue)
  }

  return (
    <>
      <ColorPicker onChange={onChange} />
      <br />
      <ColorPicker onChange={onChange} prefixIcon={homeIcon} />
      <br />
      <ColorPicker onChange={onChange} prefixIcon={() => null} suffixIcon={(_, dom) => dom} />
      <br />
      <ColorPicker onChange={onChange} prefixIcon={() => null} suffixIcon={homeIcon} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# config-provider
# date-picker
---
category: Components
type: 表单
order: 4
title: DatePicker
subtitle: 日期选择器
---

日期选择器是一种选择日期的控件。

## 使用场景

需要选择日期时。

## API

| 属性                | 说明                       | 类型                               | 默认值                 | 可选值 | 版本     |
|-------------------|--------------------------|----------------------------------|---------------------| --- |--------|
| allowClear        | 是否显示清除按钮                 | `boolean`                        | true                |  | 1.0.0  |
| autoFocus         | 自动获取焦点                   | `boolean`                        | false               |  | 1.0.0  |
| borderType        | 边框类型                     | `string`                         | `underline`         | `underline` `bordered` `none` | 1.0.0  |
| className         | 选择器 className            | `string`                         |                     |  | 1.0.0  |
| clearIcon         | 自定义的清除图标                 | `ReactNode`                      |                     |  | 1.0.0  |
| defaultOpen       | 默认弹层展开                   | `boolean`                        | false               |  | 1.0.0  |
| disabled          | 禁用                       | `boolean`                        | false               |  | 1.0.0  |
| disabledDate      | 不可选择的日期                  | `(date: DateType, info?: { panelType?: 'month' | 'quarter' | 'year' ;range?: 'start' | 'end' }) => boolean` |                     |  | 1.7.68  |
| dropdownClassName | 日历面板 className           | `string`                         |                     |  | 1.0.0  |
| format            | 展示的日期格式                  | `string`                         |                     |  | 1.0.0  |
| inputReadOnly     | 输入框只读                    | `boolean`                        | false               |  | 1.0.0  |
| open              | 控制弹层展开                   | `boolean`                        | false               |  | 1.0.0  |
| picker            | 按钮类型                     | `PickerMode`                     | `date`              | `time` \| `date` \| `week` \| `month` \| `quarter` \| `year` | 1.0.0  |
| placeholder       | 输入框提示文字                  | `string                          | [string, string]`   |  |        | 1.0.0 |
| popupStyle        | 日历面板样式                   | `CSSProperties`                  | {}                  |  | 1.0.0  |
| popupRef          | 日历面板ref                  | `Ref`                            | -                   |  | 1.0.0  |
| size              | 控件大小                     | `string`                         | `middle`            | `small` `middle` `large` | 1.0.0  |
| style             | 选择器样式                    | `CSSProperties`                  | {}                  |  | 1.0.0  |
| suffixIcon        | 自定义的选择框后缀图标              | `ReactNode`                      |                     |  | 1.0.0  |
| onOk              | 点击确定按钮的回调                | `() => void`                     |                     |  | 1.0.0  |
| onOpenChange      | 弹出日历和关闭日历的回调             | `(open) => void`                 |                     |  | 1.0.0  |
| onPanelChange     | 日历面板切换的回调                | `(value, mode) => void`          |                     |  | 1.0.0  |
| getPopupContainer | 日历面板浮层渲染父节点，默认渲染到 body 上 | function(locatorNode)            | () => document.body |  | 1.6.10 |
| cellRender | 自定义单元格的内容 | (current: DateType \| number, info: { <br>originNode: ReactElement<br>date?: DateType<br>panelType: 'time' \| 'date' \| 'week' \| 'month' \| 'quarter' \| 'year'<br>range?: 'start' \| 'end'<br>subType?: 'hour' \| 'minute' \| 'second' \| '12Hours' }) => React.ReactNode |  |  | 1.7.40 |

### DatePicker

| 属性               | 说明                   | 类型                                     | 默认值 | 可选值 | 版本   |
| ------------------ | ---------------------- | ---------------------------------------- | ------ | ------ | ------ |
| defaultPickerValue | 默认面板日期           | `Date`                                   |        |        | 1.0.0 |
| defaultValue       | 默认日期               | `Date`                                   |        |        | 1.0.0 |
| renderExtraFooter  | 在面板中添加额外的页脚 | `(mode) => React.ReactNode`              |        |        | 1.0.0 |
| value              | 日期                   | `Date`                                   |        |        | 1.0.0 |
| onChange           | 时间发生变化的回调     | `(date: Date, dateString: string)=>void` |        |        | 1.0.0 |

### DatePicker[picker=date]

| 属性           | 说明             | 类型      | 默认值       | 可选值         | 版本   |
| -------------- | ---------------- | --------- | ------------ | -------------- | ------ |
| format         | 日期格式         | `string`  | `YYYY-MM-DD` |                | 1.0.0 |
| showTime       | 日期时间选择功能 | `Object   | boolean`     | `picker[time]` |        | 1.0.0 |
| showToday      | 展示“今天”按钮   | `boolean` | false        |                | 1.0.0 |
| showWeekNumber | 展示周数         | `boolean` | false        |                | 1.0.0 |
| showWeeksTitle | 展示周           | `boolean` | true         |                | 1.0.0 |

### DatePicker[picker=week]

| 属性           | 说明     | 类型      | 默认值    | 可选值 | 版本   |
| -------------- | -------- | --------- | --------- | ------ | ------ |
| format         | 日期格式 | `string`  | `gggg-wo` |        | 1.0.0 |
| showWeekNumber | 展示周数 | `boolean` | false     |        | 1.0.0 |
| showWeeksTitle | 展示周   | `boolean` | true      |        | 1.0.0 |

### DatePicker[picker=month]

| 属性   | 说明     | 类型     | 默认值    | 可选值 | 版本   |
| ------ | -------- | -------- | --------- | ------ | ------ |
| format | 日期格式 | `string` | `YYYY-MM` |        | 1.0.0 |

### DatePicker[picker=quarter]

| 属性   | 说明     | 类型     | 默认值     | 可选值 | 版本   |
| ------ | -------- | -------- | ---------- | ------ | ------ |
| format | 日期格式 | `string` | `YYYY-QQQ` |        | 1.0.0 |

### DatePicker[picker=year]

| 属性   | 说明     | 类型     | 默认值 | 可选值 | 版本   |
| ------ | -------- | -------- | ------ | ------ | ------ |
| format | 日期格式 | `string` | `YYYY` |        | 1.0.0 |

### DatePicker[picker=time]

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| disabledHours | 禁止选择部分小时选项 | `() => number[]` |  |  | 1.0.0 |
| disabledMinutes | 禁止选择部分分钟选项 | `(selectedHour: number) => number[]` |  |  | 1.0.0 |
| disabledSeconds | 禁止选择部分秒选项 | `(selectedHour: number, selectedMinute: number) => number[]` |  |  | 1.0.0 |
| format | 日期格式 | `string` | `HH:mm:ss` |  | 1.0.0 |
| hourStep | 小时选项间隔 | `number` | `1` |  | 1.0.0 |
| minuteStep | 分钟选项间隔 | `number` | `1` |  | 1.0.0 |
| secondStep | 秒选项间隔 | `number` | `1` |  | 1.0.0 |
| showNow | 展示“此刻”按钮 | `boolean` | false |  | 1.0.0 |
| use12Hours | 使用 12 小时制，为 true 时 format 默认为 h:mm:ss a | `boolean` | false |  | 1.0.0 |

### RangePicker

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| allowEmpty | 允许部分选择 | `[boolean, boolean]` | `YYYY` |  | 1.0.0 |
| defaultPickerValue | 默认面板日期 | `[Date, Date]` |  |  | 1.0.0 |
| defaultValue | 默认日期 | `[Date, Date]` |  |  | 1.0.0 |
| disabled | 禁用 | `[boolean, boolean]` |  |  | 1.0.0 |
| separator | 分隔符 | `React.ReactNode\|string` |  |  | 1.0.0 |
| onChange | 待选日期发生变化的回调 | `(dates: [Date, Date], dateStrings: [string, string]) => void` |  |  | 1.0.0 |

### RangePicker[picker=time]

| 属性  | 说明                 | 类型      | 默认值 | 可选值 | 版本   |
| ----- | -------------------- | --------- | ------ | ------ | ------ |
| order | 始末时间是否自动排序 | `boolean` | true   |        | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-date-picker-color-background-checked | --kd-g-color-theme | #5582f3 |
|  | --kd-c-date-picker-wrapper-color-background | --kd-g-color-background | #fff |
|  | --kd-c-date-picker-input-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-date-picker-input-color-placeholder | - | #f2f2f2 |
|  | --kd-c-date-picker-input-underline-color | - | #999 |
|  | --kd-c-date-picker-input-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-date-picker-input-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-date-picker-input-color-background | --kd-g-color-white | #fff |
|  | --kd-c-date-picker-input-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-date-picker-input-color-focused | --kd-g-color-text-primary | #212121 |
|  | --kd-c-date-picker-icon-color | - | #d9d9d9 |
|  | --kd-c-date-picker-icon-color-hover | - | #999 |
|  | --kd-c-date-picker-clear-color-background | --kd-g-color-background | #fff |
|  | --kd-c-date-picker-clear-color-background-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-date-picker-clear-color-background-focused | --kd-g-color-theme | #5582f3 |
|  | --kd-c-date-picker-container-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-date-picker-container-color-border | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-date-picker-container-color-background | --kd-g-color-background-2 | #f2f2f2 |
|  | --kd-c-date-picker-footer-color-background | --kd-g-color-background | #fff |
|  | --kd-c-date-picker-bar-color-bg-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-date-picker-square-item-color-selected | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-date-picker-range-item-color-bg | --kd-g-color-theme-1 | rgb(242, 248, 255) |
| font | --kd-c-date-picker-container-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-date-picker-panel-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-date-picker-small-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-date-picker-middle-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-date-picker-large-font-size | --kd-g-font-size-large | 16px |
| radius | --kd-c-date-picker-input-radius-border | --kd-g-radius-border | 2px |
|  | --kd-c-date-picker-panel-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-date-picker-sizing-width | - | 230px |
|  | --kd-c-date-picker-large-sizing-height | - | 36px |
|  | --kd-c-date-picker-middle-sizing-height | - | 30px |
|  | --kd-c-date-picker-small-sizing-height | - | 20px |
|  | --kd-c-date-picker-panel-header-sizing-height | - | 36px |
| spacing | --kd-c-date-picker-small-spacing-padding-vertical | - | 4px |
|  | --kd-c-date-picker-small-spacing-padding-horizontal | - | 9px |
|  | --kd-c-date-picker-middle-spacing-padding-vertical | - | 5px |
|  | --kd-c-date-picker-middle-spacing-padding-horizontal | - | 9px |
|  | --kd-c-date-picker-large-spacing-padding-vertical | - | 8px |
|  | --kd-c-date-picker-large-spacing-padding-horizontal | - | 9px |
|  | --kd-c-date-picker-suffix-spacing-margin-left | - | 10px |
| z-index | --kd-c-date-picker-panel-z-index | --kd-g-z-index-popper | 1050 |
\n## 示例\n
\n### basic\n
---
title: 日期选择类型
order: 0
---

日期选择五种风格：日期选择、周选择、月份选择、季度选择、年份选择

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const underline: IDatePickerProps['borderType'] = 'underline'

  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="week" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="month" borderType={underline} />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="quarter" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="year" />
      </div>
      <div style={demoStyle}>
        <DatePicker disabled />
      </div>
      <div style={demoStyle}>
        <DatePicker borderType="none" disabled />
      </div>
      <div style={demoStyle}>
        <DatePicker borderType="underline" disabled />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### cellRender\n
---
title: 自定义单元格的内容
order: 14
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker, RangePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps, IRangePickerProps } from '@kdcloudjs/kdesign'
import { isWeekend } from 'date-fns'

function Demo() {
  const TEST_DAY: IDatePickerProps['defaultValue'] = new Date('2023-01-02 00:00:00')
  const TEST_RANGE_DAY: IRangePickerProps['defaultValue'] = [TEST_DAY, TEST_DAY]

  const cellRender = (current, { originNode, panelType, subType, range, date }) => {
    let flag = false
    if (panelType === 'date') {
      flag = isWeekend(date)
    } else {
      flag = subType === 'hour' && current < 2 && range === 'start'
    }

    return flag ? React.cloneElement(originNode, { className: `${originNode.props.className} flag` }) : originNode
  }

  return (
    <div>
      <div className="demo-range-picker">
        <DatePicker defaultValue={TEST_DAY} cellRender={cellRender} />
      </div>
      <div className="demo-range-picker">
        <RangePicker defaultValue={TEST_RANGE_DAY} picker="time" cellRender={cellRender} />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-range-picker {
  width: 150px;
  margin: 10px 0;
}
.flag {
  position: relative;
}
.flag::after {
  position: absolute;
  width: 6px;
  height: 6px;
  border-radius: 6px;
  background: orange;
  content: '';
  bottom: 0;
  left: calc(50% - 3px);
}
```
\n### date-format\n
---
title: 日期格式
order: 2
---

日期格式 `format`

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const TEST_DAY: IDatePickerProps['defaultValue'] = new Date()

  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker defaultValue={TEST_DAY} format="yyyy/MM/dd" />
      </div>
      <div style={demoStyle}>
        <DatePicker defaultValue={TEST_DAY} format="dd/MM/yyyy" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="week" defaultValue={TEST_DAY} format="yyyy/wo" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="week" defaultValue={TEST_DAY} format="yyyy/ww" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="month" defaultValue={TEST_DAY} format="yyyy/MM" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="month" defaultValue={TEST_DAY} format="yyyy/MMM" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="quarter" defaultValue={TEST_DAY} format="yyyy/QQ" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="quarter" defaultValue={TEST_DAY} format="yyyy/QQQ" />
      </div>
      <div style={demoStyle}>
        <DatePicker picker="year" defaultValue={TEST_DAY} format="yyyy" />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### date-time\n
---
title: 日期时间面板
order: 4
---

日期时间面板 `showTime`

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker, RangePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const disabledHours: IDatePickerProps['disabledHours'] = () => [
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
  ]

  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker defaultValue={new Date()} showTime />
      </div>
      <div style={demoStyle}>
        <DatePicker
          showTime
          use12Hours
          disabledHours={disabledHours}
          disabledMinutes={() => [0, 1, 2, 3, 4]}
          disabledSeconds={() => [18, 19, 20]}
        />
      </div>
      <div style={demoStyle}>
        <RangePicker showTime />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disable\n
---
title: 日期选择器日期禁用
order: 3
---

日期选择器的日期禁用，可通过 `disabledDate` 控制，需要注意的是， `disabledDate` 只能禁用日期，禁用时间需要使用 `disabledHours`、`disabledMinutes`、`disabledSeconds`

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const disabledDate: IDatePickerProps['disabledDate'] = (date, info) => {
    const disDate = new Date('2020-12-28')
    if (info && info.panelType === 'year') {
      return date && date.getFullYear() < disDate.getFullYear()
    }
    if (info && info.panelType === 'month') {
      return date && date.getMonth() < disDate.getMonth()
    }
    return date && date < disDate
  }
  const disabledDate1 = (date) => {
    return date && date < new Date('2020-10-25')
  }
  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker disabledDate={disabledDate} defaultValue={new Date('2021-01-29')} />
      </div>
      <div style={demoStyle}>
        <DatePicker disabledDate={disabledDate1} picker="week" defaultValue={new Date('2020-12-25')} />
      </div>
      <div style={demoStyle}>
        <DatePicker disabledDate={disabledDate1} picker="month" defaultValue={new Date('2020-8-26')} />
      </div>
      <div style={demoStyle}>
        <DatePicker disabledDate={disabledDate1} picker="quarter" defaultValue={new Date('2020-1-26')} />
      </div>
      <div style={demoStyle}>
        <DatePicker disabledDate={disabledDate1} picker="year" defaultValue={new Date('2020-1-26')} />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled-time\n
---
title: 时间选择器时间禁用
order: 9
---

时间选择器时间禁用 `disabledHours`、`disabledMinutes`、`disabledSeconds`

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const disableHours: IDatePickerProps['disabledHours'] = () => [
    0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21,
  ]

  return (
    <div style={{ width: '150px' }}>
      <div>
        <DatePicker picker="time" />
      </div>
      <div>
        <DatePicker picker="time" disabledHours={() => [0, 1, 2, 3]} />
      </div>
      <div>
        <DatePicker picker="time" disabledHours={disableHours} />
      </div>
      <div>
        <DatePicker
          picker="time"
          use12Hours
          disabledHours={() => [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]}
          disabledMinutes={() => [0, 1, 2, 3, 4]}
          disabledSeconds={() => [18, 19, 20]}
        />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### footer\n
---
title: 日期选择器 footer
order: 5
---

showToday、showNow、showTime

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const disabledDate: IDatePickerProps['disabledDate'] = () => true
  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker showToday disabledDate={disabledDate} />
      </div>
      <div style={demoStyle}>
        <DatePicker showToday showTime />
      </div>
      <div style={demoStyle}>
        <DatePicker showToday showNow />
      </div>
      <div style={demoStyle}>
        <DatePicker showNow />
      </div>
      <div style={demoStyle}>
        <DatePicker showNow showToday showTime />
      </div>
      <div style={demoStyle}>
        <DatePicker showNow showTime />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### format\n
---
title: 格式化
order: 12
---

可使用`format`属性进行输出格式化，配置参考 [date-fns.js](https://date-fns.org/)

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { RangePicker } from '@kdcloudjs/kdesign'
import type { IRangePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const format: IRangePickerProps['format'] = 'YYYY_MM_DD'
  return (
    <div>
      <div className="demo-range-picker">
        <RangePicker format={format} />
      </div>
      <div className="demo-range-picker">
        <div className="demo-range-picker">
          <RangePicker
            locale={{ month: '期' }}
            format={'YYYY年MM期'}
            placeholder={['开始期数', '结束期数']}
            picker="month"
          />
        </div>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-range-picker {
  width: 150px;
  margin: 10px 0;
}
```
\n### locale\n
---
title: 国际化
order: 11
---

可使用`locale`属性进行国际化配置，仅作用于单个组件。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { RangePicker } from '@kdcloudjs/kdesign'
import type { IRangePickerProps } from '@kdcloudjs/kdesign'

const Demo = () => {
  const baseLocale: IRangePickerProps['locale'] = {
    placeholder: '请选择日期',
    yearPlaceholder: '请选择年份',
    quarterPlaceholder: '请选择季度',
    monthPlaceholder: '请选择月份',
    weekPlaceholder: '请选择周',
    timePlaceholder: '请选择时间',
    now: '此刻',
    confrim: '确定',
    today: '今天',
    month: '月',
    year: '年',
    weekTitle: ['日', '一', '二', '三', '四', '五', '六'],
    monthTitle: ['1月', '2月', '3月', '4月', '5月', '6月', '7月', '8月', '9月', '10月', '11月', '12月'],
    rangePlaceholder: ['开始日期', '结束日期'],
    rangeYearPlaceholder: ['开始年份', '结束年份'],
    rangeMonthPlaceholder: ['开始月份', '结束月份'],
    rangeWeekPlaceholder: ['开始周', '结束周'],
    rangeQuarterPlaceholder: ['开始季度', '结束季度'],
    rangeTimePlaceholder: ['开始时间', '结束时间'],
    monthBeforeYear: false,
  }

  return (
    <div>
      <div className="demo-range-picker">
        <RangePicker locale={baseLocale} />
      </div>
      <div className="demo-range-picker">
        <div className="demo-range-picker">
          <RangePicker
            locale={{
              monthTitle: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
              weekTitle: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'],
              year: '',
            }}
            placeholder={['Begin Date', 'End Date']}
          />
        </div>
      </div>
      <div className="demo-range-picker">
        <div className="demo-range-picker">
          <RangePicker locale={{ month: '期' }} placeholder={['开始期数', '结束期数']} picker="month" />
        </div>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-range-picker {
  width: 150px;
  margin: 10px 0;
}
```
\n### range-basic\n
---
title: 日期范围选择类型
order: 5
---

日期范围选择五种风格：日期范围选择、周范围选择、月份范围选择、季度范围选择、年份范围选择

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { RangePicker } from '@kdcloudjs/kdesign'
import type { IRangePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const week: IRangePickerProps['picker'] = 'week'
  return (
    <div style={{ width: '250px' }}>
      <div>
        <RangePicker />
      </div>
      <div>
        <RangePicker picker={week} />
      </div>
      <div>
        <RangePicker picker="month" />
      </div>
      <div>
        <RangePicker picker="quarter" />
      </div>
      <div>
        <RangePicker picker="year" />
      </div>
      <div>
        <RangePicker showTime />
      </div>
      <div>
        <RangePicker picker="time" />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### range-disabled\n
---
title: 日期范围选择器日期禁用
order: 6
---

日期范围选择器的日期禁用，可通过 `disabledDate` 控制，需要注意的是， `disabledDate` 只能禁用日期，禁用时间需要使用 `disabledHours`、`disabledMinutes`、`disabledSeconds`

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { RangePicker } from '@kdcloudjs/kdesign'
import type { IRangePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const disabledDate: IRangePickerProps['disabledDate'] = (date) => {
    return date && date < new Date('2021-01-28')
  }

  return (
    <div style={{ width: '250px' }}>
      <div>
        <RangePicker disabledDate={disabledDate} defaultValue={[new Date('2021-1-25'), null]} />
      </div>
      <div>
        <RangePicker picker="week" disabledDate={disabledDate} defaultValue={[new Date('2021-01-25'), null]} />
      </div>
      <div>
        <RangePicker picker="month" disabledDate={disabledDate} defaultValue={[new Date('2020-12-25'), null]} />
      </div>
      <div>
        <RangePicker picker="quarter" disabledDate={disabledDate} defaultValue={[new Date('2020-12-25'), null]} />
      </div>
      <div>
        <RangePicker picker="year" disabledDate={disabledDate} defaultValue={[new Date('2020-12-25'), null]} />
      </div>
      <div>
        <RangePicker showTime disabledDate={disabledDate} defaultValue={[new Date('2021-1-25'), null]} />
      </div>
      <div>
        <RangePicker picker="time" />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### ranges\n
---
title: 预设日期范围
order: 13
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { RangePicker, Icon } from '@kdcloudjs/kdesign'
import type { IRangePickerProps } from '@kdcloudjs/kdesign'
import {
  startOfWeek,
  endOfWeek,
  startOfMonth,
  endOfMonth,
  startOfToday,
  endOfToday,
  startOfQuarter,
  endOfQuarter,
  startOfYear,
  endOfYear,
} from 'date-fns'

const Demo: React.FC = () => {
  const now = new Date()
  const ranges: IRangePickerProps['ranges'] = {
    今天: [startOfToday(), endOfToday()],
    本周: [startOfWeek(now), endOfWeek(now)],
    本月: [startOfMonth(now), endOfMonth(now)],
  }
  const ranges2: IRangePickerProps['ranges'] = {
    今年: [startOfYear(now), endOfYear(now)],
    本月: [startOfMonth(now), endOfMonth(now)],
    本季度: [startOfQuarter(now), endOfQuarter(now)],
  }

  return (
    <div>
      <div className="demo-range-picker">
        <RangePicker ranges={ranges} suffixIcon={<Icon type="search" />} allowClear />
      </div>
      <div className="demo-range-picker">
        <div className="demo-range-picker">
          <RangePicker picker="month" ranges={ranges2} />
        </div>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-range-picker {
  width: 150px;
  margin: 10px 0;
}
```
\n### size\n
---
title: 日期选择器大小
order: 1
---

日期选择器三种大小：small、middle、large

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker, RangePicker } from '@kdcloudjs/kdesign'
import type { IRangePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const small: IRangePickerProps['size'] = 'small'
  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker size="small" />
      </div>
      <div style={demoStyle}>
        <DatePicker />
      </div>
      <div style={demoStyle}>
        <DatePicker size="middle" />
      </div>
      <div style={demoStyle}>
        <DatePicker size="large" />
      </div>
      <div style={demoStyle}>
        <RangePicker size={small} />
      </div>
      <div style={demoStyle}>
        <RangePicker />
      </div>
      <div style={demoStyle}>
        <RangePicker size="middle" />
      </div>
      <div style={demoStyle}>
        <RangePicker size="large" />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### time\n
---
title: 时间选择器
order: 8
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { DatePicker } from '@kdcloudjs/kdesign'
import type { IDatePickerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { margin: '10px 0' }
  const time: IDatePickerProps['time'] = 'time'
  return (
    <div style={{ width: '150px' }}>
      <div style={demoStyle}>
        <DatePicker picker={time} />
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# divider
---
category: Components
type: 布局
title: Divider
subtitle: 分割线
---

分割线是一种用于在界面中创建水平或垂直分隔元素的线条

## 使用场景

当用户需要对内容进行划分时

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| borderStyle | 分割线样式 | string | `solid` | `solid` \| `dashed` \| `dotted` | 1.7.47 |
| children | 嵌套的标题内容 | ReactNode | - | - | 1.7.47 |
| className | 分割线样式类名 | string | - | - | 1.7.47 |
| orientation | 分割线标题的位置 | string | `left` | `left` \| `center` \| `right` | 1.7.47 |
| orientationMargin | 标题和最近 left/right 边框之间的距离，去除了分割线，同时 orientation 必须为 left 或 right。如果传入 string 类型的数字且不带单位，默认单位是 px | string \| number | - | - | 1.7.47 |
| style | 分割线样式对象 | CSSProperties | - | - | 1.7.47 |
| type | 水平还是垂直类型 | string | `horizontal` | `horizontal` \| `vertical` | 1.7.47 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-divider-color-text | --kd-g-color-text-primary | #212121 |
| font | --kd-c-divider-font-size | --kd-g-font-size-small | 12px |
| spacing | --kd-c-divider-spacing-padding-horizontal | - | 0px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

对文本进行分割，默认为水平分割线。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Divider } from '@kdcloudjs/kdesign'
import type { IDividerProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const style: IDividerProps['style'] = { margin: '10px 0', width: '720px' }
  // 改下面的代码
  return (
    <div>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={style} />
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={style} />
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={style} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### divider-change-border-style\n
---
title: 改变分割线线型
order: 1
---

改变分割线线型，默认为实线

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Divider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  return (
    <div>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={{ margin: '10px 0', width: '720px' }} />
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider borderStyle="dotted" style={{ margin: '10px 0', width: '720px' }} />
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider borderStyle="dashed" style={{ margin: '10px 0', width: '720px' }} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### divider-change-layout\n
---
title: 垂直分割线
order: 4
---

改变分割线布局，默认水平

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Divider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  return (
    <div style={{ display: 'flex', alignItems: 'center' }}>
      <span>KDesign</span>
      <Divider type="vertical" style={{ margin: '0 10px' }} />
      <span>KDesign</span>
      <Divider type="vertical" borderStyle="dotted" style={{ margin: '0 10px' }} />
      <span>KDesign</span>
      <Divider type="vertical" borderStyle="dashed" style={{ margin: '0 10px' }} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### divider-change-text-margin\n
---
title: 改变文字距离左/右的间距
order: 3
---

改变嵌入文本间距，`orientation` 属性为 `center` 时不生效。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Divider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  return (
    <div>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={{ margin: '10px 0', width: '720px' }} orientation="left" orientationMargin="100">
        KDesign
      </Divider>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={{ margin: '10px 0', width: '720px' }} orientation="right" orientationMargin="100">
        KDesign
      </Divider>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### divider-text-orientation\n
---
title: 指定文本位置
order: 2
---

改变嵌入文本位置，默认居左

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Divider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 改下面的代码
  return (
    <div>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={{ margin: '10px 0', width: '720px' }}>KDesign</Divider>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={{ margin: '10px 0', width: '720px' }} orientation="center">
        KDesign
      </Divider>
      <p>KDesign of React 是金蝶生态设计系统，将设计赋能给产品、设计、开发各个环节，以保障金蝶系产品的统一体验。</p>
      <Divider style={{ margin: '10px 0', width: '720px' }} orientation="right">
        KDesign
      </Divider>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# drawer
---
category: Components
type: 展示
order: 5
title: Drawer
subtitle: 抽屉
---

抽屉是一种从界面边缘滑出的浮层面板。

## 使用场景

需要在当前流程中插入临时任务，且不希望离开当前页面时。
## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| closable | 是否显示右上角的关闭按钮 | boolean | true | - | 1.0.0 |
| closeIcon | 自定义关闭图标 | ReactNode | - | - | 1.0.0 |
| destroyOnClose | 关闭时销毁 Drawer 里的子元素 | boolean | false | - | 1.0.0 |
| disableScroll | Drawer挂载的HTML节点是否禁止的滚动，即添加 overflow: hidden | boolean | true | `true` `false` | 1.5.9 |
| footer | 页脚 | ReactNode | - | - | 1.0.0 |
| footerClassName | 页脚 className | string | - | - | 1.0.0 |
| footerStyle | 页脚 styles | CSSProperties | - | - | 1.0.0 |
| forceRender | 预渲染 Drawer 内元素 | boolean | false | - | 1.0.0 |
| getContainer | 指定 Drawer 挂载的 HTML 节点, false 为挂载在当前 dom, 自定义需要设置 position: relative | HTMLElement | `() => HTMLElement | Selectors | false | body` | - | 1.0.0 |
| headerClassName | 页眉 className | string | - | - | 1.0.0 |
| headerStyle | 页眉 styles | CSSProperties | - | - | 1.0.0 |
| keyboard | 是否支持键盘 esc 关闭 | boolean | true | - | 1.0.0 |
| mask | 是否显示遮罩 | boolean | true | - | 1.0.0 |
| maskClassName | 遮罩样式 | string | - | - | 1.0.0 |
| maskClosable | 点击蒙层是否允许关闭 | boolean | true | - | 1.0.0 |
| maskStyle | 遮罩 styles | CSSProperties | - | - | 1.0.0 |
| onClose | 关闭时的回调 | function(e) | - | - | 1.0.0 |
| placement | 抽屉方向 | top | `right | bottom | left | right` | - | 1.0.0 |
| title | 标题 | ReactNode | - | - | 1.0.0 |
| titleClassName | 标题 className | string | - | - | 1.0.0 |
| titleStyle | 标题 styles | CSSProperties | - | - | 1.0.0 |
| visible | Drawer 是否可见 | boolean | - | - | 1.0.0 |
| width | 宽度（placement 为 left/right 时有效，否则为 100%） | string \| number | 365 | - | 1.0.0 |
| zIndex | 设置 Drawer 的 z-index | string \| number | 1050 | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-drawer-color-background | --kd-g-color-background | #fff |
|  | --kd-c-drawer-title-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-drawer-dividing-color-border | --kd-g-color-border-disabled | #ccc |
|  | --kd-c-drawer-close-icon-color-text | --kd-g-color-text-secondary | #666 |
| font | --kd-c-drawer-title-font-size | --kd-g-font-size-x-large | 18px |
|  | --kd-c-drawer-close-icon-font-size | --kd-g-font-size-large | 16px |
| sizing | --kd-c-drawer-body-max-height-vertical | - | 470px |
|  | --kd-c-drawer-dividing-sizing-width | - | 1px |
| spacing | --kd-c-drawer-header-sizing-padding-vertical | - | 12px |
|  | --kd-c-drawer-header-sizing-padding-horizontal | - | 16px |
|  | --kd-c-drawer-body-sizing-padding | - | 16px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

抽屉可以从自定义位置滑出

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Drawer, Button, Radio } from '@kdcloudjs/kdesign'
import type { PlacementType } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [type, setType] = React.useState<PlacementType>('right')
  const [visible, setVisible] = React.useState<boolean>(false)
  const onChange = React.useCallback((e) => {
    setType(e.target.value)
  }, [])
  return (
    <>
      <Radio.Group onChange={onChange} value={type}>
        <Radio value="right">右边</Radio>
        <Radio value="left">左边</Radio>
        <Radio value="top">顶部</Radio>
        <Radio value="bottom">底部</Radio>
      </Radio.Group>
      <Button onClick={() => setVisible(!visible)}>Open</Button>
      <Drawer placement={type} visible={visible} onClose={() => setVisible(false)} title="这就是标题">
        <div style={{ marginTop: 20 }}>点击按钮关闭</div>
        <Button onClick={() => setVisible(!visible)} style={{ width: 100, marginTop: 20 }}>
          Close
        </Button>
      </Drawer>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom\n
---
title: 自定义元素
order: 1
---

抽屉可以自定义元素:

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Drawer, Button, Radio, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const [prop, setProp] = React.useState('closeIcon')
  const map = {
    closeIcon: {
      content: '关闭图标',
      Component: () => {
        return <Icon type="loadding" />
      },
    },
    footer: {
      content: '底部元素',
      Component: () => {
        return <Button>我知道了</Button>
      },
    },
    title: {
      content: '标题元素',
      Component: () => {
        return <div>自定义标题</div>
      },
    },
  }
  const onChange = React.useCallback((e) => {
    setProp(e.target.value)
  }, [])
  return (
    <>
      <Radio.Group onChange={onChange} value={prop}>
        {Object.keys(map).map((prop) => {
          return (
            <Radio value={prop} key={prop}>
              {map[prop].content}
            </Radio>
          )
        })}
        <Radio value="children">内容元素</Radio>
      </Radio.Group>
      <Button onClick={() => setVisible(!visible)}>Open</Button>
      <Drawer visible={visible} {...{ [prop]: map[prop] && map[prop].Component() }} onClose={() => setVisible(false)}>
        {prop === 'children' ? <div>自定义内容元素</div> : <div>自定义{map[prop].content}</div>}
      </Drawer>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### getContainer\n
---
title: 自定义容器
order: 2
---

抽屉可以从自定义容器，注意容器应该为非 static 定位的元素

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Drawer, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  return (
    <div
      style={{
        width: 600,
        height: 600,
        position: 'relative',
      }}>
      <Button onClick={() => setVisible(!visible)}>Open</Button>
      <Drawer getContainer={false} visible={visible} onClose={() => setVisible(false)}>
        <div style={{ marginTop: 20, marginLeft: 20 }}>点击按钮关闭</div>
        <Button onClick={() => setVisible(!visible)} style={{ width: 100, marginTop: 20, marginLeft: 20 }}>
          Close
        </Button>
      </Drawer>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### keyboard\n
---
title: 支持esc退出
order: 3
---

抽屉支持 esc 按键退出

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Drawer, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const [keyboard, setKeyboard] = React.useState<boolean>(true)
  return (
    <>
      <Button
        onClick={() => {
          setVisible(!visible)
          setKeyboard(true)
        }}>
        支持esc按键退出
      </Button>
      <Button
        onClick={() => {
          setVisible(!visible)
          setKeyboard(false)
        }}>
        不支持esc按键退出
      </Button>
      <Drawer keyboard={keyboard} visible={visible} onClose={() => setVisible(false)}>
        <div style={{ marginTop: 20, marginLeft: 20 }}>点击按钮关闭</div>
        <Button onClick={() => setVisible(!visible)} style={{ width: 100, marginTop: 20, marginLeft: 20 }}>
          Close
        </Button>
      </Drawer>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### mask\n
---
title: 支持遮罩并可以点击退出
order: 4
---

抽屉支持遮罩设置并可以点击遮罩退出

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Drawer, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const [mask, setMask] = React.useState<boolean>(true)
  const [maskClosable, setMaskClosable] = React.useState<boolean>(true)
  return (
    <>
      <Button
        onClick={() => {
          setVisible(!visible)
          setMask(true)
        }}>
        有遮罩
      </Button>
      <Button
        onClick={() => {
          setVisible(!visible)
          setMask(false)
        }}>
        没有遮罩
      </Button>
      <Button
        onClick={() => {
          setVisible(!visible)
          setMaskClosable(true)
          setMask(true)
        }}>
        支持点击遮罩退出
      </Button>
      <Button
        onClick={() => {
          setVisible(!visible)
          setMaskClosable(false)
          setMask(true)
        }}>
        不支持点击遮罩退出
      </Button>
      <Drawer mask={mask} maskClosable={maskClosable} visible={visible} onClose={() => setVisible(false)}>
        <div style={{ marginTop: 20, marginLeft: 20 }}>点击按钮关闭</div>
        <Button onClick={() => setVisible(!visible)} style={{ width: 100, marginTop: 20, marginLeft: 20 }}>
          Close
        </Button>
      </Drawer>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
title: 支持设置宽高
order: 5
---

抽屉支持设置宽高

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Drawer, Button, Input } from '@kdcloudjs/kdesign'
import type { PlacementType } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {

  const [visible, setVisible] = React.useState<boolean>(false)
  const [placement, setPlacement] = React.useState<PlacementType>('right')
  const [width, setWidth] = React.useState<number>(300)
  const [height, setHeight] = React.useState<number>(300)
  return (
    <>
      <Input
        onChange={(e) => {
          setWidth(e.target.value.endsWith('%') ? e.target.value : +e.target.value)
        }}
        style={{ width: 200, marginRight: 40 }}
        placeholder="设置宽度"
      />
      <Input
        onChange={(e) => {
          setHeight(e.target.value.endsWith('%') ? e.target.value : +e.target.value)
        }}
        style={{ width: 200 }}
        placeholder="设置高度"
      />
      <div style={{ marginTop: 30 }}>
        <Button
          onClick={() => {
            setVisible(!visible)
            setPlacement(Math.random() > 0.5 ? 'right' : 'left')
          }}
          style={{ width: 200, marginRight: 40 }}>
          横向抽屉支持定义宽度
        </Button>
        <Button
          style={{ width: 200 }}
          onClick={() => {
            setVisible(!visible)
            setPlacement(Math.random() > 0.5 ? 'top' : 'bottom')
          }}>
          纵向方向抽屉支持定义高度
        </Button>
      </div>
      <Drawer width={width} height={height} placement={placement} visible={visible} onClose={() => setVisible(false)}>
        <div style={{ marginTop: 20, marginLeft: 20 }}>点击按钮关闭</div>
        <Button onClick={() => setVisible(!visible)} style={{ width: 100, marginTop: 20, marginLeft: 20 }}>
          Close
        </Button>
      </Drawer>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# dropdown
---
category: Components
type: 导航
order: 1
title: Dropdown
subtitle: 下拉菜单
---

下拉菜单是一种向下弹出操作列表的组件。

## 使用场景

需要收纳一组操作命令时。

## API

属性如下

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| defaultKey | 默认选中选项的Key | string \| number | - | 1.0.0 |
| menu | 菜单 | `Dropdown.Menu` \| <br />Array&lt;{<br />label: string <br />key?: string <br />danger?: boolean <br />divided?: boolean <br />disabled?: boolean <br />href?: string <br />}> | - | 1.0.0 |
| menuAnimation | 菜单点击动画 | boolean | trigger为`contextMenu`时false，其它true | 1.7.19 |
| selectable | 菜单是否可选中 | boolean | false | 1.0.0 |
| selectedKey | 选中选项的Key | string \| number | - | 1.0.0 |
| onItemClick | 菜单点击事件 | (key: string) => void | - | 1.0.0 |

更多属性请参考 [Tooltip](/components/tooltip/#API)。

### Dropdown.Menu

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| onClick | 菜单点击事件 | (key: string) => void | - | 1.0.0 |

### Dropdown.Item

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| danger | 是否是危险菜单 | boolean | false | 1.0.0 |
| divided | 是否是分隔菜单 | boolean | false | 1.0.0 |
| disabled | 菜单是否禁用 | boolean | false | 1.0.0 |
| key | 唯一的`key`属性 | string \| number | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-dropdown-item-color-background-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-dropdown-item-color-text-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-dropdown-item-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-dropdown-item-color-text-danger | --kd-g-color-error | #fb2323 |
|  | --kd-c-dropdown-item-color-background-danger-hover | --kd-g-color-error | #fb2323 |
|  | --kd-c-dropdown-item-color-text-hover | --kd-g-color-text-primary | #212121 |
|  | --kd-c-dropdown-divided-color-background | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-dropdown-menu-item-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-dropdown-menu-color-background | --kd-g-color-background | #fff |
| font | --kd-c-dropdown-font-size | --kd-g-font-size-small | 12px |
| sizing | --kd-c-dropdown-menu-sizing-min-width | - | 64px |
|  | --kd-c-dropdown-menu-sizing-max-width | - | 600px |
|  | --kd-c-dropdown-menu-sizing-max-height | - | 328px |
|  | --kd-c-dropdown-divided-sizing-height | - | 1px |
| spacing | --kd-c-dropdown-menu-spacing-padding-vertical | - | 4px |
|  | --kd-c-dropdown-item-spacing-padding-vertical | - | 7px |
|  | --kd-c-dropdown-item-spacing-padding-horizontal | - | 12px |
\n## 示例\n
\n### arrow\n
---
order: 2
title: 箭头
---

通过添加 `arrow` 属性，给下拉框添加箭头。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Button } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kingdee.com/">
          Kingdee
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kdcloud.com/">
          kdcloud
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.yunzhijia.com/">
          yunzhijia
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.jdy.com/">
          jdy
        </a>
      </Dropdown.Item>
    </Dropdown.Menu>
  )

  const buttonWidth = 70
  const buttonStyle = {
    width: 70,
    marginRight: 8,
    marginBottom: 8,
  }

  return (
    <div className="demo" style={{ width: '350px' }}>
      <div style={{ marginLeft: buttonWidth + 4, whiteSpace: 'nowrap' }}>
        <Dropdown placement="topLeft" menu={menu} arrow>
          <Button style={buttonStyle}>TL</Button>
        </Dropdown>
        <Dropdown placement="top" menu={menu} arrow>
          <Button style={buttonStyle}>Top</Button>
        </Dropdown>
        <Dropdown placement="topRight" menu={menu} arrow>
          <Button style={buttonStyle}>TR</Button>
        </Dropdown>
      </div>
      <div style={{ width: buttonWidth, float: 'left' }}>
        <Dropdown placement="leftTop" menu={menu} arrow>
          <Button style={buttonStyle}>LT</Button>
        </Dropdown>
        <Dropdown placement="left" menu={menu} arrow>
          <Button style={buttonStyle}>Left</Button>
        </Dropdown>
        <Dropdown placement="leftBottom" menu={menu} arrow>
          <Button style={buttonStyle}>LB</Button>
        </Dropdown>
      </div>
      <div style={{ width: buttonWidth, marginLeft: buttonWidth * 4 + 24 }}>
        <Dropdown placement="rightTop" menu={menu} arrow>
          <Button style={buttonStyle}>RT</Button>
        </Dropdown>
        <Dropdown placement="right" menu={menu} arrow>
          <Button style={buttonStyle}>Right</Button>
        </Dropdown>
        <Dropdown placement="rightBottom" menu={menu} arrow>
          <Button style={buttonStyle}>RB</Button>
        </Dropdown>
      </div>
      <div style={{ marginLeft: buttonWidth + 4, clear: 'both', whiteSpace: 'nowrap' }}>
        <Dropdown placement="bottomLeft" menu={menu} arrow>
          <Button style={buttonStyle}>BL</Button>
        </Dropdown>
        <Dropdown placement="bottom" menu={menu} arrow>
          <Button style={buttonStyle}>Bottom</Button>
        </Dropdown>
        <Dropdown placement="bottomRight" menu={menu} arrow>
          <Button style={buttonStyle}>BR</Button>
        </Dropdown>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
order: 0
title: 基本
---

基本下拉菜单。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Icon } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kingdee.com/">
          Kingdee
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kdcloud.com/">
          kdcloud
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.yunzhijia.com/">
          yunzhijia
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.jdy.com/">
          jdy
        </a>
      </Dropdown.Item>
      <Dropdown.Item danger>a danger item</Dropdown.Item>
    </Dropdown.Menu>
  )

  return (
    <Dropdown menu={menu}>
      <a
        href="true"
        className="kd-dropdown-link"
        style={{ width: '100px', display: 'block' }}
        onClick={(e) => e.preventDefault()}>
        hover me <Icon type="arrow-down" />
      </a>
    </Dropdown>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.kd-dropdown-link {
  color: #5582f3;
}

.kd-dropdown-link:hover {
  color: #87adff;
}
```
\n### contrllvisible\n
---
order: 7
title: 联动受控显隐
---

visible 的受外部控制，并且被的 Menu 的 onClick 事件修改。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Icon } from '@kdcloudjs/kdesign'
import type { IDropdownProps, IDropdownMenuProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<IDropdownProps['visible']>(false)

  const handleMenuClick: IDropdownMenuProps['onClick'] = (key) => {
    if (key === '1') {
      setVisible(false)
    }
  }

  const handleVisibleChange: IDropdownProps['onVisibleChange'] = (flag) => {
    setVisible(flag)
  }

  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu onClick={handleMenuClick}>
      <Dropdown.Item key="1">隐藏</Dropdown.Item>
    </Dropdown.Menu>
  )

  return (
    <Dropdown menu={menu} onVisibleChange={handleVisibleChange} visible={visible}>
      <a
        href="true"
        className="kd-dropdown-link"
        style={{ width: '100px', display: 'block' }}
        onClick={(e) => e.preventDefault()}>
        Hover me <Icon type="arrow-down" />
      </a>
    </Dropdown>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### event\n
---
order: 5
title: 菜单项点击事件
---

每个菜单项根据 key 进行不同的操作。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Icon, Message } from '@kdcloudjs/kdesign'
import type { IDropdownProps, IDropdownMenuProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleItemClick: IDropdownMenuProps['onClick'] = (key) => {
    Message.success({
      content: `click on Item ${key}`,
      closable: true,
    })
  }

  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu onClick={handleItemClick}>
      <Dropdown.Item key="1">菜单1</Dropdown.Item>
      <Dropdown.Item key="2">菜单2</Dropdown.Item>
      <Dropdown.Item key="3">菜单3</Dropdown.Item>
    </Dropdown.Menu>
  )

  return (
    <Dropdown menu={menu}>
      <a
        href="true"
        style={{ width: '250px', display: 'block' }}
        className="kd-dropdown-link"
        onClick={(e) => e.preventDefault()}>
        Click each item <Icon type="arrow-down" />
      </a>
    </Dropdown>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### item\n
---
order: 3
title: 菜单项
---

通过 `Item` 添加 `divided`（分隔线） 和 `disabled`（禁用）菜单项

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Icon } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kingdee.com/">
          Kingdee
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kdcloud.com/">
          kdcloud
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.yunzhijia.com/">
          yunzhijia
        </a>
      </Dropdown.Item>
      <Dropdown.Item divided disabled>
        <a target="_blank" rel="noopener noreferrer" href="https://www.jdy.com/">
          jdy
        </a>
      </Dropdown.Item>
    </Dropdown.Menu>
  )
  return (
    <Dropdown menu={menu}>
      <a
        href="true"
        className="kd-dropdown-link"
        style={{ width: '100px', display: 'block' }}
        onClick={(e) => e.preventDefault()}>
        Hover me <Icon type="arrow-down" />
      </a>
    </Dropdown>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### menu-option\n
---
order: 7
title: 配置菜单
---

menu 可以是一个对象数组

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Icon } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu: IDropdownProps['menu'] = [
    {
      key: 1,
      label: '菜单1',
      href: 'https://www.kingdee.com/',
    },
    {
      key: 2,
      label: '菜单2',
    },
    {
      key: 3,
      label: '菜单3',
      divided: true,
    },
    {
      key: 4,
      label: '菜单4',
      disabled: true,
    },
    {
      key: 5,
      label: '菜单5',
      danger: true,
    },
  ]

  const handleItemClick: IDropdownProps['onClick'] = (key) => {
    console.log(key)
  }

  return (
    <Dropdown menu={menu} onItemClick={handleItemClick}>
      <a
        href="true"
        className="kd-dropdown-link"
        style={{ width: '100px', display: 'block' }}
        onClick={(e) => e.preventDefault()}>
        Hover me <Icon type="arrow-down" />
      </a>
    </Dropdown>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### placement\n
---
order: 1
title: 弹出位置
---

通过 `placement` 属性设置，支持 12 个弹出位置。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Button } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kingdee.com/">
          Kingdee
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kdcloud.com/">
          kdcloud
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.yunzhijia.com/">
          yunzhijia
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.jdy.com/">
          jdy
        </a>
      </Dropdown.Item>
    </Dropdown.Menu>
  )

  const buttonWidth = 70
  const buttonStyle = {
    width: 70,
    marginRight: 8,
    marginBottom: 8,
  }

  return (
    <div className="demo" style={{ width: '350px' }}>
      <div style={{ marginLeft: buttonWidth + 4, whiteSpace: 'nowrap' }}>
        <Dropdown placement="topLeft" menu={menu}>
          <Button style={buttonStyle}>TL</Button>
        </Dropdown>
        <Dropdown placement="top" menu={menu}>
          <Button style={buttonStyle}>Top</Button>
        </Dropdown>
        <Dropdown placement="topRight" menu={menu}>
          <Button style={buttonStyle}>TR</Button>
        </Dropdown>
      </div>
      <div style={{ width: buttonWidth, float: 'left' }}>
        <Dropdown placement="leftTop" menu={menu}>
          <Button style={buttonStyle}>LT</Button>
        </Dropdown>
        <Dropdown placement="left" menu={menu}>
          <Button style={buttonStyle}>Left</Button>
        </Dropdown>
        <Dropdown placement="leftBottom" menu={menu}>
          <Button style={buttonStyle}>LB</Button>
        </Dropdown>
      </div>
      <div style={{ width: buttonWidth, marginLeft: buttonWidth * 4 + 24 }}>
        <Dropdown placement="rightTop" menu={menu}>
          <Button style={buttonStyle}>RT</Button>
        </Dropdown>
        <Dropdown placement="right" menu={menu}>
          <Button style={buttonStyle}>Right</Button>
        </Dropdown>
        <Dropdown placement="rightBottom" menu={menu}>
          <Button style={buttonStyle}>RB</Button>
        </Dropdown>
      </div>
      <div style={{ marginLeft: buttonWidth + 4, clear: 'both', whiteSpace: 'nowrap' }}>
        <Dropdown placement="bottomLeft" menu={menu}>
          <Button style={buttonStyle}>BL</Button>
        </Dropdown>
        <Dropdown placement="bottom" menu={menu}>
          <Button style={buttonStyle}>Bottom</Button>
        </Dropdown>
        <Dropdown placement="bottomRight" menu={menu}>
          <Button style={buttonStyle}>BR</Button>
        </Dropdown>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### trigger\n
---
order: 4
title: 触发方式
---

提供了 `hover`、`click`、 `focus` 和 `contextMenu` 4 种触发方式，默认是 `hover` 触发菜单

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Button } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kingdee.com/">
          Kingdee
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.kdcloud.com/">
          kdcloud
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.yunzhijia.com/">
          yunzhijia
        </a>
      </Dropdown.Item>
      <Dropdown.Item>
        <a target="_blank" rel="noopener noreferrer" href="https://www.jdy.com/">
          jdy
        </a>
      </Dropdown.Item>
    </Dropdown.Menu>
  )

  const triggers: IDropdownProps['trigger'] = ['hover', 'click', 'focus', 'contextMenu']

  return (
    <>
      {triggers.map((trigger) => (
        <Dropdown key={trigger} menu={menu} trigger={trigger}>
          {trigger === 'contextMenu' ? (
            <div
              style={{
                textAlign: 'center',
                height: 100,
                width: 200,
                lineHeight: '100px',
                background: '#f7f7f7',
                color: '#777',
              }}>
              Right Click on here
            </div>
          ) : (
            <Button style={{ display: 'block', width: 120, marginBottom: 20 }}>{trigger} me</Button>
          )}
        </Dropdown>
      ))}
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### visible\n
---
order: 6
title: 受控显隐
---

外部控制 visible 的值，以控制下拉框的显示隐藏。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Dropdown, Switch, Input } from '@kdcloudjs/kdesign'
import type { IDropdownProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)

  const menu: IDropdownProps['menu'] = (
    <Dropdown.Menu>
      <Dropdown.Item key="1">不隐藏</Dropdown.Item>
      <Dropdown.Item key="2">不隐藏</Dropdown.Item>
      <Dropdown.Item key="3">隐藏</Dropdown.Item>
    </Dropdown.Menu>
  )

  return (
    <>
      <div>
        <Switch
          onChange={(flag: boolean) => {
            setVisible(flag)
          }}
        />
      </div>
      <Dropdown menu={menu} visible={visible}>
        <Input borderType="bordered" prefix="KDesign" suffix="Kdesign" />
      </Dropdown>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# empty
---
category: Components
type: 反馈
title: Empty
order: 6
subtitle: 空状态
---

空状态是一种无内容时进行反馈的组件。

## 使用场景
- 没有数据供用户查看或系统没有任何可显示的内容时。
- 执行搜索或过滤数据无结果时。
- 由于权限、系统或配置问题而无内容时。


## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| description | 自定义描述内容 | ReactNode | '暂无相关数据' | --- | 1.0.0 |
| image | 设置显示图片, 为 string 时表示自定义图片地址 | ReactNode | --- | --- | 1.0.0 |
| imageStyle | 图片样式 | cssProperties | --- | --- | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-empty-color-text | --kd-g-color-text-third | #999 |
| font | --kd-c-empty-font-size | --kd-g-font-size-middle | 14px |
| sizing | --kd-c-empty-image-sizing-height | - | 96px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Empty } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <Empty />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-children\n
---
title: 自定义附属内容
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Empty, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Empty>
      <Button type="primary" ghost style={{ marginTop: '10px' }}>
        立即新增
      </Button>
    </Empty>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-description\n
---
title: 自定义描述
order: 2
---

设置 `description` 属性能自定义描述文字内容

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Empty } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ display: 'flex' }}>
      <Empty description="没有找到结果" />
      <Empty
        description={
          <span>
            自定义 <a href="#API">描述内容</a>
          </span>
        }
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-image\n
---
title: 自定义图片
order: 1
---

设置 `image` 属性能自定义图片

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Empty } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ display: 'flex' }}>
      <Empty image="http://ikd.kingdee.com/ikd2/images/common/empty-content.png" />
      <Empty image={Empty.ILLUSTRATION_IMG} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### no-image-description\n
---
title: 无图片与无描述
order: 3
---

通过设置 `description` 与 `image` 为 `false` 能去除描述和图片

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Empty } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ display: 'flex', alignItems: 'center' }}>
      <Empty description="没有找到结果" image={false} />

      <Empty description={false} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# filter
---
category: Components
type: 筛选
order: 6
title: Filter
subtitle: 过滤
---

过滤是一种通过设定过滤条件筛选数据的组件。
## 使用场景

需要从数据中查看符合条件的数据时。

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| conditions | 可筛选条件数据源 | [Condition](#Condition)[] | - | 1.0.0 |
| defaultSpread | 指定过滤面板默认展开状态 | boolean | - | 1.0.0 |
| defaultTabKey | 指定默认显示面板， 可选`condition` `scheme` | string | `condition` | 1.0.0 |
| defaultValue | 指定默认选中的条件 | [FilterValue](#FilterValue) | - | 1.0.0 |
| fields | 方案中可供编辑的字段 | [Field](#Field)[] | - | 1.0.0 |
| schemes | 方案列表 | [Scheme](#Scheme)[] | - | 1.0.0 |
| search | 搜索框的属性集 | [SearchProps](/components/search#API) | - | 1.0.0 |
| spread | 指定当前过滤面板的展开状态 | boolean | - | 1.0.0 |
| title | 过滤器的标题 | string | - | 1.0.0 |
| value | 指定当前选中的条件 | [FilterValue](#FilterValue) | - | 1.0.0 |
| getSchemeSettingMenu | 方案设置菜单 | (scheme: [Scheme](#Scheme)) => typeof [Dropdown.Menu](/components/dropdown#Dropdown.Menu) | - | 1.0.0 |
| onChange | 筛选条件改变时的回调 | (value: [FilterValue](#FilterValue), condition?: [Condition](#Condition), option?: [Option](#Option)) => void | - | 1.0.0 |
| onSchemeSave | 保存方案时的回调 | (scheme: [Scheme](#Scheme)) => void | - | 1.0.0 |
| onSpreadChange | 筛选面板收缩状态改变时的回调 | (spread: boolean) => void | - | 1.0.0 |

### Condition

```typescript
interface Condition {
  key: string
  label: string
  options: Option[]
  required?: boolean
  multiple?: boolean
  addition?: React.ReactNode
}
```

### Option

```typescript
type Option = {
  value?: string
  label?: string
  component?: React.ReactNode
}
```

### FilterValue

```typescript
type FilterValue = {
  [key: string]: string[] | Scheme
}
```

### Scheme

```typescript
interface Scheme {
  name?: string
  preset?: boolean
  items: SchemeItem[]
}
```

### SchemeItem

```typescript
interface SchemeItem {
  fieldName: string
  value: string
  operator: string
}
```

### Field

```typescript
interface Field {
  name: string
  label: string
  required?: boolean
  operators: React.ReactElement
  assignOptions: Record<string, React.ReactElement>
}
```

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-filter-header-title-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-filter-condition-label-color-text | --kd-g-color-text-third | #999 |
|  | --kd-c-filter-handle-color-text | --kd-g-color-ongoing | #276ff5 |
|  | --kd-c-filter-handle-color-background-spread | --kd-g-color-background-contain | #fafafa |
|  | --kd-c-filter-handle-color-border-spread | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-filter-body-color-background | --kd-g-color-background-contain | #fafafa |
|  | --kd-c-filter-body-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-filter-body-tabs-color-border | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-filter-body-tabs-item-color-text | --kd-g-color-text-third | #999 |
|  | --kd-c-filter-body-tabs-item-color-text-active | --kd-g-color-ongoing | #276ff5 |
| font | --kd-c-filter-header-title-font-size | --kd-g-font-size-large | 16px |
|  | --kd-c-filter-condition-label-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-filter-handle-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-filter-body-tabs-item-font-size | --kd-g-font-size-middle | 14px |
| sizing | --kd-c-filter-body-condition-label-width | - | - |
|  | --kd-c-filter-body-condition-option-max-width | - | - |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

最简单的筛选

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Filter } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultValue = {
    organization: ['organ2', 'organ3'],
    date: ['nearlyThreeMonths'],
  }

  const conditions = [
    {
      key: 'organization',
      label: '组织',
      required: true,
      multiple: true,
      options: [
        { value: 'organ1', label: '环球日化深圳销售部' },
        { value: 'organ2', label: '用户体验部' },
        { value: 'organ3', label: '前端开发项目部' },
        { value: 'organ4', label: '环球集团广州销售部' },
      ],
    },
    {
      key: 'status',
      label: '缺陷状态',
      multiple: true,
      options: [
        { value: 'status1', label: '● 计划' },
        { value: 'status2', label: '● 待修复' },
        { value: 'status3', label: '● 阻塞' },
        { value: 'status4', label: '● 修复中' },
        { value: 'status5', label: '● 修复完成' },
        { value: 'status6', label: '● 验证通过' },
        { value: 'status7', label: '● 失效' },
        { value: 'status8', label: '● 下版处理' },
        { value: 'status9', label: '● 确认不处理' },
        { value: 'status10', label: '● 已转需求' },
      ],
    },
    {
      key: 'project',
      label: '项目组',
      multiple: true,
      options: [
        { value: 'project1', label: 'DataOne大数据平台项目组' },
        { value: 'project2', label: '数据智能项目组' },
        { value: 'project3', label: 'IKD' },
        { value: 'project4', label: '统一平台' },
        { value: 'project5', label: 'KDesign-前端组件库' },
        { value: 'project6', label: '流程服务项目组' },
        { value: 'project7', label: '云架构项目组' },
        { value: 'project8', label: '轻分析项目组' },
        { value: 'project9', label: '前端技术项目组' },
        { value: 'project10', label: '基础数据项目组' },
        { value: 'project11', label: '集成服务项目组' },
        { value: 'project12', label: '税务管理项目组' },
        { value: 'project13', label: '产品总监项目组' },
        { value: 'project14', label: '发票云项目组' },
        { value: 'project15', label: '物联网应用项目组' },
        { value: 'project16', label: 'IIoT平台项目组' },
        { value: 'project17', label: '项目赋能组' },
        { value: 'project18', label: '渠道云项目组' },
        { value: 'project19', label: '电商云项目组' },
        { value: 'project20', label: '开放平台项目组' },
      ],
    },
    {
      key: 'date',
      label: '日期',
      required: true,
      options: [
        { value: 'today', label: '今天' },
        { value: 'thisWeek', label: '本周' },
        { value: 'thisMonth', label: '本月' },
        { value: 'nearlyThreeMonths', label: '近三个月' },
        { value: 'nearlyYear', label: '近一年' },
      ],
    },
  ]

  const searchProps = {
    tags: [
      { value: 'label', tag: '名称' },
      { value: 'code', tag: '编码' },
    ],
    onChange: (_, option) => console.log(option),
  }

  return (
    <Filter
      style={{ margin: '0 20px' }}
      title="缺陷列表"
      search={searchProps}
      conditions={conditions}
      defaultValue={defaultValue}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom\n
---
title: 自定义选项
order: 5
---

自定义选项，可以使用表单组件

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Filter, RangePicker } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultValue = {
    organization: ['organ2', 'organ3'],
    date: ['nearlyThreeMonths'],
  }

  const [value, setValue] = React.useState(defaultValue)

  const [rangeValue, setRangeValue] = React.useState<string>('')
  const handleCustomerChange = (dates, datestrings) => {
    setRangeValue(dates)
    value.date = [datestrings.join('至')]
    console.log(value)
    setValue(value)
  }

  const conditions = [
    {
      key: 'organization',
      label: '组织',
      multiple: true,
      options: [
        { value: 'organ1', label: '环球日化深圳销售部' },
        { value: 'organ2', label: '用户体验部' },
        { value: 'organ3', label: '前端开发项目部' },
        { value: 'organ4', label: '环球集团广州销售部' },
      ],
    },
    {
      key: 'date',
      label: '日期',
      required: true,
      options: [
        { value: 'today', label: '今天' },
        { value: 'thisWeek', label: '本周' },
        { value: 'thisMonth', label: '本月' },
        { value: 'nearlyThreeMonths', label: '近三个月' },
        { value: 'nearlyYear', label: '近一年' },
        {
          label: '自定义',
          component:  <RangePicker borderType="bordered" style={{ margin: '-4px 0' }} allowClear={false} value={rangeValue} disabledDate={date => date && date > new Date()} onChange={handleCustomerChange} />
        },
      ],
    },
  ]

  const searchProps = {
    tags: [
      { value: 'label', tag: '名称' },
      { value: 'code', tag: '编码' },
    ],
    onChange: (_, option) => console.log(option),
  }

  const handleChange = (value, condition, option) => {
    console.log(value, condition, option)
    setValue(value)
    condition && condition.key === 'date' && setRangeValue()
  }

  return (
    <Filter
      style={{ margin: '0 20px' }}
      title="差旅报销"
      value={value}
      search={searchProps}
      conditions={conditions}
      onChange={handleChange}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### organiztion\n
---
title: 组织选项
order: 6
---

可以通过"更多"按钮选择所有的选项

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Filter, Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultValue = {
    organization: ['organ2', 'organ3'],
    project: ['project5'],
    date: ['nearlyThreeMonths'],
  }

  const [value, setValue] = React.useState(defaultValue)

  const conditions = [
    {
      key: 'organization',
      label: '组织',
      required: true,
      multiple: true,
      options: [
        { value: 'organ1', label: '环球日化深圳销售部' },
        { value: 'organ2', label: '用户体验部' },
        { value: 'organ3', label: '前端开发项目部' },
        { value: 'organ4', label: '环球集团广州销售部' },
      ],
    },
    {
      key: 'project',
      label: '项目组',
      multiple: true,
      options: [
        { value: 'project2', label: '数据智能项目组' },
        { value: 'project3', label: 'IKD' },
        { value: 'project4', label: '统一平台' },
        { value: 'project5', label: 'KDesign-前端组件库' },
        { value: 'project6', label: '流程服务项目组' },
        { value: 'project7', label: '云架构项目组' },
        { value: 'project8', label: '轻分析项目组' },
      ],
      addition: (
        <Button
          type="text"
          onClick={() => {
            Message.success('这里打开基础资料弹窗')
          }}>
          更多
        </Button>
      ),
    },
    {
      key: 'date',
      label: '日期',
      required: true,
      options: [
        { value: 'today', label: '今天' },
        { value: 'thisWeek', label: '本周' },
        { value: 'thisMonth', label: '本月' },
        { value: 'nearlyThreeMonths', label: '近三个月' },
        { value: 'nearlyYear', label: '近一年' },
      ],
    },
  ]

  const searchProps = {
    tags: [
      { value: 'label', tag: '名称' },
      { value: 'code', tag: '编码' },
    ],
    onChange: (_, option) => console.log(option),
  }

  const handleChange = (value, condition, option) => {
    console.log(value, condition, option)
    setValue(value)
  }

  return (
    <Filter
      style={{ margin: '0 20px' }}
      title="用户故事"
      value={value}
      search={searchProps}
      conditions={conditions}
      onChange={handleChange}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### scheme\n
---
title: 方案查询
order: 7
---

切换到方案页签，选择方案进行过滤

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Filter, Dropdown, Select, DatePicker, RangePicker, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const conditions = [
    {
      key: 'organization',
      label: '组织',
      required: true,
      multiple: true,
      options: [
        { value: 'organ1', label: '环球日化深圳销售部' },
        { value: 'organ2', label: '用户体验部' },
        { value: 'organ3', label: '前端开发项目部' },
        { value: 'organ4', label: '环球集团广州销售部' },
      ],
    },
    {
      key: 'status',
      label: '缺陷状态',
      multiple: true,
      options: [
        { value: 'status1', label: '● 计划' },
        { value: 'status2', label: '● 待修复' },
        { value: 'status3', label: '● 阻塞' },
        { value: 'status4', label: '● 修复中' },
        { value: 'status5', label: '● 修复完成' },
        { value: 'status6', label: '● 验证通过' },
        { value: 'status7', label: '● 失效' },
      ],
    },
    {
      key: 'project',
      label: '项目组',
      multiple: true,
      options: [
        { value: 'project1', label: 'DataOne大数据平台项目组' },
        { value: 'project2', label: '数据智能项目组' },
        { value: 'project3', label: 'IKD' },
        { value: 'project4', label: '统一平台' },
        { value: 'project5', label: 'KDesign-前端组件库' },
        { value: 'project6', label: '流程服务项目组' },
        { value: 'project7', label: '云架构项目组' },
      ],
    },
    {
      key: 'date',
      label: '日期',
      required: true,
      options: [
        { value: 'today', label: '今天' },
        { value: 'thisWeek', label: '本周' },
        { value: 'thisMonth', label: '本月' },
        { value: 'nearlyThreeMonths', label: '近三个月' },
        { value: 'nearlyYear', label: '近一年' },
      ],
    },
  ]

  const searchProps = {
    tags: [
      { value: 'label', tag: '名称' },
      { value: 'code', tag: '编码' },
    ],
    onChange: (_, option) => console.log(option),
  }

  const operators = [
    { value: '==', label: '等于' },
    { value: '!=', label: '不等于' },
    { value: '>', label: '大于' },
    { value: '<', label: '小于' },
    { value: '>=', label: '大于等于' },
    { value: '<=', label: '小于等于' },
    { value: '>= && <=', label: '从...到...' },
  ]

  const employees = [
    { value: '0001', label: '刘一' },
    { value: '0002', label: '陈二' },
    { value: '0003', label: '张三' },
    { value: '0004', label: '李四' },
    { value: '0005', label: '王五' },
    { value: '0006', label: '赵六' },
    { value: '0007', label: '孙七' },
    { value: '0008', label: '周八' },
    { value: '0009', label: '吴九' },
    { value: '0010', label: '郑十' },
  ]

  const times = [
    { value: 'today', label: '今天' },
    { value: 'yesterday', label: '昨天' },
    { value: 'thisWeek', label: '本周' },
    { value: 'lastWeek', label: '上周' },
    { value: 'thisMonth', label: '本月' },
    { value: 'lastMonth', label: '上月' },
    { value: 'pastThreeMonth', label: '过去三个月' },
    { value: 'pastYear', label: '过去一年' },
  ]

  const status = [
    { value: 'plan', label: '计划' },
    { value: 'toRepair', label: '待修复' },
    { value: 'repairing', label: '修复中' },
    { value: 'complete', label: '修复完成' },
    { value: 'toVerify', label: '待验证' },
    { value: 'verified', label: '验证通过' },
    { value: 'blocked', label: '阻塞' },
    { value: 'invalid', label: '失效' },
    { value: 'demand', label: '已转需求' },
  ]

  const TimeOperators = (
    <Select borderType="bordered" defaultValue={operators[0].value}>
      {operators.map(({ value, label }) => (
        <Option key={value} value={value} title={label}>
          {label}
        </Option>
      ))}
    </Select>
  )

  const TimeEqualOptions = (
    <Select borderType="bordered" defaultValue={times[0].value}>
      {times.map(({ value, label }) => (
        <Option key={value} value={value} title={label}>
          {label}
        </Option>
      ))}
    </Select>
  )

  const TimeDateOptions = <DatePicker borderType="bordered" />

  const TimeRangeOptions = <RangePicker borderType="bordered" />

  const Operators = (
    <Select borderType="bordered" defaultValue={operators[0].value}>
      {operators.map(({ value, label }) => (
        <Option key={value} value={value} title={label}>
          {label}
        </Option>
      ))}
    </Select>
  )

  const Employees = (
    <Select borderType="bordered" defaultValue={employees[0].value}>
      {employees.map(({ value, label }) => (
        <Option key={value} value={value} title={label}>
          {label}
        </Option>
      ))}
    </Select>
  )

  const fields = [
    {
      name: 'find.time',
      label: '发现时间',
      required: true,
      operators: TimeOperators,
      assignOptions: {
        '==': TimeEqualOptions,
        '!=': TimeEqualOptions,
        '>= && <=': TimeRangeOptions,
        default: TimeDateOptions,
      },
    },
    {
      name: 'finder.empno',
      label: '发现人.工号',
      operators: Operators,
      assignOptions: { default: Employees },
    },
    {
      name: 'processor.empno',
      label: '处理人.工号',
      operators: Operators,
      assignOptions: { default: Employees },
    },
    {
      name: 'repairer.empno',
      label: '修复人.工号',
      operators: Operators,
      assignOptions: { default: Employees },
    },
    {
      name: 'verifier.empno',
      label: '验证人.工号',
      operators: Operators,
      assignOptions: { default: Employees },
    },
    {
      name: 'status',
      label: '状态',
      operators: Operators,
      assignOptions: {
        default: (
          <Select borderType="bordered" defaultValue={status[0].value}>
            {status.map(({ value, label }) => (
              <Option key={value} value={value} title={label}>
                {label}
              </Option>
            ))}
          </Select>
        ),
      },
    },
  ]

  const defaultSchemes = [
    {
      name: '我创建的',
      preset: true,
      items: [
        { fieldName: 'find.time', operator: '==', value: 'pastYear' },
        { fieldName: 'finder.empno', operator: '==', value: '0001' },
        { fieldName: 'status', operator: '!=', value: 'invalid' },
      ],
    },
    {
      name: '我处理的',
      preset: true,
      items: [
        { fieldName: 'find.time', operator: '==', value: 'pastYear' },
        { fieldName: 'processor.empno', operator: '==', value: '0001' },
      ],
    },
    {
      name: '我修复的',
      preset: true,
      items: [
        { fieldName: 'find.time', operator: '==', value: 'pastYear' },
        { fieldName: 'repairer.empno', operator: '==', value: '0001' },
      ],
    },
    {
      name: '我验证的',
      preset: true,
      items: [
        { fieldName: 'find.time', operator: '==', value: 'pastYear' },
        { fieldName: 'verifier.empno', operator: '==', value: '0001' },
      ],
    },
  ]
  const [schemes, setSchemes] = React.useState(defaultSchemes)

  const defaultValue = { scheme: defaultSchemes[0] }
  const [value, setValue] = React.useState(defaultValue)

  const handleChange = (value) => {
    console.log('value: ', value)
    setValue(value)
  }

  const handleSchemeSave = (scheme) => {
    if (scheme.name) {
      const nextSchemes = schemes.slice(0)
      const schemeIndex = nextSchemes.findIndex(({ name }) => name === scheme.name)
      if (schemeIndex > -1) {
        if (scheme.preset) {
          Message.error('预置方案不能修改')
        } else {
          nextSchemes.splice(schemeIndex, 1, scheme)
        }
      } else {
        delete scheme.preset
        nextSchemes.push(scheme)
      }

      if (JSON.stringify(schemes) !== JSON.stringify(nextSchemes)) {
        setSchemes(nextSchemes)
        setValue({ scheme })
        Message.success('保存成功')
      }
    } else {
      Message.warning('方案名称不能为空，请检查')
    }
  }

  const handleDropdownClick = (scheme, key) => {
    const mapMsg = {
      setDefault: '设为默认方案',
      share: '分享方案',
    }
    if (key === 'remove') {
      if (scheme.preset) {
        Message.error(`预置方案不能删除`)
      } else {
        const nextSchemes = schemes.filter(({ name }) => name !== scheme.name)
        setSchemes(nextSchemes)
        setValue({})
      }
    } else {
      Message.success(`你点击了 ‘${mapMsg[key]}’ 菜单`)
    }
  }

  const getSchemeSettingMenu = (scheme) => {
    return (
      <Dropdown.Menu onClick={handleDropdownClick.bind(null, scheme)}>
        <Dropdown.Item key="setDefault">设为默认方案</Dropdown.Item>
        <Dropdown.Item key="remove">删除方案</Dropdown.Item>
        <Dropdown.Item key="share">分享方案</Dropdown.Item>
      </Dropdown.Menu>
    )
  }

  return (
    <Filter
      style={{ margin: '0 20px' }}
      title="缺陷列表"
      fields={fields}
      schemes={schemes}
      search={searchProps}
      defaultSpread
      defaultTabKey="scheme"
      conditions={conditions}
      onChange={handleChange}
      value={value}
      onSchemeSave={handleSchemeSave}
      getSchemeSettingMenu={getSchemeSettingMenu}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# form
---
category: Components
type: 表单
order: 5
title: Form
subtitle: 表单
---

表单是一种以结构化的方式输入信息、校验信息的组件。

## 使用场景

- 需要收集信息时，如：注册。
- 需要校验信息时，如：登录。

## API

### Form

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| className | 传入表单的自定义类名 | string | | | 1.0.0 |
| defaultValue | 配置`Form.Item`的默认值。设置后，会根据 `Form.Item` 的 `name` 进行内容的默认值配置 | { string: any } | `undefined` | | 1.0.0|
| disabled | 表单是否禁用 | boolean | false ||1.0.0 |
| form | 通过`Form.useForm()`创建的实例对象 | FormInstance | | | 1.0.0 |
| labelAlign | 标签的对齐方式 | LabelAlign | 'left' | `'left' | 'right'` | 1.0.0 |
| labelWidth | 标签的宽度 | `string | number` | | | 1.0.0 |
| layout | 表单布局 | `FormLayout` | `'vertical'` | `'horizontal' | 'vertical' | 'inline'` | 1.0.0 |
| name | 表单名称 | `string` | | | 1.0.0 |
| wrappedWidth | 输入控件宽度 | `string | number` | | | 1.0.0 |
| onFinish | 提交表单且数据验证成功后回调事件 | `function(values)` | | | 1.0.0 |
| onFinishFailed | 提交表单且数据验证失败后回调事件 | `function({ values, errorFields })` | | | 1.0.0 |
| onValuesChange | 字段值更新时触发回调事件 | `function({changedValues, allValues})` | | | 1.0.0 |

### Form.Item
| 属性              | 说明 | 类型 | 默认值 | 可选值 | 版本         |
|-----------------| --- | --- | --- | --- |------------|
| className       | 传入表单的自定义类名 | string | | | 1.0.0      |
| defaultValue    | 默认值 | { string: any } | | | 1.0.0      |
| disabled        | 表单是否禁用 | boolean | false ||1.0.0 |
| hidden          | 是否隐藏 | boolean | | | 1.0.0      |
| label           | 标签内容 | `string | number` | |            | 1.0.0 |
| labelAlign      | 标签的对齐方式 | LabelAlign | 'left' | `'left' | 'right'`   | 1.0.0 |
| labelWidth      | 标签的宽度 | `string | number` | |            | 1.0.0 |
| layout          | 表单布局 | `FormLayout` | `'vertical'` | `'horizontal' | 'vertical' | 'inline'` | 1.0.0 |
| name            | item名称 | `string` | | | 1.0.0      |
| required        | 是否必录 | `boolean` | `false` | | 1.0.0      |
| rules           | 校验规则 | `Rule[]` | | | 1.0.0      |
| syncValueTrigger | 自定义同步值的事件 | `string \| { event: string; valueGetter?: (props: any, event: any) => any; delay?: boolean }` | - | -  | 1.8.45 |
| validateTrigger | 字段校验的时机 | `string` | `'onchange'` | | 1.0.0      |
| wrappedWidth    | 输入控件宽度 | `string | number` | |            | 1.0.0 |
| htmlFor         | 设置子元素 label htmlFor 属性 | string | | | 1.6.7      |
| extra         | 额外的提示信息 | ReactNode | | | 1.7.25      |

### FormInstance
| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| getFieldError | 获取对应字段名的错误信息 | `(name: NamePath) => string | undefined` | | | 1.0.0 |
| getFieldsError | 获取一组字段名对应的错误信息 | `(nameList?: NamePath[]) => FieldError` | | | 1.0.0 |
| getFieldsValue | 获取一组字段名对应的值 | `(namePathList?: NamePath[]) => any` | | | 1.0.0 |
| getFieldValue | 获取对应字段名的值 | `(name: NamePath) => any` |||1.0.0|
| resetFields | 重置一组字段到 `defaultValues` | | | | 1.0.0 |
| setFieldsValue | 设置表单的值 | `(value: Values) => void` | | | 1.0.0 |
| setFieldValue | 设置表单指定字段值 | `(name: NamePath, value: Values) => void` | | | 1.0.0 |
| submit | 提交表单 | `() => void` | | | 1.0.0 |
| validateFields | 触发表单校验 | `(namePathList?: NamePath[]) => Promise<Values>` | | | 1.0.0 |
| valuePropName | 子节点的值的属性，如 Switch 的是 'checked'。 | string | | `value` | 1.3.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-form-field-color | --kd-g-color-text-secondary | #666 |
|  | --kd-c-form-error-color | --kd-g-color-error | #fb2323 |
|  | --kd-c-form-extra-color | --kd-g-color-text-third | #999 |
| font | --kd-c-form-field-label-font-size | - | 12px |
|  | --kd-c-form-field-message-font-size | - | 12px |
| line-height | --kd-c-form-field-label-line-height | - | 18px |
|  | --kd-c-form-field-message-line-height | - | 18px |
| spacing | --kd-c-form-field-spacing-margin-right | - | 30px |
|  | --kd-c-form-field-spacing-margin-bottom | - | 22px |
|  | --kd-c-form-field-message-spacing-padding-horizontal | - | 2px |
|  | --kd-c-form-field-message-spacing-padding-vertical | - | 8px |
|  | --kd-c-form-field-label-spacing-margin-bottom | - | 5px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const onChange = (e) => {
    console.log('input', e.target.value)
  }

  return (
    <div className="demo">
      <Form
        layout="vertical"
        labelWidth={100}
        onValuesChange={(changedValue, values) => {
          console.log('form', changedValue, values)
        }}
        onFinish={(val) => console.log('submit', val)}>
        <Form.Item
          label="用户名"
          name="username"
          required
          validateTrigger="onBlur">
          <Input onChange={onChange} />
        </Form.Item>
        <Form.Item label="密码" name="password" required>
          <Input type="password" />
        </Form.Item>
        <Button htmlType="submit">提交</Button>
        <Button htmlType="reset" style={{marginLeft: 10}}>重置</Button>
      </Form>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### callFormFunction\n
---
title: 表单方法调用
order: 1
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input, Select, Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [form] = Form.useForm()

  const handleResetClick = () => {
    form.resetFields()
  }

  const handleSubmitClick = () => {
    form.submit()
  }

  return (
    <div className="demo" style={{ width: '500px' }}>
      <Form
        layout="vertical"
        labelWidth={80}
        form={form}
        onValuesChange={(changedValue, values) => {
          console.log(changedValue, values)
        }}
        onFinish={(val) => console.log(val)}>
        <Form.Item label="姓名" name="name" required>
          <Input />
        </Form.Item>
        <Form.Item label="性别" name="gender" required>
          <Select placeholder="请选择" allowClear>
            <Select.Option value="male">男</Select.Option>
            <Select.Option value="female">女</Select.Option>
          </Select>
        </Form.Item>
        <Form.Item label="血型" name="blood" required>
          <Radio.Group>
            <Radio value={1}>A</Radio>
            <Radio value={2}>B</Radio>
            <Radio value={3}>O</Radio>
            <Radio value={4}>AB</Radio>
          </Radio.Group>
        </Form.Item>
        <div>
          <Button htmlType="submit">提交</Button>
          <Button htmlType="reset" style={{marginLeft: 10}}>重置</Button>
        </div>
        <br/>
        <div>
          <Button onClick={handleSubmitClick}>方法提交</Button>
          <Button onClick={handleResetClick} style={{marginLeft: 10}}>方法重置</Button>
        </div>
      </Form>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### formLayout\n
---
title: 表单布局
order: 2
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input, Select, Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [form] = Form.useForm()
  const [layout, setLayout] = React.useState('horizontal')

  const onChangeLayout = (e) => {
    setLayout(e.target.value)
  }

  return (
    <div className="demo" style={{ width: '800px' }}>
      <Form
        labelWidth={50}
        form={form}
        layout={layout}
        onFinish={(val) => console.log(val)}>
        <Form.Item label="布局" name="layout">
          <Radio.Group defaultValue={layout} onChange={onChangeLayout}>
            <Radio.Button value="horizontal">Horizontal</Radio.Button>
            <Radio.Button value="vertical">Vertical</Radio.Button>
            <Radio.Button value="inline">Inline</Radio.Button>
          </Radio.Group>
        </Form.Item>
        <Form.Item label="姓名" name="name" required>
          <Input />
        </Form.Item>
        <Form.Item label="性别" name="gender" required>
          <Select placeholder="请选择" allowClear>
            <Select.Option value="male">男</Select.Option>
            <Select.Option value="female">女</Select.Option>
          </Select>
        </Form.Item>
        <br />
        <Button type="primary" htmlType="submit">提交</Button>
      </Form>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### login\n
---
title: 登录框
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [form] = Form.useForm()

  return (
    <div className="demo" style={{ width: '200px' }}>
      <Form
        labelWidth={200}
        form={form}
        onValuesChange={(changedValue, values) => {
          console.log(changedValue, values)
        }}
        onFinish={(val) => console.log(val)}>
        <Form.Item name="用户名" rules={[{ required: true, message: '用户名是必填项' }]}>
          <Input placeholder="Username" />
        </Form.Item>
        <Form.Item
          name="密码"
          rules={[
            { required: true, message: '密码是必填项'},
            {min: 3, message: '密码至少3位'},
          ]}>
          <Input placeholder="Password" />
        </Form.Item>
        <br />
        <Button type="primary" htmlType="submit">提交</Button>
      </Form>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### require\n
---
title: 必选样式
order: 4
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [form] = Form.useForm()

  return (
    <div className="demo" style={{ width: '200px' }}>
      <Form
        labelWidth={100}
        form={form}
        onValuesChange={(changedValue, values) => {
          console.log(changedValue, values)
        }}
        onFinish={(val) => console.log(val)}>
        <Form.Item label="姓名" name="note" required>
          <Input />
        </Form.Item>
        <Form.Item label="性别" name="gender">
          <Input />
        </Form.Item>
        <Form.Item label="年龄" name="age" rules={[{ required: true, message: '请输入年龄' }]}>
          <Input />
        </Form.Item>
        <br />
        <Button type="primary" htmlType="submit">提交</Button>
      </Form>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### syncValuetrigger\n
---
title: 自定义同步值的事件
order: 7
---

通过 `syncValueTrigger` 配置项，可以自定义同步值的事件。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input } from '@kdcloudjs/kdesign'
const Demo = () => {
  const [form] = Form.useForm()
  const [value, setValue] = React.useState(1)
  const onClick = (e) => {
    console.log('input', e.target.value)
    setValue(value + 1)
  }
  const onSubmit = () => {
    form
      .validateFields()
      .then((res) => {
        console.log('success:', res)
      })
      .catch((e) => console.log('error:', e))
  }
  return (
    <div className="demo">
      <Form
        layout="vertical"
        labelWidth={100}
        onValuesChange={(changedValue, values) => {
          console.log('form', changedValue, values)
        }}
        form={form}
        onFinish={(val) => console.log('submit', val)}>
        <Form.Item
          label="用户名"
          name="username"
          required
          validateTrigger="onBlur"
          syncValueTrigger={{
            event: "onClick",
            valueGetter: (props, event) => props.value + 1,
            delay: true
          }}
          rules={[
            {
              validator: (_, value) => {
                console.log('rules====', _, value)
                if (value >= 6) {
                  return Promise.resolve()
                }
                return Promise.reject(new Error('请输入至少6!'))
              }
            }
          ]}>
          <Input onClick={onClick} value={value} />
        </Form.Item>
        <Form.Item
          label="密码"
          name="password"
          required
          rules={[
            {
              validator: (_, value) => {
                if (!value || value.length >= 6) {
                  return Promise.resolve()
                }
                return Promise.reject(new Error('请输入至少6位字符!'))
              }
            }
          ]}>
          <Input type="password" />
        </Form.Item>
        <Form.Item
          label="确认密码"
          name="passwordConfirm"
          required
          rules={[
            ({ getFieldValue }) => ({
              validator(_, value) {
                console.log('password:', getFieldValue('password'))
                if (!value || value === getFieldValue('password')) {
                  return Promise.resolve()
                }
                return Promise.reject(new Error('两次输入不一致'))
              }
            })
          ]}>
          <Input type="password" />
        </Form.Item>
        <Button onClick={onSubmit}>提交</Button>
        <Button
          htmlType="reset"
          style={{
            marginLeft: 10
          }}>
          重置
        </Button>
      </Form>
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
\n### validator\n
---
title: 校验
order: 6
---

Form 组件的校验使用 `async-validator.js` 更多校验规则可参考 [async-validator 官网](https://www.npmjs.com/package/async-validator)

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Form, Input } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [form] = Form.useForm()

  const onChange = (e) => {
    console.log('input', e.target.value)
  }

  const onSubmit = () => {
    form
      .validateFields()
      .then((res) => {
        console.log('success:', res)
      })
      .catch((e) => console.log('error:', e))
  }

  return (
    <div className="demo">
      <Form
        layout="vertical"
        labelWidth={100}
        onValuesChange={(changedValue, values) => {
          console.log('form', changedValue, values)
        }}
        form={form}
        onFinish={(val) => console.log('submit', val)}>
        <Form.Item
          label="用户名"
          name="username"
          required
          validateTrigger="onBlur"
          rules={[
            { required: true, message: '请输入' },
            { min: 6, message: '请输入至少6位字符' },
          ]}>
          <Input onChange={onChange} />
        </Form.Item>
        <Form.Item
          label="密码"
          name="password"
          required
          rules={[
            {
              validator: (_, value) => {
                if (!value || value.length >= 6) {
                  return Promise.resolve()
                }
                return Promise.reject(new Error('请输入至少6位字符!'))
              },
            },
          ]}>
          <Input type="password" />
        </Form.Item>
        <Form.Item
          label="确认密码"
          name="passwordConfirm"
          required
          rules={[
            ({ getFieldValue }) => ({
              validator(_, value) {
                console.log('password:', getFieldValue('password'))
                if (!value || value === getFieldValue('password')) {
                  return Promise.resolve()
                }
                return Promise.reject(new Error('两次输入不一致'))
              },
            })
          ]}>
          <Input type="password" />
        </Form.Item>
        <Button onClick={onSubmit}>提交</Button>
        <Button htmlType="reset" style={{marginLeft: 10}}>重置</Button>
      </Form>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# geo-zone-picker
---
category: Components
type: 表单
title: GeoZonePicker
subtitle: 行政区划
---

行政区划组件是一种选择国家和选择地区的组件。

## 使用场景

### 在以下情况下使用行政区划

需要选择国家和地区时。

### 如果出现以下情况，请勿使用行政区划

- 只需要选择城市时，使用城市选择。
- 只需要选择国家时，使用选择器。

## API

| 属性            | 说明                       | 类型          | 默认值 | 可选值      | 版本   |
| --------------- | -------------------------- | ------------- | ---------- | ----------- | ------ |
| bordered        | 开启圆框，默认为下划线边框 | boolean       | false  | -           | 1.7.48 |
| className       | 传入组件的自定义类名       | string        |        |             | 1.7.48 |
| countryList     | 国家列表                   | {code,name}[] | -      | -           | 1.7.48 |
| disabled        | 禁用行政区划               | boolean       | false  |             | 1.7.48 |
| defaultCountry  | 默认选中国家               | string        | -      | -           | 1.7.48 |
| geoZoneData     | 行政区划数据               | string        | -      | -           | 1.7.48 |
| level           | 展示到指定的行政区划级别   | number        | 3             | `1` `2` `3` | 1.7.48 |
| provinceGroup   | 省级区划分组               | string        | -      | -           | 1.7.48 |
| showSearch      | 国家面板是否展示搜索框     | boolean       | `true` |           | 1.7.48 |
| tabOptions      | 展示tab行政区划层级名称       | string[]        | `['省', '市','县']`| - | 1.7.48 |
| onClear         | 清除回调                   | () => void    |        | -           | 1.7.48 |
| onChange        | 切换行政区划回调函数       | () => void    | -      | -           | 1.7.48 |
| onCountryChange | 切换国家回调函数           | string        | -      | -           | 1.7.48 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-geo-zone-picker-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-geo-zone-picker-color-border | - | #949494 |
|  | --kd-c-geo-zone-picker-color-border-active | - | #0a48c4 |
|  | --kd-c-geo-zone-picker-color-border-hover | - | #0a48c4 |
|  | --kd-c-geo-zone-picker-color-border-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-geo-zone-picker-dropdown-color-background | --kd-g-color-background | #fff |
|  | --kd-c-geo-zone-picker-highlight-color-text | - | #0a48c4 |
|  | --kd-c-geo-zone-picker-country-item-color-bg-active | - | #edf6ff |
|  | --kd-c-geo-zone-picker-country-item-color-bg-hover | - | #f5f5f5 |
| font | --kd-c-geo-zone-picker-font-size | - | 12px |
| line-height | --kd-c-geo-zone-picker-input-line-height | - | 16px |
| sizing | --kd-c-geo-zone-picker-sizing-height | - | 32px |
| z-index | --kd-c-geo-zone-picker-z-index | - | 1050 |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

由于行政区划数据量较大，下面例子中只截取了一部分数据作为演示。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { GeoZonePicker } from '@kdcloudjs/kdesign'
import type { IGeoZonePickerProps } from '@kdcloudjs/kdesign'

const Demo = () => {
const countrys: IGeoZonePickerProps['countryList'] = [
    { code: '001', name: '中国' },
    { code: '002', name: '美国' },
    { code: '003', name: '印度' },
    { code: '004', name: '中非共和国' },
  ]
  const chineseRegion: IGeoZonePickerProps['geoZoneData'] = [
    {
      code: '11',
      name: '北京市',
      group: 'B',
      children: [
        {
          code: '1101',
          name: '市辖区',
          children: [
            {
              code: '110101',
              name: '东城区',
            },
            {
              code: '110102',
              name: '西城区',
            },
            {
              code: '110105',
              name: '朝阳区',
            },
            {
              code: '110106',
              name: '丰台区',
            },
            {
              code: '110107',
              name: '石景山区',
            },
            {
              code: '110108',
              name: '海淀区',
            },
            {
              code: '110109',
              name: '门头沟区',
            },
            {
              code: '110111',
              name: '房山区',
            },
            {
              code: '110112',
              name: '通州区',
            },
            {
              code: '110113',
              name: '顺义区',
            },
            {
              code: '110114',
              name: '昌平区',
            },
            {
              code: '110115',
              name: '大兴区',
            },
            {
              code: '110116',
              name: '怀柔区',
            },
            {
              code: '110117',
              name: '平谷区',
            },
            {
              code: '110118',
              name: '密云区',
            },
            {
              code: '110119',
              name: '延庆区',
            },
          ],
        },
      ],
    },
    {
      code: '33',
      name: '浙江省',
      group: 'Z',
      children: [
        {
          code: '3302',
          name: '宁波市',
          children: [
            {
              code: '330203',
              name: '海曙区',
            },
            {
              code: '330205',
              name: '江北区',
            },
            {
              code: '330206',
              name: '北仑区',
            },
            {
              code: '330211',
              name: '镇海区',
            },
            {
              code: '330212',
              name: '鄞州区',
            },
            {
              code: '330213',
              name: '奉化区',
            },
            {
              code: '330225',
              name: '象山县',
            },
            {
              code: '330226',
              name: '宁海县',
            },
            {
              code: '330281',
              name: '余姚市',
            },
            {
              code: '330282',
              name: '慈溪市',
            },
          ],
        },
        {
          code: '3304',
          name: '嘉兴市',
          children: [
            {
              code: '330402',
              name: '南湖区',
            },
            {
              code: '330411',
              name: '秀洲区',
            },
            {
              code: '330421',
              name: '嘉善县',
            },
            {
              code: '330424',
              name: '海盐县',
            },
            {
              code: '330481',
              name: '海宁市',
            },
            {
              code: '330482',
              name: '平湖市',
            },
            {
              code: '330483',
              name: '桐乡市',
            },
          ],
        },
        {
          code: '3306',
          name: '绍兴市',
          children: [
            {
              code: '330602',
              name: '越城区',
            },
            {
              code: '330603',
              name: '柯桥区',
            },
            {
              code: '330604',
              name: '上虞区',
            },
            {
              code: '330624',
              name: '新昌县',
            },
            {
              code: '330681',
              name: '诸暨市',
            },
            {
              code: '330683',
              name: '嵊州市',
            },
          ],
        },
      ],
    },
  ]

  const provinceGroup: IGeoZonePickerProps['provinceGroup'] = [
    ['A', 'B', 'C', 'D', 'E', 'F', 'G'],
    ['H', 'I', 'J', 'K', 'L', 'M', 'N'],
    ['O', 'P', 'Q', 'R', 'S', 'T'],
    ['U', 'V', 'W', 'X', 'Y', 'Z'],
  ]

  const [geoZoneData, setGeoZoneData] = React.useState<IGeoZonePickerProps['geoZoneData'] | undefined>(undefined)
  const [tabOptions, setTabOptions] = React.useState<IGeoZonePickerProps['tabOptions']>(['省', '市','县'])
  const handleChange: IGeoZonePickerProps['onChange'] = (value) => {
    console.log(value)
  }
  const handleCountryChange: IGeoZonePickerProps['onCountryChange'] = (value) => {
    if (value.name === '中国') {
      setGeoZoneData(chineseRegion)
      setTabOptions(['省', '市','县'])
    } else if (value.name === '美国') {
      setGeoZoneData([])
      setTabOptions(['州', '市','县'])
      console.log('美国')
    } else if (value.name === '印度') {
      setGeoZoneData([])
      setTabOptions(['邦', '区','县'])
      console.log('印度')
    }
  }
  return (
    <div>
      <GeoZonePicker
        geoZoneData={geoZoneData}
        countryList={countrys}
        provinceGroup={provinceGroup}
        onChange={handleChange}
        onCountryChange={handleCountryChange}
        tabOptions={tabOptions}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### bordered\n
---
title: 边框类型
order: 3
---

我们提供带全边框和无边框两种边框类型的输入框，配置属性 `bordered` 即可在类型间切换。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { GeoZonePicker } from '@kdcloudjs/kdesign'
import type { IGeoZonePickerProps } from '@kdcloudjs/kdesign'

function Demo() {
  const countrys: IGeoZonePickerProps['countryList'] = [
    { code: '001', name: '中国' },
    { code: '002', name: '美国' },
    { code: '003', name: '印度' },
    { code: '004', name: '中非共和国' },
  ]
  const chineseRegion:IGeoZonePickerProps['geoZoneData'] = [
    {
      code: '11',
      name: '北京市',
      group: 'B',
      children: [
        {
          code: '1101',
          name: '市辖区',
          children: [
            {
              code: '110101',
              name: '东城区',
            },
            {
              code: '110102',
              name: '西城区',
            },
            {
              code: '110105',
              name: '朝阳区',
            },
            {
              code: '110106',
              name: '丰台区',
            },
            {
              code: '110107',
              name: '石景山区',
            },
            {
              code: '110108',
              name: '海淀区',
            },
            {
              code: '110109',
              name: '门头沟区',
            },
            {
              code: '110111',
              name: '房山区',
            },
            {
              code: '110112',
              name: '通州区',
            },
            {
              code: '110113',
              name: '顺义区',
            },
            {
              code: '110114',
              name: '昌平区',
            },
            {
              code: '110115',
              name: '大兴区',
            },
            {
              code: '110116',
              name: '怀柔区',
            },
            {
              code: '110117',
              name: '平谷区',
            },
            {
              code: '110118',
              name: '密云区',
            },
            {
              code: '110119',
              name: '延庆区',
            },
          ],
        },
      ],
    },
  ]

  const provinceGroup:IGeoZonePickerProps['provinceGroup'] = [
    ['A', 'B', 'C', 'D', 'E', 'F', 'G'],
    ['H', 'I', 'J', 'K', 'L', 'M', 'N'],
    ['O', 'P', 'Q', 'R', 'S', 'T'],
    ['U', 'V', 'W', 'X', 'Y', 'Z'],
  ]

  const [geoZoneData, setGeoZoneData] = React.useState<IGeoZonePickerProps['geoZoneData'] | undefined>(undefined)
  const [tabOptions, setTabOptions] = React.useState<IGeoZonePickerProps['tabOptions']>(['省', '市','县'])

  const handleChange: IGeoZonePickerProps['onChange'] = (value) => {
    console.log(value)
  }
  const handleCountryChange: IGeoZonePickerProps['onCountryChange'] = (value) => {
    if (value.name === '中国') {
      setGeoZoneData(chineseRegion)
      setTabOptions(['省', '市','县'])
    } else if (value.name === '美国') {
      setGeoZoneData([])
      setTabOptions(['州', '市','县'])
      console.log('美国')
    } else if (value.name === '印度') {
      setGeoZoneData([])
      setTabOptions(['邦', '区','县'])
      console.log('印度')
    }
  }
  return (
    <div>
      <GeoZonePicker
        geoZoneData={geoZoneData}
        countryList={countrys}
        provinceGroup={provinceGroup}
        onChange={handleChange}
        onCountryChange={handleCountryChange}
        tabOptions={tabOptions}
        bordered
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### default\n
---
title: 默认国家
order: 1
---

可设置默认显示的国家

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { GeoZonePicker } from '@kdcloudjs/kdesign'
import type { IGeoZonePickerProps } from '@kdcloudjs/kdesign'

function Demo() {
  const countrys: IGeoZonePickerProps['countryList'] = [
    { code: '001', name: '中国' },
    { code: '002', name: '美国' },
    { code: '003', name: '印度' },
    { code: '004', name: '中非共和国' },
  ]
  const chineseRegion:IGeoZonePickerProps['geoZoneData'] = [
    {
        "code": "11",
        "name": "北京市",
        "group": "B",
        "children": [
            {
                "code": "1101",
                "name": "市辖区",
                "children": [
                    {
                        "code": "110101",
                        "name": "东城区"
                    },
                    {
                        "code": "110102",
                        "name": "西城区"
                    },
                    {
                        "code": "110105",
                        "name": "朝阳区"
                    },
                    {
                        "code": "110106",
                        "name": "丰台区"
                    },
                    {
                        "code": "110107",
                        "name": "石景山区"
                    },
                    {
                        "code": "110108",
                        "name": "海淀区"
                    },
                    {
                        "code": "110109",
                        "name": "门头沟区"
                    },
                    {
                        "code": "110111",
                        "name": "房山区"
                    },
                    {
                        "code": "110112",
                        "name": "通州区"
                    },
                    {
                        "code": "110113",
                        "name": "顺义区"
                    },
                    {
                        "code": "110114",
                        "name": "昌平区"
                    },
                    {
                        "code": "110115",
                        "name": "大兴区"
                    },
                    {
                        "code": "110116",
                        "name": "怀柔区"
                    },
                    {
                        "code": "110117",
                        "name": "平谷区"
                    },
                    {
                        "code": "110118",
                        "name": "密云区"
                    },
                    {
                        "code": "110119",
                        "name": "延庆区"
                    }
                ]
            }
        ]
    },
    {
        "code": "13",
        "name": "河北省",
        "group": "H",
        "children": [
            {
                "code": "1301",
                "name": "石家庄市",
                "children": [
                    {
                        "code": "130102",
                        "name": "长安区"
                    },
                    {
                        "code": "130104",
                        "name": "桥西区"
                    },
                    {
                        "code": "130105",
                        "name": "新华区"
                    },
                    {
                        "code": "130107",
                        "name": "井陉矿区"
                    },
                    {
                        "code": "130108",
                        "name": "裕华区"
                    },
                    {
                        "code": "130109",
                        "name": "藁城区"
                    },
                    {
                        "code": "130110",
                        "name": "鹿泉区"
                    },
                    {
                        "code": "130111",
                        "name": "栾城区"
                    },
                    {
                        "code": "130121",
                        "name": "井陉县"
                    },
                    {
                        "code": "130123",
                        "name": "正定县"
                    },
                    {
                        "code": "130125",
                        "name": "行唐县"
                    },
                    {
                        "code": "130126",
                        "name": "灵寿县"
                    },
                    {
                        "code": "130127",
                        "name": "高邑县"
                    },
                    {
                        "code": "130128",
                        "name": "深泽县"
                    },
                    {
                        "code": "130129",
                        "name": "赞皇县"
                    },
                    {
                        "code": "130130",
                        "name": "无极县"
                    },
                    {
                        "code": "130131",
                        "name": "平山县"
                    },
                    {
                        "code": "130132",
                        "name": "元氏县"
                    },
                    {
                        "code": "130133",
                        "name": "赵县"
                    },
                    {
                        "code": "130171",
                        "name": "石家庄高新技术产业开发区"
                    },
                    {
                        "code": "130172",
                        "name": "石家庄循环化工园区"
                    },
                    {
                        "code": "130181",
                        "name": "辛集市"
                    },
                    {
                        "code": "130183",
                        "name": "晋州市"
                    },
                    {
                        "code": "130184",
                        "name": "新乐市"
                    }
                ]
            },
            {
                "code": "1302",
                "name": "唐山市",
                "children": [
                    {
                        "code": "130202",
                        "name": "路南区"
                    },
                    {
                        "code": "130203",
                        "name": "路北区"
                    },
                    {
                        "code": "130204",
                        "name": "古冶区"
                    },
                    {
                        "code": "130205",
                        "name": "开平区"
                    },
                    {
                        "code": "130207",
                        "name": "丰南区"
                    },
                    {
                        "code": "130208",
                        "name": "丰润区"
                    },
                    {
                        "code": "130209",
                        "name": "曹妃甸区"
                    },
                    {
                        "code": "130224",
                        "name": "滦南县"
                    },
                    {
                        "code": "130225",
                        "name": "乐亭县"
                    },
                    {
                        "code": "130227",
                        "name": "迁西县"
                    },
                    {
                        "code": "130229",
                        "name": "玉田县"
                    },
                    {
                        "code": "130271",
                        "name": "河北唐山芦台经济开发区"
                    },
                    {
                        "code": "130272",
                        "name": "唐山市汉沽管理区"
                    },
                    {
                        "code": "130273",
                        "name": "唐山高新技术产业开发区"
                    },
                    {
                        "code": "130274",
                        "name": "河北唐山海港经济开发区"
                    },
                    {
                        "code": "130281",
                        "name": "遵化市"
                    },
                    {
                        "code": "130283",
                        "name": "迁安市"
                    },
                    {
                        "code": "130284",
                        "name": "滦州市"
                    }
                ]
            },
            {
                "code": "1303",
                "name": "秦皇岛市",
                "children": [
                    {
                        "code": "130302",
                        "name": "海港区"
                    },
                    {
                        "code": "130303",
                        "name": "山海关区"
                    },
                    {
                        "code": "130304",
                        "name": "北戴河区"
                    },
                    {
                        "code": "130306",
                        "name": "抚宁区"
                    },
                    {
                        "code": "130321",
                        "name": "青龙满族自治县"
                    },
                    {
                        "code": "130322",
                        "name": "昌黎县"
                    },
                    {
                        "code": "130324",
                        "name": "卢龙县"
                    },
                    {
                        "code": "130371",
                        "name": "秦皇岛市经济技术开发区"
                    },
                    {
                        "code": "130372",
                        "name": "北戴河新区"
                    }
                ]
            },
            {
                "code": "1304",
                "name": "邯郸市",
                "children": [
                    {
                        "code": "130402",
                        "name": "邯山区"
                    },
                    {
                        "code": "130403",
                        "name": "丛台区"
                    },
                    {
                        "code": "130404",
                        "name": "复兴区"
                    },
                    {
                        "code": "130406",
                        "name": "峰峰矿区"
                    },
                    {
                        "code": "130407",
                        "name": "肥乡区"
                    },
                    {
                        "code": "130408",
                        "name": "永年区"
                    },
                    {
                        "code": "130423",
                        "name": "临漳县"
                    },
                    {
                        "code": "130424",
                        "name": "成安县"
                    },
                    {
                        "code": "130425",
                        "name": "大名县"
                    },
                    {
                        "code": "130426",
                        "name": "涉县"
                    },
                    {
                        "code": "130427",
                        "name": "磁县"
                    },
                    {
                        "code": "130430",
                        "name": "邱县"
                    },
                    {
                        "code": "130431",
                        "name": "鸡泽县"
                    },
                    {
                        "code": "130432",
                        "name": "广平县"
                    },
                    {
                        "code": "130433",
                        "name": "馆陶县"
                    },
                    {
                        "code": "130434",
                        "name": "魏县"
                    },
                    {
                        "code": "130435",
                        "name": "曲周县"
                    },
                    {
                        "code": "130471",
                        "name": "邯郸经济技术开发区"
                    },
                    {
                        "code": "130473",
                        "name": "邯郸冀南新区"
                    },
                    {
                        "code": "130481",
                        "name": "武安市"
                    }
                ]
            },
            {
                "code": "1305",
                "name": "邢台市",
                "children": [
                    {
                        "code": "130502",
                        "name": "襄都区"
                    },
                    {
                        "code": "130503",
                        "name": "信都区"
                    },
                    {
                        "code": "130505",
                        "name": "任泽区"
                    },
                    {
                        "code": "130506",
                        "name": "南和区"
                    },
                    {
                        "code": "130522",
                        "name": "临城县"
                    },
                    {
                        "code": "130523",
                        "name": "内丘县"
                    },
                    {
                        "code": "130524",
                        "name": "柏乡县"
                    },
                    {
                        "code": "130525",
                        "name": "隆尧县"
                    },
                    {
                        "code": "130528",
                        "name": "宁晋县"
                    },
                    {
                        "code": "130529",
                        "name": "巨鹿县"
                    },
                    {
                        "code": "130530",
                        "name": "新河县"
                    },
                    {
                        "code": "130531",
                        "name": "广宗县"
                    },
                    {
                        "code": "130532",
                        "name": "平乡县"
                    },
                    {
                        "code": "130533",
                        "name": "威县"
                    },
                    {
                        "code": "130534",
                        "name": "清河县"
                    },
                    {
                        "code": "130535",
                        "name": "临西县"
                    },
                    {
                        "code": "130571",
                        "name": "河北邢台经济开发区"
                    },
                    {
                        "code": "130581",
                        "name": "南宫市"
                    },
                    {
                        "code": "130582",
                        "name": "沙河市"
                    }
                ]
            },
            {
                "code": "1306",
                "name": "保定市",
                "children": [
                    {
                        "code": "130602",
                        "name": "竞秀区"
                    },
                    {
                        "code": "130606",
                        "name": "莲池区"
                    },
                    {
                        "code": "130607",
                        "name": "满城区"
                    },
                    {
                        "code": "130608",
                        "name": "清苑区"
                    },
                    {
                        "code": "130609",
                        "name": "徐水区"
                    },
                    {
                        "code": "130623",
                        "name": "涞水县"
                    },
                    {
                        "code": "130624",
                        "name": "阜平县"
                    },
                    {
                        "code": "130626",
                        "name": "定兴县"
                    },
                    {
                        "code": "130627",
                        "name": "唐县"
                    },
                    {
                        "code": "130628",
                        "name": "高阳县"
                    },
                    {
                        "code": "130629",
                        "name": "容城县"
                    },
                    {
                        "code": "130630",
                        "name": "涞源县"
                    },
                    {
                        "code": "130631",
                        "name": "望都县"
                    },
                    {
                        "code": "130632",
                        "name": "安新县"
                    },
                    {
                        "code": "130633",
                        "name": "易县"
                    },
                    {
                        "code": "130634",
                        "name": "曲阳县"
                    },
                    {
                        "code": "130635",
                        "name": "蠡县"
                    },
                    {
                        "code": "130636",
                        "name": "顺平县"
                    },
                    {
                        "code": "130637",
                        "name": "博野县"
                    },
                    {
                        "code": "130638",
                        "name": "雄县"
                    },
                    {
                        "code": "130671",
                        "name": "保定高新技术产业开发区"
                    },
                    {
                        "code": "130672",
                        "name": "保定白沟新城"
                    },
                    {
                        "code": "130681",
                        "name": "涿州市"
                    },
                    {
                        "code": "130682",
                        "name": "定州市"
                    },
                    {
                        "code": "130683",
                        "name": "安国市"
                    },
                    {
                        "code": "130684",
                        "name": "高碑店市"
                    }
                ]
            },
            {
                "code": "1307",
                "name": "张家口市",
                "children": [
                    {
                        "code": "130702",
                        "name": "桥东区"
                    },
                    {
                        "code": "130703",
                        "name": "桥西区"
                    },
                    {
                        "code": "130705",
                        "name": "宣化区"
                    },
                    {
                        "code": "130706",
                        "name": "下花园区"
                    },
                    {
                        "code": "130708",
                        "name": "万全区"
                    },
                    {
                        "code": "130709",
                        "name": "崇礼区"
                    },
                    {
                        "code": "130722",
                        "name": "张北县"
                    },
                    {
                        "code": "130723",
                        "name": "康保县"
                    },
                    {
                        "code": "130724",
                        "name": "沽源县"
                    },
                    {
                        "code": "130725",
                        "name": "尚义县"
                    },
                    {
                        "code": "130726",
                        "name": "蔚县"
                    },
                    {
                        "code": "130727",
                        "name": "阳原县"
                    },
                    {
                        "code": "130728",
                        "name": "怀安县"
                    },
                    {
                        "code": "130730",
                        "name": "怀来县"
                    },
                    {
                        "code": "130731",
                        "name": "涿鹿县"
                    },
                    {
                        "code": "130732",
                        "name": "赤城县"
                    },
                    {
                        "code": "130771",
                        "name": "张家口经济开发区"
                    },
                    {
                        "code": "130772",
                        "name": "张家口市察北管理区"
                    },
                    {
                        "code": "130773",
                        "name": "张家口市塞北管理区"
                    }
                ]
            },
            {
                "code": "1308",
                "name": "承德市",
                "children": [
                    {
                        "code": "130802",
                        "name": "双桥区"
                    },
                    {
                        "code": "130803",
                        "name": "双滦区"
                    },
                    {
                        "code": "130804",
                        "name": "鹰手营子矿区"
                    },
                    {
                        "code": "130821",
                        "name": "承德县"
                    },
                    {
                        "code": "130822",
                        "name": "兴隆县"
                    },
                    {
                        "code": "130824",
                        "name": "滦平县"
                    },
                    {
                        "code": "130825",
                        "name": "隆化县"
                    },
                    {
                        "code": "130826",
                        "name": "丰宁满族自治县"
                    },
                    {
                        "code": "130827",
                        "name": "宽城满族自治县"
                    },
                    {
                        "code": "130828",
                        "name": "围场满族蒙古族自治县"
                    },
                    {
                        "code": "130871",
                        "name": "承德高新技术产业开发区"
                    },
                    {
                        "code": "130881",
                        "name": "平泉市"
                    }
                ]
            },
            {
                "code": "1309",
                "name": "沧州市",
                "children": [
                    {
                        "code": "130902",
                        "name": "新华区"
                    },
                    {
                        "code": "130903",
                        "name": "运河区"
                    },
                    {
                        "code": "130921",
                        "name": "沧县"
                    },
                    {
                        "code": "130922",
                        "name": "青县"
                    },
                    {
                        "code": "130923",
                        "name": "东光县"
                    },
                    {
                        "code": "130924",
                        "name": "海兴县"
                    },
                    {
                        "code": "130925",
                        "name": "盐山县"
                    },
                    {
                        "code": "130926",
                        "name": "肃宁县"
                    },
                    {
                        "code": "130927",
                        "name": "南皮县"
                    },
                    {
                        "code": "130928",
                        "name": "吴桥县"
                    },
                    {
                        "code": "130929",
                        "name": "献县"
                    },
                    {
                        "code": "130930",
                        "name": "孟村回族自治县"
                    },
                    {
                        "code": "130971",
                        "name": "河北沧州经济开发区"
                    },
                    {
                        "code": "130972",
                        "name": "沧州高新技术产业开发区"
                    },
                    {
                        "code": "130973",
                        "name": "沧州渤海新区"
                    },
                    {
                        "code": "130981",
                        "name": "泊头市"
                    },
                    {
                        "code": "130982",
                        "name": "任丘市"
                    },
                    {
                        "code": "130983",
                        "name": "黄骅市"
                    },
                    {
                        "code": "130984",
                        "name": "河间市"
                    }
                ]
            },
            {
                "code": "1310",
                "name": "廊坊市",
                "children": [
                    {
                        "code": "131002",
                        "name": "安次区"
                    },
                    {
                        "code": "131003",
                        "name": "广阳区"
                    },
                    {
                        "code": "131022",
                        "name": "固安县"
                    },
                    {
                        "code": "131023",
                        "name": "永清县"
                    },
                    {
                        "code": "131024",
                        "name": "香河县"
                    },
                    {
                        "code": "131025",
                        "name": "大城县"
                    },
                    {
                        "code": "131026",
                        "name": "文安县"
                    },
                    {
                        "code": "131028",
                        "name": "大厂回族自治县"
                    },
                    {
                        "code": "131071",
                        "name": "廊坊经济技术开发区"
                    },
                    {
                        "code": "131081",
                        "name": "霸州市"
                    },
                    {
                        "code": "131082",
                        "name": "三河市"
                    }
                ]
            },
            {
                "code": "1311",
                "name": "衡水市",
                "children": [
                    {
                        "code": "131102",
                        "name": "桃城区"
                    },
                    {
                        "code": "131103",
                        "name": "冀州区"
                    },
                    {
                        "code": "131121",
                        "name": "枣强县"
                    },
                    {
                        "code": "131122",
                        "name": "武邑县"
                    },
                    {
                        "code": "131123",
                        "name": "武强县"
                    },
                    {
                        "code": "131124",
                        "name": "饶阳县"
                    },
                    {
                        "code": "131125",
                        "name": "安平县"
                    },
                    {
                        "code": "131126",
                        "name": "故城县"
                    },
                    {
                        "code": "131127",
                        "name": "景县"
                    },
                    {
                        "code": "131128",
                        "name": "阜城县"
                    },
                    {
                        "code": "131171",
                        "name": "河北衡水高新技术产业开发区"
                    },
                    {
                        "code": "131172",
                        "name": "衡水滨湖新区"
                    },
                    {
                        "code": "131182",
                        "name": "深州市"
                    }
                ]
            }
        ]
    },
    {
        "code": "33",
        "name": "浙江省",
        "group": "Z",
        "children": [
            {
                "code": "3301",
                "name": "杭州市",
                "children": [
                    {
                        "code": "330102",
                        "name": "上城区"
                    },
                    {
                        "code": "330105",
                        "name": "拱墅区"
                    },
                    {
                        "code": "330106",
                        "name": "西湖区"
                    },
                    {
                        "code": "330108",
                        "name": "滨江区"
                    },
                    {
                        "code": "330109",
                        "name": "萧山区"
                    },
                    {
                        "code": "330110",
                        "name": "余杭区"
                    },
                    {
                        "code": "330111",
                        "name": "富阳区"
                    },
                    {
                        "code": "330112",
                        "name": "临安区"
                    },
                    {
                        "code": "330113",
                        "name": "临平区"
                    },
                    {
                        "code": "330114",
                        "name": "钱塘区"
                    },
                    {
                        "code": "330122",
                        "name": "桐庐县"
                    },
                    {
                        "code": "330127",
                        "name": "淳安县"
                    },
                    {
                        "code": "330182",
                        "name": "建德市"
                    }
                ]
            },
            {
                "code": "3302",
                "name": "宁波市",
                "children": [
                    {
                        "code": "330203",
                        "name": "海曙区"
                    },
                    {
                        "code": "330205",
                        "name": "江北区"
                    },
                    {
                        "code": "330206",
                        "name": "北仑区"
                    },
                    {
                        "code": "330211",
                        "name": "镇海区"
                    },
                    {
                        "code": "330212",
                        "name": "鄞州区"
                    },
                    {
                        "code": "330213",
                        "name": "奉化区"
                    },
                    {
                        "code": "330225",
                        "name": "象山县"
                    },
                    {
                        "code": "330226",
                        "name": "宁海县"
                    },
                    {
                        "code": "330281",
                        "name": "余姚市"
                    },
                    {
                        "code": "330282",
                        "name": "慈溪市"
                    }
                ]
            },
            {
                "code": "3303",
                "name": "温州市",
                "children": [
                    {
                        "code": "330302",
                        "name": "鹿城区"
                    },
                    {
                        "code": "330303",
                        "name": "龙湾区"
                    },
                    {
                        "code": "330304",
                        "name": "瓯海区"
                    },
                    {
                        "code": "330305",
                        "name": "洞头区"
                    },
                    {
                        "code": "330324",
                        "name": "永嘉县"
                    },
                    {
                        "code": "330326",
                        "name": "平阳县"
                    },
                    {
                        "code": "330327",
                        "name": "苍南县"
                    },
                    {
                        "code": "330328",
                        "name": "文成县"
                    },
                    {
                        "code": "330329",
                        "name": "泰顺县"
                    },
                    {
                        "code": "330381",
                        "name": "瑞安市"
                    },
                    {
                        "code": "330382",
                        "name": "乐清市"
                    },
                    {
                        "code": "330383",
                        "name": "龙港市"
                    }
                ]
            },
            {
                "code": "3304",
                "name": "嘉兴市",
                "children": [
                    {
                        "code": "330402",
                        "name": "南湖区"
                    },
                    {
                        "code": "330411",
                        "name": "秀洲区"
                    },
                    {
                        "code": "330421",
                        "name": "嘉善县"
                    },
                    {
                        "code": "330424",
                        "name": "海盐县"
                    },
                    {
                        "code": "330481",
                        "name": "海宁市"
                    },
                    {
                        "code": "330482",
                        "name": "平湖市"
                    },
                    {
                        "code": "330483",
                        "name": "桐乡市"
                    }
                ]
            },
            {
                "code": "3305",
                "name": "湖州市",
                "children": [
                    {
                        "code": "330502",
                        "name": "吴兴区"
                    },
                    {
                        "code": "330503",
                        "name": "南浔区"
                    },
                    {
                        "code": "330521",
                        "name": "德清县"
                    },
                    {
                        "code": "330522",
                        "name": "长兴县"
                    },
                    {
                        "code": "330523",
                        "name": "安吉县"
                    }
                ]
            },
            {
                "code": "3306",
                "name": "绍兴市",
                "children": [
                    {
                        "code": "330602",
                        "name": "越城区"
                    },
                    {
                        "code": "330603",
                        "name": "柯桥区"
                    },
                    {
                        "code": "330604",
                        "name": "上虞区"
                    },
                    {
                        "code": "330624",
                        "name": "新昌县"
                    },
                    {
                        "code": "330681",
                        "name": "诸暨市"
                    },
                    {
                        "code": "330683",
                        "name": "嵊州市"
                    }
                ]
            },
            {
                "code": "3307",
                "name": "金华市",
                "children": [
                    {
                        "code": "330702",
                        "name": "婺城区"
                    },
                    {
                        "code": "330703",
                        "name": "金东区"
                    },
                    {
                        "code": "330723",
                        "name": "武义县"
                    },
                    {
                        "code": "330726",
                        "name": "浦江县"
                    },
                    {
                        "code": "330727",
                        "name": "磐安县"
                    },
                    {
                        "code": "330781",
                        "name": "兰溪市"
                    },
                    {
                        "code": "330782",
                        "name": "义乌市"
                    },
                    {
                        "code": "330783",
                        "name": "东阳市"
                    },
                    {
                        "code": "330784",
                        "name": "永康市"
                    }
                ]
            },
            {
                "code": "3308",
                "name": "衢州市",
                "children": [
                    {
                        "code": "330802",
                        "name": "柯城区"
                    },
                    {
                        "code": "330803",
                        "name": "衢江区"
                    },
                    {
                        "code": "330822",
                        "name": "常山县"
                    },
                    {
                        "code": "330824",
                        "name": "开化县"
                    },
                    {
                        "code": "330825",
                        "name": "龙游县"
                    },
                    {
                        "code": "330881",
                        "name": "江山市"
                    }
                ]
            },
            {
                "code": "3309",
                "name": "舟山市",
                "children": [
                    {
                        "code": "330902",
                        "name": "定海区"
                    },
                    {
                        "code": "330903",
                        "name": "普陀区"
                    },
                    {
                        "code": "330921",
                        "name": "岱山县"
                    },
                    {
                        "code": "330922",
                        "name": "嵊泗县"
                    }
                ]
            },
            {
                "code": "3310",
                "name": "台州市",
                "children": [
                    {
                        "code": "331002",
                        "name": "椒江区"
                    },
                    {
                        "code": "331003",
                        "name": "黄岩区"
                    },
                    {
                        "code": "331004",
                        "name": "路桥区"
                    },
                    {
                        "code": "331022",
                        "name": "三门县"
                    },
                    {
                        "code": "331023",
                        "name": "天台县"
                    },
                    {
                        "code": "331024",
                        "name": "仙居县"
                    },
                    {
                        "code": "331081",
                        "name": "温岭市"
                    },
                    {
                        "code": "331082",
                        "name": "临海市"
                    },
                    {
                        "code": "331083",
                        "name": "玉环市"
                    }
                ]
            },
            {
                "code": "3311",
                "name": "丽水市",
                "children": [
                    {
                        "code": "331102",
                        "name": "莲都区"
                    },
                    {
                        "code": "331121",
                        "name": "青田县"
                    },
                    {
                        "code": "331122",
                        "name": "缙云县"
                    },
                    {
                        "code": "331123",
                        "name": "遂昌县"
                    },
                    {
                        "code": "331124",
                        "name": "松阳县"
                    },
                    {
                        "code": "331125",
                        "name": "云和县"
                    },
                    {
                        "code": "331126",
                        "name": "庆元县"
                    },
                    {
                        "code": "331127",
                        "name": "景宁畲族自治县"
                    },
                    {
                        "code": "331181",
                        "name": "龙泉市"
                    }
                ]
            }
        ]
    },
    {
        "code": "51",
        "name": "四川省",
        "group": "S",
        "children": [
            {
                "code": "5101",
                "name": "成都市",
                "children": [
                    {
                        "code": "510104",
                        "name": "锦江区"
                    },
                    {
                        "code": "510105",
                        "name": "青羊区"
                    },
                    {
                        "code": "510106",
                        "name": "金牛区"
                    },
                    {
                        "code": "510107",
                        "name": "武侯区"
                    },
                    {
                        "code": "510108",
                        "name": "成华区"
                    },
                    {
                        "code": "510112",
                        "name": "龙泉驿区"
                    },
                    {
                        "code": "510113",
                        "name": "青白江区"
                    },
                    {
                        "code": "510114",
                        "name": "新都区"
                    },
                    {
                        "code": "510115",
                        "name": "温江区"
                    },
                    {
                        "code": "510116",
                        "name": "双流区"
                    },
                    {
                        "code": "510117",
                        "name": "郫都区"
                    },
                    {
                        "code": "510118",
                        "name": "新津区"
                    },
                    {
                        "code": "510121",
                        "name": "金堂县"
                    },
                    {
                        "code": "510129",
                        "name": "大邑县"
                    },
                    {
                        "code": "510131",
                        "name": "蒲江县"
                    },
                    {
                        "code": "510181",
                        "name": "都江堰市"
                    },
                    {
                        "code": "510182",
                        "name": "彭州市"
                    },
                    {
                        "code": "510183",
                        "name": "邛崃市"
                    },
                    {
                        "code": "510184",
                        "name": "崇州市"
                    },
                    {
                        "code": "510185",
                        "name": "简阳市"
                    }
                ]
            },
            {
                "code": "5103",
                "name": "自贡市",
                "children": [
                    {
                        "code": "510302",
                        "name": "自流井区"
                    },
                    {
                        "code": "510303",
                        "name": "贡井区"
                    },
                    {
                        "code": "510304",
                        "name": "大安区"
                    },
                    {
                        "code": "510311",
                        "name": "沿滩区"
                    },
                    {
                        "code": "510321",
                        "name": "荣县"
                    },
                    {
                        "code": "510322",
                        "name": "富顺县"
                    }
                ]
            },
            {
                "code": "5104",
                "name": "攀枝花市",
                "children": [
                    {
                        "code": "510402",
                        "name": "东区"
                    },
                    {
                        "code": "510403",
                        "name": "西区"
                    },
                    {
                        "code": "510411",
                        "name": "仁和区"
                    },
                    {
                        "code": "510421",
                        "name": "米易县"
                    },
                    {
                        "code": "510422",
                        "name": "盐边县"
                    }
                ]
            },
            {
                "code": "5105",
                "name": "泸州市",
                "children": [
                    {
                        "code": "510502",
                        "name": "江阳区"
                    },
                    {
                        "code": "510503",
                        "name": "纳溪区"
                    },
                    {
                        "code": "510504",
                        "name": "龙马潭区"
                    },
                    {
                        "code": "510521",
                        "name": "泸县"
                    },
                    {
                        "code": "510522",
                        "name": "合江县"
                    },
                    {
                        "code": "510524",
                        "name": "叙永县"
                    },
                    {
                        "code": "510525",
                        "name": "古蔺县"
                    }
                ]
            },
            {
                "code": "5106",
                "name": "德阳市",
                "children": [
                    {
                        "code": "510603",
                        "name": "旌阳区"
                    },
                    {
                        "code": "510604",
                        "name": "罗江区"
                    },
                    {
                        "code": "510623",
                        "name": "中江县"
                    },
                    {
                        "code": "510681",
                        "name": "广汉市"
                    },
                    {
                        "code": "510682",
                        "name": "什邡市"
                    },
                    {
                        "code": "510683",
                        "name": "绵竹市"
                    }
                ]
            },
            {
                "code": "5107",
                "name": "绵阳市",
                "children": [
                    {
                        "code": "510703",
                        "name": "涪城区"
                    },
                    {
                        "code": "510704",
                        "name": "游仙区"
                    },
                    {
                        "code": "510705",
                        "name": "安州区"
                    },
                    {
                        "code": "510722",
                        "name": "三台县"
                    },
                    {
                        "code": "510723",
                        "name": "盐亭县"
                    },
                    {
                        "code": "510725",
                        "name": "梓潼县"
                    },
                    {
                        "code": "510726",
                        "name": "北川羌族自治县"
                    },
                    {
                        "code": "510727",
                        "name": "平武县"
                    },
                    {
                        "code": "510781",
                        "name": "江油市"
                    }
                ]
            },
            {
                "code": "5108",
                "name": "广元市",
                "children": [
                    {
                        "code": "510802",
                        "name": "利州区"
                    },
                    {
                        "code": "510811",
                        "name": "昭化区"
                    },
                    {
                        "code": "510812",
                        "name": "朝天区"
                    },
                    {
                        "code": "510821",
                        "name": "旺苍县"
                    },
                    {
                        "code": "510822",
                        "name": "青川县"
                    },
                    {
                        "code": "510823",
                        "name": "剑阁县"
                    },
                    {
                        "code": "510824",
                        "name": "苍溪县"
                    }
                ]
            },
            {
                "code": "5109",
                "name": "遂宁市",
                "children": [
                    {
                        "code": "510903",
                        "name": "船山区"
                    },
                    {
                        "code": "510904",
                        "name": "安居区"
                    },
                    {
                        "code": "510921",
                        "name": "蓬溪县"
                    },
                    {
                        "code": "510923",
                        "name": "大英县"
                    },
                    {
                        "code": "510981",
                        "name": "射洪市"
                    }
                ]
            },
            {
                "code": "5110",
                "name": "内江市",
                "children": [
                    {
                        "code": "511002",
                        "name": "市中区"
                    },
                    {
                        "code": "511011",
                        "name": "东兴区"
                    },
                    {
                        "code": "511024",
                        "name": "威远县"
                    },
                    {
                        "code": "511025",
                        "name": "资中县"
                    },
                    {
                        "code": "511083",
                        "name": "隆昌市"
                    }
                ]
            },
            {
                "code": "5111",
                "name": "乐山市",
                "children": [
                    {
                        "code": "511102",
                        "name": "市中区"
                    },
                    {
                        "code": "511111",
                        "name": "沙湾区"
                    },
                    {
                        "code": "511112",
                        "name": "五通桥区"
                    },
                    {
                        "code": "511113",
                        "name": "金口河区"
                    },
                    {
                        "code": "511123",
                        "name": "犍为县"
                    },
                    {
                        "code": "511124",
                        "name": "井研县"
                    },
                    {
                        "code": "511126",
                        "name": "夹江县"
                    },
                    {
                        "code": "511129",
                        "name": "沐川县"
                    },
                    {
                        "code": "511132",
                        "name": "峨边彝族自治县"
                    },
                    {
                        "code": "511133",
                        "name": "马边彝族自治县"
                    },
                    {
                        "code": "511181",
                        "name": "峨眉山市"
                    }
                ]
            },
            {
                "code": "5113",
                "name": "南充市",
                "children": [
                    {
                        "code": "511302",
                        "name": "顺庆区"
                    },
                    {
                        "code": "511303",
                        "name": "高坪区"
                    },
                    {
                        "code": "511304",
                        "name": "嘉陵区"
                    },
                    {
                        "code": "511321",
                        "name": "南部县"
                    },
                    {
                        "code": "511322",
                        "name": "营山县"
                    },
                    {
                        "code": "511323",
                        "name": "蓬安县"
                    },
                    {
                        "code": "511324",
                        "name": "仪陇县"
                    },
                    {
                        "code": "511325",
                        "name": "西充县"
                    },
                    {
                        "code": "511381",
                        "name": "阆中市"
                    }
                ]
            },
            {
                "code": "5114",
                "name": "眉山市",
                "children": [
                    {
                        "code": "511402",
                        "name": "东坡区"
                    },
                    {
                        "code": "511403",
                        "name": "彭山区"
                    },
                    {
                        "code": "511421",
                        "name": "仁寿县"
                    },
                    {
                        "code": "511423",
                        "name": "洪雅县"
                    },
                    {
                        "code": "511424",
                        "name": "丹棱县"
                    },
                    {
                        "code": "511425",
                        "name": "青神县"
                    }
                ]
            },
            {
                "code": "5115",
                "name": "宜宾市",
                "children": [
                    {
                        "code": "511502",
                        "name": "翠屏区"
                    },
                    {
                        "code": "511503",
                        "name": "南溪区"
                    },
                    {
                        "code": "511504",
                        "name": "叙州区"
                    },
                    {
                        "code": "511523",
                        "name": "江安县"
                    },
                    {
                        "code": "511524",
                        "name": "长宁县"
                    },
                    {
                        "code": "511525",
                        "name": "高县"
                    },
                    {
                        "code": "511526",
                        "name": "珙县"
                    },
                    {
                        "code": "511527",
                        "name": "筠连县"
                    },
                    {
                        "code": "511528",
                        "name": "兴文县"
                    },
                    {
                        "code": "511529",
                        "name": "屏山县"
                    }
                ]
            },
            {
                "code": "5116",
                "name": "广安市",
                "children": [
                    {
                        "code": "511602",
                        "name": "广安区"
                    },
                    {
                        "code": "511603",
                        "name": "前锋区"
                    },
                    {
                        "code": "511621",
                        "name": "岳池县"
                    },
                    {
                        "code": "511622",
                        "name": "武胜县"
                    },
                    {
                        "code": "511623",
                        "name": "邻水县"
                    },
                    {
                        "code": "511681",
                        "name": "华蓥市"
                    }
                ]
            },
            {
                "code": "5117",
                "name": "达州市",
                "children": [
                    {
                        "code": "511702",
                        "name": "通川区"
                    },
                    {
                        "code": "511703",
                        "name": "达川区"
                    },
                    {
                        "code": "511722",
                        "name": "宣汉县"
                    },
                    {
                        "code": "511723",
                        "name": "开江县"
                    },
                    {
                        "code": "511724",
                        "name": "大竹县"
                    },
                    {
                        "code": "511725",
                        "name": "渠县"
                    },
                    {
                        "code": "511781",
                        "name": "万源市"
                    }
                ]
            },
            {
                "code": "5118",
                "name": "雅安市",
                "children": [
                    {
                        "code": "511802",
                        "name": "雨城区"
                    },
                    {
                        "code": "511803",
                        "name": "名山区"
                    },
                    {
                        "code": "511822",
                        "name": "荥经县"
                    },
                    {
                        "code": "511823",
                        "name": "汉源县"
                    },
                    {
                        "code": "511824",
                        "name": "石棉县"
                    },
                    {
                        "code": "511825",
                        "name": "天全县"
                    },
                    {
                        "code": "511826",
                        "name": "芦山县"
                    },
                    {
                        "code": "511827",
                        "name": "宝兴县"
                    }
                ]
            },
            {
                "code": "5119",
                "name": "巴中市",
                "children": [
                    {
                        "code": "511902",
                        "name": "巴州区"
                    },
                    {
                        "code": "511903",
                        "name": "恩阳区"
                    },
                    {
                        "code": "511921",
                        "name": "通江县"
                    },
                    {
                        "code": "511922",
                        "name": "南江县"
                    },
                    {
                        "code": "511923",
                        "name": "平昌县"
                    }
                ]
            },
            {
                "code": "5120",
                "name": "资阳市",
                "children": [
                    {
                        "code": "512002",
                        "name": "雁江区"
                    },
                    {
                        "code": "512021",
                        "name": "安岳县"
                    },
                    {
                        "code": "512022",
                        "name": "乐至县"
                    }
                ]
            },
            {
                "code": "5132",
                "name": "阿坝藏族羌族自治州",
                "children": [
                    {
                        "code": "513201",
                        "name": "马尔康市"
                    },
                    {
                        "code": "513221",
                        "name": "汶川县"
                    },
                    {
                        "code": "513222",
                        "name": "理县"
                    },
                    {
                        "code": "513223",
                        "name": "茂县"
                    },
                    {
                        "code": "513224",
                        "name": "松潘县"
                    },
                    {
                        "code": "513225",
                        "name": "九寨沟县"
                    },
                    {
                        "code": "513226",
                        "name": "金川县"
                    },
                    {
                        "code": "513227",
                        "name": "小金县"
                    },
                    {
                        "code": "513228",
                        "name": "黑水县"
                    },
                    {
                        "code": "513230",
                        "name": "壤塘县"
                    },
                    {
                        "code": "513231",
                        "name": "阿坝县"
                    },
                    {
                        "code": "513232",
                        "name": "若尔盖县"
                    },
                    {
                        "code": "513233",
                        "name": "红原县"
                    }
                ]
            },
            {
                "code": "5133",
                "name": "甘孜藏族自治州",
                "children": [
                    {
                        "code": "513301",
                        "name": "康定市"
                    },
                    {
                        "code": "513322",
                        "name": "泸定县"
                    },
                    {
                        "code": "513323",
                        "name": "丹巴县"
                    },
                    {
                        "code": "513324",
                        "name": "九龙县"
                    },
                    {
                        "code": "513325",
                        "name": "雅江县"
                    },
                    {
                        "code": "513326",
                        "name": "道孚县"
                    },
                    {
                        "code": "513327",
                        "name": "炉霍县"
                    },
                    {
                        "code": "513328",
                        "name": "甘孜县"
                    },
                    {
                        "code": "513329",
                        "name": "新龙县"
                    },
                    {
                        "code": "513330",
                        "name": "德格县"
                    },
                    {
                        "code": "513331",
                        "name": "白玉县"
                    },
                    {
                        "code": "513332",
                        "name": "石渠县"
                    },
                    {
                        "code": "513333",
                        "name": "色达县"
                    },
                    {
                        "code": "513334",
                        "name": "理塘县"
                    },
                    {
                        "code": "513335",
                        "name": "巴塘县"
                    },
                    {
                        "code": "513336",
                        "name": "乡城县"
                    },
                    {
                        "code": "513337",
                        "name": "稻城县"
                    },
                    {
                        "code": "513338",
                        "name": "得荣县"
                    }
                ]
            },
            {
                "code": "5134",
                "name": "凉山彝族自治州",
                "children": [
                    {
                        "code": "513401",
                        "name": "西昌市"
                    },
                    {
                        "code": "513402",
                        "name": "会理市"
                    },
                    {
                        "code": "513422",
                        "name": "木里藏族自治县"
                    },
                    {
                        "code": "513423",
                        "name": "盐源县"
                    },
                    {
                        "code": "513424",
                        "name": "德昌县"
                    },
                    {
                        "code": "513426",
                        "name": "会东县"
                    },
                    {
                        "code": "513427",
                        "name": "宁南县"
                    },
                    {
                        "code": "513428",
                        "name": "普格县"
                    },
                    {
                        "code": "513429",
                        "name": "布拖县"
                    },
                    {
                        "code": "513430",
                        "name": "金阳县"
                    },
                    {
                        "code": "513431",
                        "name": "昭觉县"
                    },
                    {
                        "code": "513432",
                        "name": "喜德县"
                    },
                    {
                        "code": "513433",
                        "name": "冕宁县"
                    },
                    {
                        "code": "513434",
                        "name": "越西县"
                    },
                    {
                        "code": "513435",
                        "name": "甘洛县"
                    },
                    {
                        "code": "513436",
                        "name": "美姑县"
                    },
                    {
                        "code": "513437",
                        "name": "雷波县"
                    }
                ]
            }
        ]
    }
]


  const provinceGroup:IGeoZonePickerProps['provinceGroup']  = [
    ['A', 'B', 'C', 'D', 'E', 'F', 'G'],
    ['H', 'I', 'J', 'K', 'L', 'M', 'N'],
    ['O', 'P', 'Q', 'R', 'S', 'T'],
    ['U', 'V', 'W', 'X', 'Y', 'Z'],
  ]
  const [defaultCountry,setDefaultCountry] = React.useState<IGeoZonePickerProps['defaultCountry']>('001')
  const [geoZoneData,setGeoZoneData] = React.useState<IGeoZonePickerProps['tabOptions']>(null)
  const handleChange: IGeoZonePickerProps['onChange']  = (value) => {
    console.log(value)
  }
  const [tabOptions, setTabOptions] = React.useState<IGeoZonePickerProps['tabOptions']>(['省', '市','县'])

  const handleCountryChange: IGeoZonePickerProps['onCountryChange'] = (value) => {
    if (value.name === '中国') {
      setGeoZoneData(chineseRegion)
      setTabOptions(['省', '市','县'])
    } else if (value.name === '美国') {
      setGeoZoneData([])
      setTabOptions(['州', '市','县'])
    } else if (value.name === '印度') {
      setGeoZoneData([])
      setTabOptions(['邦', '区','县'])
    }
  }
  return (
    <div>
      <GeoZonePicker
        defaultCountry={defaultCountry}
        geoZoneData={geoZoneData}
        countryList={countrys}
        provinceGroup={provinceGroup}
        onChange={handleChange}
        onCountryChange={handleCountryChange}
        tabOptions={tabOptions}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 禁用
order: 4
---

禁用状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { GeoZonePicker } from '@kdcloudjs/kdesign'

function Demo() {
  const countrys: IGeoZonePickerProps['countryList'] = [
    { code: '001', name: '中国' },
    { code: '002', name: '美国' },
    { code: '003', name: '印度' },
    { code: '004', name: '中非共和国' },
  ]
  const chineseRegion:IGeoZonePickerProps['geoZoneData'] = [
    {
        "code": "11",
        "name": "北京市",
        "group": "B",
        "children": [
            {
                "code": "1101",
                "name": "市辖区",
                "children": [
                    {
                        "code": "110101",
                        "name": "东城区"
                    },
                    {
                        "code": "110102",
                        "name": "西城区"
                    },
                    {
                        "code": "110105",
                        "name": "朝阳区"
                    },
                    {
                        "code": "110106",
                        "name": "丰台区"
                    },
                    {
                        "code": "110107",
                        "name": "石景山区"
                    },
                    {
                        "code": "110108",
                        "name": "海淀区"
                    },
                    {
                        "code": "110109",
                        "name": "门头沟区"
                    },
                    {
                        "code": "110111",
                        "name": "房山区"
                    },
                    {
                        "code": "110112",
                        "name": "通州区"
                    },
                    {
                        "code": "110113",
                        "name": "顺义区"
                    },
                    {
                        "code": "110114",
                        "name": "昌平区"
                    },
                    {
                        "code": "110115",
                        "name": "大兴区"
                    },
                    {
                        "code": "110116",
                        "name": "怀柔区"
                    },
                    {
                        "code": "110117",
                        "name": "平谷区"
                    },
                    {
                        "code": "110118",
                        "name": "密云区"
                    },
                    {
                        "code": "110119",
                        "name": "延庆区"
                    }
                ]
            }
        ]
    },
]


  const provinceGroup:IGeoZonePickerProps['provinceGroup'] = [
    ['A', 'B', 'C', 'D', 'E', 'F', 'G'],
    ['H', 'I', 'J', 'K', 'L', 'M', 'N'],
    ['O', 'P', 'Q', 'R', 'S', 'T'],
    ['U', 'V', 'W', 'X', 'Y', 'Z'],
  ]

  const [geoZoneData, setGeoZoneData] = React.useState<IGeoZonePickerProps['geoZoneData'] | undefined>(undefined)
  const [tabOptions, setTabOptions] = React.useState<IGeoZonePickerProps['tabOptions']>(['省', '市','县'])

  const handleChange: IGeoZonePickerProps['onChange'] = (value) => {
    console.log(value)
  }
  const handleCountryChange: IGeoZonePickerProps['onCountryChange'] = (value) => {
    if (value.name === '中国') {
      setGeoZoneData(chineseRegion)
      setTabOptions(['省', '市','县'])
    } else if (value.name === '美国') {
      setGeoZoneData([])
      setTabOptions(['州', '市','县'])
    } else if (value.name === '印度') {
      setGeoZoneData([])
      setTabOptions(['邦', '区','县'])
    }
  }
  return (
    <div>
      <GeoZonePicker
        geoZoneData={geoZoneData}
        disabled
        countryList={countrys}
        provinceGroup={provinceGroup}
        onChange={handleChange}
        onCountryChange={handleCountryChange}
        tabOptions={tabOptions}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### level\n
---
title: 设置级别
order: 2
---

当只需要选择一级或二级行政区划时，可以设置`level`

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { GeoZonePicker } from '@kdcloudjs/kdesign'
import type { IGeoZonePickerProps } from '@kdcloudjs/kdesign'

const Demo = () => {
  const countrys: IGeoZonePickerProps['countryList'] = [
    { code: '001', name: '中国' },
    { code: '002', name: '美国' },
    { code: '003', name: '印度' },
    { code: '004', name: '中非共和国' },
  ]
  const chineseRegion: IGeoZonePickerProps['geoZoneData'] = [
    {
        "code": "51",
        "name": "四川省",
        "group": "S",
        "children": [
            {
                "code": "5101",
                "name": "成都市",
                "children": [
                    {
                        "code": "510104",
                        "name": "锦江区"
                    },
                    {
                        "code": "510105",
                        "name": "青羊区"
                    },
                    {
                        "code": "510106",
                        "name": "金牛区"
                    },
                    {
                        "code": "510107",
                        "name": "武侯区"
                    },
                    {
                        "code": "510108",
                        "name": "成华区"
                    },
                    {
                        "code": "510112",
                        "name": "龙泉驿区"
                    },
                    {
                        "code": "510113",
                        "name": "青白江区"
                    },
                    {
                        "code": "510114",
                        "name": "新都区"
                    },
                    {
                        "code": "510115",
                        "name": "温江区"
                    },
                    {
                        "code": "510116",
                        "name": "双流区"
                    },
                    {
                        "code": "510117",
                        "name": "郫都区"
                    },
                    {
                        "code": "510118",
                        "name": "新津区"
                    },
                    {
                        "code": "510121",
                        "name": "金堂县"
                    },
                    {
                        "code": "510129",
                        "name": "大邑县"
                    },
                    {
                        "code": "510131",
                        "name": "蒲江县"
                    },
                    {
                        "code": "510181",
                        "name": "都江堰市"
                    },
                    {
                        "code": "510182",
                        "name": "彭州市"
                    },
                    {
                        "code": "510183",
                        "name": "邛崃市"
                    },
                    {
                        "code": "510184",
                        "name": "崇州市"
                    },
                    {
                        "code": "510185",
                        "name": "简阳市"
                    }
                ]
            },
            {
                "code": "5103",
                "name": "自贡市",
                "children": [
                    {
                        "code": "510302",
                        "name": "自流井区"
                    },
                    {
                        "code": "510303",
                        "name": "贡井区"
                    },
                    {
                        "code": "510304",
                        "name": "大安区"
                    },
                    {
                        "code": "510311",
                        "name": "沿滩区"
                    },
                    {
                        "code": "510321",
                        "name": "荣县"
                    },
                    {
                        "code": "510322",
                        "name": "富顺县"
                    }
                ]
            },
            {
                "code": "5104",
                "name": "攀枝花市",
                "children": [
                    {
                        "code": "510402",
                        "name": "东区"
                    },
                    {
                        "code": "510403",
                        "name": "西区"
                    },
                    {
                        "code": "510411",
                        "name": "仁和区"
                    },
                    {
                        "code": "510421",
                        "name": "米易县"
                    },
                    {
                        "code": "510422",
                        "name": "盐边县"
                    }
                ]
            },
            {
                "code": "5105",
                "name": "泸州市",
                "children": [
                    {
                        "code": "510502",
                        "name": "江阳区"
                    },
                    {
                        "code": "510503",
                        "name": "纳溪区"
                    },
                    {
                        "code": "510504",
                        "name": "龙马潭区"
                    },
                    {
                        "code": "510521",
                        "name": "泸县"
                    },
                    {
                        "code": "510522",
                        "name": "合江县"
                    },
                    {
                        "code": "510524",
                        "name": "叙永县"
                    },
                    {
                        "code": "510525",
                        "name": "古蔺县"
                    }
                ]
            },
            {
                "code": "5106",
                "name": "德阳市",
                "children": [
                    {
                        "code": "510603",
                        "name": "旌阳区"
                    },
                    {
                        "code": "510604",
                        "name": "罗江区"
                    },
                    {
                        "code": "510623",
                        "name": "中江县"
                    },
                    {
                        "code": "510681",
                        "name": "广汉市"
                    },
                    {
                        "code": "510682",
                        "name": "什邡市"
                    },
                    {
                        "code": "510683",
                        "name": "绵竹市"
                    }
                ]
            },
            {
                "code": "5107",
                "name": "绵阳市",
                "children": [
                    {
                        "code": "510703",
                        "name": "涪城区"
                    },
                    {
                        "code": "510704",
                        "name": "游仙区"
                    },
                    {
                        "code": "510705",
                        "name": "安州区"
                    },
                    {
                        "code": "510722",
                        "name": "三台县"
                    },
                    {
                        "code": "510723",
                        "name": "盐亭县"
                    },
                    {
                        "code": "510725",
                        "name": "梓潼县"
                    },
                    {
                        "code": "510726",
                        "name": "北川羌族自治县"
                    },
                    {
                        "code": "510727",
                        "name": "平武县"
                    },
                    {
                        "code": "510781",
                        "name": "江油市"
                    }
                ]
            },
            {
                "code": "5108",
                "name": "广元市",
                "children": [
                    {
                        "code": "510802",
                        "name": "利州区"
                    },
                    {
                        "code": "510811",
                        "name": "昭化区"
                    },
                    {
                        "code": "510812",
                        "name": "朝天区"
                    },
                    {
                        "code": "510821",
                        "name": "旺苍县"
                    },
                    {
                        "code": "510822",
                        "name": "青川县"
                    },
                    {
                        "code": "510823",
                        "name": "剑阁县"
                    },
                    {
                        "code": "510824",
                        "name": "苍溪县"
                    }
                ]
            },
            {
                "code": "5109",
                "name": "遂宁市",
                "children": [
                    {
                        "code": "510903",
                        "name": "船山区"
                    },
                    {
                        "code": "510904",
                        "name": "安居区"
                    },
                    {
                        "code": "510921",
                        "name": "蓬溪县"
                    },
                    {
                        "code": "510923",
                        "name": "大英县"
                    },
                    {
                        "code": "510981",
                        "name": "射洪市"
                    }
                ]
            },
            {
                "code": "5110",
                "name": "内江市",
                "children": [
                    {
                        "code": "511002",
                        "name": "市中区"
                    },
                    {
                        "code": "511011",
                        "name": "东兴区"
                    },
                    {
                        "code": "511024",
                        "name": "威远县"
                    },
                    {
                        "code": "511025",
                        "name": "资中县"
                    },
                    {
                        "code": "511083",
                        "name": "隆昌市"
                    }
                ]
            },
            {
                "code": "5111",
                "name": "乐山市",
                "children": [
                    {
                        "code": "511102",
                        "name": "市中区"
                    },
                    {
                        "code": "511111",
                        "name": "沙湾区"
                    },
                    {
                        "code": "511112",
                        "name": "五通桥区"
                    },
                    {
                        "code": "511113",
                        "name": "金口河区"
                    },
                    {
                        "code": "511123",
                        "name": "犍为县"
                    },
                    {
                        "code": "511124",
                        "name": "井研县"
                    },
                    {
                        "code": "511126",
                        "name": "夹江县"
                    },
                    {
                        "code": "511129",
                        "name": "沐川县"
                    },
                    {
                        "code": "511132",
                        "name": "峨边彝族自治县"
                    },
                    {
                        "code": "511133",
                        "name": "马边彝族自治县"
                    },
                    {
                        "code": "511181",
                        "name": "峨眉山市"
                    }
                ]
            },
            {
                "code": "5113",
                "name": "南充市",
                "children": [
                    {
                        "code": "511302",
                        "name": "顺庆区"
                    },
                    {
                        "code": "511303",
                        "name": "高坪区"
                    },
                    {
                        "code": "511304",
                        "name": "嘉陵区"
                    },
                    {
                        "code": "511321",
                        "name": "南部县"
                    },
                    {
                        "code": "511322",
                        "name": "营山县"
                    },
                    {
                        "code": "511323",
                        "name": "蓬安县"
                    },
                    {
                        "code": "511324",
                        "name": "仪陇县"
                    },
                    {
                        "code": "511325",
                        "name": "西充县"
                    },
                    {
                        "code": "511381",
                        "name": "阆中市"
                    }
                ]
            },
            {
                "code": "5114",
                "name": "眉山市",
                "children": [
                    {
                        "code": "511402",
                        "name": "东坡区"
                    },
                    {
                        "code": "511403",
                        "name": "彭山区"
                    },
                    {
                        "code": "511421",
                        "name": "仁寿县"
                    },
                    {
                        "code": "511423",
                        "name": "洪雅县"
                    },
                    {
                        "code": "511424",
                        "name": "丹棱县"
                    },
                    {
                        "code": "511425",
                        "name": "青神县"
                    }
                ]
            },
            {
                "code": "5115",
                "name": "宜宾市",
                "children": [
                    {
                        "code": "511502",
                        "name": "翠屏区"
                    },
                    {
                        "code": "511503",
                        "name": "南溪区"
                    },
                    {
                        "code": "511504",
                        "name": "叙州区"
                    },
                    {
                        "code": "511523",
                        "name": "江安县"
                    },
                    {
                        "code": "511524",
                        "name": "长宁县"
                    },
                    {
                        "code": "511525",
                        "name": "高县"
                    },
                    {
                        "code": "511526",
                        "name": "珙县"
                    },
                    {
                        "code": "511527",
                        "name": "筠连县"
                    },
                    {
                        "code": "511528",
                        "name": "兴文县"
                    },
                    {
                        "code": "511529",
                        "name": "屏山县"
                    }
                ]
            },
            {
                "code": "5116",
                "name": "广安市",
                "children": [
                    {
                        "code": "511602",
                        "name": "广安区"
                    },
                    {
                        "code": "511603",
                        "name": "前锋区"
                    },
                    {
                        "code": "511621",
                        "name": "岳池县"
                    },
                    {
                        "code": "511622",
                        "name": "武胜县"
                    },
                    {
                        "code": "511623",
                        "name": "邻水县"
                    },
                    {
                        "code": "511681",
                        "name": "华蓥市"
                    }
                ]
            },
            {
                "code": "5117",
                "name": "达州市",
                "children": [
                    {
                        "code": "511702",
                        "name": "通川区"
                    },
                    {
                        "code": "511703",
                        "name": "达川区"
                    },
                    {
                        "code": "511722",
                        "name": "宣汉县"
                    },
                    {
                        "code": "511723",
                        "name": "开江县"
                    },
                    {
                        "code": "511724",
                        "name": "大竹县"
                    },
                    {
                        "code": "511725",
                        "name": "渠县"
                    },
                    {
                        "code": "511781",
                        "name": "万源市"
                    }
                ]
            },
            {
                "code": "5118",
                "name": "雅安市",
                "children": [
                    {
                        "code": "511802",
                        "name": "雨城区"
                    },
                    {
                        "code": "511803",
                        "name": "名山区"
                    },
                    {
                        "code": "511822",
                        "name": "荥经县"
                    },
                    {
                        "code": "511823",
                        "name": "汉源县"
                    },
                    {
                        "code": "511824",
                        "name": "石棉县"
                    },
                    {
                        "code": "511825",
                        "name": "天全县"
                    },
                    {
                        "code": "511826",
                        "name": "芦山县"
                    },
                    {
                        "code": "511827",
                        "name": "宝兴县"
                    }
                ]
            },
            {
                "code": "5119",
                "name": "巴中市",
                "children": [
                    {
                        "code": "511902",
                        "name": "巴州区"
                    },
                    {
                        "code": "511903",
                        "name": "恩阳区"
                    },
                    {
                        "code": "511921",
                        "name": "通江县"
                    },
                    {
                        "code": "511922",
                        "name": "南江县"
                    },
                    {
                        "code": "511923",
                        "name": "平昌县"
                    }
                ]
            },
            {
                "code": "5120",
                "name": "资阳市",
                "children": [
                    {
                        "code": "512002",
                        "name": "雁江区"
                    },
                    {
                        "code": "512021",
                        "name": "安岳县"
                    },
                    {
                        "code": "512022",
                        "name": "乐至县"
                    }
                ]
            },
            {
                "code": "5132",
                "name": "阿坝藏族羌族自治州",
                "children": [
                    {
                        "code": "513201",
                        "name": "马尔康市"
                    },
                    {
                        "code": "513221",
                        "name": "汶川县"
                    },
                    {
                        "code": "513222",
                        "name": "理县"
                    },
                    {
                        "code": "513223",
                        "name": "茂县"
                    },
                    {
                        "code": "513224",
                        "name": "松潘县"
                    },
                    {
                        "code": "513225",
                        "name": "九寨沟县"
                    },
                    {
                        "code": "513226",
                        "name": "金川县"
                    },
                    {
                        "code": "513227",
                        "name": "小金县"
                    },
                    {
                        "code": "513228",
                        "name": "黑水县"
                    },
                    {
                        "code": "513230",
                        "name": "壤塘县"
                    },
                    {
                        "code": "513231",
                        "name": "阿坝县"
                    },
                    {
                        "code": "513232",
                        "name": "若尔盖县"
                    },
                    {
                        "code": "513233",
                        "name": "红原县"
                    }
                ]
            },
            {
                "code": "5133",
                "name": "甘孜藏族自治州",
                "children": [
                    {
                        "code": "513301",
                        "name": "康定市"
                    },
                    {
                        "code": "513322",
                        "name": "泸定县"
                    },
                    {
                        "code": "513323",
                        "name": "丹巴县"
                    },
                    {
                        "code": "513324",
                        "name": "九龙县"
                    },
                    {
                        "code": "513325",
                        "name": "雅江县"
                    },
                    {
                        "code": "513326",
                        "name": "道孚县"
                    },
                    {
                        "code": "513327",
                        "name": "炉霍县"
                    },
                    {
                        "code": "513328",
                        "name": "甘孜县"
                    },
                    {
                        "code": "513329",
                        "name": "新龙县"
                    },
                    {
                        "code": "513330",
                        "name": "德格县"
                    },
                    {
                        "code": "513331",
                        "name": "白玉县"
                    },
                    {
                        "code": "513332",
                        "name": "石渠县"
                    },
                    {
                        "code": "513333",
                        "name": "色达县"
                    },
                    {
                        "code": "513334",
                        "name": "理塘县"
                    },
                    {
                        "code": "513335",
                        "name": "巴塘县"
                    },
                    {
                        "code": "513336",
                        "name": "乡城县"
                    },
                    {
                        "code": "513337",
                        "name": "稻城县"
                    },
                    {
                        "code": "513338",
                        "name": "得荣县"
                    }
                ]
            },
            {
                "code": "5134",
                "name": "凉山彝族自治州",
                "children": [
                    {
                        "code": "513401",
                        "name": "西昌市"
                    },
                    {
                        "code": "513402",
                        "name": "会理市"
                    },
                    {
                        "code": "513422",
                        "name": "木里藏族自治县"
                    },
                    {
                        "code": "513423",
                        "name": "盐源县"
                    },
                    {
                        "code": "513424",
                        "name": "德昌县"
                    },
                    {
                        "code": "513426",
                        "name": "会东县"
                    },
                    {
                        "code": "513427",
                        "name": "宁南县"
                    },
                    {
                        "code": "513428",
                        "name": "普格县"
                    },
                    {
                        "code": "513429",
                        "name": "布拖县"
                    },
                    {
                        "code": "513430",
                        "name": "金阳县"
                    },
                    {
                        "code": "513431",
                        "name": "昭觉县"
                    },
                    {
                        "code": "513432",
                        "name": "喜德县"
                    },
                    {
                        "code": "513433",
                        "name": "冕宁县"
                    },
                    {
                        "code": "513434",
                        "name": "越西县"
                    },
                    {
                        "code": "513435",
                        "name": "甘洛县"
                    },
                    {
                        "code": "513436",
                        "name": "美姑县"
                    },
                    {
                        "code": "513437",
                        "name": "雷波县"
                    }
                ]
            }
        ]
    }
]


  const provinceGroup: IGeoZonePickerProps['provinceGroup'] = [
    ['A', 'B', 'C', 'D', 'E', 'F', 'G'],
    ['H', 'I', 'J', 'K', 'L', 'M', 'N'],
    ['O', 'P', 'Q', 'R', 'S', 'T'],
    ['U', 'V', 'W', 'X', 'Y', 'Z'],
  ]

  const [geoZoneData, setGeoZoneData] = React.useState<IGeoZonePickerProps['geoZoneData'] | undefined>(undefined)
  const [tabOptions, setTabOptions] = React.useState<IGeoZonePickerProps['tabOptions']>(['省', '市','县'])
  const handleChange: IGeoZonePickerProps['onChange'] = (value) => {
    console.log(value)
  }
  const handleCountryChange: IGeoZonePickerProps['onCountryChange'] = (value) => {
    if (value.name === '中国') {
      setGeoZoneData(chineseRegion)
      setTabOptions(['省', '市','县'])
    } else if (value.name === '美国') {
      setGeoZoneData([])
      setTabOptions(['州', '市'])
      console.log('美国')
    } else if (value.name === '印度') {
      setGeoZoneData([])
      setTabOptions(['邦', '区','县'])
      console.log('印度')
    }
  }
  return (
    <div>
      <GeoZonePicker
        geoZoneData={geoZoneData}
        countryList={countrys}
        provinceGroup={provinceGroup}
        onChange={handleChange}
        onCountryChange={handleCountryChange}
        level={2}
        tabOptions={tabOptions}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# grid
---
category: Components
type: 布局
order: 1
title: Grid
subtitle: 自适应栅格
---

## 自适应栅格

自适应栅格可以根据屏幕尺寸对内容进行自适应排布

- 自适应栅格由三个元素组成：边距，列和槽。

- 换算方式：列宽 = （屏幕尺寸 - 留白区 - 槽数*槽宽 ）/ 列数

## API
### Row

| 成员 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| align | 垂直对齐 | `top` \| `middle` \| `bottom` | `top` \| `stretch` | 1.0.0 |
| gutter | 间隔，支持像素值或响应式的对象两种写法来设置水平间隔 { xs: 8, sm: 16, md: 24}。或者使用数组形式同时设置 `[水平间距, 垂直间距]` | number \| object \| array | 12 | 1.0.0 |
| justify | 水平对齐 | `start` \| `end` \| `center` \| `space-around` \| `space-between` | `start` | 1.0.0 |
| wrap | 自动换行 | boolean | true | 1.0.0 |

### Col

| 成员 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| flex | flex 属性 | string \| number | - | 1.0.0 |
| offset | 栅格左边的间隔数，间隔内不允许有栅格 | number | 0 | 1.0.0 |
| order | 栅格排序 | number | 0 | 1.0.0 |
| pull | 向左移动格数 | number | 0 | 1.0.0 |
| push | 向右移动格数 | number | 0 | 1.0.0 |
| span | 占位格数，为 0 时相当于 `display: none` | number | - | 1.0.0 |
| xs | `屏幕 < 600px` 响应式栅格，支持栅格数或一个包含其他属性的对象 | number \| object | - | 1.0.0 |
| sm | `屏幕 ≥ 600px` 响应式栅格，支持栅格数或一个包含其他属性的对象 | number \| object | - | 1.0.0 |
| md | `屏幕 ≥ 1024px` 响应式栅格，支持栅格数或一个包含其他属性的对象 | number \| object | - | 1.0.0 |
| lg | `屏幕 ≥ 1280px` 响应式栅格，支持栅格数或一个包含其他属性的对象 | number \| object | - | 1.0.0 |
| xl | `屏幕 > 1920px` 响应式栅格，支持栅格数或一个包含其他属性的对象 | number \| object | - | 1.0.0 |
\n## 示例\n
\n### align\n
---
order: 5
title: 垂直对齐
---

`Row`可通过设置`align`属性来改变垂直对齐方式。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IRowProps, IColProps } from '@kdcloudjs/kdesign'

// 定义 DemoBox 的 props 类型
interface DemoBoxProps {
  h: number;
  n: number;
  children: React.ReactNode;
}

const Demo: React.FC = () => {
  const hStyle: React.CSSProperties = { margin: '32px 0 16px' }
  const rowStle: IRowProps['style'] = { backgroundColor: 'rgba(128, 128, 128, 0.08)' }

  // colStyle 函数保持不变
  const colStyle = (h: number, n: number): IColProps['style'] => {
    return {
      height: h ? h + 'px' : undefined,
      margin: '8px 0',
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      lineHeight: h + 'px',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }

  // 修改 DemoBox 为一个有类型定义的函数组件
  const DemoBox: React.FC<DemoBoxProps> = ({ h, n, children }) => (
    <p style={colStyle(h, n)}>{children}</p>
  )

  return (
    <div style={{ margin: '0 20px' }}>
      <h3 style={hStyle}>顶部对齐</h3>
      <Row gutter={0} justify="center" align="top" style={rowStle}>
        <Col span={4}>
          <DemoBox h={100} n={0}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={50} n={1}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={120} n={0}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={80} n={1}>
            col-4
          </DemoBox>
        </Col>
      </Row>

      <h3 style={hStyle}>中间对齐</h3>
      <Row gutter={0} justify="center" align="middle" style={rowStle}>
        <Col span={4}>
          <DemoBox h={100} n={0}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={50} n={1}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={120} n={0}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={80} n={1}>
            col-4
          </DemoBox>
        </Col>
      </Row>

      <h3 style={hStyle}>底部对齐</h3>
      <Row gutter={0} justify="center" align="bottom" style={rowStle}>
        <Col span={4}>
          <DemoBox h={100} n={0}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={50} n={1}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={120} n={0}>
            col-4
          </DemoBox>
        </Col>
        <Col span={4}>
          <DemoBox h={80} n={1}>
            col-4
          </DemoBox>
        </Col>
      </Row>
      <h3 style={hStyle}>拉伸对齐</h3>
      <Row gutter={0} justify="center" align="stretch" style={{ ...rowStle, height: 120 }}>
        <Col span={4} style={colStyle(0, 0)}>
          col-4
        </Col>
        <Col span={4} style={colStyle(0, 1)}>
          col-4
        </Col>
        <Col span={4} style={colStyle(0, 0)}>
          col-4
        </Col>
        <Col span={4} style={colStyle(0, 1)}>
          col-4
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
order: 0
title: 基础栅格
---

以24栅格为基础，横向最多支持8个模块的展示，建议使用以下比例

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const colStyle = (n:number):IColProps['style'] => {
    return {
      margin: '8px 0',
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <div className="layout-basic-warpper">
      <Row>
        <Col span={24}>
          <div style={colStyle(0)}>100%</div>
        </Col>
      </Row>
      <Row>
        <Col span={12}>
          <div style={colStyle(0)}>50%</div>
        </Col>
        <Col span={12}>
          <div style={colStyle(1)}>50%</div>
        </Col>
      </Row>
      <Row>
        <Col span={8}>
          <div style={colStyle(0)}>33.33%</div>
        </Col>
        <Col span={8}>
          <div style={colStyle(1)}>33.33%</div>
        </Col>
        <Col span={8}>
          <div style={colStyle(0)}>33.33%</div>
        </Col>
      </Row>
      <Row>
        <Col span={6}>
          <div style={colStyle(0)}>25%</div>
        </Col>
        <Col span={6}>
          <div style={colStyle(1)}>25%</div>
        </Col>
        <Col span={6}>
          <div style={colStyle(0)}>25%</div>
        </Col>
        <Col span={6}>
          <div style={colStyle(1)}>25%</div>
        </Col>
      </Row>
      <Row>
        <Col span={4}>
          <div style={colStyle(0)}>16.66%</div>
        </Col>
        <Col span={4}>
          <div style={colStyle(1)}>16.66%</div>
        </Col>
        <Col span={4}>
          <div style={colStyle(0)}>16.66%</div>
        </Col>
        <Col span={4}>
          <div style={colStyle(1)}>16.66%</div>
        </Col>
        <Col span={4}>
          <div style={colStyle(0)}>16.66%</div>
        </Col>
        <Col span={4}>
          <div style={colStyle(1)}>16.66%</div>
        </Col>
      </Row>
      <Row>
        <Col span={3}>
          <div style={colStyle(0)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(1)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(0)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(1)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(0)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(1)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(0)}>12.5%</div>
        </Col>
        <Col span={3}>
          <div style={colStyle(1)}>12.5%</div>
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.layout-basic-warpper {
  background: #fff;
}
```

<style>
.layout-basic-warpper{
  margin: 0 12px;
}
</style>
\n### flex\n
---
order: 7
title: Flex 伸缩
---

`Col` 通过 `flex` 属性以支持伸缩。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const hStyle: React.CSSProperties = { margin: '32px 0 16px' }
  const colStyle = (n: number): IColProps['style'] => {
    return {
      margin: '8px 0',
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <div style={{ margin: '0 20px' }}>
      <h3 style={hStyle}>基础伸缩</h3>
      <Row wrap={false}>
        <Col flex="1 0 200px" style={colStyle(0)}>
          1 0 200px
        </Col>
        <Col flex="0 1 300px" style={colStyle(1)}>
          0 1 300px
        </Col>
        <Col flex="1 1 500px" style={colStyle(0)}>
          1 1 500px
        </Col>
      </Row>
      <Row wrap={false}>
        <Col flex="none" style={colStyle(0)}>
          <div style={{ padding: '0 16px' }}>none</div>
        </Col>
        <Col flex="auto" style={colStyle(1)}>
          auto
        </Col>
      </Row>

      <h3 style={hStyle}>比例伸缩</h3>
      <Row>
        <Col flex={3} style={colStyle(0)}>
          3 / 10
        </Col>
        <Col flex={7} style={colStyle(1)}>
          7 / 10
        </Col>
      </Row>

      <h3 style={hStyle}>剩余填充</h3>
      <Row>
        <Col flex="auto" style={colStyle(1)}>
          填充剩余空间
        </Col>
        <Col flex="200px" style={colStyle(0)}>
          200px
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### gutter\n
---
order: 1
title: 区块间隔
---

使用 `Row` 的 `gutter` 属性来设置区块间隔

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const hStyle: React.CSSProperties = { margin: '32px 0 18px' }
  const colStyle: IColProps['style'] = {
    background: 'rgba(85, 130, 243, 1)',
    padding: '8px 0',
    textAlign: 'center',
    color: '#fff',
  }
  return (
    <div style={{ margin: '0 12px' }}>
      <h3 style={hStyle}>水平间隔</h3>
      <Row gutter={12}>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
      </Row>
      <h3 style={hStyle}>响应式水平间隔</h3>
      <Row gutter={{ xs: 8, sm: 12, md: 18, lg: 20 }}>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
      </Row>
      <h3 style={hStyle}>水平垂直间隔</h3>
      <Row gutter={[12, { xs: 8, sm: 12, md: 18, lg: 20 }]}>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
        <Col span={8}>
          <div style={colStyle}>col-8</div>
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### justify\n
---
order: 3
title: 水平对齐
---

`Row`通过设置`justify`属性来定义水平对齐方式。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IRowProps, IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const hStyle: React.CSSProperties = { margin: '32px 0 16px' }
  const rowStle: IRowProps['style'] = { backgroundColor: 'rgba(128, 128, 128, 0.08)' }
  const colStyle = (n: number): IColProps['style'] => {
    return {
      margin: '8px 0',
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <div style={{ margin: '0 20px' }}>
      <h3 style={hStyle}>左对齐</h3>
      <Row justify="start" style={rowStle}>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(1)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
      </Row>

      <h3 style={hStyle}>居中对齐</h3>
      <Row justify="center" style={rowStle}>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(1)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
      </Row>

      <h3 style={hStyle}>右对齐</h3>
      <Row justify="end" style={rowStle}>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(1)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
      </Row>

      <h3 style={hStyle}>两端对齐</h3>
      <Row justify="space-between" style={rowStle}>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(1)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
      </Row>

      <h3 style={hStyle}>分散对齐</h3>
      <Row justify="space-around" style={rowStle}>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(1)}>
          col-3
        </Col>
        <Col span={3} style={colStyle(0)}>
          col-3
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### offset\n
---
order: 2
title: 偏移
---

`Col` 使用 `offset` 可以将列向右侧偏。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IRowProps, IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const rowStyle: IRowProps['style'] = {
    margin: '16px 0',
  }
  const colStyle = (n: number): IColProps['style'] => {
    return {
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <div style={{ margin: '0 12px' }}>
      <Row style={rowStyle}>
        <Col span={4} style={colStyle(0)}>
          col-4
        </Col>
        <Col span={6} offset={14} style={colStyle(1)}>
          col-8
        </Col>
      </Row>
      <Row style={rowStyle}>
        <Col span={4} offset={4} style={colStyle(0)}>
          col-6 col-offset-6
        </Col>
        <Col span={8} offset={8} style={colStyle(1)}>
          col-6 col-offset-6
        </Col>
      </Row>
      <Row style={rowStyle}>
        <Col span={10} offset={6} style={colStyle(0)}>
          col-12 col-offset-6
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### order\n
---
order: 6
title: 排序
---

`Col`通过 `order` 来改变排序。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IRowProps, IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const hStyle: React.CSSProperties = { margin: '32px 0 16px' }
  const colStyle = (n:number): IColProps['style'] => {
    return {
      margin: '8px 0',
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <div style={{ margin: '0 20px' }}>
      <h3 style={hStyle}>普通</h3>
      <Row>
        <Col span={6} order={4} style={colStyle(0)}>
          1 col-order-4
        </Col>
        <Col span={6} order={3} style={colStyle(1)}>
          2 col-order-3
        </Col>
        <Col span={6} order={2} style={colStyle(0)}>
          3 col-order-2
        </Col>
        <Col span={6} order={1} style={colStyle(1)}>
          4 col-order-1
        </Col>
      </Row>
      <h3 style={hStyle}>响应式</h3>
      <Row>
        <Col span={6} xs={{ order: 1 }} sm={{ order: 2 }} md={{ order: 3 }} lg={{ order: 4 }} style={colStyle(0)}>
          1 col-order-responsive
        </Col>
        <Col span={6} xs={{ order: 2 }} sm={{ order: 1 }} md={{ order: 4 }} lg={{ order: 1 }} style={colStyle(1)}>
          2 col-order-responsive
        </Col>
        <Col span={6} xs={{ order: 3 }} sm={{ order: 4 }} md={{ order: 2 }} lg={{ order: 2 }} style={colStyle(0)}>
          3 col-order-responsive
        </Col>
        <Col span={6} xs={{ order: 4 }} sm={{ order: 3 }} md={{ order: 1 }} lg={{ order: 3 }} style={colStyle(1)}>
          4 col-order-responsive
        </Col>
      </Row>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### place\n
---
order: 3
title: 栅格位置
---

`Col`使用 `push` 和 `pull` 属性来改变列栅格的位置。

```jsx
import React from 'react'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const colStyle = (n:number):IColProps['style'] => {
    return {
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }

  return (
    <Row style={{ margin: '0 12px' }}>
      <Col span={8} push={16} style={colStyle(0)}>
        col-8 col-push-16
      </Col>
      <Col span={16} pull={8} style={colStyle(1)}>
        col-16 col-pull-8
      </Col>
    </Row>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### responsive-other\n
---
order: 9
title: 其他属性的响应式
---

其他属性通过内嵌到 `xs` `sm` `md` `lg` `xl` 属性中使用。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const colStyle = (n:number):IColProps['style'] => {
    return {
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <Row style={{ margin: '0 12px' }}>
      <Col xs={{ span: 5, offset: 1 }} lg={{ span: 6, offset: 2 }} style={colStyle(0)}>
        Col
      </Col>
      <Col xs={{ span: 11, offset: 1 }} lg={{ span: 6, offset: 2 }} style={colStyle(1)}>
        Col
      </Col>
      <Col xs={{ span: 5, offset: 1 }} lg={{ span: 6, offset: 2 }} style={colStyle(0)}>
        Col
      </Col>
    </Row>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### responsive\n
---
order: 8
title: 响应式尺寸
---

预设了五个响应尺寸：`xs` `sm` `md` `lg` `xl` 。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Row, Col } from '@kdcloudjs/kdesign'
import type { IColProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const colStyle = (n:number):IColProps['style'] => {
    return {
      margin: '8px 0',
      padding: '16px 0',
      color: '#fff',
      textAlign: 'center',
      backgroundColor: n ? 'rgba(85, 130, 243, 1)' : 'rgba(85, 130, 243, .7)',
    }
  }
  return (
    <Row style={{ margin: '0 12px' }}>
      <Col xs={2} sm={4} md={6} lg={8} xl={10} style={colStyle(0)}>
        Col
      </Col>
      <Col xs={20} sm={16} md={12} lg={8} xl={4} style={colStyle(1)}>
        Col
      </Col>
      <Col xs={2} sm={4} md={6} lg={8} xl={10} style={colStyle(0)}>
        Col
      </Col>
    </Row>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# icon
---
category: Components
type: 基础
order: 1
title: Icon
subtitle: 图标
---



系统内置了一些语义化的矢量图形，供大家使用

## 何时使用

- 基础图标：多用于系统界面中辅助表达基础功能
- 应用图标：由背景板和基础图标组成，可作为应用或功能的入口图标。

## API

| 属性      | 说明          | 类型          | 默认值   | 可选值         | 版本   |
| --------- | ------------- | ------------- | -------- | -------------- | ------ |
| className | class         | string        | -        | -              | 1.0.0 |
| prefix    | icon 前缀     | string        | `kdicon` | -              | 1.0.0 |
| type      | icon 类型     | string        | -        | `add` `delete` | 1.0.0 |
| spin      | icon 是否旋转 | boolean       | true     | true false     | 1.0.0 |
| rotate    | icon 旋转角度 | number        | -        | -              | 1.0.0 |
| style     | icon 样式     | CSSProperties | -        | -              | 1.0.0 |
\n## 示例\n
\n### basic\n
---
title: 线性icon
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import copy from 'copy'
import { Icon, Message } from '@kdcloudjs/kdesign'

const BaseIcon = [
  'arrow-up',
  'arrow-down',
  'arrow-left',
  'arrow-right',
  'first',
  'last',
  'double-arrow-left',
  'double-arrow-right',
  'push-down',
  'put-top',
  'put-bottom',
  'put-on',
  'put-off',
  'switch-up',
  'switch-down',
  'all-border',
  'top-border',
  'right-border',
  'bottom-border',
  'left-border',
  'left-extension',
  'right-extension',
  'left-unfold',
  'right-unfold',
  'unfoldmenu',
  'foldmenu',
  'enlarge',
  'expand',
  'close-full-screen',
  'split',
  'back',
  'arrow',
  'no-border',
  'border',
  'rough-border',
  'align-left',
  'align-right',
  'align-center',
  'vertical-center',
  'delete-indentation',
  'equal',
  'greater-equal',
  'not-equal',
  'male',
  'female',
  'copy',
  'print',
  'lock',
  'scanning',
  'like',
  'project',
  'user-info',
  'shutdown',
  'image',
  'delete-line',
  'add-line',
  'job-info',
  'detect',
  'cancel',
  'stop',
  'cell',
  'fixed-shrink',
  'attachment',
  'location',
  'reduce',
  'resign-report',
  'forbid',
  'education',
  'unlock',
  'contract',
  'filter',
  'more',
  'operating-element',
  'fail',
  'edit',
  'have-attachment',
  'hide',
  'preview',
  'unfold-all',
  'wrap',
  'filter-switch',
  'qualification-info',
  'cn',
  'en',
  'git',
  'reset',
  'preview-view',
  'unfold',
  'comment',
  'shoppingcart',
  'add-child',
  'save',
  'detail',
  'table-setting',
  'edit-view',
  'edit-border',
  'hyperlink',
  'code',
  'import',
  'address',
  'analysis',
  'share',
  'chart',
  'fixed-window',
  'order',
  'phone',
  'classify',
  'feedback',
  'menu',
  'voice',
  'search-border',
  'material',
  'finish',
  'more-info',
  'fixed',
  'change',
  'copy-code',
  'return',
  'qrcode',
  'counterclockwise',
  'list',
  'switch',
  'task-process',
  'add',
  'delete',
  'add-word',
  'two-window',
  'spin',
  'ordered-list',
  'cooperation',
  'quit',
  'shrink',
  'zoom',
  'graffiti',
  'experience',
  'medical-report',
  'bankcard',
  'yunzhijia',
  'customize',
  'refresh',
  'search',
  'loadding',
  'loadding-circle',
  'right',
  'close',
  'upload',
  'download',
  'upload-cloud',
  'waiting',
  'warning',
  'exclamatory',
  'tips',
  'setting',
  'chart-display',
  'date',
  'more-item',
  'international',
  'little-k',
  'bellOutlined',
  'sigma',
  'fold'
]
const Demo: React.FC = () => {
  const handleClick = (type, e) => {
    copy(type)
    Message.success({
      content: `拷贝 ${type} Icon 成功`,
      closable: true,
    })
  }

  const baseicons = BaseIcon.map((type) => {
    return (
      <div
        style={{ float: 'left' }}
        key={type}
        className={'icon-item'}
        onClick={(e) => {
          handleClick(type, e)
        }}>
        <Icon type={type} style={{ fontSize: '48px' }} />
        <div>{type}</div>
      </div>
    )
  })
  return <div>{baseicons}</div>
}

ReactDOM.render(<Demo />, mountNode)
```
\n### rotate\n
---
title: rotate（icon 旋转角度）
order: 2
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import Icon from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Icon type="search" />
      <Icon type="search" rotate={90} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### solid\n
---
title: 面性icon
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import copy from 'copy'
import { Icon, Message } from '@kdcloudjs/kdesign'

const solidIcon = [
  'arrow-left-circle-solid',
  'arrow-right-circle-solid',
  'arrow-up-solid',
  'arrow-right-solid',
  'arrow-down-solid',
  'arrow-left-solid',
  'left-unfold-solid',
  'right-unfold-solid',
  'unlock-solid',
  'multiply',
  'division-solid',
  'title-solid',
  'communication-solid',
  'fixed-solid',
  'more-info-solid',
  'timezone-solid',
  'mosaic-solid',
  'strike-solid',
  'lock-solid',
  'filter-solid',
  'person-solid',
  'bold-solid',
  'delete-solid',
  'processing-solid',
  'tips-solid',
  'quote-solid',
  'oblique-solid',
  'sun-solid',
  'underline-solid',
  'font-background-solid',
  'eliminate-solid',
  'font-color-solid',
  'refresh-solid',
  'right-solid',
  'location-solid',
  'add-solid',
  'warning-solid',
  'close-solid',
  'right-bold',
  'close-bold',
  'workbench',
  'star',
  'notice',
  'avatar-solid',
  'business-type',
  'my-receipt',
  'order-facet',
  'report-form',
  'dashboard',
]
const Demo: React.FC = () => {
  const handleClick = (type, e) => {
    copy(type)
    Message.success({
      content: `拷贝 ${type} Icon 成功`,
      closable: true,
    })
  }
  const baseicons = solidIcon.map((type) => {
    return (
      <div
        style={{ float: 'left' }}
        key={type}
        className={'icon-item'}
        onClick={(e) => {
          handleClick(type, e)
        }}>
        <Icon type={type} style={{ fontSize: '48px' }} />
        <div>{type}</div>
      </div>
    )
  })
  return <div>{baseicons}</div>
}

ReactDOM.render(<Demo />, mountNode)
```
\n### spin\n
---
title: spin 加载
order: 3
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import Icon from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Icon type="loadding" />
      <Icon type="loadding" spin />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# image-cropper
---
category: Components
type: 表单
order: 1
title: ImageCropper
subtitle: 图片裁剪
---

图片裁剪是一种对图片进行裁剪的组件。

## **使用场景**

需要修改图片为固定尺寸、比例或截取图片部分内容时。

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| autoCropArea | 裁剪区域大小(百分比) | number | `0.5` | 数字 | 1.0.0 |
| aspectRatio | 定义裁切框的可拖动的长宽比 | number | `NaN` | 数字，或者数学计算公式如 16/9、4/3 | 1.0.0 |
| containerHeight | 高度 | number | `830` | - | 1.0.0 |
| cropBoxMovable | 是否开启裁切框可拖动 | boolean | `true` | `true` `false` | 1.0.0 |
| customComponents | 工具栏配置 | [] | - | - | 1.0.0 |
| containerWidth | 宽度 | number | `620` | - | 1.0.0 |
| dragMode | 裁切器的拖动模式 | string | `crop` | `crop` `move` `none` | 1.0.0 |
| getContainer | 指定 Modal 挂载的 HTML 节点 | HTMLElement | `() => HTMLElement | Selectors | null | document.body` | - | 1.0.0 |
| imageMaxSize | 支持图片的大小(MB) | number | `2` | - | 1.0.0 |
| modal | 是否在裁切框的下方显示半透明的黑色遮罩 | boolean | `true` | `true` `false` | 1.0.0 |
| okBtn | 确认按钮 | ReactNode | - | - | 1.0.0 |
| okText | 确认按钮文字 | string | `确认裁剪` | - | 1.0.0 |
| onClose | 关闭弹窗回调 | () => void | - | - | 1.0.0 |
| onCropFailed | 裁剪失败回调 | () => void | - | - | 1.0.0 |
| onCropSuccess | 裁剪成功回调 | (file) => void | - | - | 1.0.0 |
| showDeaultToolbar | 是否显示默认工具栏 | boolean | `true` | `true` `false` | 1.0.0 |
| title | 标题 | ReactNode | - | - | 1.0.0 |
| viewMode | 裁切器的查看模式 | number | `0` | `0` `1` `2` `3` | 1.0.0 |
| zoomOnWheel | 是否开启通过鼠标滚轮缩放图片功能 | boolean | `true` | `true` `false` | 1.0.0 |
\n## 示例\n
\n### basic\n
---
order: 0
title: 图片裁剪
---

```jsx
import { ImageCropper, Upload, Icon } from '@kdcloudjs/kdesign'
import { useState } from 'react'

const URL = window.URL || window.webkitURL

const Demo: React.FC = () => {
  const [visible, setVisible] = useState<boolean>(false)
  const [src, setSrc] = useState<string>('')
  const [imageUrl, setImageUrl] = React.useState<string>('')


  const handleClose = () => {
    setVisible(false)
  }

  const handleSuccess = (imgFile) => {
    const reader = new FileReader()
    reader.readAsDataURL(imgFile)
    reader.addEventListener('load', () => {
      setImageUrl(reader.result)
      setVisible(false)
    })
  }

  const beforeUpload = (file) => {
    const isJpgOrPng = file.type === 'image/jpeg' || file.type === 'image/png'
    if (!isJpgOrPng) {
      console.error('You can only upload JPG/PNG file!')
    }
    const isLt2M = file.size / 1024 / 1024 < 2
    if (!isLt2M) {
      console.error('Image must smaller than 2MB!')
    }

    if (isJpgOrPng && isLt2M) {
      if (src) {
        URL.revokeObjectURL(src)
      }
      const str = URL.createObjectURL(file)
      setSrc(str)
      setVisible(true)
    }
    return false
  }

  const uploadButton = (
    <div>
        <Icon type="add" style={{ fontSize: 16, color: '#666', fontWeight: 'bolder' }} />
      <div>上传图片</div>
    </div>
  )

  return (
    <div style={{ textAlign: 'center' }}>
      <Upload
        listType="picture"
        className="avatar-uploader"
        showUploadList={false}
        beforeUpload={beforeUpload}
        style={{ width: 500 }}>
        {imageUrl ? <img src={imageUrl} alt="avatar" style={{ width: '100%' }} /> : uploadButton}
      </Upload>
      <ImageCropper
        visible={visible}
        title="编辑图片"
        image={src}
        onClose={handleClose}
        onCropSuccess={handleSuccess}
      />
    </div>
  )
}

render(<Demo />)
```
\n### drag\n
---
order: 2
title: 拖拽对象配置
---

拖拽对象可根据需要进行配置，默认拖拽对象为取景框，也可设置为图片拖拽或两者都可拖拽。

```jsx
import { ImageCropper } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  return (
    <div style={{ textAlign: 'center' }}>
      <ImageCropper
        visible={true}
        containerWidth={830}
        title="拖拽图片"
        image="https://webstatic.mihoyo.com/ys/event/e20210721-fab/images/1.f6ed965b.jpg"
        getContainer={false}
        mask={false}
        dragMode="move"
        cropBoxMovable={false}
      />
    </div>
  )
}

render(<Demo />)
```
\n### toolbar\n
---
order: 1
title: 工具栏项可配置
---

工具栏项可根据需要进行配置。

```jsx
import { ImageCropper, Upload, Icon } from '@kdcloudjs/kdesign'
import { useState } from 'react'

const URL = window.URL || window.webkitURL

const Demo: React.FC = () => {
  const [visible, setVisible] = useState<boolean>(false)
  const [src, setSrc] = useState<string>('')
  const [imageUrl, setImageUrl] = React.useState<string>('')

  const handleClose = () => {
    setVisible(false)
  }

  const handleSuccess = (imgFile) => {
    const reader = new FileReader()
    reader.readAsDataURL(imgFile)
    reader.addEventListener('load', () => {
      setImageUrl(reader.result)
      setVisible(false)
    })
  }

  const beforeUpload = (file) => {
    const isJpgOrPng = file.type === 'image/jpeg' || file.type === 'image/png'
    if (!isJpgOrPng) {
      console.error('You can only upload JPG/PNG file!')
    }
    const isLt2M = file.size / 1024 / 1024 < 2
    if (!isLt2M) {
      console.error('Image must smaller than 2MB!')
    }

    if (isJpgOrPng && isLt2M) {
      if (src) {
        URL.revokeObjectURL(src)
      }
      const str = URL.createObjectURL(file)
      setSrc(str)
      setVisible(true)
    }
    return false
  }

  const uploadButton = (
    <div>
      <Icon type="add" style={{ fontSize: 16, color: '#666', fontWeight: 'bolder' }} />
      <div>上传图片</div>
    </div>
  )

  const iconStyle = {
    marginRight: 20,
    fontSize: 24,
  }

  return (
    <div style={{ textAlign: 'center' }}>
      <Upload
        listType="picture"
        className="avatar-uploader"
        showUploadList={false}
        beforeUpload={beforeUpload}
        style={{ width: 500 }}>
        {imageUrl ? <img src={imageUrl} alt="avatar" style={{ width: '100%' }} /> : uploadButton}
      </Upload>
      <ImageCropper
        visible={visible}
        title="编辑图片"
        image={src}
        customComponents={[
          (dom, key) => (
            <Icon
              type="arrow-left"
              key={key}
              style={iconStyle}
              onClick={() => {
                dom.current.cropper.current.move(-10, 0)
              }}
            />
          ),
          (dom, key) => (
            <Icon
              type="arrow-right"
              key={key}
              style={iconStyle}
              onClick={() => {
                dom.current.cropper.current.move(10, 0)
              }}
            />
          ),
        ]}
        onClose={handleClose}
        onCropSuccess={handleSuccess}
      />
    </div>
  )
}

render(<Demo />)
```

```

```
# image
---
category: Components
subtitle: 图片
order: 6
type: 展示
title: Image
---

图片是一种展示图像信息的组件。

## 何时使用

- 需要展示图像信息时。
- 加载大图时显示 loading 或加载失败时容错处理。

## API

### Image

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| alt | 图像描述 | string | - | 1.0.0 |
| fallback | 加载失败容错地址 | string | - | 1.0.0 |
| height | 图像高度 | string \| number | - | 1.0.0 |
| name | 图像名称 | string | - | 1.0.0 |
| operations | 操作栏配置 | React.ReactElement[] | - | 1.0.0 |
| placeholder | 加载占位图片地址 | string | - | 1.0.0 |
| preview | 预览参数，为 `false` 时禁用 | boolean  | true | 1.0.0 |
| previewClassName | 预览框的className | string  | - | 1.0.0 |
| previewOperations | 预览框的操作栏配置 | React.ReactElement[]  | - | 1.0.0 |
| previewStyle | 预览框的样式 | CSSProperties  | - | 1.0.0 |
| previewType | 预览框类型 | `default` \| `upload` | `default` | 1.0.0 |
| size | 图像大小 | string | - | 1.0.0 |
| src | 图片地址 | string | - | 1.0.0 |
| width | 图像宽度 | string \| number | - | 1.0.0 |

### Image.Preview

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| alt | 图像描述 | string | - | 1.0.0 |
| name | 图像名称 | string | - | 1.0.0 |
| operations | 操作栏配置 | React.ReactElement[] | - | 1.0.0 |
| size | 图像大小 | string | - | 1.0.0 |
| src | 图片地址 | string | - | 1.0.0 |
| scales | 图片预览缩放比例 | Array | [25, 50, 75, 100, 125, 150, 200] | 1.6.15 |
| type | 预览框类型 | `default` \| `upload` | `default` | 1.0.0 |
| visible | 预览框是否显示 | boolean | false | 1.0.0 |
| onClose | 关闭预览框的回调 | (e) => void | - | 1.0.0 |
| onNext | 点击下一页回调 | (e) => void | - | 1.0.0 |
| onPrevious | 点击下一页回调 | (e) => void | - | 1.0.0 |

### Image.PreviewGroup

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| operations | 图像描述 | string | - | 1.0.0 |
| previewType | 预览框类型 | `default` \| `upload` | `default` | 1.0.0 |
| items | 预览数组 | string[] | - | 1.8.1 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-image-icon-color | --kd-g-color-white | #fff |
|  | --kd-c-image-close-color-background | - | #666666 |
|  | --kd-c-image-action-color-background | - | rgba(0, 0, 0, 0.5) |
| font | --kd-c-image-icon-font-size | - | 26px |
|  | --kd-c-image-preview-font-size | - | 28px |
|  | --kd-c-image-font-size-x-large | --kd-g-font-size-x-large | 18px |
| radius | --kd-c-image-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-image-action-sizing-width | - | 100% |
|  | --kd-c-image-preview-sizing-width | - | 18px |
|  | --kd-c-image-preview-sizing-height | - | 18px |
|  | --kd-c-image-action-sizing-height | - | 28px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本用法
---

单击图像可以放大显示。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Image } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Image
      width={142}
      src="https://kui.kingdee.com/assets/image/img01.jpg"
    />
  );
}

ReactDOM.render(<Demo />, mountNode)
```
\n### fallback\n
---
order: 1
title: 容错处理
---

加载失败显示图像占位符。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Image } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Image
      width={142}
      src="error"
      fallback="data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD/2wBDAAoHBwgHBgoICAgLCgoLDhgQDg0NDh0VFhEYIx8lJCIfIiEmKzcvJik0KSEiMEExNDk7Pj4+JS5ESUM8SDc9Pjv/2wBDAQoLCw4NDhwQEBw7KCIoOzs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozs7Ozv/wAARCADDAMIDASIAAhEBAxEB/8QAGgABAAMBAQEAAAAAAAAAAAAAAAEDBAIFB//EACwQAQACAQIEBAYCAwAAAAAAAAABAgMEERIhMZFRUnGBExQzQUJhIjIjYqH/xAAVAQEBAAAAAAAAAAAAAAAAAAAAAf/EABYRAQEBAAAAAAAAAAAAAAAAAAARAf/aAAwDAQACEQMRAD8A+wgKgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACvNmjFWJ23mekM86y/2rV3rI5Un1ZVF06vJ/rHsidTln8tvZUAsnPln85XaWb3m1rWmduW0yyrdNk4Mu09Lcgac+T4eKZjrPKGX5jL55a9RTjw2j7xzhgMFnzOXz/wDIT81l8Y7Ktp2325ALvmsv67LcGonJfgtEc+kwyLdN9evuDcAgAAAAAAAAAAAAz6z6cT+2Rt1Uf4fdiXAAEHeGnHlrHcpives2rXeIX6OsbWt9+gq7LeMeObT7MWCkXyxE9FmqvM5OD7VU1tNLRaOsA9HaIjbbkxamkUy/x5RMb7LY1ldudJ3Z8l5yXm0g5XaX63spXaT60+gjaAigAAAAAAAAAAAKtTG+C3swt+eN8NvRgXAWYcU5beFY6y5x45y24Y958G+lIpWK1jlAJiIrEREbRCIpFbzaOW/WHQgyayu14t4wzvRyUjJSayx1097ZJpMbbdZUVxW1t9omdvBD0aUrjrw1hn1GDbe9I5feCjMv0f1Z9FDRo/729AawEAAAAAAAAAAAAHOSN8Vo/UvOiOK0R4y9K0b1mPGHmrg9DHjjFThj3nxdvN4rT+U90EHozesdbR3TF62/raJ9Jea0aWeV6x/aY5EGn4lPPXunjr5o7vN6SEHpbx4wl5gQXanFGO0TXpb7O9H1v7M2+7Vo45Xn0BpAQAAAAAAAAAAAAFdsGK07zSN1gCuMGKPwh1GLHH4V7OgERWsdIjskANkcNfCOyQHPBTyV7I+Fj8lezsBx8HH5I7OoiKxtEbR+kgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAP/2Q=="
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### operations\n
---
order: 3
title: 操作栏
---

通过 operations 可以配置操作栏。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Image, Icon } from '@kdcloudjs/kdesign'

function download(url, name) {
  const tag = document.createElement('a')
  tag.download = name

  const triggerDownload = (dataURL) => {
    tag.href = dataURL
    tag.click()
    tag.remove()
  }

  if (/data:image\/\w+;base64,/.test(url)) {
    triggerDownload(url)
  } else {
    const canvas = document.createElement('canvas')
    const ctx = canvas.getContext('2d')

    const img = document.createElement('img')
    img.crossOrigin = 'Anonymous'
    img.src = url

    img.onload = function () {
      canvas.height = img.height
      canvas.width = img.width
      ctx.drawImage(img, 0, 0)
      const dataURL = canvas.toDataURL('image/')
      triggerDownload(dataURL)
      img.remove()
      canvas.remove()
    }
  }
}

const onDownload = (src) => {
  const downloadName = `myPicture.jpg`
  download(src, downloadName)
}

const operations = [
  <Icon
    key="1"
    title="下载"
    type="download"
    onClick={() => onDownload('https://kui.kingdee.com/assets/image/img02.jpg')}
  />,
]

const Demo: React.FC = () => {
  return (
    <Image
      width={142}
      operations={operations}
      src="https://kui.kingdee.com/assets/image/img02.jpg"
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### placeholder\n
---
order: 2
title: 渐进加载
---

大图使用 placeholder 渐进加载。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Image, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [random, setRandom] = React.useState()
  return (
    <>
      <Image
        width={142}
        style={{ verticalAlign: 'middle' }}
        src={`https://kui.kingdee.com/assets/image/img03.jpg?${random}`}
        placeholder="https://kui.kingdee.com/assets/image/img03-blur.jpg"
      />
      <Button
        type="primary"
        onClick={() => {
          setRandom(Date.now())
        }}>
        Reload
      </Button>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### preview-group\n
---
order: 4
title: 多张图片预览
---

点击左右切换按钮可以预览多张图片。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Image } from '@kdcloudjs/kdesign'

const { PreviewGroup } = Image
const Demo: React.FC = () => {
  return (
    <PreviewGroup>
      <Image width={142} src="https://kui.kingdee.com/assets/image/img01.jpg" />
      <Image width={142} src="https://kui.kingdee.com/assets/image/img02.jpg" />
      <Image width={142} src="https://kui.kingdee.com/assets/image/img03.jpg" />
    </PreviewGroup>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# input-number
---
category: Components
type: 表单
order: 8
title: InputNumber
subtitle: 数值输入框
---

## 使用场景

用于录入跟数值相关的数据，如整数、小数、价位等，支持对数值进行格式化展示处理。 `(KDesign组件库中Input组件的属性在该组件中同样适用)`

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| decimalLength | 小数位数 | number | `-` | `-` | 1.0.0 |
| digitLength | 数字的位数 | number | `-` | `-` | 1.0.0 |
| formatter | 指定输入框展示值的格式 | function(value: string): string | `-` | `-` | 1.0.0 |
| max | 最大值 | string | `-` | `-` | 1.0.0 |
| maxMark | 最大值比较符 | string | `]` | `)` \| `]` | 1.0.0 |
| min | 最小值 | number | `-` | `-` | 1.0.0 |
| minMark | 最小值比较符 | string | `(` | `(` \| `[` | 1.0.0 |
| mustInPrecisionScope | 输入限制在精度范围 | boolean | `true` | `true`\|`false` | 1.0.0 |
| mustInScope | 输入内容是否必须在设定的数字范围内(不在范围内则不允许输入) | boolean | `false` | `true`\|`false` | 1.0.0 |
| numberMode | 数值模式。当数值超过Number能表示的最大值，会损失精度。同时 onChange 返回的 `e.target.value` 是 number 类型 | boolean | `false` | `true`\|`false` | 1.6.28 |
| showDecimalTailZero | 是否显示小数尾部 0 | boolean | `false` | `true`\|`false` | 1.0.0 |
| size | 控件大小 | string | `middle` | `small` `middle` `large` | 1.0.0 |
| stepOption | 步进器模式配置，设置后开启步进功能，可配置`type`(步进器类型)，`step`(步长)，`stepBtnClassName`(步进按钮样式)) | StepOption { type?: 'embed' \| 'base', step?: number, stepBtnClassName?: string } | `-` | `-` | 1.0.0 |
| symbol | 货币符号 | string | `-` | `-` | 1.0.0 |
| value | 当前值, 设置为 `number`类型，当数值超过Number能表示的最大值会损失精度 | string \| number | `-` | `-` | 1.0.0 |
| onChange | 输入框内容变化时的回调 | (event) => void | `-` | `-` | 1.0.0  |
| onKeyDown | 键盘事件回调 | (e: Event) => void | `-` | `-` | 1.7.24 |
| zeroShow | 为零是否显示 | boolean | `false` | `true` `false` | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-input-number-color-border-strong | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-input-number-color-theme-5 | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-input-number-color-text | - | #f6f7f9 |
|  | --kd-c-input-number-color-text-baseStep | --kd-g-color-text-secondary | #666 |
|  | --kd-c-input-number-color-text-baseStep-hover | --kd-g-color-text-secondary | #666 |
| sizing | --kd-c-input-number-sizing-height-small | - | 20px |
|  | --kd-c-input-number-sizing-height-middle | - | 30px |
|  | --kd-c-input-number-sizing-height-large | - | 36px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

不做任何配置，只能做数值相关的输入

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  const [val, setVal] = React.useState<string>('')
  return (
    <div  style={{ width: '300px' }}>
    <InputNumber
      style={inputStyle}
      placeholder="带货币符号"
      value={val}
      formatter={value => `$${value}`.replace(/\B(?=(\d{3})+(?!\d))/g, ',')}
      onChange={(e) => {
        setVal(e.target.value)
        console.log(e, e.target.value)
      }}
    /></div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
\n### decimalLength\n
---
title: 配置小数位数
order: 2
---

不做任何配置，只能做数值相关的输入

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: '8px', marginRight: '8px', width: '230px' }
  return (
    <div  style={{ width: '600px' }}>
      <p>最多输入2位小数，输入时在编辑时将无法输入超过2位小数的数</p>
      <InputNumber style={inputStyle} placeholder="请输入超过5位数查看效果" decimalLength={2} />
      <p>最多输入2位小数，对输入不限制在精度范围时将在失去焦点时自动按位数截断</p>
      <InputNumber
        style={inputStyle}
        placeholder="请输入超过5位数后失焦查看效果"
        decimalLength={2}
        mustInPrecisionScope={false}
      />
      <p>将decimalLength配置为0，可实现只能输入整数</p>
      <InputNumber style={inputStyle} placeholder="只能输入整数" decimalLength={0} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### digitLength\n
---
title: 配置数字位数
order: 1
---

配置 digitLength 属性将可以限制整个数值输入框的数字位数（整数位和小数位的总和）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: '8px', marginRight: '8px', width: '230px' }
  return (
    <div  style={{ width: '500px' }}>
      <p>最多输入5位数，输入时在编辑时将无法输入超过5位数的数</p>
      <InputNumber style={inputStyle} placeholder="请输入超过5位数查看效果" digitLength={5} />
      <p>最多输入5位数，对输入不限制在精度范围时将在失去焦点时自动按位数截断</p>
      <InputNumber
        style={inputStyle}
        placeholder="请输入超过5位数后失焦查看效果"
        digitLength={5}
        mustInPrecisionScope={false}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### mask\n
---
title: 格式化展示
order: 5
---

通过 `formatter` 格式化数字

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div  style={{ width: '300px' }}>
      <InputNumber style={inputStyle} placeholder="配置千位分割" formatter={value => `${value}`.replace(/\B(?=(\d{3})+(?!\d))/g, ',')} />
      <br />
      <InputNumber style={inputStyle} placeholder="配置转换百分比" formatter={value => `${value}%`} />
      <br />
      <InputNumber style={inputStyle} placeholder="配置货币符" formatter={value => `$${value}`} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### showDecimalTailZero\n
---
title: 是否显示小数尾部的0
order: 4
---

开启`showDecimalTailZero`配置时将在非编辑态展示小数尾部为 0 的部分（当配置小数长度时将自动补齐尾 0），否则不显示

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div  style={{ width: '300px' }}>
      <InputNumber style={inputStyle} placeholder="显示小数尾零" showDecimalTailZero={true} decimalLength={2} />
      <br />
      <InputNumber style={inputStyle} placeholder="不显示小数尾零" showDecimalTailZero={false} decimalLength={2} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### symbol\n
---
title: 货币符号
order: 7
---

可通过 symbol 配置货币符号

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div  style={{ width: '300px' }}>
      <InputNumber style={inputStyle} placeholder="人民币" symbol="￥" />
      <br />
      <InputNumber style={inputStyle} placeholder="美元" symbol="$" />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### valueRange\n
---
title: 数值范围配置
order: 6
---

可自定义配置数值的输入范围

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '400px' }}>
      <p>开启mustInScope时将只能在给定数值区间输入数值</p>
      <InputNumber style={inputStyle} placeholder="只能输入小于10000的数值" max={10000} mustInScope maxMark=")" />
      <br />
      <InputNumber style={inputStyle} placeholder="只能输入小于等于10000的数值" max={10000} maxMark="]" mustInScope />
      <p>关闭mustInScope时在退出编辑态时将根据数值范围进行调整</p>
      <InputNumber style={inputStyle} placeholder="只能输入小于等于10000的数值" max={10000} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### zeroShow\n
---
title: 值为0时是否显示
order: 3
---

设置 zeroShow 属性为 false,在退出编辑态时如果值为 0 将清空输入框

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InputNumber } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div  style={{ width: '300px' }}>
      <InputNumber style={inputStyle} placeholder="为0不显示" zeroShow={false} />
      <br />
      <InputNumber style={inputStyle} placeholder="为0显示" zeroShow={true} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# input
---
category: Components
type: 表单
order: 7
title: Input
subtitle: 输入框
---

输入框是一种输入或编辑文本、数字的组件。

## 使用场景

- 需要输入文本或数字时。
- 需要输入密码，URL，电话号码或电子邮件地址等时。


## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本     |
| --- | --- | --- | --- | --- |--------|
| addonAfter | input 后置标签 | string / ReactNode | `-` | `-` | 1.0.0  |
| addonBefore | input 前置标签 | string / ReactNode | `-` | `-` | 1.0.0  |
| allowClear | 可以点击清除图标删除内容 | boolean / ReactNode | `-` | `-` | 1.0.0  |
| borderType | 边框类型 | string | `underline` | `underline` `bordered` `none` | 1.0.0  |
| count | 计数开关 | boolean | `true` | `true` `false` | 1.6.28 |
| defaultValue | 输入框默认内容 | string | `-` | `-` | 1.0.0  |
| disabled | 输入框禁用状态 | boolean | `false` | `true` `false` | 1.0.0  |
| maxLength | 原生属性，最大输入长度 | number | `-` | `-` | 1.0.0  |
| minLength | 原生属性，最小输入长度 | number | `-` | `-` | 1.0.0  |
| placeholder | 输入框内容为空时的输入提示 | string | `请输入` | `-` | 1.0.0  |
| prefix | 带有前缀图标的 input | string / ReactNode | `-` | `-` | 1.0.0  |
| size | 控件大小 | string | `middle` | `small` `middle` `large` | 1.0.0  |
| status | 设置校验状态 | string | `-` | `error` | 1.7.5 |
| suffix | 带有后缀图标的 input | string / ReactNode | `-` | `-` | 1.0.0  |
| value | 输入框内容 | string | `-` | `-` | 1.0.0  |
| onChange | 输入框内容变化时的回调 | (event) => void | `-` | `-` | 1.0.0  |
| onPressEnter | 按下回车的回调 | (inputValue, event) => void | `-` | `-` | 1.0.0  |


### Textarea

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| allowClear | 是否可以点击清除图标删除内容 | boolean | `true` | `true` `false` | 1.0.0 |
| autoSize | 自适应内容高度 | boolean \| Object | `true` | true \| false \| object: { minRows: number, maxRows: number } | 1.0.0 |
| borderType | 边框类型 | string | `underline` | `underline` `bordered` `none` | 1.0.0 |
| canResize | 是否可调整大小 | boolean | `true` | `true` `false` | 1.0.0 |
| count | 计数开关 | boolean | `true` | `true` `false` | 1.0.0 |
| countPosition | 计数开关摆放位置 | string | `outter` | `outter` `inner` | 1.6.6 |
| disabled | 输入框禁用状态 | boolean | `false` | `true` `false` | 1.0.0 |
| defaultValue | 输入框默认内容 | string | `-` | `-` | 1.0.0 |
| maxLength | 最大输入长度 | number | `255` | `-` | 1.0.0 |
| size | 控件大小 | string | `middle` | `small` `middle` `large` | 1.0.0 |
| status | 设置校验状态 | string | `-` | `error` | 1.7.5 |
| value | 输入框内容 | string | `-` | `-` | 1.0.0 |

### InputInstance

| 参数 | 说明 | 类型 | 版本 |
|--------| --- | --- |--------|
| blur | 取消焦点 | - | 1.7.22 |
| focus | 获取焦点 | - | 1.7.22 |
| select | 获取焦点 | - | 1.7.22 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-input-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-input-placeholder-color-text | --kd-g-color-text-placeholder | #ccc |
|  | --kd-c-input-color-border | - | #999 |
|  | --kd-c-input-clear-color | - | #d9d9d9 |
|  | --kd-c-input-clear-color-hover | - | #999 |
|  | --kd-c-input-color-background | --kd-g-color-white | #fff |
|  | --kd-c-input-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-input-color-border-focused | --kd-g-color-theme | #5582f3 |
|  | --kd-c-input-color-border-disabled | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-input-underline-color-border-disabled | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-input-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-input-affix-color-text | - | #999 |
|  | --kd-c-input-color-error | --kd-g-color-error | #fb2323 |
| font | --kd-c-input-font-size-small | --kd-g-font-size-small | 12px |
|  | --kd-c-input-font-size-middle | --kd-g-font-size-middle | 14px |
|  | --kd-c-input-font-size-large | --kd-g-font-size-large | 16px |
| motion | --kd-c-input-motion-duration | --kd-g-duration | 0.3s |
| radius | --kd-c-input-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-input-sizing-height-small | - | 20px |
|  | --kd-c-input-sizing-height-middle | - | 30px |
|  | --kd-c-input-sizing-height-large | - | 36px |
|  | --kd-c-input-sizing-border | - | 1px |
|  | --kd-c-input-wrapper-padding-left | - | 0px |
|  | --kd-c-input-padding-left | - | 0px |
| spacing | --kd-c-input-spacing-padding-vertical-small | - | 3px |
|  | --kd-c-input-spacing-padding-horizontal-small | - | 9px |
|  | --kd-c-input-spacing-padding-vertical-middle | - | 5px |
|  | --kd-c-input-spacing-padding-horizontal-middle | - | 9px |
|  | --kd-c-input-spacing-padding-vertical-large | - | 8px |
|  | --kd-c-input-spacing-padding-horizontal-large | - | 9px |
\n## 示例\n
\n### addon\n
---
title: 前置/后置标签
order: 2
---

用于配置一些固定组合。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input } from '@kdcloudjs/kdesign'
import type { IInputProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bordered: IInputProps['borderType'] = 'bordered'
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Input style={inputStyle} placeholder="请输入" borderType={bordered} addonAfter="rmb" />
      <Input style={inputStyle} placeholder="请输入" borderType={bordered} addonBefore="金额" />
      <Input style={inputStyle} placeholder="请输入" borderType={bordered} addonBefore="金额" addonAfter="rmb" />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### allowClear\n
---
title: 可以点击清除图标删除内容
order: 4
---

配置 allowClear 属性后开启在输入内容时可以直接点击清除图标直接清空内容的功能

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input, Icon } from '@kdcloudjs/kdesign'
import type { IInputProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const allowClear: IInputProps['allowClear'] = true
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Input style={inputStyle} placeholder="基本使用" allowClear={allowClear} />
      <Input style={inputStyle} placeholder="基本使用" allowClear={<Icon type="delete" />} />
      <Input
        style={inputStyle}
        placeholder="请输入"
        borderType="bordered"
        addonBefore="金额"
        addonAfter="rmb"
        allowClear
      />
      <Input style={inputStyle} placeholder="请输入" borderType="bordered" prefix="金额" suffix="rmb" allowClear />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### autoSize\n
---
title: Textarea - 适应文本高度的文本域
order: 6
---

autoSize 属性适用于 textarea 节点，并且只有高度会自动变化。另外 autoSize 可以设定为一个对象，指定最小行数和最大行数。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TextArea } from '@kdcloudjs/kdesign'
import type { ITextAreaProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bordered: ITextAreaProps['borderType'] = 'bordered'
  return (
    <div style={{ width: '300px' }}>
      <TextArea autoSize={true} borderType="bordered" countPosition="inner" />
      <br />
      <br />
      <TextArea autoSize={{ minRows: 2, maxRows: 6 }} borderType={bordered} />
      <br />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 基本使用
order: 0
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input } from '@kdcloudjs/kdesign'
import type { IInputProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  const [value, setValue] = React.useState<IInputProps['value']>('')
  const onChange = (e) => {
    setValue(e.target.value)
  }

  return (
    <div style={{ width: '300px' }}>
      <Input style={inputStyle} placeholder="基本使用" />
      <Input style={inputStyle} defaultValue="默认值" placeholder="基本使用" />
      <Input style={inputStyle} value={value} placeholder="基本使用" onChange={onChange} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### borderType\n
---
title: 边框类型
order: 1
---

我们提供带下边框、全边框和无边框三种边框类型的输入框，配置属性 borderType 即可在这三种类型间切换

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input } from '@kdcloudjs/kdesign'
import type { IInputProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bordered: IInputProps['borderType'] = 'bordered'
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Input style={inputStyle} placeholder="默认底框" />
      <Input style={inputStyle} placeholder="全边框" borderType={bordered} />
      <Input style={inputStyle} placeholder="无边框" borderType="none" />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### count\n
---
title: Textarea-控制计数的展示
order: 9
---

count 属性可以控制是否展示计数, 默认为展示

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TextArea } from '@kdcloudjs/kdesign'
import type { ITextAreaProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [value, setValue] = React.useState<ITextAreaProps['value']>('')
  return (
    <div style={{ width: '300px' }}>
      <TextArea count allowClear borderType="bordered" maxLength={20} />
      <br />
      <br />
      <TextArea
        count={false}
        borderType="bordered"
        value={value}
        onChange={(e) => {
          setValue(e.target.value)
        }}
      />
      <br />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### defaultValue\n
---
title: 默认值
order: 9
---

defaultValue 属性可以设置输入框的默认值

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TextArea } from '@kdcloudjs/kdesign'
import type { ITextAreaProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultValue: ITextAreaProps['defaultValue'] = '默认值'
  return (
    <div style={{ width: '300px' }}>
      <TextArea defaultValue={defaultValue} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 不可用状态
order: 5
---

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input } from '@kdcloudjs/kdesign'
import type { IInputProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bordered: IInputProps['borderType'] = 'bordered'
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Input style={inputStyle} placeholder="基本使用" disabled />
      <Input style={inputStyle} value="全边框" borderType={bordered} disabled />
      <Input style={inputStyle} value="无边框" borderType="none" disabled />
      <Input style={inputStyle} placeholder="请输入" borderType="bordered" prefix="金额" suffix="rmb" disabled />
      <Input
        style={inputStyle}
        placeholder="请输入"
        borderType="bordered"
        addonBefore="金额"
        addonAfter="rmb"
        disabled
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### fix\n
---
title: 前缀和后缀
order: 3
---

用于配置一些固定组合。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input } from '@kdcloudjs/kdesign'
import type { IInputProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bordered: IInputProps['borderType'] = 'bordered'
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Input style={inputStyle} placeholder="请输入" suffix="rmb" />
      <Input style={inputStyle} placeholder="请输入" prefix="金额" />
      <Input style={inputStyle} placeholder="请输入" prefix="金额" suffix="rmb" />
      <br />
      <Input style={inputStyle} placeholder="请输入" borderType={bordered} suffix="rmb" />
      <Input style={inputStyle} placeholder="请输入" borderType={bordered} prefix="金额" />
      <Input style={inputStyle} placeholder="请输入" borderType={bordered} prefix="金额" suffix="rmb" />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# layout
---
category: Components
type: 布局
order: 2
title: Layout
subtitle: 布局
---

页面布局是一种帮助内容进行有效排版的方式。通过不同布局方式的运用，确保页面有秩序的进行展示。

## 使用场景
需要构建页面整体布局时。

## 布局组件总览

- `Layout`：布局容器，可嵌套其他布局组件 和 `Layout` 本身，可以放在任何容器中。
- `Header`：顶部容器，自带默认样式，可嵌套任何元素，但只能放在 `Layout` 中。
- `Content`：内容容器，自带默认样式，可嵌套任何元素，但只能放在 `Layout` 中。
- `Footer`：底部容器，自带默认样式，可嵌套任何元素，但只能放在 `Layout` 中。
- `Sider`：侧边栏，自带默认样式和基本功能，可嵌套任何元素，但只能放在 `Layout` 中。

## API

### Layout, Header, Footer, Content

布局容器。

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| className | 容器类名 | string | - | 1.0.0 |
| hasSider | 容器里是否有 `Sider` | boolean | - | 1.0.0 |
| style | 容器样式 | CSSProperties | - | 1.0.0 |

### Sider

侧边栏。

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| breakpoint | 响应式布局的[断点](/components/grid/#Col) | `xs` \| `sm` \| `md` \| `lg` \| `xl` | - | 1.0.0 |
| className | 侧边栏类名 | string | - | 1.0.0 |
| collapsed | 收起状态 | boolean | - | 1.0.0 |
| collapsedWidth | 收缩宽度为0时会出现特殊`trigger` | number | 50 | 1.0.0 |
| collapsible | 是否可收起 | boolean | false | 1.0.0 |
| defaultCollapsed | 是否默认收起 | boolean | false | 1.0.0 |
| reverseArrow | 翻转箭头方向，当 `Sider` 在右边时可用 | boolean | false | 1.0.0 |
| style | 侧边栏样式 | CSSProperties | - | 1.0.0 |
| theme | 主题色 | `light` \| `dark` | `dark` | 1.0.0 |
| trigger | 自定义 `trigger`，设置为 null 时隐藏 trigger | ReactNode | - | 1.0.0 |
| width | 宽度 | number \| string | 200 | 1.0.0 |
| zeroWidthTriggerStyle | 当 `collapsedWidth` 等于0时出现的trigger 的样式 | object | - | 1.0.0 |
| onBreakpoint | 触发响应式布局[断点](/components/grid/#API)时的回调 | (broken) => {} | - | 1.0.0 |
| onCollapse | 展开-收起时的回调函数 | (collapsed, type) => {} | - | 1.0.0 |

#### breakpoint width

```javascript
{
  xs: '480px',
  sm: '600px',
  md: '1024px',
  lg: '1280px',
  xl: '1920px',
}
```

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-layout-body-color-background | --kd-g-color-background-2 | #f2f2f2 |
|  | --kd-c-layout-header-color-background | --kd-g-color-background | #fff |
|  | --kd-c-layout-header-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-layout-footer-color-background | --kd-g-color-background-2 | #f2f2f2 |
|  | --kd-c-layout-sider-color-background | - | #343848 |
|  | --kd-c-layout-trigger-color-background | - | #343848 |
|  | --kd-c-layout-trigger-color-text | --kd-g-color-white | #fff |
|  | --kd-c-layout-sider-color-background-light | --kd-g-color-background | #fff |
|  | --kd-c-layout-trigger-color-background-light | --kd-g-color-background | #fff |
|  | --kd-c-layout-trigger-color-text-light | --kd-g-color-text-primary | #212121 |
| sizing | --kd-c-layout-header-sizing-height | - | 52px |
|  | --kd-c-layout-trigger-sizing-height | - | 50px |
|  | --kd-c-layout-trigger-sizing-width | - | 36px |
|  | --kd-c-layout-trigger-sizing-height | - | 42px |
| spacing | --kd-c-layout-header-spacing-padding | - | 0 20px 0 35px |
|  | --kd-c-layout-footer-spacing-padding | - | 24px 50px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本结构
---

典型页面布局方案。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout } from '@kdcloudjs/kdesign'
import type { ILayoutProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Header, Footer, Sider, Content } = Layout
  const layoutStyle: ILayoutProps['style'] = { marginTop: 48 }
  const headerStyle: ILayoutProps['style'] = { color: '#fff', background: 'rgba(85, 130, 243, .7)' }
  const footerStyle: ILayoutProps['style'] = { color: '#fff', background: 'rgba(85, 130, 243, .7)', lineHeight: 1.5 }
  const siderStyle: ILayoutProps['style'] = { color: '#fff', lineHeight: '120px', background: 'rgba(85, 130, 243, .9)' }
  const contentStyle: ILayoutProps['style'] = {
    minHeight: 120,
    color: '#fff',
    lineHeight: '120px',
    background: 'rgba(85, 130, 243, 1)',
  }

  return (
    <div style={{ margin: '0 12px', textAlign: 'center' }}>
      <Layout>
        <Header style={headerStyle}>Header</Header>
        <Content style={contentStyle}>Content</Content>
        <Footer style={footerStyle}>Footer</Footer>
      </Layout>

      <Layout style={layoutStyle}>
        <Header style={headerStyle}>Header</Header>
        <Layout>
          <Sider style={siderStyle}>Sider</Sider>
          <Content style={contentStyle}>Content</Content>
        </Layout>
        <Footer style={footerStyle}>Footer</Footer>
      </Layout>

      <Layout style={layoutStyle}>
        <Header style={headerStyle}>Header</Header>
        <Layout>
          <Content style={contentStyle}>Content</Content>
          <Sider style={siderStyle}>Sider</Sider>
        </Layout>
        <Footer style={footerStyle}>Footer</Footer>
      </Layout>

      <Layout style={layoutStyle}>
        <Sider style={siderStyle}>Sider</Sider>
        <Layout>
          <Header style={headerStyle}>Header</Header>
          <Content style={contentStyle}>Content</Content>
          <Footer style={footerStyle}>Footer</Footer>
        </Layout>
      </Layout>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-trigger\n
---
order: 5
title: 自定义触发器
---

设置 `trigger={null}` 来隐藏默认设定。通过自定义的触发器图标改变`collapsed`的值来达到目的。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'

import { Layout, Menu, Icon } from '@kdcloudjs/kdesign'
const Demo: React.FC = () => {
  const { Header, Sider, Content } = Layout

  const [collapsed, setCollapsed] = React.useState<boolean>(false)

  const toggle = () => {
    setCollapsed(!collapsed)
  }

  const triggerStyle = {
    padding: '0 24px',
    fontSize: '18px',
    lineHeight: '52px',
    cursor: 'pointer',
    transition: 'color 0.3s',
  }

  return (
    <Layout style={{ margin: '0 12px' }}>
      <Sider trigger={null} collapsible collapsed={collapsed}>
        <div
          className="logo"
          style={{
            height: 32,
            margin: 10,
            background: 'rgba(255, 255, 255, 0.3)',
          }}
        />
        <Menu mode="inline" defaultSelectedKey={'1'} style={{ width: '100%', height: 'auto' }}>
          <Menu.Item key="1" icon={<Icon type="person-solid" />}>
            nav 1
          </Menu.Item>
          <Menu.Item key="2" icon={<Icon type="communication-solid" />}>
            nav 2
          </Menu.Item>
          <Menu.Item key="3" icon={<Icon type="notice" />}>
            nav 3
          </Menu.Item>
        </Menu>
      </Sider>
      <Layout className="site-layout">
        <Header className="site-layout-background" style={{ padding: 0, background: '#fff' }}>
          {collapsed ? (
            <Icon type="foldmenu" className="trigger" onClick={toggle} style={triggerStyle} />
          ) : (
            <Icon type="unfoldmenu" className="trigger" onClick={toggle} style={triggerStyle} />
          )}
        </Header>
        <Content
          className="site-layout-background"
          style={{
            margin: '24px 16px',
            padding: 24,
            minHeight: 280,
            background: '#fff',
          }}>
          Content
        </Content>
      </Layout>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### fixed-sider\n
---
order: 8
iframe: 360
title: 固定侧边栏
---

固定的侧边栏方便页面切换，具有优秀的用户体验。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout, Menu, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Header, Content, Footer, Sider } = Layout

  return (
    <Layout>
      <Sider
        style={{
          overflow: 'auto',
          height: '100vh',
          position: 'fixed',
          left: 0,
        }}>
        <div
          className="logo"
          style={{
            height: 20,
            margin: 16,
            background: 'rgba(255, 255, 255, 0.3)',
          }}
        />
        <Menu mode="inline" defaultSelectedKey={'4'} style={{ width: '100%', height: 'auto' }}>
          <Menu.Item key="1" icon={<Icon type="person-solid" />}>
            nav 1
          </Menu.Item>
          <Menu.Item key="2" icon={<Icon type="communication-solid" />}>
            nav 2
          </Menu.Item>
          <Menu.Item key="3" icon={<Icon type="notice" />}>
            nav 3
          </Menu.Item>
          <Menu.Item key="4" icon={<Icon type="experience" />}>
            nav 4
          </Menu.Item>
          <Menu.Item key="5" icon={<Icon type="list" />}>
            nav 5
          </Menu.Item>
          <Menu.Item key="6" icon={<Icon type="yunzhijia" />}>
            nav 6
          </Menu.Item>
          <Menu.Item key="7" icon={<Icon type="bankcard" />}>
            nav 7
          </Menu.Item>
          <Menu.Item key="8" icon={<Icon type="setting" />}>
            nav 8
          </Menu.Item>
        </Menu>
      </Sider>
      <Layout className="site-layout" style={{ marginLeft: 200 }}>
        <Header className="site-layout-background" style={{ padding: 0, background: '#fff' }} />
        <Content style={{ margin: '24px 16px 0', overflow: 'initial' }}>
          <div className="site-layout-background" style={{ padding: 24, textAlign: 'center', background: '#fff' }}>
            ...
            <br />
            Really
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            long
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            ...
            <br />
            content
          </div>
        </Content>
        <Footer style={{ textAlign: 'center' }}>Footer</Footer>
      </Layout>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### fixed\n
---
order: 7
iframe: 360
title: 固定头部
---

为了页面切换的便捷，使用固定的顶部导航。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Header, Content, Footer } = Layout

  return (
    <Layout>
      <Header style={{ position: 'fixed', zIndex: 1, width: '100%', background: '#343848' }}>
        <div
          className="logo"
          style={{
            float: 'left',
            width: 120,
            height: 32,
            margin: '10px 24px 10px 0',
            background: 'rgba(255, 255, 255, .3)',
          }}
        />
      </Header>
      <Content className="site-layout" style={{ padding: '0 35px', marginTop: 64 }}>
        {/* <Breadcrumb style={{ margin: '16px 0' }}>
        <Breadcrumb.Item>Home</Breadcrumb.Item>
        <Breadcrumb.Item>List</Breadcrumb.Item>
        <Breadcrumb.Item>App</Breadcrumb.Item>
      </Breadcrumb> */}
        <div className="site-layout-breadcrumb" style={{ margin: '16px 0' }}>
          Home / List / <span style={{ color: '#000' }}>App</span>
        </div>
        <div className="site-layout-background" style={{ padding: 24, minHeight: 380, backgroundColor: '#fff' }}>
          Content
        </div>
      </Content>
      <Footer style={{ textAlign: 'center' }}>Footer</Footer>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### responsive\n
---
order: 6
title: 响应式布局
---

`Sider` 通过设置 `breakpoint` 支持响应式布局。


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout, Menu, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Header, Content, Footer, Sider } = Layout

  return (
    <Layout style={{ margin: '0 12px' }}>
      <Sider
        breakpoint="lg"
        collapsedWidth="0"
        onBreakpoint={(broken) => {
          console.log(broken)
        }}
        onCollapse={(collapsed, type) => {
          console.log(collapsed, type)
        }}>
        <div
          className="logo"
          style={{
            height: 32,
            margin: 10,
            background: 'rgba(255, 255, 255, 0.3)',
          }}
        />
        <Menu mode="inline" defaultSelectedKey={'4'} style={{ width: '100%', height: 'auto' }}>
          <Menu.Item key="1" icon={<Icon type="person-solid" />}>
            nav 1
          </Menu.Item>
          <Menu.Item key="2" icon={<Icon type="communication-solid" />}>
            nav 2
          </Menu.Item>
          <Menu.Item key="3" icon={<Icon type="notice" />}>
            nav 3
          </Menu.Item>
          <Menu.Item key="4" icon={<Icon type="experience" />}>
            nav 4
          </Menu.Item>
        </Menu>
      </Sider>
      <Layout>
        <Header className="site-layout-sub-header-background" style={{ padding: 0, background: '#fff' }} />
        <Content style={{ margin: '24px 16px 0' }}>
          <div className="site-layout-background" style={{ padding: 24, minHeight: 360, background: '#fff' }}>
            content
          </div>
        </Content>
        <Footer style={{ textAlign: 'center' }}>Footer</Footer>
      </Layout>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### side\n
---
order: 4
iframe: 360
title: 侧边布局
---

侧边导航在页面布局上采用的是左右结构，由于左侧导航栏固定，用户在操作和浏览中可以快速的定位和切换当前位置，有很高的操作效率。

```jsx
import React, { useState } from 'react'
import { Layout, Menu, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Header, Content, Footer, Sider } = Layout
  const { SubMenu } = Menu

  const [collapsed, setCollapsed] = useState<boolean>(true)

  const onCollapse = (collapsed: boolean) => {
    console.log(collapsed)
    setCollapsed(collapsed)
  }

  const [mcollapsed, setMCollapsed] = useState<boolean>(true)

  const handleMouseEnter = () => {
    console.log('handleMouseEnter')
    setMCollapsed(false)
  }

  const handleMouseLeave = () => {
    console.log('handleMouseLeave')
    setMCollapsed(true)
  }

  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider collapsible onCollapse={onCollapse} collapsed={collapsed && mcollapsed}>
        <div
          className="logo"
          style={{
            height: 32,
            margin: 10,
            background: 'rgba(255, 255, 255, 0.3)',
          }}
        />
        <Menu defaultSelectedKey="1" style={{ width: '100%', height: '100%' }} onMouseEnter={handleMouseEnter} onMouseLeave={handleMouseLeave}>
          <Menu.Item key="1" icon={<Icon type="processing-solid" />}>
            Option 1
          </Menu.Item>
          <Menu.Item key="2" icon={<Icon type="job-info" />}>
            Option 2
          </Menu.Item>
          <SubMenu key="sub1" icon={<Icon type="user-info" />} title="User">
            <Menu.Item key="3">Tom</Menu.Item>
            <Menu.Item key="4">Bill</Menu.Item>
            <Menu.Item key="5">Alex</Menu.Item>
          </SubMenu>
          <SubMenu key="sub2" icon={<Icon type="cooperation" />} title="Team">
            <Menu.Item key="6">Team 1</Menu.Item>
            <Menu.Item key="8">Team 2</Menu.Item>
          </SubMenu>
          <Menu.Item key="9" icon={<Icon type="material" />}>
            Files
          </Menu.Item>
        </Menu>
      </Sider>
      <Layout className="site-layout">
        <Header className="site-layout-background" style={{ padding: 0, background: '#fff' }} />
        <Content style={{ margin: '0 16px' }}>
          {/* <Breadcrumb style={{ margin: '16px 0' }}>
            <Breadcrumb.Item>User</Breadcrumb.Item>
            <Breadcrumb.Item>Bill</Breadcrumb.Item>
          </Breadcrumb> */}
          <div className="site-layout-breadcrumb" style={{ margin: '16px 0' }}>
            User / <span style={{ color: '#000' }}>Bill</span>
          </div>
          <div className="site-layout-background" style={{ padding: 24, minHeight: 360, background: '#fff' }}>
            Bill is a cat.
          </div>
        </Content>
        <Footer style={{ textAlign: 'center' }}>Footer</Footer>
      </Layout>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### top-middle-bottom\n
---
order: 1
title: 上中下布局
---

主导航在页面的顶端，上中下结构符合用户自上而下的浏览习惯，是非常经典的网站导航模式。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Header, Content, Footer } = Layout

  return (
    <Layout className="layout" style={{ margin: '0 12px' }}>
      <Header style={{ background: '#343848' }}>
        <div
          className="logo"
          style={{
            float: 'left',
            width: 120,
            height: 32,
            margin: '10px 25px 10px 0',
            background: 'rgba(255, 255, 255, .3)',
          }}
        />
      </Header>
      <Content style={{ margin: '0 35px' }}>
        {/* <Breadcrumb style={{ margin: '16px 0' }}>
          <Breadcrumb.Item>Home</Breadcrumb.Item>
          <Breadcrumb.Item>List</Breadcrumb.Item>
          <Breadcrumb.Item>App</Breadcrumb.Item>
        </Breadcrumb> */}
        <div className="site-layout-breadcrumb" style={{ margin: '16px 0' }}>
          Home / List / <span style={{ color: '#000' }}>App</span>
        </div>
        <div className="site-layout-content" style={{ minHeight: 280, padding: 24, background: '#fff' }}>
          Content
        </div>
      </Content>
      <Footer style={{ textAlign: 'center' }}>Footer</Footer>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### top-side-stretch\n
---
order: 3
title: 顶部-侧边布局-通栏
---

顶部导航和通栏侧边栏的布局, 可用于应用型的网站。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout, Menu, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { SubMenu } = Menu
  const { Header, Content, Sider } = Layout

  return (
    <Layout style={{ margin: '0 12px' }}>
      <Header style={{ background: '#343848' }}>
        <div
          className="logo"
          style={{
            float: 'left',
            width: 120,
            height: 32,
            margin: '10px 25px 10px 0',
            background: 'rgba(255, 255, 255, .3)',
          }}
        />
      </Header>
      <Layout>
        <Sider width={200} className="site-layout-background" style={{ backgroundColor: '#fff' }}>
          <Menu
            mode="inline"
            theme="light"
            defaultSelectedKey={'1'}
            defaultOpenKeys={['sub1']}
            style={{ width: '100%', height: '100%', borderRight: 0 }}>
            <SubMenu key="sub1" icon={<Icon type="user-info" />} title="subnav 1">
              <Menu.Item key="1">option1</Menu.Item>
              <Menu.Item key="2">option2</Menu.Item>
              <Menu.Item key="3">option3</Menu.Item>
              <Menu.Item key="4">option4</Menu.Item>
            </SubMenu>
            <SubMenu key="sub2" icon={<Icon type="job-info" />} title="subnav 2">
              <Menu.Item key="5">option5</Menu.Item>
              <Menu.Item key="6">option6</Menu.Item>
              <Menu.Item key="7">option7</Menu.Item>
              <Menu.Item key="8">option8</Menu.Item>
            </SubMenu>
            <SubMenu key="sub3" icon={<Icon type="voice" />} title="subnav 3">
              <Menu.Item key="9">option9</Menu.Item>
              <Menu.Item key="10">option10</Menu.Item>
              <Menu.Item key="11">option11</Menu.Item>
              <Menu.Item key="12">option12</Menu.Item>
            </SubMenu>
          </Menu>
        </Sider>
        <Layout style={{ padding: '0 24px 24px' }}>
          {/* <Breadcrumb style={{ margin: '16px 0' }}>
            <Breadcrumb.Item>Home</Breadcrumb.Item>
            <Breadcrumb.Item>List</Breadcrumb.Item>
            <Breadcrumb.Item>App</Breadcrumb.Item>
          </Breadcrumb> */}
          <div className="site-layout-breadcrumb" style={{ margin: '16px 0' }}>
            Home / List / <span style={{ color: '#000' }}>App</span>
          </div>
          <Content
            className="site-layout-background"
            style={{
              padding: 24,
              margin: 0,
              minHeight: 280,
              backgroundColor: '#fff',
            }}>
            Content
          </Content>
        </Layout>
      </Layout>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### top-side\n
---
order: 2
title: 顶部-侧边布局
---

顶部导航和侧边栏的布局，一般用于展示类网站。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Layout, Menu, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { SubMenu } = Menu
  const { Header, Content, Footer, Sider } = Layout

  return (
    <Layout style={{ margin: '0 12px' }}>
      <Header style={{ background: '#343848' }}>
        <div
          className="logo"
          style={{
            float: 'left',
            width: 120,
            height: 32,
            margin: '10px 25px 10px 0',
            background: 'rgba(255, 255, 255, .3)',
          }}
        />
      </Header>
      <Content style={{ padding: '0 35px' }}>
        {/* <Breadcrumb style={{ margin: '16px 0' }}>
          <Breadcrumb.Item>Home</Breadcrumb.Item>
          <Breadcrumb.Item>List</Breadcrumb.Item>
          <Breadcrumb.Item>App</Breadcrumb.Item>
        </Breadcrumb> */}
        <div className="site-layout-breadcrumb" style={{ margin: '16px 0' }}>
          Home / List / <span style={{ color: '#000' }}>App</span>
        </div>
        <Layout className="site-layout-background" style={{ padding: '24px 0', backgroundColor: '#fff' }}>
          <Sider width={200}>
            <Menu
              mode="inline"
              theme="light"
              defaultSelectedKey={'1'}
              defaultOpenKeys={['sub1']}
              style={{ width: '100%', height: '100%', borderRight: '1px solid #f0f0f0' }}>
              <SubMenu key="sub1" icon={<Icon type="user-info" />} title="subnav 1">
                <Menu.Item key="1">option1</Menu.Item>
                <Menu.Item key="2">option2</Menu.Item>
                <Menu.Item key="3">option3</Menu.Item>
                <Menu.Item key="4">option4</Menu.Item>
              </SubMenu>
              <SubMenu key="sub2" icon={<Icon type="job-info" />} title="subnav 2">
                <Menu.Item key="5">option5</Menu.Item>
                <Menu.Item key="6">option6</Menu.Item>
                <Menu.Item key="7">option7</Menu.Item>
                <Menu.Item key="8">option8</Menu.Item>
              </SubMenu>
              <SubMenu key="sub3" icon={<Icon type="voice" />} title="subnav 3">
                <Menu.Item key="9">option9</Menu.Item>
                <Menu.Item key="10">option10</Menu.Item>
                <Menu.Item key="11">option11</Menu.Item>
                <Menu.Item key="12">option12</Menu.Item>
              </SubMenu>
            </Menu>
          </Sider>
          <Content style={{ padding: '0 24px', minHeight: 280 }}>Content</Content>
        </Layout>
      </Content>
      <Footer style={{ textAlign: 'center' }}>Footer</Footer>
    </Layout>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# link
---
category: Components
type: 基础
title: Link
subtitle: 链接
---

文本链接是一种跳转至其它页面或当前页面指定位置的组件。
## 使用场景

在以下情况下使用文本链接
- 需要跳转到其他页面时。
- 需要作为锚点跳转到当前页面指定位置时。

在以下情况下请勿使用文本链接
- 需要触发操作时，请使用[按钮](/components/button/)

## API

| 属性 | 说明 | 类型 | 默认值 |  版本 |
| --- | --- | --- | --- | --- | --- |
| disabled | 链接禁用状态 |  `true` `false` | `false` | 1.0.0 |
| href | 点击跳转的地址 | string | - |  1.0.0 |
| prefix | 带有前缀图标的 link | string / ReactNode | `-` |  1.0.0 |
| underscore | 下划线 | `true` `false`  | `false` | 1.0.0 |
| size | 链接尺寸 | `small` `middle` `large` | `middle`  | 1.0.0 |
| suffix | 带有后缀图标的 link | string / ReactNode | `-` |  1.0.0 |
| target | 相当于 a 链接的 target 属性，href 存在时生效 | string | `-` |  1.0.0 |
| onClick | 点击链接时的回调 | (event) => void | `-` |  1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-link-color-text | --kd-g-color-text-link | #0e5fd8 |
|  | --kd-c-link-color-text-link-hover | - | #87A9FF |
|  | --kd-c-link-color-text-link-active | - | #3761CA |
|  | --kd-c-link-color-text-link-disabled | - | #9EBFEF |
| font | --kd-c-link-font-weight | --kd-g-font-weight | 400 |
|  | --kd-c-link-font-size-small | --kd-g-font-size-small | 12px |
|  | --kd-c-link-font-size-middle | --kd-g-font-size-middle | 14px |
|  | --kd-c-link-font-size-large | --kd-g-font-size-large | 16px |
| sizing | --kd-c-link-sizing-height-small | - | 18px |
|  | --kd-c-link-sizing-height-middle | - | 21px |
|  | --kd-c-link-sizing-height-large | - | 24px |
| spacing | --kd-c-link-prefix-horizontal | - | 4px |
|  | --kd-c-link-suffix-horizontal | - | 4px |
\n## 示例\n
\n### basic\n
---
title: 文本链接
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Link, Icon } from '@kdcloudjs/kdesign'
import type { ILinkProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const target: ILinkProps['target'] = '_blank'
  return (
    <Link target={target} href="https://www.kingdee.com/">
      文本链接
    </Link>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color\n
---
title: 颜色可配置
order: 3
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Link } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Link className="link-color-right">
        文本链接
      </Link>
      <Link style={{ color: '#31c8b8' }}>
        文本链接
      </Link>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.link-color-right {
  margin-right: 10px;
}
```
\n### icon\n
---
title: 图标可配置
order: 1
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Link, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div>
      <Link prefix={<Icon type="date" />} className="link-icon-right">
        日历
      </Link>
      <Link suffix={<Icon type="hyperlink" />}>
        原始单据
      </Link>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.link-icon-right {
  margin-right: 10px;
}
```
\n### size\n
---
title: 尺寸可配置
order: 2
---
链接有三个尺寸：小号、中号、大号（默认为中号按钮）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Link } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Link size="small" className="link-size-right">
        链接
      </Link>
      <Link size="middle" className="link-size-right">
        链接
      </Link>
      <Link size="large" className="link-size-right">
        链接
      </Link>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.link-size-right {
  margin-right: 10px;
}
```
\n### underscore\n
---
title: 下划线可配置
order: 4
---

下划线根据需要配置，可分为有下划线和无下划线。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Link } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Link className="link-underscore-right">
        链接
      </Link>
      <Link underscore>
        链接
      </Link>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.link-underscore-right {
  margin-right: 10px;
}
```
# locale
# menu
---
category: Components
type: 导航
order: 2
title: Menu
subtitle: 导航菜单
---

导航菜单是一种能快速导航到目标页面的组件。

## 使用场景

需要引导用户查找功能，避免用户迷失时。

## API

### Menu

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| additionalTools | 底部附加工具  | ReactNode  | - | - | 1.0.0 |
| theme | 菜单主题颜色 | string | `dark` | `light`  `dark` | 1.0.0 |
| mode | 菜单类型，支持垂直和内嵌模式 | string | `vertical` | `vertical` `inline` | 1.0.0 |
| collapsed | 菜单是否收起状态 | boolean | `false` | `true` `false` | 1.0.0 |
| accordion | 手风琴模式，仅在`mode='inline'`下有效  | boolean | `false` | `true` `false` | 1.5.0 |
| defaultOpenKeys | 初始展开的 SubMenu 菜单项 key 数组  | string[] | - | - | 1.0.0 |
| defaultSelectedKey | 初始选中的菜单项 | string | - | - | 1.0.0 |
| forceSubMenuRender | 在子菜单展示之前就渲染进 DOM | boolean | `false` | `true` `false` | 1.0.0 |
| inlineIndent | 菜单收起时的宽度 | number | `50` | - | 1.0.0 |
| openKeys | 当前展开的 SubMenu 菜单项 key 数组  | string[] | - | - | 1.0.0 |
| selectedKey | 当前选中的菜单项  | string | - | - | 1.0.0 |
| triggerSubMenuAction | SubMenu 展开/关闭的触发行为。内嵌模式固定为click，即该值设置只对垂直模式有效 | string | `hover` | `hover` `click` | 1.0.0 |
| onClick | 点击 MenuItem 时的回调  | function({ item, key, keyPath, domEvent })  | - | - | 1.0.0 |
| onOpenChange | SubMenu 展开/关闭的回调  | function(openKey: string)   | - | - | 1.0.0 |

### Menu.SubMenu

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| disabled | 是否禁用 | boolean | `false` | `true` `false` | 1.0.0 |
| icon | 菜单图标 | ReactNode | - | - | 1.0.0 |
| key | item的唯一标识 | string \| number | - | - | 1.0.0 |
| popupClassName | 子菜单样式 | string | - | - | 1.0.0 |
| popupOffset | 子菜单偏移量(inline模式下无效) | \[number, number\] | 数组第一个元素值为left，第二个为top | - | 1.0.0 |
| title | 子菜单标题 | string | - | - | 1.0.0 |

### Menu.Item

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| disabled | 是否禁用 | boolean | `false` | `true` `false` | 1.0.0 |
| icon | 菜单图标 | ReactNode | - | - | 1.0.0 |
| key | item的唯一标识 | string \| number | - | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-menu-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-menu-sub-color-text | - | rgba(255, 255, 255, 0.65) |
|  | --kd-c-menu-sub-color-text-hover | --kd-g-color-white | #fff |
|  | --kd-c-menu-sub-color-text-active | --kd-g-color-white | #fff |
|  | --kd-c-menu-sub-color-background | - | #121319 |
|  | --kd-c-menu-sub-inline-color-background | - | #1f212b |
|  | --kd-c-menu-inline-color-active | --kd-g-color-white | #fff |
|  | --kd-c-menu-color-background | - | #343848 |
|  | --kd-c-menu-light-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-menu-light-color-text-hover | --kd-g-color-text-primary | #212121 |
|  | --kd-c-menu-light-color-text-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-menu-light-color-background-hover | - | #f5f5f5 |
|  | --kd-c-menu-light-color-background-active | - | #e3ebff |
| font | --kd-c-menu-icon-font-size | --kd-g-font-size-xx-large | 20px |
| motion | --kd-c-menu-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-menu-sizing-max-width | - | - |
|  | --kd-c-menu-sizing-min-width | - | 138px |
|  | --kd-c-menu-item-sizing-height | - | 50px |
| z-index | --kd-c-menu-z-index | --kd-g-z-index-dialog | 1050 |
\n## 示例\n
\n### accordion\n
---
title: 手风琴模式
order: 5
---

点击菜单，收起其他展开的所有菜单，保持菜单聚焦简洁（仅在菜单类型 mode 为 `inline` 内嵌模式下有效）。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Menu mode="inline" inlineIndent={24} accordion>
      <Menu.SubMenu key="sub1" name="SubMenu" title="标签一">
        <Menu.Item name="MenuItem" key="1">
          标签一-1
        </Menu.Item>
        <Menu.Item name="MenuItem" key="2">
          标签一-2
        </Menu.Item>
      </Menu.SubMenu>
      <Menu.SubMenu key="sub2" name="SubMenu" title="标签二">
        <Menu.Item name="MenuItem" key="3">
          标签二-1
        </Menu.Item>
        <Menu.Item name="MenuItem" key="4">
          标签二-2
        </Menu.Item>
      </Menu.SubMenu>
      <Menu.SubMenu key="sub3" name="SubMenu" title="标签三">
        <Menu.Item name="MenuItem" key="5">
          标签三-1
        </Menu.Item>
        <Menu.Item name="MenuItem" key="6">
          标签三-2
        </Menu.Item>
      </Menu.SubMenu>
    </Menu>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### addtion_tools\n
---
title: 底部附加工具
order: 9
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu, Icon } from '@kdcloudjs/kdesign'
const Demo: React.FC = () => {
  const [collapsed, setCollapsed] = React.useState<boolean>(false)
  const handleClickItem = (obj) => {
    console.log(obj)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  const additionTools = () => {
    const wrapperStyle = {
      height: '50px',
      lineHeight: '50px',
      fontSize: '20px',
      borderTop: '1px solid #d9d9d9',
    }
    const iconStyle = {
      width: '50px',
      height: '50px',
      cursor: 'pointer',
    }

    return (
      <div style={wrapperStyle}>
        <Icon
          type="delete-indentation"
          style={iconStyle}
          onClick={() => {
            setCollapsed(!collapsed)
          }}
        />
      </div>
    )
  }

  return (
    <>
      <Menu style={menuStyle} onClick={handleClickItem} inlineIndent={24} collapsed={collapsed} additionalTools={additionTools()}>
        <Menu.Item key="1" name="MenuItem" disabled>
          标签一
        </Menu.Item>
        <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
          <Menu.Item key="2" name="MenuItem">
            标签二-1
          </Menu.Item>
          <Menu.Item key="3" name="MenuItem">
            标签二-2
          </Menu.Item>
        </Menu.SubMenu>
        <Menu.Item name="MenuItem" key="4">
          标签三
        </Menu.Item>
      </Menu>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 基本使用
order: 0
---

默认菜单类型 `mode` 为 `vertical`

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleClickItem = (obj) => {
    console.log(obj)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <>
      <Menu style={menuStyle} onClick={handleClickItem} inlineIndent={24}>
        <Menu.Item key="1" name="MenuItem">
          标签一
        </Menu.Item>
        <Menu.Item name="MenuItem" key="2">
          标签二
        </Menu.Item>
        <Menu.Item name="MenuItem" key="3">
          标签三
        </Menu.Item>
      </Menu>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic_submenu\n
---
title: 二级菜单
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'
const Demo: React.FC = () => {
  const handleClickItem = (obj) => {
    console.log(obj)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <>
      <Menu style={menuStyle} onClick={handleClickItem} inlineIndent={24}>
        <Menu.Item key="1" name="MenuItem" disabled>
          标签一
        </Menu.Item>
        <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
          <Menu.Item key="2" name="MenuItem">
            标签二-1
          </Menu.Item>
          <Menu.Item key="3" name="MenuItem">
            标签二-2
          </Menu.Item>
        </Menu.SubMenu>
        <Menu.Item name="MenuItem" key="4">
          标签三
        </Menu.Item>
      </Menu>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic_thridmenu\n
---
title: 三级菜单
order: 0
---

不建议嵌套多层级菜单

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleClickItem = (obj) => {
    console.log(obj)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <>
      <Menu style={menuStyle} onClick={handleClickItem} inlineIndent={24}>
        <Menu.Item key="1" name="MenuItem" disabled>
          标签一
        </Menu.Item>
        <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
          <Menu.Item key="2" name="MenuItem">
            标签二-1
          </Menu.Item>
          <Menu.SubMenu key="sub2" name="SubMenu" title="标签二-2">
            <Menu.Item key="4" name="MenuItem">
              标签二-2-1
            </Menu.Item>
            <Menu.Item key="5" name="MenuItem">
              标签二-2-2
            </Menu.Item>
          </Menu.SubMenu>
        </Menu.SubMenu>
        <Menu.Item name="MenuItem" key="6">
          标签三
        </Menu.Item>
      </Menu>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### collapsed\n
---
title: 收起模式
order: 8
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu, Button, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [collapsed, setCollapsed] = React.useState<boolean>(true)
  const [collapsedInline, setCollapsedInline] = React.useState<boolean>(true)

  const handleMouseEnter = () => {
    console.log('handleMouseEnter')
    setCollapsed(false)
  }

  const handleMouseLeave = () => {
    console.log('handleMouseLeave')
    setCollapsed(true)
  }

  return (
    <div style={{ width: '138px' }}>
      <div style={{ marginTop: '20px' }}>垂直模式</div>
      <Button
        type="primary"
        onClick={() => {
          setCollapsed(!collapsed)
        }}>
        {collapsed ? '展开' : '收起'}
      </Button>
      <Menu
        style={{ marginTop: '20px', border: '1px solid #f0f0f0' }}
        collapsed={collapsed}
        onMouseEnter={handleMouseEnter}
        onMouseLeave={handleMouseLeave}>
        <Menu.Item key="1" name="MenuItem" icon={<Icon type="add" />}>
          标签一
        </Menu.Item>
        <Menu.SubMenu key="sub1" name="SubMenu" icon={<Icon type="add" />} title="标签二">
          <Menu.Item key="2" name="MenuItem">
            标签二-1
          </Menu.Item>
          <Menu.Item key="3" name="MenuItem">
            标签二-2
          </Menu.Item>
        </Menu.SubMenu>
        <Menu.Item key="4" name="MenuItem" icon={<Icon type="add" />}>
          标签三
        </Menu.Item>
      </Menu>

      <div style={{ marginTop: '20px' }}>内嵌模式</div>
      <Button
        type="primary"
        onClick={() => {
          setCollapsedInline(!collapsedInline)
        }}>
        {collapsedInline ? '展开' : '收起'}
      </Button>
      <Menu name="Menu" style={{ marginTop: '20px', border: '1px solid #f0f0f0' }} mode="inline" collapsed={collapsedInline}>
        <Menu.Item key="1" name="MenuItem" icon={<Icon type="add" />}>
          标签一
        </Menu.Item>
        <Menu.SubMenu key="sub1" name="SubMenu" icon={<Icon type="add" />} title="标签二">
          <Menu.Item key="2" name="MenuItem">
            标签二-1
          </Menu.Item>
          <Menu.Item key="3" name="MenuItem">
            标签二-2
          </Menu.Item>
        </Menu.SubMenu>
        <Menu.Item key="4" name="MenuItem" icon={<Icon type="add" />}>
          标签三
        </Menu.Item>
      </Menu>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### inline\n
---
title: 内嵌模式
order: 4
---

默认菜单类型 mode 为 内嵌模式 `inline`（内嵌模式 `inline` 不支持 触发事件 `triggerSubMenuAction` 为 `hover`）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleClickItem = (obj) => {
    console.log(obj)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <Menu style={menuStyle} mode="inline" inlineIndent={24} onClick={handleClickItem}>
      <Menu.Item key="1" name="MenuItem" disabled>
        标签一
      </Menu.Item>
      <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
        <Menu.Item name="MenuItem" key="2">
          标签二-1
        </Menu.Item>
        <Menu.Item name="MenuItem" key="3">
          标签二-2
        </Menu.Item>
      </Menu.SubMenu>
      <Menu.Item key="5" name="MenuItem">
        标签三
      </Menu.Item>
    </Menu>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### inline_selected\n
---
title: 默认选中
order: 6
---

默认选中

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [openKeys, setOpenKeys] = React.useState<Array<string>>(['sub1']);
  const [selectKey, setSelectKey] = React.useState<string>('2');

  const handleClickItem = (obj) => {
    console.log(obj)
    setSelectKey(obj.key)
  }

  const onOpenChange = (data) => {
    console.log(data)
    setOpenKeys(data)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <Menu
      style={menuStyle}
      mode="inline"
      inlineIndent={24}
      onClick={handleClickItem}
      onOpenChange={onOpenChange}
      selectedKey={selectKey}
      openKeys={openKeys}>
      <Menu.Item key="1" name="MenuItem" disabled>
        标签一
      </Menu.Item>
      <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
        <Menu.Item name="MenuItem" key="2">
          标签二-1
        </Menu.Item>
        <Menu.Item name="MenuItem" key="3">
          标签二-2
        </Menu.Item>
      </Menu.SubMenu>
      <Menu.Item key="5" name="MenuItem">
        标签三
      </Menu.Item>
    </Menu>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### theme\n
---
title: 主题更换
order: 7
---

内建了两套主题 light 和 dark，默认 dark。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu, Switch } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [isDark, setIsDark] = React.useState<boolean>(true)

  const btnStyle = {
    marginBottom: '10px',
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <>
      <Switch
        style={btnStyle}
        onClick={() => {
          setIsDark(!isDark)
        }}
        checkedChildren="light"
        unCheckedChildren="dark"
      />
      <Menu theme={!isDark && 'light'} style={menuStyle} inlineIndent={14} mode="inline">
        <Menu.Item key="1" name="MenuItem">
          标签一
        </Menu.Item>
        <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
          <Menu.Item key="2" name="MenuItem">
            标签四
          </Menu.Item>
          <Menu.Item key="3" name="MenuItem">
            标签五
          </Menu.Item>
        </Menu.SubMenu>
        <Menu.SubMenu key="sub2" name="SubMenu" title="标签三">
          <Menu.Item key="4" name="MenuItem">
            标签六
          </Menu.Item>
          <Menu.Item key="5" name="MenuItem">
            标签七
          </Menu.Item>
        </Menu.SubMenu>
        <Menu.Item key="6" name="MenuItem">
          标签八
        </Menu.Item>
      </Menu>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### vertial_click\n
---
title: 触发事件为click
order: 3
---

触发事件 `triggerSubMenuAction` 为 `click`

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Menu } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleClickItem = (obj) => {
    console.log(obj)
  }

  const menuStyle = {
    border: '1px solid #f0f0f0',
  }

  return (
    <Menu style={menuStyle} onClick={handleClickItem} triggerSubMenuAction="click" inlineIndent={24}>
      <Menu.Item key="1" name="MenuItem" disabled>
        标签一
      </Menu.Item>
      <Menu.SubMenu key="sub1" name="SubMenu" title="标签二">
        <Menu.Item name="MenuItem" key="2">
          标签二-1
        </Menu.Item>
      </Menu.SubMenu>
      <Menu.SubMenu key="sub2" name="SubMenu" title="标签三">
        <Menu.Item key="4" name="MenuItem">
          标签三-1
        </Menu.Item>
      </Menu.SubMenu>
    </Menu>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# message
---
category: Components
type: 反馈
order: 0
title: Message
subtitle: 消息提示
---

消息提示是一种不会中断用户当前操作的轻量级全局反馈组件。
## 使用场景

常用于主动操作后的反馈提示，如提示成功、警告和错误等反馈信息

## API

### 静态方法调用

- `Message.info(content, [duration], onClose)`
- `Message.success(content, [duration], onClose)`
- `Message.warning(content, [duration], onClose)`
- `Message.error(content, [duration], onClose)`

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| content | 提示的内容 | string\|React.ReactNode | - | 1.0.0 |
| duration | 消失时间，如果为0则不会自动关闭，单位毫秒（ms），可选 | number | 3000 | 1.0.0 |
| onClose | 关闭时回调函数 | Function(key: React.Key): void |  | 1.0.0 |

#### 全局方法
打开
- `Message.open(config)`: 打开消息
- `Message.info(config)`: 打开info类型消息
- `Message.success(config)`: 打开success类型消息
- `Message.warning(config)`: 打开warning类型消息
- `Message.error(config)`: 打开error类型消息1.0.0

销毁
- `Message.destroy()`: 销毁全部消息
- `Message.destroy(key)`: 销毁指定key的消息

### 配置型调用

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| className | 类名 | string | - | 1.0.0 |
| content | 提示的内容 | string\|React.ReactNode | - | 1.0.0 |
| closable | 关闭图标是否显示 | boolean | false | 1.0.0 |
| closeNode | 关闭内容，仅在closeable为true时有效 | string\|React.ReactNode | - | 1.6.14 |
| duration | 消失时间，如果为0则不会自动关闭，单位毫秒（ms），可选 | number | 3000 | 1.0.0 |
| icon | 标题图标，仅在title为string时有效 | string\|React.ReactNode | - | 1.6.14 |
| key | 标识message唯一性的key，可以用来删除当前message | React.Key | - | 1.0.0 |
| style | 样式 | React.CSSProperties | - | 1.0.0 |
| onClose | 关闭时回调函数 | Function(key: React.Key): void | - | 1.6.14 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-message-info-color-background | - | #e0efff |
|  | --kd-c-message-info-color-border | - | #b3d5ff |
|  | --kd-c-message-info-color-text | - | #0e5fd8 |
|  | --kd-c-message-success-color-background | - | #dcfae4 |
|  | --kd-c-message-success-color-border | - | #a1e6b5 |
|  | --kd-c-message-success-color-text | - | #1BA854 |
|  | --kd-c-message-warning-color-background | - | #fff1d4 |
|  | --kd-c-message-warning-color-border | - | #ffe0a6 |
|  | --kd-c-message-warning-color-text | - | #FF991C |
|  | --kd-c-message-error-color-background | - | #ffdbe0 |
|  | --kd-c-message-error-color-border | - | #ffadb6 |
|  | --kd-c-message-error-color-text | - | #FB2323 |
|  | --kd-c-message-close-color-text | - | #666 |
|  | --kd-c-message-close-color-text-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
| font | --kd-c-message-font-size | - | 14px |
|  | --kd-c-message-icon-font-size | - | 16px |
|  | --kd-c-message-font-size | - | 16px |
| line-height | --kd-c-message-line-height | - | 20px |
| radius | --kd-c-message-border-radius | - | 4px |
| sizing | --kd-c-message-sizing-max-width | - | 1000px |
|  | --kd-c-message-sizing-min-width | - | 280px |
|  | --kd-c-message-text-sizing-max-height | - | 160px |
| spacing | --kd-c-message-spacing-margin-bottom | - | 16px |
|  | --kd-c-message-spacing-padding-horizontal | - | 10px |
|  | --kd-c-message-spacing-padding-vertical | - | 20px |
|  | --kd-c-message-icon-spacing-margin-right | - | 8px |
|  | --kd-c-message-close-spacing-margin-left | - | 12px |
| z-index | --kd-c-message-z-index | --kd-g-z-index-apex | 9999 |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

通过静态方法调用，有提示、成功、警告、错误四种状态方法

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const info = () => {
    Message.info('this is a info')
  }
  const success = () => {
    Message.success('this is a success')
  }

  const warning = () => {
    Message.warning('this is a warning')
  }

  const error = () => {
    Message.error('this is a error')
  }

  const callback = () => {
    Message.success('it will call function after closing', (key) => {
      console.log(key)
      Message.info('finish close')
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={info}>
        info
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={success}>
        success
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={warning}>
        warning
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={error}>
        error
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={callback}>
        callback
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### config\n
---
title: 配置调用
order: 1
---

通过配置项进行调用

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Message, Icon } from '@kdcloudjs/kdesign'
import type { IMessageProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const openConfig: IMessageProps = {
    content: 'this is a base',
    closable: true,
    duration: 0
  }
  const successConfig: IMessageProps = {
    content: <div>this is a jsx success</div>,
    closable: true,
    icon: <Icon type="user-info" />,
    duration: 0
  }
  const warningConfig: IMessageProps = {
    content: 'this is a warning',
    icon: ''
  }
  const errorConfig: IMessageProps = {
    content: 'this is a error',
    closable: true
  }
  const base = () => {
    Message.open(openConfig)
  }
  const success = () => {
    Message.success(successConfig)
  }
  const warning = () => {
    Message.warning(warningConfig)
  }
  const error = () => {
    Message.error(errorConfig)
  }
  return (
    <div>
      <Button
        style={{
          marginRight: '12px'
        }}
        onClick={base}>
        base
      </Button>
      <Button
        style={{
          marginRight: '12px'
        }}
        onClick={success}>
        success
      </Button>
      <Button
        style={{
          marginRight: '12px'
        }}
        onClick={warning}>
        warning
      </Button>
      <Button
        style={{
          marginRight: '12px'
        }}
        onClick={error}>
        error
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### destory\n
---
title: 销毁
order: 4
---

通过全局的 `destroy` 方法进行销毁，传入 `key` 则销毁指定的消息

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const success = () => {
    Message.success({
      content: 'this is a success',
      duration: 0,
      key: 'success'
    })
  }

  const warning = () => {
    Message.warning('this is a warning')
  }

  const destroyWithKey = () => {
    Message.destroy('success')
  }

  const destroyAll = () => {
    Message.destroy()
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={success}>success</Button>
      <Button style={{ marginRight: '12px' }} onClick={warning}>warning</Button>
      <Button style={{ marginRight: '12px' }} onClick={destroyWithKey}>销毁指定消息</Button>
      <Button style={{ marginRight: '12px' }} onClick={destroyAll}>销毁全部</Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### duration\n
---
title: 时长
order: 2
---

消息延时消失的时长默认为 `3000ms`, 如果设置 `duration: 0` 则消息不会自动消失

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const notDisappear = () => {
    Message.success({
      content: 'it will not disappear without clicking closed button',
      closable: true,
      duration: 0,
    })
  }

  const disappear = () => {
    Message.error({
      content: 'it will disappear in 2 seconds',
      closable: true,
      duration: 2000,
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={notDisappear}>不会自动消失</Button>
      <Button style={{ marginRight: '12px' }} onClick={disappear}>2s 消失</Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### key\n
---
title: 通过 key 更新消息
order: 3
---

通过配置调用传入指定的 `key`，后续能通过 `key` 对消息进行更新

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const update = () => {
    Message.warning({
      content: 'this is a warning',
      duration: 0,
      closable: false,
      key: 'kdesign'
    })
    setTimeout(() => {
      Message.error({
        content: 'update warning message to error',
        closable: true,
        duration: 2000,
        key: 'kdesign'
      })
    }, 2000)
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={update}>update by key</Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### style\n
---
title: 修改样式
order: 5
---

通过配置调用方式传入 `style` 属性能自定义消息样式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const style = () => {
    Message.success({
      content: 'custom style message',
      style: {
        marginTop: '20vh',
        background: '#fff',
        borderColor: '#3863ff',
        color: '#3863ff'
      }
    })
  }

  return (
    <div>
      <Button onClick={style}>style</Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# modal
---
category: Components
type: 反馈
order: 1
title: Modal
subtitle: 弹出框
---

弹出框是一种无需离开页面，提供展示或操作的组件。

## 使用场景

在以下情况使用锚点

- 需要中断用户操作时使用。

在以下情况请勿使用弹出框

- 提示信息不需要中断用户当前操作时，建议使用消息提示。
- 带判断操作的信息不需要中断用户当前操作时，建议使用气泡确认框。

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| body | 自定义渲染对话框内容 | ReactNode | - | - | 1.0.0 |
| bodyClassName | 对话框主体内容 className | string | - | - | 1.0.0 |
| bodyStyle | 对话框主体内容 style | CSSProperties | - | - | 1.0.0 |
| bounds | 拖拽边界 | {left?: number, top?: number, right?: number, bottom?: number} | - | - | 1.7.2 |
| cancelButtonProps | 取消按钮属性（可接收 Button 控件的所有属性） | ButtonProps | - | - | 1.0.0 |
| cancelText | 取消按钮文本 | string | 取消 | - | 1.0.0 |
| className | 传入反馈浮层组件的样式 | String | - | - | 1.0.0 |
| closable | 是否显示右上角的关闭按钮 | boolean | true | - | 1.0.0 |
| closeIcon | 自定义关闭按钮 | ReactNode | - | - | 1.0.0 |
| destroyOnClose | 关闭时销毁 Modal 里的子元素 | boolean | false | - | 1.0.0 |
| draggable | 是否可拖拽 | boolean | true | - | 1.0.0 |
| focusTriggerAfterClose | 对话框关闭后是否需要聚焦触发元素 | boolean | true | - | 1.0.0 |
| footer | 底部内容，当不需要默认底部按钮时，可以设为 footer={null} | ReactNode | - | - | 1.0.0 |
| footerBtnOrder | 确定取消按钮排列方式 | string | normal | ` normal | reverse ` | 1.0.0 |
| getContainer | 指定 Modal 挂载的 HTML 节点 | HTMLElement | `() => HTMLElement | Selectors | null | document.body` | - | 1.0.0 |
| height | 高度 | number | 340 | - | 1.0.0 |
| keyboard | 是否支持键盘 esc 关闭 | boolean | true | - | 1.0.0 |
| mask | 是否显示遮罩 | boolean | true | - | 1.0.0 |
| maskClassName | 遮罩样式 | string | - | - | 1.0.0 |
| maskClosable | 点击蒙层是否允许关闭 | boolean | true | - | 1.0.0 |
| maskStyle | 遮罩 styles | CSSProperties | - | - | 1.0.0 |
| onClose | 非受控下enter是否关闭弹窗 | boolean | false(关闭弹窗) | - | 1.0.0 |
| okButtonProps | 确定按钮属性（可接收 Button 控件的所有属性） | ButtonProps | - | - | 1.0.0 |
| onDragStart | 开始拖拽的回调,如果返回`false`则不触发操作 | (event, data) => void \| false | - | - | 1.7.2 |
| onDrag | 拖拽时的回调,如果返回`false`则不触发操作 | (event, data) => void \| false | - | - | 1.7.2 |
| onDragStop | 拖拽结束时的回调,如果返回`false`则不触发操作 | (event, data) => void \| false | - | - | 1.7.2 |
| okText | 确定按钮文本 | string | 确定 | - | 1.0.0 |
| onCancel | 点击遮罩层或右上角叉或取消按钮的回调 | (evt?) => void | - | - | 1.0.0 |
| onOk | 点击确定回调 | (evt?) => void | - | - | 1.0.0 |
| overroll | 弹窗超出视口时是否可以滚动 | boolean | false | - | 1.7.40 |
| showline | 是否显示分割线 | boolean | true | - | 1.0.0 |
| title | 标题 | ReactNode | - | - | 1.0.0 |
| titleClassName | 标题类名 | string | - | - | 1.8.19 |
| titleIcon | 标题前面的显示 icon | ReactNode | - | - | 1.0.0 |
| titleStyle | 标题样式 | CSSProperties | - | - | 1.8.19 |
| visible | 对话框是否可见, 传入后由该值强控制弹窗显示 | boolean | - | - | 1.0.0 |
| width | 宽度 | number | 460 | - | 1.0.0 |

### Modal.method()

包括：

- `Modal.error`
- `Modal.warning`
- `Modal.confirm`

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-modal-color-text-primary | --kd-g-color-text-primary | #212121 |
|  | --kd-c-modal-color-text-secondary | --kd-g-color-text-secondary | #666 |
|  | --kd-c-modal-color-ongoing | --kd-g-color-ongoing | #276ff5 |
|  | --kd-c-modal-color-warning | --kd-g-color-warning | #ff991c |
|  | --kd-c-modal-color-error | --kd-g-color-error | #fb2323 |
|  | --kd-c-modal-footer-text-color | --kd-g-color-text-secondary | #666 |
|  | --kd-c-modal-body-text-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-modal-title-text-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-modal-color-border | --kd-g-color-border-strong-2 | #d9d9d9 |
|  | --kd-c-modal-color-theme-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-modal-color-theme-active | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-modal-mask-color-background | - | rgba(55, 55, 55, 0.5) |
|  | --kd-c-modal-close-icon-color-text | - | #666666 |
|  | --kd-c-modal-title-icon-color-backround-ongoing | --kd-g-color-ongoing | #276ff5 |
|  | --kd-c-modal-title-icon-color-backround-warning | --kd-g-color-warning | #ff991c |
|  | --kd-c-modal-title-icon-color-backround-warning | --kd-g-color-warning | #ff991c |
| font | --kd-c-modal-footer-font-size | - | 14px |
|  | --kd-c-modal-body-font-size | - | 16px |
|  | --kd-c-modal-title-font-size | - | 18px |
| radius | --kd-c-modal-boeder-radius | - | 2px |
| shadow | --kd-c-modal-box-shadow | - | 0 4px 10px 0 rgba(0, 0, 0, 0.2) |
| sizing | --kd-c-modal-icon-circle-sizing | - | 6px |
|  | --kd-c-modal-sizing-border | - | 1px |
|  | --kd-c-modal-close-icon-font-size | - | 16px |
|  | --kd-c-modal-header-sizing-height | - | 50px |
|  | --kd-c-modal-footer-sizing-height | - | 50px |
| spacing | --kd-c-modal-footer-button-spacing | - | 12px |
|  | --kd-c-modal-title-icon-sizing-margin-right | - | 8px |
|  | --kd-c-modal-header-sizing-padding-horizontal | - | 20px |
|  | --kd-c-modal-header-sizing-padding-vertical | - | 0px |
|  | --kd-c-modal-body-sizing-padding | - | 20px |
| z-index | --kd-c-modal-z-index | --kd-g-z-index-dialog | 1050 |
\n## 示例\n
\n### basic\n
---
title: 基础弹出框
order: 0
---

提供内容录入或信息展示时。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const [visible, setVisible] = React.useState<boolean>(false)
  const handleClick = (bool: boolean) => {
    setVisible(bool)
  }

  return (
    <div className={'test_container'}>
      <Button
        onClick={() => {
          handleClick(true)
        }}>
        基础弹出框
      </Button>
      <Modal
        body="基本使用"
        bodyStyle={bodyStyle}
        title="Basic Modal"
        closable={true}
        onCancel={() => handleClick(false)}
        onOk={() => handleClick(false)}
        mask={true}
        visible={visible}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom\n
---
title: 自定义元素
order: 3
---

弹出框可以使用自定义元素: 自定义标题、标题前的 icon、关闭的 icon、底部按钮

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const map = {
    body: {
      content: '自定义内容元素',
      el: () => {
        return <div className={'customed-body'}>自定义内容元素</div>
      },
    },
    footer: {
      content: '自定义底部内容',
      el: () => {
        return <Button className={'customed-footer'}>自定义底部内容</Button>
      },
    },
    title: {
      content: '自定义标题',
      el: () => {
        return <div className={'customed-title'}>自定义标题</div>
      },
    },
    titleIcon: {
      content: '自定义标题icon',
      el: () => {
        return (
          <div className={'customed-title-icon'}>
            <Icon type="loadding-circle" spin />
          </div>
        )
      },
    },
  }
  const createBody = (type) => {
    return `这是${map[type].content}的弹出框`
  }
  const [visible, setVisible] = React.useState(false)
  const [type, setType] = React.useState('body')
  const handleClick = (bool) => {
    setVisible(bool)
  }
  const prop = {
    [type]: map[type].el(),
  }
  return (
    <>
      {Object.keys(map).map((type, index) => {
        return (
          <Button
            key={index}
            onClick={() => {
              handleClick(true)
              setType(type)
            }}>
            {map[type].content}
          </Button>
        )
      })}
      <Modal
        body={createBody(type)}
        bodyStyle={bodyStyle}
        type="normal"
        closable={true}
        onCancel={() => handleClick(false)}
        onOk={() => handleClick(false)}
        mask={true}
        {...prop}
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### draggable\n
---
title: 可拖拽
order: 4
---

弹出框可以设置是否拖拽

```jsx
import { Modal } from '@kdcloudjs/kdesign'
const Demo: React.FC = () => {
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }

  const [bounds, setBounds] = React.useState({ left: 0, top: 0, bottom: 0, right: 0 })
  const draggleRef = React.useRef(null)

  const handleDragStart = (_event, uiData) => {
    const { clientWidth, clientHeight } = window.document.documentElement
    const targetRect = draggleRef.current.getBoundingClientRect()
    if (!targetRect) {
      return
    }
    setBounds({
      left: -targetRect.left + uiData.x,
      right: clientWidth - (targetRect.right - uiData.x),
      top: -targetRect.top + uiData.y,
      bottom: clientHeight - (targetRect.bottom - uiData.y),
    })
  }
  return (
    <>
      <Modal
        ref={draggleRef}
        body={'可拖拽'}
        type="normal"
        bodyStyle={bodyStyle}
        closable={true}
        mask={false}
        getContainer={false}
        onDragStart={handleDragStart}
        bounds={bounds}
      />
      <Modal
        body={'不可拖拽'}
        type="normal"
        bodyStyle={bodyStyle}
        closable={true}
        mask={false}
        getContainer={false}
        draggable={false}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### element\n
---
title: 关闭弹出框后回到之前的焦点元素
order: 5
---

下面两个输入框，键盘回车后会弹出弹出框，关闭后焦点会回到之前的输入框上

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Input, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const handleClick = (bool) => {
    setVisible(bool)
  }
  const handleEnter = (evt) => {
    if (evt.key === 'Enter') {
      handleClick(true)
    }
  }
  return (
    <>
      <Input placeholder="回车打开弹窗" onKeyUp={handleEnter} />
      <Input placeholder="回车打开弹窗" onKeyUp={handleEnter} />
      <Modal
        body={'关闭后回到之前的焦点元素'}
        onCancel={() => handleClick(false)}
        onOk={() => {
          handleClick(false)
        }}
        type="normal"
        closable={true}
        bodyStyle={bodyStyle}
        mask={true}
        focusTriggerAfterClose
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### forceController\n
---
title: 强控制弹出框
order: 6
---

强制控制弹出框关闭显示

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const clickStatus = React.useRef<boolean>(false)
  const handleClick = (bool: boolean) => {
    setVisible(bool)
  }
  const [time, setTime] = React.useState<number>(5000)
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const [info, setInfo] = React.useState<string>('延时关闭弹窗')
  const [startTimeout, setStartTimeout] = React.useState<boolean>(false)
  const delayTask = React.useCallback(() => {
    if (time === 0) {
      setInfo('延时关闭弹窗')
      setTime(5000)
      setStartTimeout(false)
      return
    }
    setTime((time) => {
      time -= 1000
      setInfo(`延时${time / 1000}秒关闭弹窗`)
      return time
    })
  }, [time])

  React.useEffect(() => {
    let timer
    if (startTimeout === false) {
      setInfo('延时关闭弹窗')
      setTime(5000)
      return
    }
    timer = setTimeout(delayTask, 1000)
    return () => {
      clearTimeout(timer)
    }
  }, [time, startTimeout])

  const closeModal = React.useCallback(() => {
    if (clickStatus.current) return
    clickStatus.current = true
    setInfo(`延时${time / 1000}秒关闭弹窗`)
    setStartTimeout(true)
    setTimeout(() => {
      handleClick(false)
      clickStatus.current = false
    }, 5000)
  }, [time])
  return (
    <>
      <Button
        onClick={() => {
          handleClick(true)
        }}>
        {'点击显示弹窗'}
      </Button>
      <Modal
        body={info}
        bodyStyle={bodyStyle}
        onCancel={() => {
          closeModal()
        }}
        onOk={() => {
          closeModal()
        }}
        type="normal"
        closable={true}
        mask={true}
        focusTriggerAfterClose
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### getContainer\n
---
title: 弹出框放置容器
order: 9
---

弹出框可以设置容器属性,如果没有指定默认是 body，如果指定的是不存在的元素则原地返回

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const [getContainer, setGetContainer] = React.useState(() => {})
  const handleClick = (bool: boolean) => {
    setVisible(bool)
  }
  return (
    <>
      <Button
        onClick={() => {
          handleClick(true)
          setGetContainer(() => document.body)
        }}>
        {'点击显示在body上'}
      </Button>
      <Button
        onClick={() => {
          handleClick(true)
          setGetContainer(() => false)
        }}>
        {'点击显示在原地'}
      </Button>
      <Modal
        body={'弹出框'}
        bodyStyle={bodyStyle}
        onCancel={() => {
          handleClick(false)
        }}
        onOk={() => {
          handleClick(false)
        }}
        type="normal"
        getContainer={getContainer}
        closable={true}
        mask={false}
        focusTriggerAfterClose
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### info\n
---
title: 反馈弹出框
order: 1
---

需要展示反馈信息时，包含 3 种类型。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const map = {
    confirm: '确认提示',
    warning: '警告提示',
    error: '错误提示',
  }
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }

  return (
    <div className={'test_container'}>
      {Object.keys(map).map((type, index) => {
        return (
          <Button
            key={index}
            onMouseDown={(event) => event.preventDefault()}
            onClick={(event) => {
              event.preventDefault()
              Modal[type]({
                title: map[type],
                body: `这是${map[type]}类型的弹出框`,
                bodyStyle,
                getContainer: () => false,
              })
            }}>
            {map[type]}
          </Button>
        )
      })}
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### keyboard\n
---
title: 弹出框键盘操作退出
order: 7
---

弹出框可以配置按键盘上的 ESC 退出

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const handleClick = (bool: boolean) => {
    setVisible(bool)
  }
  return (
    <>
      <Button
        onClick={() => {
          handleClick(true)
        }}>
        {'点击显示弹窗'}
      </Button>
      <Modal
        body={'按ESC关闭弹出框'}
        bodyStyle={bodyStyle}
        onCancel={() => {
          handleClick(false)
        }}
        keyboard={true}
        onOk={() => {
          handleClick(false)
        }}
        type="normal"
        closable={true}
        mask={true}
        focusTriggerAfterClose
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### mask\n
---
title: 弹出框遮罩
order: 8
---

弹出框可以配置有没有遮罩

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const [maskClosable, setMaskClosable] = React.useState<boolean>(false)
  const [mask, setMask] = React.useState<boolean>(false)
  const handleClick = (bool: boolean) => {
    setVisible(bool)
  }
  return (
    <>
      <Button
        onClick={() => {
          handleClick(true)
          !mask && setMask(true)
        }}>
        {'点击显示遮罩弹窗'}
      </Button>
      <Button
        onClick={() => {
          handleClick(true)
          mask && setMask(false)
        }}>
        {'点击显示没有遮罩的弹窗'}
      </Button>
      <Button
        onClick={() => {
          handleClick(true)
          !mask && setMask(true)
          !maskClosable && setMaskClosable(true)
        }}>
        {'点击显示遮罩弹窗, 点击遮罩可以关闭'}
      </Button>
      <Modal
        body={'弹出框'}
        bodyStyle={bodyStyle}
        onCancel={() => {
          handleClick(false)
          maskClosable && setMaskClosable(false)
        }}
        onOk={() => {
          handleClick(false)
          maskClosable && setMaskClosable(false)
        }}
        maskClosable={maskClosable}
        type="normal"
        closable={true}
        mask={mask}
        focusTriggerAfterClose
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### order\n
---
title: 按钮位置可配置
order: 11
---

可以设置弹出框的底部按钮顺序

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'
import type { ModalType } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [order, setOrder] = React.useState<ModalType>('normal')
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  return (
    <>
      <Button
        onClick={() => {
          setOrder((order) => (order === 'normal' ? 'reverse' : 'normal'))
        }}>
        点击显示{order === 'normal' ? '逆序' : '正序'}
      </Button>
      <Modal
        body={'可以设置弹出框的底部按钮顺序'}
        type="normal"
        bodyStyle={bodyStyle}
        closable={true}
        mask={false}
        footerBtnOrder={order}
        getContainer={false}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### reminder\n
---
title: 通知弹出框
order: 2
---

系统推送重要信息时。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Modal, Icon, Button, Typography } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Title, Paragraph, Text } = Typography

  const [visible, setVisible] = React.useState<boolean>(false)

  const modalRef = React.useRef()

  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }

  const title = (
    <div className="reminder-header">
      <img src="http://ikd.kingdee.com/kdrive/user/file?file_id=208008461" />
      <Icon className="reminder-closable" type="close" onClick={() => setVisible(false)} />
    </div>
  )

  const footer = (
    <div className="customed-footer">
      <Button className="reminder-button" style={{ marginRight: 12 }} onClick={() => setVisible(false)}>
        查看详情
      </Button>
      <Button className="reminder-button" type="primary" onClick={() => setVisible(false)}>
        立即续费
      </Button>
    </div>
  )

  const body = (
    <Paragraph>
      <Title level={3} style={{ textAlign: 'center' }}>
        苍穹服务到期提醒
      </Title>
      <Text style={{ fontSize: '14px', color: '#666666' }}>
        尊敬的客户：
        <br /> 您好！感谢您一直以来对金蝶云苍穹的支持，贵公司购买的金蝶云苍穹距租赁截止日期 <Text type="warning">
          还剩7天
        </Text>，为了保证您公司日常业务的正常运行，请及时续费。
      </Text>
    </Paragraph>
  )
  return (
    <div className="reminder" ref={modalRef}>
      <Button onClick={() => setVisible(true)}>通知弹出框</Button>
      <Modal
        showline={false}
        title={title}
        body={body}
        footer={footer}
        closable={false}
        bodyStyle={bodyStyle}
        getContainer={() => modalRef.current}
        width={368}
        height={368}
        visible={visible}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.reminder .kd-modal-header {
  padding: 0;
  height: 98px;
}
.reminder .kd-modal-body {
  padding: 20px 24px 24px 24px;
}
.reminder-header {
  position: relative;
}
.reminder-closable {
  position: absolute;
  right: 18px;
  top: 13px;
  font-size: 16px;
  color: #fff;
}
.reminder-button {
  width: 90px;
  height: 32px;
}
.reminder .kd-modal-footer {
  min-height: unset;
  height: 56px;
  align-items: flex-start;
}
```
\n### resizable\n
---
title: 拖拽调整大小
order: 12
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Modal } from '@kdcloudjs/kdesign'
function Demo() {
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const [visible, setVisible] = React.useState(false)
  const handleClick = (bool) => {
    setVisible(bool)
  }

  return (
    <div className={'test_container'}>
      <Button
        onClick={() => {
          handleClick(true)
        }}>
        拖拽调整大小
      </Button>
      <Modal
        body="拖拽调整大小"
        bodyStyle={bodyStyle}
        closable={true}
        onCancel={() => handleClick(false)}
        onOk={() => handleClick(false)}
        mask={true}
        destroyOnClose
        visible={visible}
        resizable={true}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
title: 尺寸可配置
order: 10
---

尺寸可根据需要进行配置。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import _ from 'lodash'
import { Input, Modal } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [width, setWidth] = React.useState<number>(300)
  const [height, setHeight] = React.useState<number>(500)
  const [visible, setVisible] = React.useState<boolean>(true)
  const bodyStyle = {
    display: 'flex',
    justifyContent: 'center',
    alignItems: 'center',
  }
  const onChangeWidth = _.debounce(
    (evt, ...args) => {
      setWidth(+evt.target.value)
    },
    300,
    { leading: true },
  )
  const onChangeHeight = _.debounce(
    (evt) => {
      setHeight(+evt.target.value)
    },
    300,
    { leading: true },
  )
  const handleClick = (bool) => {
    setVisible(bool)
  }
  return (
    <>
      <Input
        placeholder="宽度"
        onChange={onChangeWidth}
        style={{
          width: 100,
          marginRight: 50,
        }}
      />
      <Input
        placeholder="高度"
        onChange={onChangeHeight}
        style={{
          width: 100,
        }}
      />
      <Modal
        body={'可以设置弹出框的宽高, 只能输入数字类型'}
        onCancel={() => {
          handleClick(false)
        }}
        onOk={() => {
          handleClick(false)
        }}
        width={width}
        bodyStyle={bodyStyle}
        height={height}
        type="normal"
        closable={true}
        getContainer={false}
        mask={false}
        visible={visible}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# notification-base
# notification
---
category: Components
type: 反馈
order: 0
title: Notification
subtitle: 通知提示
---

通知提示是一种显示系统级推送通知的组件。

## 使用场景

系统需要主动推送通知时。

## API
**全局调用方法**
- `Notification.open(config)`: 打开一条消息
- `Notification.info(config)`: 打开一条信息消息
- `Notification.primary(config)`: 打开一条系统消息

**全局销毁方法**
- `Notification.destroy()`: 销毁全部消息
- `Notification.destroy(key)`: 销毁指定key的消息

### config 参数说明

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| type | 类型 | 'info'\|'primary' | 'primary' | 1.0.0 |
| title | 标题内容 | string\|React.ReactNode | - | 1.0.0 |
| footer | 底部内容 | Array\|React.ReactNode | - | 1.0.0 |
| content | 提示的内容 | string\|React.ReactNode | - | 1.0.0 |
| showIcon | 是否显示标题图标 | boolean | false | 1.0.0 |
| icon | 标题图标，仅在title为string时有效 | string\|React.ReactNode | - | 1.0.0 |
| closable | 关闭图标是否显示 | boolean | true | 1.0.0 |
| closeNode | 关闭内容，仅在closeable为true时有效 | string\|React.ReactNode | - | 1.0.0 |
| placement | 出现位置 | 'topLeft'\|'topRight'\|'bottomLeft'\|'bottomRight' | 'bottomRight' | 1.0.0 |
| className | 类名 | string | - | 1.0.0 |
| duration | 消失时间，如果为0则不会自动关闭，单位毫秒（ms），可选 | number | 0 | 1.0.0 |
| key | 标识message唯一性的key，可以用来删除当前message | React.Key | - | 1.0.0 |
| style | 样式 | React.CSSProperties | - | 1.0.0 |
| onClose | 关闭时回调函数 | Function(key: React.Key): void | - | 1.0.0 |


## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-notice-icon-color | --color-theme | #5582f3 |
|  | --kd-c-notice-icon-color-hover | --kd-g-color-border-ongoing | #85b8ff |
|  | --kd-c-notice-header-color| --kd-g-color-white | #fff |
|  | --kd-c-notice-header-color-background | --color-theme | #5582f3 |
|  | --kd-c-notice-content-color-background | --kd-g-color-white | #fff |
|  | --kd-c-notice-info-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-notice-info-header-color-background | --kd-g-color-white | #fff |
|  | --kd-c-notice-footer-color | --kd-g-color-text-link | #0e5fd8 |
|  | --kd-c-notice-footer-color-hover| --kd-g-color-text-link-hover | #3987ed |
| motion | --kd-c-notice-motion-duration | --kd-g-duration-quickly | 0.2s |
| font | --kd-c-notice-title-font-size | --kd-g-font-size-middle | 14px |
| z-index | --kd-c-notice-z-index | --kd-g-z-index-apex | 9999 |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Notification } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const base = () => {
    Notification.open({ content: 'this is a base' })
  }

  const callback = () => {
    Notification.open({
      type: 'info',
      title: '通知推送',
      content: 'this is callback',
      onClose: (key) => {
        console.log(key)
        alert('finish close')
      }
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={base}>
        base
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={callback}>
        callback
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### config\n
---
title: 配置调用
order: 11
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Notification } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const footer = [
    {
      name: '查看详情',
      onClick: () => {
        console.log('查看详情')
      },
    },
    {
      name: '忽略',
      onClick: () => {
        console.log('忽略')
      },
    },
  ]

  const info = () => {
    Notification.info({
      content: 'this is a info',
      footer,
    })
  }

  const primary = () => {
    Notification.primary({
      content: 'this is a error',
      closable: true,
      footer,
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={info}>
        info
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={primary}>
        primary
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### destory\n
---
title: 销毁
order: 41
---

可通过 `key` 指定销毁消息或更新消息
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Notification } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const base = () => {
    Notification.open({
      content: 'this is a base',
    })
  }

  const update = () => {
    Notification.info({
      key: 'update',
      content: 'need update',
      showIcon: true,
    })
  }

  const updateWithKey = () => {
    Notification.info({
      key: 'update',
      content: 'update other ...',
      showIcon: true,
    })
  }

  const destroyWithKey = () => {
    Notification.destroy('update')
  }

  const destroyAll = () => {
    Notification.destroy()
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={base}>base</Button>
      <Button style={{ marginRight: '12px' }} onClick={update}>need update</Button>
      <Button style={{ marginRight: '12px' }} onClick={updateWithKey}>update key</Button>
      <Button style={{ marginRight: '12px' }} onClick={destroyWithKey}>destroy key</Button>
      <Button style={{ marginRight: '12px' }} onClick={destroyAll}>destroy all</Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### duration\n
---
title: 时长
order: 21
---

默认不关闭，可设置自动关闭时间
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Notification } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const notDisappear = () => {
    Notification.info({
      content: 'it will not disappear without clicking closed button',
    })
  }

  const disappear = () => {
    Notification.info({
      content: 'it will disappear in 2 seconds',
      duration: 2000,
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={notDisappear}>不会自动消失</Button>
      <Button style={{ marginRight: '12px' }} onClick={disappear}>2s 消失</Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### placement\n
---
title: 出现位置
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Notification } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const base = (placement) => {
    Notification.open({
      type: 'info',
      title: '通知推送',
      placement,
      showIcon: true,
      content: `this is ${placement}`,
      onClose: (key) => {
        console.log(key)
        alert('finish close')
      }
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={() => base('topLeft')}>
        topLeft
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={() => base('topRight')}>
        topRight
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={() => base('bottomLeft')}>
        bottomLeft
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={() => base('bottomRight')}>
        bottomRight
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### style\n
---
title: 自定义内容
order: 51
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Button, Icon, Notification } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const icon = () => {
    Notification.open({
      type: 'info',
      content: 'icon',
      title: '系统通知',
      showIcon: true,
      icon: <Icon type={'add-solid'} />,
      closeNode: '知道了',
    })
  }
  const style = () => {
    Notification.open({
      content: <div className="zdy-style">自定义通知内容</div>,
      title: (
        <div className="kd-notice-content-title">
          <div className="kd-notice-content-title-left">
            <div className="kd-notice-content-title-left-text">自定义标题内容</div>
          </div>
        </div>
      ),
      footer: <div className="kd-notice-content-description">自定义底部内容</div>,
       duration: 5000
    })
  }

  return (
    <div>
      <Button style={{ marginRight: '12px' }} onClick={icon}>
        自定义icon
      </Button>
      <Button style={{ marginRight: '12px' }} onClick={style}>
        自定义元素
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.zdy-style {
  padding: 20px;
}
```
# overview
---
category: Components
title: 总览
type: 总览
---

`kdesign` 为 Web 应用提供了丰富的基础 UI 组件，我们还将持续探索企业级应用的最佳 UI 实践。
# pagination
---
category: Components
type: 基础
order: 3
title: Pagination
subtitle: 分页

---

分页是一种分隔列表数据的组件

## 使用场景
列表数据量较多时。

## API

| 参数             | 说明                                                                                                | 类型                                       | 默认值                | 可选值 | 版本    |
| ---------------- | --------------------------------------------------------------------------------------------------- | ------------------------------------------ | ---------------------------------------- | ------- |
| bordered         | 是否加边框                                                                                          | boolean                                    | false |  `true` `false` | 1.0.0 |
| current          | 当前页码                                                                                            | number                                     | -    |  -   | 1.0.0  |
| defaultCurrent   | 默认当前页码            | number | - | - | 1.0.0 |
| defaultPageSize  | 默认每页条码                                                                                        | number                                     | 10 |  - | 1.0.0   |
| disabled         | 禁用分页                                                                                            | boolean                                    | - |  `true` `false`| 1.0.0   |
| dropdownProps    | `pageSize` 切换器属性                                                                               | [DropdownProps](/components/dropdown/#API) | -  |  - | 1.0.0   |
| hideOnSinglePage | 只有一页时是否隐藏分页组件                                                                          | boolean                                    | false    |  `true` `false`| 1.0.0   |
| icons            | 替换图标                                                                                            | IIcon                                      | {}  |  - | 1.0.0   |
| pageSize         | 每页条目数                                                                                          | number                                     | - |  - | 1.0.0   |
| pageSizeOptions  | `pageSize` 切换器的下拉列表                                                                         | string\[]                                  | \[`10`, `20`, `50`, `100`] | - | 1.0.0   |
| pageType         | 分页类型，基础(basic)、单据(bill)、简化(simple)、较少(less)和精细(nicety)可选，默认是基础(basic)   | string | `basic`|  `basic`  `bill`  `simple`  `less`  `nicety` | 1.0.0 |
| showQuickJumper  | 是否可以快速跳转至某页，默认为true, 当pageType为`bill`时，默认为false                               | boolean                                    | true  |  `true` `false`| 1.0.0   |
| showSizeChanger  | 是否展示 `pageSize` 切换器，当 `total` 大于 50 时默认为 true                                        | boolean                                    | -  |  `true` `false`| 1.0.0   |
| showTitle        | 是否显示原生 tooltip 页码                                                                           | boolean                                    | true |  `true` `false`| 1.0.0   |
| showTotal        | 是否显示总计，默认为false, 当pageType为`basic`时，默认为`page`, 当pageType为`nicety`时，默认为`row` | boolean \| string                | false |  `true` `false` `page` `row` `all` | 1.0.0 |
| total            | 数据总量                                                                                            | number                                     | 0  |  - | 1.0.0   |
| onChange         | 页码改变的回调，参数是改变后的页码及每页条目数                                                      | function(page, pageSize)                   | - |  - | 1.0.0   |
| onShowSizeChange | pageSize 变化后的回调                                                                               | function(current, size)                    | - |  - | 1.0.0   |

### IIcon

| key      | 说明   |
|----------|------|
| first    | 第一页  |
| last     | 最后一页 |
| prev     | 前一页  |
| next     | 后一页  |
| jumpPrev | 向前多页 |
| jumpNext | 向后多页 |
| down     | 下拉   |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-pagination-text-color | --kd-g-color-text-secondary | #666 |
|  | --kd-c-pagination-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-pagination-button-color | --kd-g-color-text-secondary | #666 |
|  | --kd-c-pagination-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-pagination-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-pagination-color-border-hover | --kd-g-color-theme-7 | rgb(55, 92, 202) |
|  | --kd-c-pagination-color-border-disabled | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-pagination-button-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
| font | --kd-c-pagination-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-pagination-icon-font-size | --kd-g-font-size-large | 16px |
| sizing | --kd-c-pagination-sizing-square | - | 24px |
|  | --kd-c-pagination-sizing-border-width | - | 1px |
| spacing | --kd-c-pagination-button-spacing | - | 4px |
|  | --kd-c-pagination-dropdown-item-spacing-padding-horizontal | - | 24px |
|  | --kd-c-pagination-jumper-spacing-padding-horizontal | - | 4px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基础分页
---

在页面中进行分页时。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'
import type { IPaginationProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const total: IPaginationProps['total'] = 50
  return <div style={{ width: '300px' }}><Pagination defaultCurrent={1} total={total} /></div>
}

ReactDOM.render(<Demo />, mountNode)
```
\n### bill\n
---
order: 2
title: 单据分页
---

用在单据中的分页。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '300px' }}>
      <Pagination pageType="bill" total={50} />
      <br />
      <br />
      <Pagination pageType="bill" total={50} bordered />
      <br />
      <br />
      <Pagination pageType="bill" total={50} showSizeChanger showQuickJumper />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### changer\n
---
order: 6
title: 设置条目数
---

自定义设置每一页的显示条目数。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'
import type { IPaginationProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleChange:IPaginationProps['onShowSizeChange'] = (current, pageSize) => {
    console.log(current, pageSize)
  }

  return (
    <div style={{ width: '400px' }}>
      <Pagination showSizeChanger onShowSizeChange={handleChange} defaultCurrent={3} total={500} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### controlled\n
---
order: 8
title: 受控实现
---

可以外部控制页码显示。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

class Demo extends React.Component {
  constructor() {
    super()
    this.state = { current: 3 }
    this.onChange = this.onChange.bind(this)
  }

  onChange(page) {
    this.setState({
      current: page,
    })
  }

  render() {
    return <div style={{ width: '300px' }}><Pagination current={this.state.current} onChange={this.onChange} total={50} /></div>
  }
}

ReactDOM.render(<Demo />, mountNode)
```\n### disabled\n
---
order: 9
title: 禁用状态
---

设置分页的禁用状态。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '500px' }}>
      <Pagination defaultCurrent={3} total={500} disabled />
      <br />
      <br />
      <Pagination pageType="bill" total={50} bordered disabled />
      <br />
      <br />
      <Pagination pageType="bill" total={50} disabled showSizeChanger showQuickJumper />
      <br />
      <br />
      <Pagination disabled pageType="simple" defaultCurrent={2} total={50} />
      <br />
      <br />
      <Pagination bordered disabled pageType="simple" defaultCurrent={2} total={50} showQuickJumper={false} />
      <br />
      <br />
      <Pagination pageType="less" defaultCurrent={4} total={50} disabled />
      <br />
      <br />
      <Pagination pageType="nicety" defaultCurrent={4} total={50} showSizeChanger disabled />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### jump\n
---
order: 7
title: 快速跳转
---

输入页码后快速跳转到某一页。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'
import type { IPaginationProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleChange: IPaginationProps['onChange'] = (pageNumber) => {
    console.log('Page: ', pageNumber)
  }

  return (
    <div style={{ width: '400px' }}>
      <Pagination showQuickJumper defaultCurrent={2} total={500} onChange={handleChange} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### less\n
---
order: 4
title: 较少分页
---

当分页少于 7 页时使用。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '300px' }}>
      <Pagination pageType="less" defaultCurrent={1} total={50} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### nicety\n
---
order: 5
title: 精细分页
---

对页码精细的显示。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '550px' }}>
      <Pagination pageType="nicety" defaultCurrent={1} total={50} />
      <br />
      <br />
      <Pagination pageType="nicety" defaultCurrent={2} total={200} showQuickJumper={false} />
      <br />
      <br />
      <Pagination pageType="nicety" defaultCurrent={3} total={50} showSizeChanger />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### onShowSizeChange\n
---
order: 12
title: onShowSizeChange回调
---

pageSize 变化后的回调。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'
import type { IPaginationProps } from '@kdcloudjs/kdesign'

function Demo() {
  const handleShowSizeChange: IPaginationProps['onShowSizeChange'] = (current, pageSize) => {
    console.log('触发onShowSizeChange回调', current, pageSize)
  }
  return (
    <div style={{ width: '500px' }}>
       <Pagination pageType="nicety" onShowSizeChange={handleShowSizeChange} defaultCurrent={3} total={50} showSizeChanger />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### pageSize\n
---
order: 10
title: 设置pageSize
---

设置分页器大小。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

function Demo() {
  return (
    <div style={{ width: '400px' }}><Pagination showSizeChanger pageSizeOptions={['10', '20', '30', '40']} defaultCurrent={1} total={50} /></div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### showTitle\n
---
order: 11
title: 设置showTitle
---

是否显示原生 tooltip 页码。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Pagination } from '@kdcloudjs/kdesign'

function Demo() {
  return (
    <div style={{ width: '400px' }}>
      <Pagination showTitle={true} pageType="nicety" defaultCurrent={1} total={50} />
      <br />
      <br />
      <Pagination showTitle={false} pageType="nicety" defaultCurrent={1} total={50} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### simple\n
---
order: 1
title: 简化分页
---

在空间较小的容器内进行分页时，如弹窗。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import Pagination from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '200px' }}>
      <Pagination pageType="simple" defaultCurrent={2} total={50} showQuickJumper={false} />
      <br />
      <br />
      <Pagination pageType="simple" defaultCurrent={2} total={50} />
      <br />
      <br />
      <Pagination bordered pageType="simple" defaultCurrent={2} total={50} showQuickJumper={false} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# popconfirm
---
category: Components
type: 反馈
order: 2
title: Popconfirm
subtitle: 气泡确认框
---

气泡确认框是一种轻量级的确认浮层。

## 何时使用

需要用户根据被指向的对象信息作进一步操作确认时。

## API

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| cancelButtonProps | 取消按钮props | [ButtonProps](/components/button/#API) | - | 1.0.0 |
| cancelText | 取消按钮文本 | string | `取消` | 1.0.0 |
| icon | 自定义弹出气泡图标 | boolean \| ReactNode | false | 1.0.0 |
| message | 描述 | ReactNode \| () => ReactNode | - | 1.0.0 |
| okButtonProps | 确认按钮props | [ButtonProps](/components/button/#API) | - | 1.0.0 |
| okText | 确认按钮文本 | string | `确定` | 1.0.0 |
| okType | 确认按钮类型 | string | `primary` | 1.0.0 |
| title | 标题 | ReactNode \| () => ReactNode | - | 1.0.0 |
| onCancel | 取消回调 | function(e) | - | 1.0.0 |
| onConfirm | 确认回调 | function(e) | - | 1.0.0 |

更多属性请参考 [Tooltip](/components/tooltip/#API)。
## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-popconfirm-title-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-popconfirm-message-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-popconfirm-icon-color-text | --kd-g-color-warning | #ff991c |
|  | --kd-c-popconfirm-color-background | --kd-g-color-background | #fff |
| font | --kd-c-popconfirm-title-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-popconfirm-message-font-size | --kd-g-font-size-small | 12px |
| radius | --kd-c-popconfirm-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-popconfirm-sizing-min-width | - | 164px |
|  | --kd-c-popconfirm-sizing-max-width | - | 500px |
|  | --kd-c-popconfirm-sizing-min-height | - | 98px |
|  | --kd-c-popconfirm-sizing-max-height | - | 400px |
|  | --kd-c-popconfirm-icon-sizing-square | - | 17px |
| spacing | --kd-c-popconfirm-spacing-padding-vertical | - | 16px |
|  | --kd-c-popconfirm-spacing-padding-horizontal | - | 16px |
|  | --kd-c-popconfirm-title-icon-spacing-margin-right | - | 8px |
|  | --kd-c-popconfirm-message-spacing-margin-top | - | 6px |
|  | --kd-c-popconfirm-message-spacing-margin-bottom | - | 20px |
|  | --kd-c-popconfirm-button-spacing | - | 12px |
\n## 示例\n
\n### async\n
---
order: 4
title: 异步关闭
---

外部控制浮层关闭的时机。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Popconfirm, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<boolean>(false)
  const [confirmLoading, setConfirmLoading] = React.useState<boolean>(false)

  const showPopconfirm = () => {
    setVisible(true)
  }

  const handleOk = () => {
    setConfirmLoading(true)
    setTimeout(() => {
      setVisible(false)
      setConfirmLoading(false)
    }, 2000)
  }

  const handleCancel = () => {
    console.log('Clicked cancel button')
    setVisible(false)
  }

  return (
    <>
      <Popconfirm
        title="标题"
        visible={visible}
        onConfirm={handleOk}
        okButtonProps={{ loading: confirmLoading }}
        onCancel={handleCancel}>
        <Button type="primary" onClick={showPopconfirm}>
          异步关闭浮层
        </Button>
      </Popconfirm>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### basic\n
---
order: 0
title: 基本
---

基本用法。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Popconfirm, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function confirm(e) {
    console.log(e)
    Message.success({
      content: '点击了确定',
      closable: true,
    })
  }

  function cancel(e) {
    console.log(e)
    Message.success({
      content: '点击了取消',
      closable: true,
    })
  }

  return (
    <Popconfirm message="你确定要删除这个任务吗？" onConfirm={confirm} onCancel={cancel}>
      <a href="true" onClick={(e) => e.preventDefault()}>删除</a>
    </Popconfirm>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### button-text\n
---
order: 2
title: 自定义按钮文本
---

通过 `okText`、`cancelText` 设置按钮文本。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Popconfirm } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Popconfirm title="删除确认" message="你确定要删除这个任务吗?" okText="是" cancelText="否">
      <a href="true" onClick={(e) => e.preventDefault()}>删除</a>
    </Popconfirm>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### placement\n
---
order: 3
title: 位置
---

可以设置12个位置。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Popconfirm, Button, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const text = 'Are you sure to delete this task?'

  function confirm() {
    Message.success({
      content: 'Clicked on Yes.',
      closable: true,
    })
  }

  const buttonWidth = 70

  const buttonStyle = {
    width: 70,
    marginRight: 8,
    marginBottom: 8,
  }

  return (
    <div className="demo">
      <div style={{ marginLeft: buttonWidth + 4, whiteSpace: 'nowrap' }}>
        <Popconfirm placement="topLeft" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>TL</Button>
        </Popconfirm>
        <Popconfirm placement="top" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>Top</Button>
        </Popconfirm>
        <Popconfirm placement="topRight" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>TR</Button>
        </Popconfirm>
      </div>
      <div style={{ width: buttonWidth, float: 'left' }}>
        <Popconfirm placement="leftTop" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>LT</Button>
        </Popconfirm>
        <Popconfirm placement="left" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>Left</Button>
        </Popconfirm>
        <Popconfirm placement="leftBottom" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>LB</Button>
        </Popconfirm>
      </div>
      <div style={{ width: buttonWidth, marginLeft: buttonWidth * 4 + 24 }}>
        <Popconfirm placement="rightTop" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>RT</Button>
        </Popconfirm>
        <Popconfirm placement="right" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>Right</Button>
        </Popconfirm>
        <Popconfirm placement="rightBottom" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>RB</Button>
        </Popconfirm>
      </div>
      <div style={{ marginLeft: buttonWidth + 4, clear: 'both', whiteSpace: 'nowrap' }}>
        <Popconfirm placement="bottomLeft" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>BL</Button>
        </Popconfirm>
        <Popconfirm placement="bottom" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>Bottom</Button>
        </Popconfirm>
        <Popconfirm placement="bottomRight" message={text} onConfirm={confirm} okText="Yes" cancelText="No">
          <Button style={buttonStyle}>BR</Button>
        </Popconfirm>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### title\n
---
order: 1
title: 标题和图标
---

使用`title`配置是否显示标题，使用`icon`配置和自定义标题图标

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Popconfirm, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const style = { marginRight: 100 }
  return (
    <>
      <Popconfirm title="删除确认" message="你确定要删除这个任务吗？">
        <a href="true" style={style} onClick={(e) => e.preventDefault()}>
          带标题
        </a>
      </Popconfirm>

      <Popconfirm title="删除确认" message="你确定要删除这个任务吗？" icon>
        <a href="true" style={style} onClick={(e) => e.preventDefault()}>
          带标题+图标
        </a>
      </Popconfirm>

      <Popconfirm
        title="删除确认"
        message="你确定要删除这个任务吗？"
        icon={<Icon type="tips" style={{ color: 'red' }} />}>
        <a href="true" onClick={(e) => e.preventDefault()}>带标题+自定义图标</a>
      </Popconfirm>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# popper
# progress
---
category: Components
type: 反馈
order: 5
title: Progress
subtitle: 进度条
---

进度条是一种展示进度和状态的组件。

## 使用场景
- 需要展示一个操作完成的百分比时。
- 需要展示耗时任务进度时。

## API

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| className | Switch 器类名 | string | - | 1.0.0 |
| failureIcon | 失败时的图标 | React.ReactNode |  | 1.0.0 |
| infoPosition | 进度条信息位置 | string | right | 1.0.0 |
| percent | 当前进度数值 | number | 0 | 1.0.0 |
| strokeWidth | 进度条的线条粗细 | number | 8/4(type=circle) | 1.0.0 |
| strokeColor | 进度条的颜色（支持渐变） | string \| ProgressGradient | - | 1.0.0 |
| showInfo | 是否显示进度条信息，可选值：`right` `bottom` | boolean | true | 1.0.0 |
| status | 指定当前进度条状态，可选值：`cycle` `loading` `failure` `success` | string |  | 1.0.0 |
| successIcon | 成功时的图标 | React.ReactNode |  | 1.0.0 |
| type | 指定当前进度条类型，可选值：`line` `circle` | string | line | 1.0.0 |
| trailColor | 进度条未完成部分的颜色 | string | - | 1.0.0 |
| textMap | 进度条信息配置,值为一个数组，总共三项，依次代表加载中文字、失败文字、成功文字 | React.ReactNode[] | \['正在加载中...', '加载失败', '加载成功'\] | 1.0.0 |
| width | type=circle 时生效，指定当前圆形进度条的宽度 | number | 88 | 1.0.0 |
| format | 格式化进度条信息的方法 | Function(percent: number): React.ReactNode |  | 1.0.0 |
| onProcess | 进度条变化中的回调 | Function(percent: number): void |  | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-progress-color-remaining | - | #e5e5e5 |
|  | --kd-c-progress-line-color-font | - | #212121 |
|  | --kd-c-progress-circle-color-font | - | #666 |
|  | --kd-c-progress-color-default | - | #5582f3 |
|  | --kd-c-progress-color-success | --kd-g-color-success | #1ba854 |
|  | --kd-c-progress-color-failure | --kd-g-color-error | #fb2323 |
| font | --kd-c-progress-line-icon-font-size | - | 16px |
|  | --kd-c-progress-line-text-font-size | - | 16px |
|  | --kd-c-progress-line-special-text-font-size | - | 16px |
| line-height | --kd-c-progress-circle-percent-line-height | - | 48px |
|  | --kd-c-progress-circle-unit-line-height | - | 18px |
| radius | --kd-c-progress-radius-border | - | 100px |
| sizing | --kd-c-progress-line-stroke-sizing-width | - | 8px |
|  | --kd-c-progress-circle-stroke-sizing-width | - | 4px |
| spacing | --kd-c-progress-circle-unit-spacing-margin-top | - | 18px |
|  | --kd-c-progress-line-text-spacing-margin-left | - | 8px |
|  | --kd-c-progress-line-text-spacing-margin-top | - | 12px |
|  | --kd-c-progress-circle-text-spacing-margin-top | - | 8px |
\n## 示例\n
\n### basic\n
---
title: 基本使用-线型
order: 0
---

进度条的长度是基于父容器的，使用的时候要给定父容器一个宽度

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Progress } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const container = { width: '300px' }

  return (
    <div style={container}>
      <Progress percent={15} />
      <Progress percent={30} />
      <Progress percent={45} status="failure"/>
      <Progress percent={60} status="success"/>
      <Progress percent={75} showInfo={false} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### circle\n
---
title: 基本使用-圆形
order: 1
---


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Progress } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { marginLeft: '10px', verticalAlign: 'top' }
  return (
    <div>
      <Progress type="circle" percent={60} style={demoStyle} />
      <Progress type="circle" percent={60} status="failure" style={demoStyle} />
      <Progress type="circle" percent={60} status="success" style={demoStyle} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### status\n
---
title: 自定义进度条渐变色
order: 3
---

可以通过 status 属性强制改变进度条的状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Progress } from '@kdcloudjs/kdesign'
import type { IProgressProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { marginLeft: '10px', verticalAlign: 'top' }
  const strokeColor: IProgressProps['strokeColor'] = {
    '0%': '#108ee9',
    '100%': '#87d068',
  }
  return (
    <>
      <Progress percent={60} strokeColor={strokeColor} />
      <Progress type="circle" percent={60} style={demoStyle} showInfo={false} strokeColor={strokeColor} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### toggle\n
---
title: 动态展示
order: 2
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Progress, Button } from '@kdcloudjs/kdesign'
import type { IProgressProps } from '@kdcloudjs/kdesign'

const demoStyle = { marginBottom: '8px' }

const Demo: React.FC = () => {
  const [percent, setPercent] = React.useState<number>(30)

  const plus = () => {
    if (percent === 100) return
    setPercent(percent + 10)
  }

  const minus = () => {
    if (percent === 0) return
    setPercent(percent - 10)
  }
  const pendding: IProgressProps['onProcess'] = (p) => {
    console.log('current percent =>', p)
  }
  const loadingDom: IProgressProps['textMap'] = [
    <>
      <span style={{ float: 'left', textAlign: 'left' }}>正在加载中...</span>
      <span style={{ float: 'right', textAlign: 'right' }}>{percent}%</span>
    </>,
  ]

  return (
    <div style={{ width: '200px', display: 'flex', flexDirection: 'column', alignItems: 'center' }}>
      <Progress style={demoStyle} onProcess={pendding} percent={percent} textMap={loadingDom} infoPosition="bottom" />
      <Progress style={demoStyle} type="circle" percent={percent} />
      <br />
      <Button style={demoStyle} type="primary" onClick={plus}>
        plus
      </Button>
      <br />
      <Button type="primary" onClick={minus}>
        minus
      </Button>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### width\n
---
title: 自定义宽度
order: 4
---

可以通过 width 属性来控制进度条的高度/直径

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Progress } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoStyle = { marginLeft: '10px', verticalAlign: 'top' }
  return (
    <>
      <Progress type="line" percent={30} width={100} strokeWidth={10} />
      <Progress type="circle" percent={30} width={100} strokeWidth={10} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# qr-code
---
category: Components
type: 基础
title: QRCode
subtitle: 二维码
---

二维码是一种实现设备之间的快速传输信息的组件

## 使用场景

需要以图形的方式进行跨设备支付、身份确认、分享等操作时使用

## API

| 属性       | 说明                 | 类型                         | 默认值      | 版本号 |
| ---------- | -------------------- | ---------------------------- | ----------- | ------ |
| bgColor    | 二维码背景颜色       | string                       | transparent | 1.0.0  |
| bordered   | 是否有边框           | `true` `false`               | true        | 1.0.0  |
| color      | 二维码颜色           | string                       | #000        | 1.0.0  |
| errorLevel | 二维码纠错等级       | `L` `M` `Q` `M`              | `L`         | 1.0.0  |
| icon       | 二维码中图片的地址   | string                       | -           | 1.0.0  |
| iconSize   | 二维码中图片的大小   | number                       | 30          | 1.0.0  |
| size       | 二维码大小           | number                       | 86          | 1.0.0  |
| status     | 二维码状态           | `active` `expired` `loading` | `active`    | 1.0.0  |
| type       | 渲染类型             | `canvas` `svg`               | `canvas`    | 1.0.0  |
| value      | 扫描后的文本         | string                       | -           | 1.0.0  |
| onRefresh  | 点击"点击刷新"的回调 | () => void                   | -           | 1.0.0  |

## Design Token

| 分类    | 组件 token                               | 全局 token | 默认值                    |
| ------- | ---------------------------------------- | ---------- | ------------------------- |
| color   | --kd-c-qrcode-color-text                 | -          | rgba(0,0,0,0.88)          |
|         | --kd-c-qrcode-color-border               | -          | rgba(5, 5, 5, 0.06)       |
|         | --kd-c-progress-color-background         | -          | rgba(255, 255, 255, 0.96) |
| font    | --kd-c-qrcode-font-size                  | -          | 14px                      |
| radius  | --kd-c-qrcode-border-radius              | -          | 2px                       |
| sizing  | --kd-c-qrcode-size-border                | -          | 1px                       |
| spacing | --kd-c-qrcode-spacing-padding-horizontal | -          | 8px                       |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { QRCode } from '@kdcloudjs/kdesign'
import type { IQRCodeProps } from '@kdcloudjs/kdesign'

function Demo() {
  const value: IQRCodeProps['value'] = 'https://www.kingdee.design/'
  return (
    <div>
      <QRCode value={value} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color\n
---
title: 自定义颜色
order: 4
---

可自定义二维码颜色，默认为白底黑色。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { QRCode } from '@kdcloudjs/kdesign'
import type { IQRCodeProps } from '@kdcloudjs/kdesign'

function Demo() {
  const style:IQRCodeProps['style'] = { marginRight: 50 }
  const value:IQRCodeProps['value'] = 'https://www.kingdee.design/'
  return (
    <div style={{ display: 'flex' }}>
      <QRCode value={value} style={style} />
      <QRCode value={value} color="#2486EE" style={style} />
      <QRCode value={value} color="#06C8C7" style={style} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### error-level\n
---
title: 配置纠错比例
order: 5
---

可配置二维码纠错比例，默认为H级。
二维码的纠错比例分为四个顶级：L、M、Q、H。L级可纠正约7%错误、M级可纠正15%错误、Q级别可纠正25%错误、H级别可纠正30%错误。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { QRCode } from '@kdcloudjs/kdesign'
import type { IQRCodeProps } from '@kdcloudjs/kdesign'

function Demo() {
  const style:IQRCodeProps['style'] = { marginRight: 50 }
  const value:IQRCodePropsp['value'] = "https://www.kingdee.design/"
  return (
    <div style={{ display:"flex" }}>
      <QRCode value={value} errorLevel="L" style={style}/>
      <QRCode value={value} errorLevel="M" style={style}/>
      <QRCode value={value} errorLevel="Q" style={style}/>
      <QRCode value={value} errorLevel="H" style={style}/>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### icon\n
---
title: 自定义icon
order: 3
---

可自定义icon，默认不带icon

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { QRCode } from '@kdcloudjs/kdesign'
import type { IQRCodeProps } from '@kdcloudjs/kdesign'

function Demo() {
  const value:IQRCodeProps['value'] = "https://www.kingdee.design/"
  return (
    <div>
      <QRCode value={value} icon="https://kui.kingdee.com/assets/image/avatar_m.png"/>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
title: 自定义尺寸
order: 2
---

可自定义二维码尺寸，以 4px 的基础网格倍数调整，推荐使用以下几种尺寸：80px、100px、120px.

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { QRCode } from '@kdcloudjs/kdesign'
import type { IQRCodeProps } from '@kdcloudjs/kdesign'

function Demo() {
  const style: IQRCodeProps['style'] = { marginRight: 50 }
  const value: IQRCodeProps['value'] = 'https://www.kingdee.design/'
  return (
    <div style={{ display: 'flex', alignItems: 'center' }}>
      <QRCode value={value} size={80} style={style} />
      <QRCode value={value} size={100} style={style} />
      <QRCode value={value} size={120} style={style} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### status\n
---
title: 不同的状态
order: 1
---

存在正常，加载，过期三种状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { QRCode } from '@kdcloudjs/kdesign'
import type { IQRCodeProps } from '@kdcloudjs/kdesign'

function Demo() {
  const style: IQRCodeProps['style'] = { marginRight: 50 }
  const value: IQRCodeProps['value'] = 'https://www.kingdee.design/'
  const handleRefresh: IQRCodeProps['onRefresh'] = () => {
    console.log('qrcode refresh')
  }
  return (
    <div style={{ display: 'flex' }}>
      <QRCode value={value} style={style} />
      <QRCode value={value} status="loading" style={style} />
      <QRCode value={value} status="expired" style={style} onRefresh={handleRefresh} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# radio
---
category: Components
type: 表单
order: 9
title: Radio
subtitle: 单选
---

单选是一种在一组互斥的选项中进行选择的组件。包含 2 种类型：
单选项
单选框

## 何时使用
需要在一组互斥的选项进行选择时使用。


## API

### Radio

| 参数           | 说明                              | 类型                  | 默认值    | 版本   |
| -------------- | --------------------------------- | --------------------- | --------- | ------ |
| checked        | 指定当前是否选中                  | boolean               | false     | 1.0.0 |
| defaultChecked | 初始是否选中                      | boolean               | false     | 1.0.0 |
| disabled       | 禁用 Radio                        | boolean               | false     | 1.0.0 |
| radioType      | 单选类型                          | `default` \| `square` | `default` | 1.0.0 |
| value          | 根据 value 进行比较，判断是否选中 | any                   | -         | 1.0.0 |
| onChange | 选项变化时的回调函数 | function(e: Event) | - | 1.0.0 |


### RadioGroup

单选框组合，用于包裹一组 `Radio`。

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| defaultValue | 默认选中的值 | any | - | 1.0.0 |
| disabled | 禁选所有子单选器 | boolean | false | 1.0.0 |
| name | RadioGroup 下所有 `input[type="radio"]` 的 `name` 属性 | string | - | 1.0.0 |
| options | 以配置形式设置子元素 | string\[] \| Array&lt;{ label: string value: string disabled?: boolean }> | - | 1.0.0 |
| optionType | 用于设置 Radio `options` 类型 | `default` \| `square` \| `button` | `default` | 1.0.0 |
| size | 大小，只对按钮样式生效 | `large` \| `middle` \| `small` | - | 1.0.0 |
| value | 用于设置当前选中的值 | any | - | 1.0.0 |
| onChange | 选项变化时的回调函数 | function(e: Event, checkedValue) | - | 1.6.19 |

## 方法

### Radio

| 名称    | 描述     |
| ------- | -------- |
| blur()  | 移除焦点 |
| focus() | 获取焦点 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-radio-color-font | --kd-g-color-text-primary | #212121 |
|  | --kd-c-radio-color-theme | --kd-g-color-theme | #5582f3 |
|  | --kd-c-radio-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-radio-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-radio-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-radio-color-border-disabled | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-radio-color-background | --kd-g-color-white | #fff |
| font | --kd-c-radio-font-size | --kd-g-font-size-small | 12px |
| radius | --kd-c-radio-radius-border-width | - | 1px |
| sizing | --kd-c-radio-square-sizing-width-height | - | 14px |
|  | --kd-c-radio-square-sizing-height | - | 32px |
|  | --kd-c-radio-default-label-max-width | - | - |
|  | --kd-c-radio-square-label-max-width | - | - |
|  | --kd-c-radio-button-label-max-width | - | - |
| spacing | --kd-c-radio-spacing-margin-right | - | 8px |
|  | --kd-c-radio-square-spacing-padding-vertical | - | 6px |
|  | --kd-c-radio-square-spacing-padding-horizontal | - | 12px |
|  | --kd-c-radio-spacing-padding-left | - | 4px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 类型
---

单选类型有两种： 单选项 和 单选框。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div  style={{ width: '250px' }}>
      <Radio>Default Radio</Radio>
      <Radio radioType="square">Square Radio</Radio>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### control\n
---
order: 2
title: 受控
---

组件受控，需要通过group的value 来修改选中的radio

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [v, setV] = React.useState<string>('AAAA')
  return (
    <div style={{ width: '350px' }}>
    <Radio.Group value={v}>
      <Radio value={'AAAA'}>A</Radio>
      <Radio value={'BBBB'}>B</Radio>
      <Radio value={'CCCC'}>C</Radio>
      <Radio value={'DDDD'}>D</Radio>
    </Radio.Group>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### control1\n
---
order: 2
title: 联动受控
---


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [v, setV] = React.useState<string>()
  const handleChange = (e, v) => {
    console.log(e, v)
    setV(v)
  }
  return (
    <div style={{ width: '350px' }}>
    <Radio.Group value={v} onChange={handleChange}>
      <Radio value={'AAAA'}>A</Radio>
      <Radio value={'BBBB'}>B</Radio>
      <Radio value={'CCCC'}>C</Radio>
      <Radio value={'DDDD'}>D</Radio>
    </Radio.Group>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
order: 1
title: 不可用
---

Radio 不可用

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '350px' }}>
      <div>
        <Radio disabled>Disabled</Radio>
        <Radio disabled defaultChecked>
          Disabled
        </Radio>
      </div>
      <div style={{ marginTop: 10 }}>
        <Radio radioType="square" disabled>
          Disabled
        </Radio>
        <Radio radioType="square" disabled defaultChecked>
          Disabled
        </Radio>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### radiobutton\n
---
order: 6
title: 按钮样式
---

按钮样式的单选组合。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function onChange(e) {
    console.log(`radio checked: ${e.target.value}`)
  }

  return (
    <div style={{ width: '450px' }}>
      <Radio.Group onChange={onChange} defaultValue="a">
        <Radio.Button value="a">Shenzhen</Radio.Button>
        <Radio.Button value="b">Shanghai</Radio.Button>
        <Radio.Button value="c">Beijing</Radio.Button>
        <Radio.Button value="d">Guangzhou</Radio.Button>
      </Radio.Group>
      <Radio.Group onChange={onChange} defaultValue="a" style={{ marginTop: 16 }}>
        <Radio.Button value="a">Shenzhen</Radio.Button>
        <Radio.Button value="b" disabled>
          Shanghai
        </Radio.Button>
        <Radio.Button value="c">Beijing</Radio.Button>
        <Radio.Button value="d">Guangzhou</Radio.Button>
      </Radio.Group>
      <Radio.Group disabled onChange={onChange} defaultValue="a" style={{ marginTop: 16 }}>
        <Radio.Button value="a">Shenzhen</Radio.Button>
        <Radio.Button value="b">Shanghai</Radio.Button>
        <Radio.Button value="c">Beijing</Radio.Button>
        <Radio.Button value="d">Guangzhou</Radio.Button>
      </Radio.Group>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### radiogroup-more\n
---
order: 3
title: Radio.Group 垂直
---

垂直的 Radio.Group，配合更多输入框选项。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio, Input } from '@kdcloudjs/kdesign'

const radioStyle = {
  display: 'block',
  height: '30px',
  lineHeight: '30px',
}
const Demo: React.FC = () => {
  const [value, SetValue] = React.useState<number>(1)

  const onChange = (e, checkValue) => {
    console.log('radio checked', e, checkValue)
  }

  return (
    <div style={{ width: '350px' }}>
      <Radio.Group onChange={onChange} style={{ width: 400 }}>
        <Radio style={radioStyle} value={1}>
          Option A
        </Radio>
        <Radio style={radioStyle} value={2}>
          Option B
        </Radio>
        <Radio style={radioStyle} value={3}>
          Option C
        </Radio>
        <Radio style={radioStyle} value={4}>
          More...
          {value * 1 === 4 ? <Input style={{ width: 100, marginLeft: 10 }} /> : null}
        </Radio>
      </Radio.Group>
      </div>
  )

}

ReactDOM.render(<Demo />, mountNode)
```
\n### radiogroup-options\n
---
order: 5
title: Radio.Group 组合 - 配置方式
---

通过配置 `options` 参数来渲染单选框。也可通过 `optionType` 参数来设置 Radio 类型。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const plainOptions = ['Apple', 'Pear', 'Orange']
const options = [
  { label: 'Apple', value: 'Apple' },
  { label: 'Pear', value: 'Pear' },
  { label: 'Orange', value: 'Orange' },
]
const optionsWithDisabled = [
  { label: 'Apple', value: 'Apple' },
  { label: 'Pear', value: 'Pear' },
  { label: 'Orange', value: 'Orange', disabled: true },
]

const Demo: React.FC = () => {
  const [value1, setValue1] = React.useState<string>('Apple')
  const [value2, setValue2] = React.useState<string>('Apple')
  const [value3, setValue3] = React.useState<string>('Apple')
  const [value4, setValue4] = React.useState<string>('Apple')

  const onChange1 = (e) => {
    console.log('radio1 checked', e.target.value)
    setValue1(e.target.value)
  }
  const onChange2 = (e) => {
    console.log('radio2 checked', e.target.value)
    setValue2(e.target.value)
  }
  const onChange3 = (e) => {
    console.log('radio3 checked', e.target.value)
    setValue3(e.target.value)
  }
  const onChange4 = (e) => {
    console.log('radio4 checked', e.target.value)
    setValue4(e.target.value)
  }

  return (
    <div style={{ width: '350px' }}>
        <Radio.Group options={plainOptions} onChange={onChange1} value={value1} />
        <br />
        <Radio.Group options={optionsWithDisabled} onChange={onChange2} value={value2} />
        <br />
        <br />
        <Radio.Group options={options} onChange={onChange3} value={value3} optionType="square" />
        <br />
        <br />
        <Radio.Group options={optionsWithDisabled} onChange={onChange4} value={value4} optionType="button" />
      </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### radiogroup-with-name\n
---
order: 4
title: 单选组合 - 配合 name 使用
---

可以为 Radio.Group 配置 `name` 参数，为组合内的 input 元素赋予相同的 `name` 属性，使浏览器把 Radio.Group 下的 Radio 真正看作是一组（例如可以通过方向键始终**在同一组内**更改选项）。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '350px' }}>
    <Radio.Group defaultValue={'AAAA'}>
      <Radio value={'AAAA'}>A</Radio>
      <Radio value={'BBBB'}>B</Radio>
      <Radio value={'CCCC'}>C</Radio>
      <Radio value={'DDDD'}>D</Radio>
    </Radio.Group>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### radiogroup\n
---
order: 2
title: 单选组合
---

一组互斥的 Radio 配合使用。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [value1, setValue1] = React.useState(1)
  const [value2, setValue2] = React.useState('a')

  const onChange1 = () => {
    console.log('radioGroup1:', e, checkedValue)
  }
  const onChange2 = () => {
    console.log('radioGroup2:', e, checkedValue)
  }

  return (
    <div style={{ width: '450px' }}>
        <Radio.Group onChange={onChange1}>
          <Radio value={1}>A</Radio>
          <Radio value={2}>B</Radio>
          <Radio value={3}>C</Radio>
          <Radio value={4}>D</Radio>
        </Radio.Group>
        <br />
        <Radio.Group onChange={onChange2}>
          <Radio value="a" radioType="square">
            Option A
          </Radio>
          <Radio value="b" radioType="square">
            Option B
          </Radio>
          <Radio value="c" radioType="square">
            Option C
          </Radio>
          <Radio value="d" radioType="square">
            Option D
          </Radio>
        </Radio.Group>
      </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# rate
---
category: Components
type: 表单
order: 10
title: Rate
subtitle: 评分
---

单选是一种在一组互斥的选项中进行选择的组件。

## 使用场景

需要在一组互斥的选项进行选择时使用。

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| activeIcon | 自定义选中时的图标 | `React.ReactNode | ((props: unknown) => React.ReactNode)` | `<Icon type="star">` | 1.0.0 |
| allowHalf | 是否允许半选 | `true` `false` | `true` | 1.0.0 |
| color | 选中时 icon 颜色 | string | `-` | 1.0.0 |
| className | 自定义样式类名 | string | `-` | 1.0.0 |
| count | star 总数 | number | `5` | 1.0.0 |
| defaultValue | 默认选中的星星数 | number | `0` | 1.0.0 |
| disabled | 只读，无法选择 | `true` `false` | `false` | 1.0.0 |
| icon | 自定义显示的 icon | `ReactNode|(RateProps) => ReactNode` |`<Icon type="star">` | 1.0.0 |
| onlyActiveCurrent | 仅选中当前图标 | `true` `false`  | `false` | 1.0.0 |
| size | 评分尺寸（large/middle/small） | `large` `middle` `small` | `middle`  | 1.0.0 |
| style | 自定义样式 | CSSProperties | `-` |  1.0.0 |
| value | 当前选中的星星数，受控值 | number | `0` |  1.0.0 |
| onBlur | 失去焦点时的回调 | function() | `-` |  1.0.0 |
| onChange | 选择时的回调 | function(value: number) | `-` | 1.0.0 |
| onHoverChange | 鼠标 hover 时回调 | function(value: number) | `-` |1.0.0 |
| onFocus | 获取焦点时的回调 | function() | `-` | 1.0.0 |

## Design Token

| 分类    | 组件 token                          | 全局 token      | 默认值  |
| ------- | ----------------------------------- | --------------- | ------- |
| color   | --kd-c-rate-color-text-selected     | -               | #FEC104 |
|         | --kd-c-rate-color-text-not-selected | -               | #E5E5E5 |
| font    | --kd-c-rate-font-size-small         | -               | 12px    |
|         | --kd-c-rate-font-size-middle        | -               | 16px    |
|         | --kd-c-rate-font-size-large         | -               | 20px    |
| motion  | --kd-c-rate-motion-duration         | --kd-g-duration | 0.3s    |
| spacing | --kd-c-rate-spacing-margin-right    | -               | 8px     |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <div style={{ width: '150px' }}> <Rate  /></div>
}

ReactDOM.render(<Demo />, mountNode)
```\n### color\n
---
order: 5
title: 选中时图标颜色
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '150px' }}>
      <Rate color="red" defaultValue={3} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### custom-icon\n
---
order: 3
title: 自定义图标
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate, Icon } from '@kdcloudjs/kdesign'
import type { IRateProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const defaultValue: IRateProps['defaultValue'] = 3
  const _icon: IRateProps['icon'] = [
    <Icon type="close-bold" key={'add_0'} />,
    <Icon type="close-bold" key={'add_1'} />,
    <Icon type="close-bold" key={'add_2'} />,
    <Icon type="close-bold" key={'add_3'} />,
    <Icon type="close-bold" key={'add_4'} />,
  ]
  const _activeIcon: IRateProps['activeIcon'] = [
    <Icon type="right-bold" key={'search_0'} />,
    <Icon type="right-bold" key={'search_1'} />,
    <Icon type="right-bold" key={'search_2'} />,
    <Icon type="right-bold" key={'search_3'} />,
    <Icon type="right-bold" key={'search_4'} />,
  ]

  const handleChange: IRateProps['onChange'] = (value:number) => {
    console.log(value)
  }

  const renderActiveIcon = (
    icons: IRateProps['activeIcon'],
    index: number
  ): React.ReactNode => {
    if (Array.isArray(icons)) {
      return icons[index - 1]; // 类型安全
    }
    if (typeof icons === 'function') {
      return icons(index);
    }
    return icons; // React.ReactNode
  };
  const renderIcon = (
    icons: IRateProps['icon'],
    index: number
  ): React.ReactNode => {
    if (Array.isArray(icons)) {
      return icons[index - 1]; // 类型安全
    }
    if (typeof icons === 'function') {
      return icons(index);
    }
    return icons; // React.ReactNode
  };

  const handleHoverChange = (value) => {
    console.log('1231231', value)
  }

  return (
    <div style={{ width: '150px' }}>
      <Rate
        onChange={handleChange}
        defaultValue={defaultValue}
        allowHalf={false}
        style={{ fontSize: 18 }}
        onHoverChange={handleHoverChange}
        activeIcon={(index) => {
          return _activeIcon[index - 1]
        }}
        icon={(index) => {
          return _icon[index - 1]
        }}></Rate>
      <br />
      <Rate
        onChange={handleChange}
        onlyActiveCurrent
        defaultValue={defaultValue}
        allowHalf={true}
        onHoverChange={handleHoverChange}
        style={{ fontSize: 18 }}
        activeIcon={(index:number) => renderActiveIcon(_activeIcon, index)}
        icon={(index:number) => renderIcon(_icon, index)}></Rate>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom-style\n
---
order: 7
title: 自定义样式
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div  style={{ width: '150px' }}>
      <Rate defaultValue={3} style={{ fontSize: 36 }} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### desc\n
---
order: 12
title: 文案展示
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'
import type { IRateProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const desc: string[] = ['很差', '较差', '一般', '不错', '很棒']
  const [value, setValue] = React.useState<number>(3)
  const handleChange: IRateProps['onChange'] = (value: number) => {
    setValue(value)
  }
  const style:IRateProps['style'] = {
    marginLeft: '12px',
  }
  return (
    <div style={{ width: '200px' }}>
      <Rate defaultValue={3} allowHalf={false} onChange={handleChange} />
      <span style={style}>{desc[value - 1]}</span>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### not-allow-half\n
---
order: 1
title: 不允许半选
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <div  style={{ width: '150px' }}><Rate allowHalf={false} defaultValue={3} /></div>
}

ReactDOM.render(<Demo />, mountNode)
```\n### others\n
---
order: 9
title: 其他字符
---

可以将星星替换成其他字符，比如字母，数字，字体图标甚至中文。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate, Icon } from '@kdcloudjs/kdesign'
import { IRateProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const _icon = ['A', 'B', 'C', 'D', 'E']
  const iconList: IRateProps['icon'] = (index: number) => {
    return _icon[index - 1]
  }
  return (
    <div style={{ width: '150px' }}>
      <Rate icon={iconList} size={'large'} />
      <br />
      <Rate icon={'赞'} defaultValue={3} size={'large'} />
      <br />
      <Rate icon={<Icon type="warning-solid" />} size={'large'} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### readonly\n
---
order: 2
title: 只读
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <div  style={{ width: '150px' }}> <Rate disabled={true} defaultValue={3} /></div>
}

ReactDOM.render(<Demo />, mountNode)
```\n### select-one\n
---
order: 8
title: 只选中当前图标
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate, Image } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const CustomImage = (props) => {
    const { src, ...others } = props
    return <Image src={src} preview={false} {...others} width={28}/>
  }
  const defaultIcons = [
    <CustomImage src="https://kui.kingdee.com/assets/image/terrible.png" key={5}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/poor.png" key={4}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/average.png" key={3}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/good.png" key={2}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/great.png" key={1}/>,
  ]
  const defaultActiveIcons = [
    <CustomImage src="https://kui.kingdee.com/assets/image/terrible-active.png" key={55}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/poor-active.png" key={44}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/average-active.png" key={33}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/good-active.png" key={22}/>,
    <CustomImage src="https://kui.kingdee.com/assets/image/great-active.png" key={11}/>,
  ]
  const handleHoverChange = (value) => {
    console.log('1231231', value)
  }
  return (
    <div  style={{ width: '150px' }}>
      <Rate
        onlyActiveCurrent={true}
        defaultValue={3}
        allowHarf={false}
        icon={(index) => {return defaultIcons[index - 1]}}
        activeIcon={(index) => {return defaultActiveIcons[index - 1]}}
        onHoverChange={handleHoverChange}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
order: 6
title: 评分尺寸（large/middle/small）
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div  style={{ width: '150px' }}>
      <Rate defaultValue={3} size={'large'} />
      <br />
      <Rate defaultValue={3} size={'middle'} />
      <br />
      <Rate defaultValue={3} size={'small'} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### value\n
---
order: 4
title: 星星总数、默认选中的星星数、当前选中的星星数
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Rate } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div  style={{ width: '150px' }}>
      <Rate defaultValue={7.5} count={10} />
      <br />
      <Rate defaultValue={3.5} />
      <br />
      <Rate defaultValue={3.5} value={1} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# search
---
category: Components
type: 筛选
order: 11
title: Search
subtitle: 搜索
---

搜索是一种通过关键词快速查找数据的组件，包含 3 种类型：

- 基础搜索
- 多条件搜索
- 高级搜索

## 使用场景

当数据量较大，无法快速找到对应内容时。

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| borderType | 边框类型 | underline \| bordered \| none | underline | 1.0.0 |
| desc | 下拉框提示（type 为 quick-search 时有效） | string[] | - | 1.0.0 |
| dropdownStyle | 下拉菜单的 style 属性（type 为 quick-search 时有效） | CSSProperties | - | 1.0.0 |
| disabled | 是否禁用 | boolean | false | 1.0.0 |
| listHeight | 设置弹窗滚动高度（type 为 quick-search 时有效） | number | 300 | 1.0.0 |
| nlpSearch | 是否开启智能搜索，为对象时可对智能搜索进行控制（type 为 quick-search 时有效） | [nlpSearch](#nlpSearch) | false | 1.0.0 |
| notFoundContent | 当下拉列表为空时显示的内容（type 为 quick-search 时有效） | ReactNode | `暂无数据` | 1.0.0 |
| onBlur | 失去焦点时回调 | function | - | 1.0.0 |
| onChange | 选中 option 变化时，调用此函数（type 为 quick-search 时有效） | function(value, option:{ tag: string, value: string \| number, label: string \| string[] }[]) | - | 1.0.0 |
| onFocus | 获得焦点时回调 | function | - | 1.0.0 |
| onPressEnter | 按下回车的回调 | (event) => void | - | 1.0.0 |
| onSearch | 文本框值变化时回调 | (event) => void | - | 1.0.0 |
| onSelect | 被选中时调用，参数为选中项的 value 值（type 为 quick-search 时有效） | function(string \| number, option:{ tag: string, value: string \| number, label: string \| string[] }) | - | 1.0.0 |
| panelSearch | 搜索面板配置（type 为 panel 时有效） | [panelSearch](#panelSearch) | - | 1.0.0 |
| placeholder | 选择框默认文字 | string | - | 1.0.0 |
| prefix | 带有前缀图标的 search | boolean \| ReactNode | - | 1.0.0 |
| size | 控件大小 | large \| middle \| small | middle | 1.0.0 |
| suffix | 带有后缀图标的 search | boolean \| ReactNode | - | 1.0.0 |
| tags | 数据化配置选项内容（type 为 quick-search 时有效） | { label, value }\[] | - | 1.0.0 |
| type | 搜索类型 | basis \| quick-search \| panel | basis | 1.0.0 |

更多属性请参考 [Tooltip](/components/tooltip/#API)。

### nlpSearch

| 参数               | 说明               | 类型                                      | 默认值 | 版本   |
| ------------------ | ------------------ | ----------------------------------------- | ------ | ------ |
| isSupportNlpSearch | 是否支持智能搜索   | boolean                                   | true   | 1.0.0 |
| nlpSearchLoading   | 下拉框右侧图片展示 | boolean \| ReactNode                      | true   | 1.0.0 |
| nlpSearchResult    | 智能搜索结果       | { value: number \| string, label: string} | -      | 1.0.0 |
| onNlpSearch        | 文本框值变化时回调 | (string) => void                          | -      | 1.0.0 |

### panelSearch

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| displayImg | 下拉框右侧图片展示 | ReactNode | - | 1.0.0 |
| displayList | 选中项具体内容展示(根据 panelResult 属性值展示) | object\[] | - | 1.0.0 |
| onPanelChange | 文本框值变化时回调 | ({label: string, code: string \| number, value: string }) => void | - | 1.0.0 |
| onPanelSearch | 点击搜索选项触发 | () => void | - | 1.0.0 |
| onPanelSelect | 被选中时调用 | () => void | - | 1.0.0 |
| panelResult | 数据化配置选项内容 | { id, title, typeName, subTitle, icon }\[] | - | 1.0.0 |
| panelSearchLoading | 控制加载中状态 | boolean | false | 1.0.0 |
| panelTypes | 默认根据此属性值进行筛选 | { label, code }\[] | - | 1.0.0 |

### Option props

| 参数      | 说明                              | 类型             | 默认值 | 版本   |
| --------- | --------------------------------- | ---------------- | ------ | ------ |
| className | Option 器类名                     | string           | -      | 1.0.0 |
| tag       | 选中该 Option 后，Select 的 title | string           | -      | 1.0.0 |
| value     | 默认根据此属性值进行筛选          | string \| number | -      | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-search-icon-color | - | #B2B2B2 |
|  | --kd-c-search-color-theme | --kd-g-color-theme | #5582f3 |
|  | --kd-c-search-color-hover | - | #5582F3 |
|  | --kd-c-search-input-color-text | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-search-color-border | --kd-g-color-border-strong-2 | #d9d9d9 |
|  | --kd-c-search-dropdown-desc-color-text | - | #999999 |
|  | --kd-c-search-npl-color-border | - | #D8D8D8 |
|  | --kd-c-search-selection-placeholder-color-text | - | #B2B2B2 |
|  | --kd-c-search-panel-color-hover | - | #597cfc |
|  | --kd-c-search-panel-color-border | - | #E6E8ED |
|  | --kd-c-search-color-end | --kd-g-color-end | #666 |
|  | --kd-c-search-color-text-primary | --kd-g-color-text-primary | #212121 |
|  | --kd-c-search-color-text-secondary | --kd-g-color-text-secondary | #666 |
|  | --kd-c-search-color-text-third | --kd-g-color-text-third | #999 |
|  | --kd-c-search-dot-color-first | --kd-g-color-logo-1 | #2486ee |
|  | --kd-c-search-dot-color-second | --kd-g-color-logo-2 | #02ccfe |
|  | --kd-c-search-dot-color-third | --kd-g-color-logo-3 | #05c8c7 |
|  | --kd-c-search-dot-color-fourth | --kd-g-color-logo-4 | #a06eff |
|  | --kd-c-search-placeholder-color-text | - | #B2B2B2 |
|  | --kd-c-search-selected-tags-del-color-background-hover | - | #999999 |
|  | --kd-c-search-dropdown-tags-color-background-selected | - | #F2F6FF |
|  | --kd-c-search-dropdown-color-background-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-search-panel-color-background-hover | - | #eef3fe |
|  | --kd-c-search-color-background | --kd-g-color-background | #fff |
|  | --kd-c-search-color-background-contain-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
| font | --kd-c-search-dropdown-font-size | - | 12px |
|  | --kd-c-search-font-size-middle | --kd-g-font-size-middle | 14px |
|  | --kd-c-search-font-size-small | --kd-g-font-size-small | 12px |
|  | --kd-c-search-placeholder-font-size | - | 12px |
|  | --kd-c-search-dropdown-desc-font-size | - | 12px |
|  | --kd-c-search-input-font-size | - | 12px |
| motion | --kd-c-search-motion-duration | --kd-g-duration | 0.3s |
| radius | --kd-c-search-dropdown-radius-border | --kd-g-radius-border | 2px |
|  | --kd-c-search-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-search-icon-font-size | - | 16px |
|  | --kd-c-search-sizing-width-small | - | 200px |
|  | --kd-c-search-sizing-width-middle | - | 260px |
|  | --kd-c-search-sizing-width-large | - | 320px |
|  | --kd-c-search-sizing-width-default | - | 200px |
|  | --kd-c-search-sizing-height-default | - | 24px |
|  | --kd-c-search-sizing-width-max | - | 400px |
|  | --kd-c-search-panel-sizing-width | - | 800px |
|  | --kd-c-search-panel-sizing-height | - | 60px |
|  | --kd-c-search-dropdown-option-sizing-height | - | 32px |
|  | --kd-c-search-sizing-border-width | - | 1px |
|  | --kd-c-search-tag-sizing-max-width | - | - |
| spacing | --kd-c-search-dropdown-option-spacing-padding-horizontal | - | 12px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基础搜索
---

通过单个关键词查找内容时。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Search } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handlePressEnter = (value) => {
    console.log(value)
  }
  const handleChange = (e) => {
    console.log(e)
  }
  return (
    <div>
      <Search prefix onSearch={handleChange} onPressEnter={handlePressEnter} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### multipleKeywords\n
---
order: 1
title: 多条件搜索
---

通过多个关键词查找内容时。
按下“空格键”区隔多个关键词，表示“或”，查找结果包含关键词 A 或关键词 B。
按下“回车键”表示“且”，查找结果同时包含关键词 A 和关键词 B。
按下“退格键”，可将关键词返回文本状态。
鼠标悬停关键词，出现删除按钮，可快速删除关键词。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Search } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleSelect = (value, option) => {
    console.log('select', value)
    console.log('select', option)
  }
  const handleChange = (value, options) => {
    console.log('handleChange', value)
    console.log('handleChange', options)
  }
  return (
    <div style={{ width: '400px', textAlign: 'center' }}>
      <Search
        type="quick-search"
        tags={[
          { value: 1, tag: '全部' },
          { value: 2, tag: '发现人' },
        ]}
        onChange={handleChange}
        onSelect={handleSelect}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### nplSearch\n
---
order: 4
title: 智能搜索
---
多条件搜索时支持智能搜索

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Search } from '@kdcloudjs/kdesign'
import type { nlpSearchResultType } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [nlpSearchLoading, setNlpSearchLoading] = React.useState<boolean>(true)
  const [nlpSearchResult, setNlpSearchResult] = React.useState<nlpSearchResultType>({})
  const onNlpSearch = (val) => {
    setNlpSearchLoading(true)
    setTimeout(() => {
      setNlpSearchResult({ value: 1, label: val })
      setNlpSearchLoading(false)
    }, 1000)
  }

  const handleSelect = (value, option) => {
    console.log('select', value)
    console.log('select', option)
  }
  const handleChange = (value, options) => {
    console.log('handleChange', value)
    console.log('handleChange', options)
  }
  return (
    <div style={{ width: '400px', textAlign: 'center' }}>
      <Search
        type="quick-search"
        tags={[
          { value: 1, tag: '全部' },
          { value: 2, tag: '发现人' },
        ]}
        desc={['空格代表’或‘，回车代表’且‘', '试试智能高级查询']}
        onChange={handleChange}
        onSelect={handleSelect}
        nlpSearch={{
          isSupportNlpSearch: true,
          nlpSearchLoading,
          onNlpSearch: onNlpSearch,
          nlpSearchResult: nlpSearchResult,
        }}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### searchPanel\n
---
order: 2
title: 高级搜索
---

通过关键词快速查找系统中不同类型的内容。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Search, Image } from '@kdcloudjs/kdesign'
import type { resultProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [panelResult, setPanelResult] = React.useState<Array<resultProps>>([])
  const [panelSearchLoading, setPanelSearchLoading] = React.useState<boolean>(false)

  const panelTypes = [
    { label: '全部', code: 1 },
    { label: '应用菜单', code: 2 },
    { label: '应用', code: 3 },
  ]

  const result = [
    {
      title: '应收账龄分析表-按单据显示时，单据编号打开单据报错',
      id: 1,
      typeName: '缺陷清单',
      icon: 'https://kui.kingdee.com/assets/image/application.png',
      subTitle: '系統管理',
      cloud: '开发演示云',
    },
    {
      title: '基础资料',
      id: 2,
      typeName: '应用菜单',
      icon: 'https://kui.kingdee.com/assets/image/application.png',
      subTitle: '集成管理',
      cloud: '开发演示云',
    },
  ]

  const displayList = { subTitle: '所属应用', cloud: '所属云' }

  const onPanelChange = (val) => {
    console.log(val)
    setPanelSearchLoading(true)
    setTimeout(() => {
      setPanelResult(result)
      setPanelSearchLoading(false)
    }, 1000)
  }

  const onPanelSelect = (val) => {
    console.log(val)
  }

  const onPanelSearch = (val) => {
    console.log(val)
  }

  const imgSrc =
    'data:image/svg+xml;base64,PD94bWwgdmVyc2lvbj0iMS4wIiBzdGFuZGFsb25lPSJubyI/PjwhRE9DVFlQRSBzdmcgUFVCTElDICItLy9XM0MvL0RURCBTVkcgMS4xLy9FTiIgImh0dHA6Ly93d3cudzMub3JnL0dyYXBoaWNzL1NWRy8xLjEvRFREL3N2ZzExLmR0ZCI+PHN2ZyB0PSIxNjA0NTQzNzA4MTc0IiBjbGFzcz0iaWNvbiIgdmlld0JveD0iMCAwIDEwMjQgMTAyNCIgdmVyc2lvbj0iMS4xIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHAtaWQ9IjEzMjY5IiB4bWxuczp4bGluaz0iaHR0cDovL3d3dy53My5vcmcvMTk5OS94bGluayIgd2lkdGg9IjIwMCIgaGVpZ2h0PSIyMDAiPjxkZWZzPjxzdHlsZSB0eXBlPSJ0ZXh0L2NzcyI+PC9zdHlsZT48L2RlZnM+PHBhdGggZD0iTTc4NS45IDQ1MS4ydjYwLjljMCA3MC4xLTIzLjQgMTMxLTcwLjEgMTgyLjgtNDYuOCA1MS45LTEwNC42IDgxLjYtMTczLjQgODkuMXY2Mi43aDEyMS43YzguMiAwIDE1LjQgMyAyMS40IDlzOSAxMy4xIDkgMjEuNGMwIDguMi0zIDE1LjQtOSAyMS40cy0xMy4yIDktMjEuNCA5SDM1OS44Yy04LjIgMC0xNS40LTMtMjEuNC05cy05LTEzLjItOS0yMS40IDMtMTUuNCA5LTIxLjQgMTMuMS05IDIxLjQtOWgxMjEuN1Y3ODRjLTY4LjgtNy42LTEyNi42LTM3LjMtMTczLjMtODkuMi00Ni44LTUxLjgtNzAuMS0xMTIuOC03MC4xLTE4Mi45VjQ1MWMwLTguMiAzLTE1LjQgOS0yMS40czEzLjEtOSAyMS40LTljOC4yIDAgMTUuNCAzIDIxLjQgOXM5IDEzLjIgOSAyMS40djYwLjljMCA1OC42IDIwLjggMTA4LjggNjIuNSAxNTAuNVM0NTMuMiA3MjUgNTExLjkgNzI1YzU4LjYgMCAxMDguOC0yMC44IDE1MC41LTYyLjVDNzA0LjIgNjIwLjggNzI1IDU3MC44IDcyNSA1MTJ2LTYwLjljMC04LjIgMy0xNS40IDktMjEuNHMxMy4xLTkgMjEuNC05YzguMiAwIDE1LjQgMyAyMS40IDkgNi4xIDYuMSA5LjEgMTMuMiA5LjEgMjEuNXpNNjY0LjIgMjY4LjZWNTEyYzAgNDEuOC0xNC45IDc3LjctNDQuNyAxMDcuNXMtNjUuNiA0NC43LTEwNy41IDQ0LjctNzcuNy0xNC45LTEwNy41LTQ0LjdTMzU5LjggNTU0IDM1OS44IDUxMlYyNjguNmMwLTQxLjggMTQuOS03Ny43IDQ0LjctMTA3LjUgMjkuOC0yOS44IDY1LjYtNDQuNyAxMDcuNS00NC43czc3LjcgMTQuOSAxMDcuNSA0NC43YzI5LjcgMjkuOCA0NC43IDY1LjYgNDQuNyAxMDcuNXoiIHAtaWQ9IjEzMjcwIiBmaWxsPSIjQTdCNUQzIj48L3BhdGg+PC9zdmc+'

  const displayImg = <Image preview={false} src="http://ikd.kingdee.com/kdrive/user/file?file_id=208233233" />
  return (
    <>
      <Search
        type="panel"
        placeholder="请搜索应用名称"
        suffix={<Image style={{ width: 21 }} src={imgSrc} preview={false} />}
        panelSearch={{
          onPanelSearch,
          panelTypes,
          panelResult,
          onPanelSelect,
          onPanelChange,
          panelSearchLoading,
          displayList,
          displayImg,
        }}
      />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
order: 3
title: 三种大小
---

三种大小的基础搜索，当 size 分别为 large 和 small 时，输入框高度为 36px 和 24px ，宽度分别为 320px 和 200px ，默认高度为 30px，默认宽度为260px。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Search, Radio } from '@kdcloudjs/kdesign'
import type { SearchSizeType } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [size, setSize] = React.useState<SearchSizeType | 'middle'>('middle')
  const handleSizeChange = (e) => {
    setSize(e.target.value)
  }
  return (
    <>
      <Radio.Group value={size} onChange={handleSizeChange}>
        <Radio.Button value="large">Large</Radio.Button>
        <Radio.Button value="middle">Default</Radio.Button>
        <Radio.Button value="small">Small</Radio.Button>
      </Radio.Group>
      <br />
      <Search type="basis" size={size} prefix />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# select
---
category: Components
type: 表单
order: 12
title: Select
subtitle: 选择器
---

## 使用场景

页签

## API

### Select

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| allowClear | 支持清除 | boolean | false | 1.0.0 |
| autoFocus | 默认获取焦点 | boolean | false | 1.0.0 |
| borderType | 边框类型 | `underline` `bordered` `none` | `underline` | 1.0.0 |
| clearIcon | 自定义的清空图标 | ReactNode | - | 1.0.0 |
| defaultOpen | 是否默认展开下拉菜单 | boolean | false | 1.0.0 |
| defaultValue | 指定默认选中的条目 | string \| string\[]<br />number \| number\[] | - | 1.0.0 |
| disabled | 是否禁用 | boolean | false | 1.0.0 |
| dropdownClassName | 下拉菜单的 className 属性 | string | - | 1.0.0 |
| dropdownRender | 自定义下拉框内容 | (originNode: ReactNode) => ReactNode | - | 1.0.0 |
| dropdownStyle | 下拉菜单的 style 属性 | CSSProperties | - | 1.0.0 |
| filterOption | 是否根据输入项进行筛选。当其为一个函数时，会接收 inputValue option 两个参数，当 option 符合筛选条件时，应返回 true，反之则返回 false | boolean \| function(inputValue, option) | true | 1.6.7 |
| getPopupContainer | 菜单渲染父节点。默认渲染到 body 上，如果你遇到菜单滚动定位问题，试试修改为滚动的区域，并相对其定位。[示例](https://codesandbox.io/s/4j168r7jw0) | function(triggerNode) | () => document.body | 1.0.0 |
| labelInValue | 是否把每个选项的 label 包装到 value 中，会把 Select 的 value 类型从 `string` 变为 { value: string, label: ReactNode } 的格式 | boolean | false | 1.0.0 |
| listHeight | 设置弹窗滚动高度 | number | 256 | 1.0.0 |
| loading | 加载中状态 | boolean | false | 1.0.0 |
| maxTagCount | 最多显示多少个 tag | number | - | 1.0.0 |
| maxTagPlaceholder | 隐藏 tag 时显示的内容 | ReactNode \| function(omittedValues) | - | 1.0.0 |
| mode | 下拉框模式（设置单选或多选） | `single` `multiple` | `single` | 1.0.0 |
| notFoundContent | 当下拉列表为空时显示的内容 | ReactNode | `Not Found` | 1.0.0 |
| optionFilterProp | 搜索时过滤对应的 option 属性 | string | label | 1.6.7 |
| optionLabelProp | 回填到选择框的 Option 的属性值 | string | options 存在时为 label,反之为 children | 1.6.7 |
| options | 数据化配置选项内容，相比 jsx 定义会获得更好的渲染性能 | { label, value }\[] | - | 1.0.0 |
| placeholder | 选择框默认文字 | string | - | 1.0.0 |
| showArrow | 是否显示下拉小箭头 | boolean | true | 1.0.0 |
| showSearch | 是否展示搜索框 | boolean | 单选为 false，多选为 true | 1.0.0 |
| size | 选择框大小 | `large` \| `middle` \| `small` | `middle` | 1.0.0 |
| status | 设置校验状态 | string | `-` | `error` | 1.7.37 |
| suffixIcon | 自定义的选择框后缀图标 | ReactNode | - | 1.0.0 |
| value | 指定当前选中的条目 | string \| string\[]<br />number \| number\[] | - | 1.0.0 |
| virtualListProps | 传递虚拟滚动属性。 | boolean \| [AvailableVirtualListProps](#AvailableVirtualListProps) | false | 1.6.29 |
| onBlur | 失去焦点时回调 | function | - | 1.0.0 |
| onChange | 选中 option，或 input 的 value 变化时，调用此函数 | function(value, option:Option \| Array&lt;Option>) | - | 1.0.0 |
| onClear | 清除内容时回调 | function | - | 1.0.0 |
| onDeselect | 取消选中时调用，参数为选中项的 value (或 key) 值，仅在 `multiple`模式下生效 | function(string \| number \| LabeledValue) | - | 1.0.0 |
| onDropdownVisibleChange | 展开下拉菜单的回调 | function(open) | - | 1.0.0 |
| onFocus | 获得焦点时回调 | function | - | 1.0.0 |
| onSearch | 文本框值变化时回调 | function(value: string) | - | 1.0.0 |
| onSelect | 被选中时调用，参数为选中项的 value (或 key) 值 | function(string \| number \| LabeledValue, option: Option) | - | 1.0.0 |
| onVisibleChange | 显示隐藏的回调 | (visible) => void | - | 1.0.0 |

更多属性请参考 [Tooltip](/components/tooltip/#API)。

### Option props

| 参数      | 说明                              | 类型             | 默认值 | 版本  |
| --------- | --------------------------------- | ---------------- | ------ | ----- |
| className | Option 器类名                     | string           | -      | 1.0.0 |
| disabled  | 是否禁用                          | boolean          | false  | 1.0.0 |
| title     | 选中该 Option 后，Select 的 title | string           | -      | 1.0.0 |
| value     | 默认根据此属性值进行筛选          | string \| number | -      | 1.0.0 |

### AvailableVirtualListProps

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| height | 可视区域高度 | string \| number | 300 | 1.6.29 |
| threshold | 启用虚拟滚动的元素数量的阈值，使用' null '或数据小于阈值不启用虚拟滚动 | number | 100 | 1.6.29 |

### InputInstance

| 参数  | 说明     | 类型 | 版本   |
| ----- | -------- | ---- | ------ |
| blur  | 取消焦点 | -    | 1.7.22 |
| focus | 获取焦点 | -    | 1.7.22 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-select-dropdown-color-background | --kd-g-color-background | #fff |
|  | --kd-c-select-item-color-background-disabled | - | #fff |
|  | --kd-c-select-color-background | - | #f5f5f5 |
|  | --kd-c-select-color-background-selected | --kd-g-color-theme-3 | rgb(227, 238, 255) |
|  | --kd-c-select-color-border | --kd-g-color-input | #999 |
|  | --kd-c-select-color-border-foucs | --kd-g-color-theme | #5582f3 |
|  | --kd-c-select-color-border-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-select-border-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-select-placeholder-color-text | - | #b2b2b2 |
|  | --kd-c-select-item-color-text-selected | --kd-g-color-theme | #5582f3 |
|  | --kd-c-select-footer-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-select-footer-color-text-selected | - | #0e5fd8 |
|  | --kd-c-select-item-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-select-color-background-disabled | - | #f5f5f5 |
|  | --kd-c-select-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-select-arrow-icon-color-text-disabled | - | #b2b2b2 |
|  | --kd-c-select-single-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-select-icon-clear-color-text | - | #666 |
|  | --kd-c-select-icon-clear-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-select-color-error | --kd-g-color-error | #fb2323 |
| font | --kd-c-select-dropdown-font-size | - | 12px |
|  | --kd-c-select-font-size-large | - | 16px |
|  | --kd-c-select-font-size-middle | - | 14px |
|  | --kd-c-select-font-size-small | - | 12px |
| line-height | --kd-c-select-dropdown-line-height | - | 22px |
|  | --kd-c-select-line-height-large | - | 28px |
|  | --kd-c-select-line-height-middle | - | 22px |
|  | --kd-c-select-line-height-small | - | 14px |
| radius | --kd-c-select-radius-border | --kd-g-radius-border | 2px |
|  | --kd-c-select-bordered-radius-border | - | 2px |
| sizing | --kd-c-select-item-sizing-height | - | 22px |
|  | --kd-c-select-sizing-height-large | - | 36px |
|  | --kd-c-select-sizing-height-middle | - | 30px |
|  | --kd-c-select-sizing-height-small | - | 24px |
|  | --kd-c-select-item-sizing-max-width | - | - |
| spacing | --kd-c-select-bordered-spacing-padding-left | - | 8px |
|  | --kd-c-select-wrapper-spacing-padding | - | 1px 28px 1px 0 |
|  | --kd-c-select-dropdown-spacing-padding-vertical | - | 8px |
| z-index | --kd-c-select-z-index | --kd-g-z-index-popper | 1050 |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本使用
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }
  const { Option } = Select

  const handleChange = (value) => {
    console.log(value)
  }
  const handleSelect = (value) => {
    console.log(value)
  }
  return (
    <div style={{ width: '300px' }}>
      <Select placeholder="请输入名称" style={style} onChange={handleChange} onSelect={handleSelect}>
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
      </Select>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### borderType\n
---
order: 9
title: 边框类型
---

我们提供带下边框、全边框和无边框三种边框类型的输入框，配置属性 borderType 即可在这三种类型间切换。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const style = {
    width: 230,
    marginRight: 20
  }
  return (
    <>
      <Select style={style} placeholder="默认边框">
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
      </Select>
      <Select borderType="bordered" style={style} placeholder="有边框">
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
        <Option value="lemon">柠檬</Option>
      </Select>
      <Select borderType="none" style={style} placeholder="无边框">
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
        <Option value="lemon">柠檬</Option>
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### clear\n
---
order: 7
title: 可清除
---

可清除已选数据。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const style = {
    width: 230,
  }
  return (
    <>
      <Select allowClear borderType="bordered" style={style}>
        <Option value="apple">
          <span style={{ color: '#f00' }}>苹果</span>
        </Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
      </Select>
      <br />
      <br />
      <Select allowClear mode="multiple" borderType="bordered" style={style} optionFilterProp="children">
        <Option value="apple">
          <span style={{ color: '#f00' }}>苹果</span>
        </Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
        <Option value="lemon">柠檬</Option>
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### count\n
---
order: 6
title: 限制多选tag
---

最多显示多少个 tag。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const style = {
    width: 230,
  }
  return (
    <>
      <Select mode="multiple" borderType="bordered" style={style} maxTagCount={3} optionFilterProp="children">
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
        <Option value="lemon">柠檬</Option>
        <Option value="watermelon">西瓜</Option>
        <Option value="strawberry">草莓</Option>
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
order: 8
title: 禁用
---

禁用状态

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const style = {
    width: 230,
  }
  return (
    <>
      <Select borderType="bordered" style={style} value="apple" disabled>
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
      </Select>
      <br />
      <br />
      <Select disabled mode="multiple" defaultValue={['apple', 'grape']} borderType="bordered" style={style}>
        <Option value="apple">苹果</Option>
        <Option value="orange">橘子</Option>
        <Option value="grape">葡萄</Option>
        <Option value="lemon">柠檬</Option>
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### expand\n
---
order: 5
title: 拓展使用
---

使用 `dropdownRender` 对下拉菜单进行自由扩展。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select, Input } from '@kdcloudjs/kdesign'

let index = 0
const style = {
  width: 230,
}

const Demo: React.FC = () => {
  const [items, setItems] = React.useState<Array<string>>(['apple', 'orange', 'grape'])
  const [name, setName] = React.useState<string>('')

  const handleChange = (e) => {
    setName(e.target.value)
  }
  const handleAddItem = () => {
    setItems([...items,name || `New item ${index++}`])
    setName('')
  }

  return (
    <>
        <Select
          placeholder="请输入名称"
          style={style}
          dropdownRender={(menu) => (
            <div>
              {menu}
              <div style={{ margin: '4px 0', borderTop: '1px solid #e5e5e5' }} />
              <div style={{ display: 'flex', flexWrap: 'nowrap', padding: 8 }}>
                <Input style={{ flex: 'auto' }} borderType="bordered" onChange={handleChange} />
                <a
                  style={{ flex: 'none', padding: '8px', display: 'block', cursor: 'pointer' }}
                  onClick={handleAddItem}>
                  Add item
                </a>
              </div>
            </div>
          )}>
          {items.map((item) => {
            return (
              <Option key={item} value={item}>
                {item}
              </Option>
            )
          })}
        </Select>
      </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### multiple\n
---
order: 1
title: 多选
---

多选，从已有条目中选择。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const options = [
    {
      children: '苹果',
      value: 'apple',
    },
    {
      children: '橘子',
      value: 'orange',
    },
    {
      children: '葡萄',
      value: 'grape',
    },
    {
      children: '柠檬',
      value: 'lemon',
    },
    {
      children: '西瓜',
      value: 'watermelon',
    },
    {
      children: '草莓',
      value: 'strawberry',
    },
    {
      children: '香蕉',
      value: 'banana',
    },
    {
      children: '哈密瓜',
      value: 'cantaloupe',
    },
    {
      children: '菠萝',
      value: 'pineapple',
    },
    {
      children: '蓝莓',
      value: 'blueberry',
    },
  ]
  const handleChange = (value) => {
    console.log(value)
  }
  const style = {
    width: 230,
  }

  return (
    <>
      <Select
        placeholder="请输入名称"
        mode="multiple"
        defaultValue={['apple', 'strawberry']}
        style={style}
        borderType="bordered"
        optionFilterProp="children"
        onChange={handleChange}>
        {options.map((item) => {
          return (
            <Option value={item.value} key={item.value}>
              {item.children}
            </Option>
          )
        })}
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### options\n
---
order: 10
title: 配置选项内容
---

数据化配置选项内容。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const style = {
    width: 230,
    marginBottom: 20
  }
  const options = [
    { label: <div />, value: 'apple' },
    {
      label: (
        <div>
          <Icon type="close" />
        </div>
      ),
      value: 'orange',
    },
    { label: '梨', value: 'pear' },
  ]
  const handleChange = (value) => {
    console.log(value)
  }
  return (
    <>
      <Select
        mode="multiple"
        borderType="bordered"
        defaultValue={['orange']}
        style={style}
        onChange={handleChange}
        options={options}
      />
      <br />
      <Select borderType="bordered" defaultValue="orange" style={style} onChange={handleChange} options={options} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### search\n
---
order: 3
title: 筛选选择
---

支持选项筛选

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const options = [
    {
      children: '苹果',
      value: 'apple',
    },
    {
      children: '橘子',
      value: 'orange',
    },
    {
      children: '葡萄',
      value: 'grape',
    },
    {
      children: '葡萄柚',
      value: 'grapefruit',
    },
  ]
  const style = {
    width: 230,
  }
  return (
    <>
      <Select showSearch style={style} optionFilterProp="children">
        {options.map((item) => {
          return (
            <Option value={item.value} key={item.value}>
              {item.children}
            </Option>
          )
        })}
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
order: 4
title: 三种大小
---

三种大小的选择框，当 size 分别为 large 和 small 时，输入框高度为 36px 和 24px ，默认高度为 30px。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select, Radio } from '@kdcloudjs/kdesign'
import type { SelectSize } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const [size, setSize] = React.useState<SelectSize | 'middle'>('middle')
  const handleSizeChange = (e) => {
    setSize(e.target.value)
  }
  const style = {
    width: 230,
  }
  return (
    <>
      <Radio.Group value={size} onChange={handleSizeChange}>
        <Radio.Button value="large">Large</Radio.Button>
        <Radio.Button value="middle">Default</Radio.Button>
        <Radio.Button value="small">Small</Radio.Button>
      </Radio.Group>
      <br />
      <Select mode="multiple" placeholder="请选择" borderType="bordered" size={size} style={style} optionFilterProp="children">
        <Option value="apple">苹果</Option>
        <Option value="lemon">柠檬</Option>
        <Option value="watermelon">西瓜</Option>
        <Option value="strawberry">草莓</Option>
      </Select>
      <br />
      <br />
      <Select borderType="bordered" placeholder="请输入名称" size={size} style={style} optionFilterProp="children">
        <Option value="apple">苹果</Option>
        <Option value="lemon">柠檬</Option>
        <Option value="watermelon">西瓜</Option>
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### tagRender\n
---
order: 10
title: 自定义选择标签
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select, Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const options = [
    {
      value: 'gold',
    },
    {
      value: 'lime',
    },
    {
      value: 'green',
    },
    {
      value: 'cyan',
    },
  ]
  const style = {
    width: 230,
  }

  const tagRender = (props) => {
    const { onClose, value, label, disabled, size } = props
    return (
      <Tag
        type="edit"
        closable
        disabled={disabled}
        style={{ background: value }}
        size={size}
        onClose={(e) => onClose(e, value)}>
        {label}
      </Tag>
    )
  }

  return (
    <>
      <Select
        placeholder="请输入名称"
        mode="multiple"
        defaultValue={['gold', 'lime']}
        style={style}
        borderType="bordered"
        tagRender={tagRender}>
        {options.map((item) => {
          return (
            <Option value={item.value} key={item.value}>
              {item.value}
            </Option>
          )
        })}
      </Select>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### virtual\n
---
order: 11
title: 大数据
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Select } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const { Option } = Select
  const style = {
    width: 230,
  }

  const options = new Array(1000).fill(null).map((value, index) => `Item ${index}`)

  return (
    <Select placeholder="请输入名称" style={style} showSearch borderType="bordered" virtualListProps={{ height: 200 }}>
      {options.map((item) => {
        return (
          <Option label={item} value={item} key={item}>
            {item}
          </Option>
        )
      })}
    </Select>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# signature
---
category: Components
type: 表单
title: Signature
subtitle: 手写签名
---

手写签名是一种用户可通过鼠标/触控设备完成签名的组件

## 使用场景

**在以下情况下使用手写签名组件**
需要手写签署名字时。

**在以下情况下请勿使用手写签名**
需要输入姓名时，请改用[输入框](https://react.kingdee.design/components/input)。

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| backgroundColor | jpeg 格式下的背景色 | string | #FFFFFF | - | 1.7.60 |
| canFullScreen | 弹窗能否全屏,默认为 true | boolean | true | - | 1.7.60 |
| containerWidth | 宽度 | number | 460 | - | 1.7.60 |
| containerHeight | 高度 | number | 340 | - | 1.7.60 |
| dataUrlType | 生成图片的类型 | string | png | `png` `jpeg` `svg` | 1.7.60 |
| getContainer | 指定 Modal 挂载的 HTML 节点 | `() => HTMLElement | Selectors | null | document.body` | - | - | 1.7.60 |
| modal | 是否在裁切框的下方显示半透明的黑色遮罩 | boolean | true | - | 1.7.60 |
| penColor | 签字笔的颜色 | string | black | - | 1.7.60 |
| preview | 预览参数，为 false 时禁用 | boolean | true | - | 1.7.60 |
| title | 标题 | ReactNode | - | - | 1.7.60 |
| getSignatureData | 获取签名的 base64 格式数据 | (dataUrl) => void | - | - | 1.7.60 |
| resizable | 是否可以拖拽调整弹出框大小 | boolean | false | - | 1.8.16 |
| onClose | 关闭弹窗回调 | () => void | - | - | 1.7.60 |
| onClear | 清除 | () => void | - | - | 1.7.60 |
| onEnd | 结束书写 | () => void | - | - | 1.7.60 |
| onStart | 开始书写 | () => void | - | - | 1.7.60 |
| redo | 恢复 | () => void | - | - | 1.7.60 |
| undo | 撤销 | () => void | - | - | 1.7.60 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-signature-color-text | - | #999999 |
|  | --kd-c-signature-bg-color | - | #fafafa |
|  | --kd-c-signature-border-color-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-signature-border-color-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-signature-border-color-disabled | --kd-g-color-border-disabled | #ccc |
|  | --kd-c-signature-bg-color-hover | --kd-g-color-theme-1 | rgb(242, 248, 255) |
|  | --kd-c-signature-drawing-board-bg-color | - | #fafafa |
|  | --kd-c-signature-board-tip-color | - | #b2b2b2 |
| font | --kd-c-signature-font-size | - | 12px |
| motion | --kd-c-signature-motion-duration | --kd-g-duration | 0.3s |
| radius | --kd-c-signature-border-radius | --kd-g-radius-border | 2px |
\n## 示例\n
\n### backgroundColor\n
---
title: jpeg格式背景色
order: 5
---

png 和 svg 格式是透明的，jpeg 格式可以设置背景色，默认为白色。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [penColor] = React.useState<string>('black')

  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('clear')
  }
  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Signature onClear={handleClear} dataUrlType="jpeg" backgroundColor="#5582f3" penColor={penColor}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const getPng: ISignatureProps['getSignatureData'] = (data: string) => {
    console.log('getPng===>', data)
  }
  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('执行清空')
  }

  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Signature getSignatureData={getPng} onClear={handleClear}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### callback\n
---
title: 开始与结束书写的监听回调
order: 6
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('执行清空')
  }
  const handleOnStart: ISignatureProps['onStart'] = () => {
    console.log('开始书写')
  }
  const handleOnEnd: ISignatureProps['onEnd'] = () => {
    console.log('结束书写')
  }
  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Signature onStart={handleOnStart} onEnd={handleOnEnd} onClear={handleClear}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### dataType\n
---
title: 导出类型
order: 2
---

手写签名默认生成 png 类型的 base64，可配置`dataUrlType`生成 jpeg、svg 类型的 base64。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature, Radio } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [dataUrlType, setDataUrlType] = React.useState<string>('png')
  const getSignatureData: ISignatureProps['getSignatureData'] = (dataUrl: string) => {
    console.log('dataUrl===>', dataUrlType, dataUrl)
  }
  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('执行清空')
  }
  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Radio.Group
        onChange={(e) => {
          setDataUrlType(e.target.value)
        }}
        defaultValue={dataUrlType}>
        <Radio value={'png'}>png</Radio>
        <Radio value={'jpeg'}>jpeg</Radio>
        <Radio value={'svg'}>svg</Radio>
      </Radio.Group>
      <Signature getSignatureData={getSignatureData} dataUrlType={dataUrlType} onClear={handleClear}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
title: 禁用
order: 7
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature, Switch } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [disabled, setDisabled] = React.useState<boolean>(true)
  const onChange: ISignatureProps['onChange'] = (checked:boolean) => {
    setDisabled(!checked)
  }
  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Switch checkedChildren="启用" unCheckedChildren="禁用" onChange={onChange} />
      <Signature disabled={disabled}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### fullscreen\n
---
title: 书写板放大
order: 3
---

点击 modal 弹窗的右上角放大 icon，可一键放大

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('执行清空')
  }
  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Signature canFullScreen onClear={handleClear}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### operation\n
---
title: 撤销、恢复
order: 1
---

撤销、恢复功能可根据需要进行配置。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const getSignatureData: ISignatureProps['getSignatureData'] = (dataUrl: string) => {
    console.log('dataUrl===>', dataUrl)
  }
  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('执行清空')
  }
  const undo: ISignatureProps['undo'] = () => {
    console.log('undo')
  }
  const redo: ISignatureProps['redo'] = () => {
    console.log('redo')
  }
  return (
    <div style={{ width: '230px', height: '72px' }}>
      <Signature getSignatureData={getSignatureData} redo={redo} undo={undo} onClear={handleClear}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### penColor\n
---
title: 替换签字笔颜色
order: 4
---

撤销、恢复和清除工具可根据需要进行配置。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Signature, Radio } from '@kdcloudjs/kdesign'
import type { ISignatureProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [penColor ,setPenColor] = React.useState<string>('black')

  const handleClear: ISignatureProps['onClear'] = () => {
    console.log('执行清空')
  }
  return (
    <div style={{ width: '250px', height: '72px' }}>
      <Radio.Group
        onChange={(e) => {
          setPenColor(e.target.value)
        }}
        defaultValue={penColor}>
        <Radio value={'black'}>black</Radio>
        <Radio value={'#5582f3'}>#5582f3</Radio>
        <Radio value={'rgb(256,0,0)'}>rgb(256,0,0)</Radio>
      </Radio.Group>
      <Signature style={{width: '230px', height: '72px'}} onClear={handleClear} penColor={penColor}></Signature>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# slider
---
category: Components
type: 表单
title: Slider
subtitle: 滑动输入
---

滑动条是一种允许用户从一系列值中进行选择的滑动型输入器
## 使用场景

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| defaultValue | 设置初始取值。当 `range` 为 false 时，使用 number，否则用 \[number, number] | number \| \[number, number] | 0 \| \[0, 0] |  | 1.0.0 |
| disabled | 值为 true 时，滑块为禁用状态 | boolean | false |  | 1.0.0 |
| dots | 是否只能拖拽到刻度上 | boolean | false |  | 1.0.0 |
| getPopupContainer | Tooltip 渲染父节点，默认渲染到 body 上 | (triggerNode) => HTMLElement | () => document.body |  | 1.6.12 |
| included | `marks` 不为空对象时有效，值为 true 时表示值为包含关系，false 表示并列 | boolean | true |  | 1.0.0 |
| marks | 刻度标记，key 的类型必须为 `number` 且取值在闭区间 \[min, max] 内，每个标签可以单独设置样式 | object | { number: ReactNode } or { number: { style: CSSProperties, label: ReactNode } } |  | 1.0.0 |
| max | 最大值 | number | 100 |  | 1.0.0 |
| min | 最小值 | number | 0 |  | 1.0.0 |
| range | 双滑块模式 | boolean \| [range](#range) | false |  | 1.0.0 |
| reverse | 反向坐标轴 | boolean | false |  | 1.0.0 |
| step | 步长，取值必须大于 0，并且可被 (max - min) 整除。当 `marks` 不为空对1.0.0象时，可以设置 `step` 为 null，此时 Slider 的可选值仅有 marks 标出来的部分 | number \| null | 1 |  | 1.0.0 |
| tipFormatter | Slider 会把当前值传给 `tipFormatter`，并在 Tooltip 中显示 `tipFormatter` 的返回值，若为 null，则隐藏 Tooltip | value => ReactNode \| null | IDENTITY |  | 1.0.0 |
| tooltipPlacement | 设置 Tooltip 展示位置。参考 [Tooltip](/components/tooltip/) | string | - |  | 1.0.0 |
| tooltipVisible | 值为 true 时，Tooltip 将会始终显示；否则始终不显示，哪怕在拖拽及移入时 | boolean | - |  | 1.0.0 |
| value | 设置当前取值。当 `range` 为 false 时，使用 number，否则用 \[number, number] | number \| \[number, number] | - |  | 1.0.0 |
| vertical | 值为 true 时，Slider 为垂直方向 | boolean | false |  | 1.0.0 |
| onAfterChange | 与 `onmouseup` 触发时机一致，把当前值作为参数传入 | (value) => void | - |  | 1.0.0 |
| onChange | 当 Slider 的值发生改变时，会触发 onChange 事件，并把改变后的值作为参数传入 | (value) => void | - |  | 1.0.0 |

## 方法

| 名称 | 描述 | 版本 |
| --- | --- | --- |
| blur() | 移除焦点 | 1.0.0 |
| focus() | 获取焦点 | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-slider-trail-color-background | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-slider-track-color-background | --kd-g-color-theme | #5582f3 |
|  | --kd-c-slider-track-color-background-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-slider-track-color-background-hover | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-slider-handle-color-border | --kd-g-color-theme | #5582f3 |
|  | --kd-c-slider-handle-color-border-hover | --kd-g-color-theme-5 | rgb(135, 173, 255) |
|  | --kd-c-slider-handle-color-border-hover | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-slider-dot-color-border | --kd-g-color-theme | #5582f3 |
|  | --kd-c-slider-dot-color-border-actived | --kd-g-color-theme | #5582f3 |
|  | --kd-c-slider-dot-color-border-actived | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-slider-mark-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-slider-mark-color-text-actived | --kd-g-color-text-primary-2 | rgba(255, 255, 255, 1) |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const handleChange = (v) => {
    console.log(v, 'hancdfas')
  }
  return (
    <>
      <Slider className="slider-container" defaultValue={30} onAfterChange={handleChange}/>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-container {
  width: 800px;
}
```
\n### disabled\n
---
title: 不可用
order: 1
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <Slider className="slider-disabled-container" disabled defaultValue={30}/>
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-disabled-container {
  width: 800px;
  margin-bottom: 40px !important;
}
```\n### marks\n
---
title: 滑块标记
order: 4
---

通过 `marks` 属性设置滑块的刻度

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const tmpMarks = {
    0: '0',
    10: '10',
    20: '20',
    100: {
      style: {
        color: '#f50',
      },
      label: <strong>100</strong>,
    },
  };

  return <Slider className="slider-marks-container" marks={tmpMarks} defaultValue={30}/>
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-marks-container {
  width: 800px;
}
```\n### reverse\n
---
title: 反向滑块
order: 2
---

通过 `reverse` 属性将滑块反转

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <Slider className="slider-reverse-container" reverse defaultValue={30}/>
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-reverse-container {
  width: 800px;
  margin-bottom: 40px !important;
}
```\n### stepper\n
---
title: 结合步进器使用
order: 5
---

滑块与步进器的值保持同步

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider, Stepper } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const [val, setVal] = React.useState<number>(5)
  const handleChange = (e) => {
    setVal(+e.target.value)
  }
  const handleSliderChange = (v) => {
    setVal(v)
  }
  return (
    <>
      <Slider className="slider-tooltip-container" tooltipVisible={false} value={val} min={0} max={10} onChange={(v) => handleSliderChange(v)}/>

      <Stepper className="slider-inputnumber" placeholder="基本使用" borderType="bordered" value={val} onChange={(e) => handleChange(e)} min={0} max={10}/>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-tooltip-container {
  width: 800px;
}
.demo-component .slider-tooltip-container:first-child{
  margin-bottom: 80px !important;
}
.demo-component .slider-inputnumber {
  width: 250px;
}
```
\n### tooltip\n
---
title: 滑块提示
order: 4
---

通过 `tooltipVisible` 属性设置tooltip的常显和常藏

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Slider className="slider-tooltip-container" tooltipVisible={false} defaultValue={30}/>

      <Slider className="slider-tooltip-container" tooltipVisible={true} defaultValue={30}/>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-tooltip-container {
  width: 800px;
}
.demo-component .slider-tooltip-container:first-child{
  margin-bottom: 80px !important;
}
```\n### vertical\n
---
title: 垂直滑块
order: 3
---

通过 `vertical` 属性调整滑块的水平，竖直方向

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Slider } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return <Slider className="slider-vertical-container" vertical defaultValue={30}/>
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.demo-component .slider-vertical-container {
  height: 300px;
  margin-bottom: 40px !important;
}
```# space
---
category: Components
type: 布局
subtitle: 间距
title: Space
order: 3
---

可以设置组件之间的间距的容器。

## 使用场景

当一组组件之间需要有统一的间距时

## API

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| align | 垂直对齐方式 | `start` \| `end` \|`center` \|`baseline` | `center` | 1.0.0 |
| direction | 组件之间的排列方向 | `vertical` \| `horizontal` | `horizontal` | 1.0.0 |
| size | 间距大小 | [Size](#Size) \| [Size\[\]](#Size) | `small` | 1.0.0 |
| split | 拆分符号 | ReactNode | - | 1.0.0 |
| wrap | 是否自动换行，当 `direction` 的值为 `horizontal` 时有效 | boolean | false | 1.0.0 |

### Size

`'small' | 'middle' | 'large' | number`
\n## 示例\n
\n### align\n
---
order: 3
title: 垂直对齐
---

设置组件之间的垂直对齐方式。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Space, Button, Radio, Card } from '@kdcloudjs/kdesign'
import type { ISpaceProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const blockStyle:ISpaceProps['style'] = {
    marginTop: 10,
    padding: 20,
    background: 'rgba(0, 0, 0, .04)',
  }

  const [align, setAlign] = React.useState<ISpaceProps['align'] | 'start'>('start')

  return (
    <>
      <Radio.Group value={align} onChange={(e) => setAlign(e.target.value)}>
        <Radio value="start">start</Radio>
        <Radio value="center">center</Radio>
        <Radio value="end">end</Radio>
        <Radio value="baseline">baseline</Radio>
      </Radio.Group>
      <div style={blockStyle}>
        <Space align={align}>
          {align}
          <Button type="primary">Primary</Button>
          <Card title="Card" style={{ width: 120 }}>
            <p>Card content</p>
            <p>Card content</p>
          </Card>
        </Space>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
order: 0
title: 基本用法
---

组件之间的水平间距。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Space, Button, Upload, Popconfirm, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Space style={{ width: 440 }}>
      <>Kingdee</>
      Space
      <Button type="primary">Button</Button>
      <Upload>
        <Button>
          <Icon type="upload" /> Click to Upload
        </Button>
      </Upload>
      <Popconfirm title="Are you sure delete this task?" okText="Yes" cancelText="No">
        <Button>Confirm</Button>
      </Popconfirm>
      <div>KDesign</div>
    </Space>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
order: 2
title: 间距大小
---

间距预设`small`, `middle`, `large`三种大小或者自定义数值，默认值为`small`。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Space, Button, Radio, Slider } from '@kdcloudjs/kdesign'
import type { ISpaceProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [size, setSize] = React.useState<ISpaceProps['size']>('small');
  type reverseSize = 8 | 16 | 24;
  type Size = 'small' | 'middle' | 'large';

  const reverseSize = {
    8: 'small',
    16: 'middle',
    24: 'large',
  } as const;
  const mapSize = {
    small: 8,
    middle: 16,
    large: 24,
  } as const;
  const isSize = (value: unknown): value is Size => {
    return value === 'small' || value === 'middle' || value === 'large';
  };

  const getSize = (size: ISpaceProps['size']): number | undefined => {
    if (size !== undefined && isSize(size)) {
      return mapSize[size];
    }
    return undefined;
  };

  const isReverseSize = (value: unknown): value is reverseSize => {
    return value === 8 || value === 16 || value === 24;
  };

  const getReverseSize = (size: ISpaceProps['size']) => {
    if (size !== undefined && isReverseSize(size)) {
      return reverseSize[size];
    }
    return undefined;
  };

  return (
    <div style={{ width: '500px' }}>
      <Radio.Group
        value={getReverseSize(size) || size}
        onChange={(e) => setSize(e.target.value as ISpaceProps['size'])}
      >
        <Radio value="small">Small</Radio>
        <Radio value="middle">Middle</Radio>
        <Radio value="large">Large</Radio>
      </Radio.Group>
      <br />
      <Space size={size}>
        <Button type="primary">Primary</Button>
        <Button>Default</Button>
        <Button type="ghost">Ghost</Button>
        <Button type="text">Link</Button>
      </Space>
      <br />
      <Slider
        className="slider-container"
        value={getSize(size)}
        onChange={(value) => setSize(value as ISpaceProps['size'])}
      />
    </div>
  );
};

ReactDOM.render(<Demo />, mountNode)
```\n### split\n
---
order: 5
title: 分隔符
---

通过`split`属性设置组件之间分隔符。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Space } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Space split={<span>|</span>} style={{ width: '200px' }}>
      <a href="true" onClick={e => e.preventDefault()}>Link</a>
      <a href="true" onClick={e => e.preventDefault()}>Link</a>
      <a href="true" onClick={e => e.preventDefault()}>Link</a>
    </Space>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### vertical\n
---
order: 1
title: 垂直间距
---

组件之间垂直间距。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Space, Card } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Space direction="vertical" style={{ width: '400px' }}>
      <Card title="Card" style={{ width: 300 }}>
        <p>Card content</p>
        <p>Card content</p>
      </Card>
      <Card title="Card" style={{ width: 300 }}>
        <p>Card content</p>
        <p>Card content</p>
      </Card>
    </Space>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### wrap\n
---
order: 4
title: 自动换行
---

添加`wrap`属性实现自动换行。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Space, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Space size={[8, 16]} wrap style={{ width: '400px' }}>
      {new Array(20).fill(null).map((_, index) => (
        <Button key={index}>Button</Button>
      ))}
    </Space>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# spin
---
category: Components
type: 反馈
title: Spin
order: 3
subtitle: 加载中
---
## 使用场景
页面局部处于等待异步数据或正在渲染过程时，合适的加载动效会有效缓解用户的焦虑。
未知进度加载 / 加载时间少于2s
## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| indicator | 加载指示符 | ReactNode | --- | --- | 1.0.0 |
| spinning | 是否为加载中状态 | boolean | true | --- | 1.0.0 |
| tip | 当作为包裹元素时，可以自定义描述文案 | string | --- | --- | 1.0.0 |
| type | 加载中类型 | string | `page` | `page` `container` `component` | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-spin-dot-color-backgroung-first | --kd-g-color-logo-1 | #2486ee |
|  | --kd-c-spin-dot-color-backgroung-second | --kd-g-color-logo-2 | #02ccfe |
|  | --kd-c-spin-dot-color-backgroung-third | --kd-g-color-logo-3 | #05c8c7 |
|  | --kd-c-spin-dot-color-backgroung-fourth | --kd-g-color-logo-4 | #a06eff |
|  | --kd-c-spin-component-dot-color-border | - | #ebebeb |
|  | --kd-c-spin-component-dot-item-color-border | --kd-g-color-theme | #5582f3 |
| sizing | --kd-c-spin-page-dot-item-sizing-square | - | 16px |
|  | --kd-c-spin-page-dot-spin-sizing-square | - | 48px |
|  | --kd-c-spin-dot-container-sizing-square | - | 5px |
|  | --kd-c-spin-dot-component-sizing-square | - | 24px |
|  | --kd-c-spin-dot-component-sizing-border | - | 2px |
| spacing | --kd-c-spin-page-dot-spin-spacing-padding | - | 4px |
\n## 示例\n
\n### basic\n
---
title: 页面加载
order: 0
---

页面加载中时使用的加载中样式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Spin } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Spin />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### children\n
---
title: 内容内嵌
order: 4
---

直接将内容内嵌到 `Spin` 中

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Spin, Switch } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [loading, setLoading] = React.useState<boolean>(true)

  function toggleLoading(checked) {
    setLoading(checked)
  }

  return (
    <>
      <Spin type="page" spinning={loading}>
        <div
          style={{
            width: '400px',
            height: '200px',
            fontSize: '30px',
            backgroundColor: '#e6f7ff',
            color: '#ccc',
            textAlign: 'center',
            lineHeight: '200px',
          }}>
          KDesign
        </div>
      </Spin>
      <Switch checked={loading} onChange={toggleLoading} style={{ marginTop: '10px' }}></Switch>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### component\n
---
title: 基础控件加载
order: 3
---

基础控件加载时使用样式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Spin } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Spin type="component" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### container\n
---
title: 容器加载
order: 2
---

容器（卡片/面板）加载时使用样式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Spin } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Spin type="container" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom\n
---
title: 自定义指示符
order: 5
---

通过设置 `indicator` 使用自定义的加载动画

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Spin, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const customIndicator = <Icon type="loadding" spin />

  return (
    <>
      <Spin type="component" indicator={customIndicator} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# split-panel
---
category: Components
type: 展示
order: 8
title: SplitPanel
subtitle: 分割容器
---

分割容器是一种分割页面内容的容器。
## 何时使用

需要快速查看页面内容中的对比信息或关联信息时。

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| canFold | 折叠功能是否启用 | boolean | true | 1.0.0 |
| defaultSplit | 面板默认分割比例，可以是0-1代表百分比，也可以传数字`10`或`10px`则代表具体的像素值 | number\|string | 0.5 | 1.0.0 |
| disabled | 是否禁用分割线拖拽 | boolean | false | 1.0.0 |
| firstSlot | 分割面板第一个容器的内容，在`horizontal`模式下为left区域，在`vertical`模式下为top区域 | React.ReactNode |  | 1.0.0 |
| lineStyle | 自定义分割线样式 | ((mode: 'horzontal'\|'vertical') => React.CSSProperties)\|React.CSSProperties |  | 1.0.0 |
| mode | 分割模式，可选为水平模式`horizontal`或垂直模式`vertical` | string | `horizontal` | 1.0.0 |
| min | 最小阈值（即第一个面板的最小宽度），同`defaultSplit`，传0-1代表百分比，传数字`10`或`10px`则代表具体的像素值  | number\|string | 0 | 1.0.0 |
| max | 最大阈值（即第二个面板的最小宽度），同`defaultSplit`，传0-1代表百分比，传数字`10`或`10px`则代表具体的像素值 |  number\|string | 0 | 1.0.0 |
| secondSlot | 分割面板第二个容器的内容，在`horizontal`模式下为right区域，在`vertical`模式下为bottom区域 | React.ReactNode |  | 1.0.0 |
| onFold | 分割线中的折叠icon点击的事件回调，其中`direction`为折叠方向（top\|bottom\|left\|right） | (e: React.MouseEvent, direction: FoldDirection) => void |  | 1.0.0 |
| onMoving | 分割线在拖拽中的事件回调 | (e: MouseEvent) => void |  | 1.0.0 |
| onMoveStart | 分割线在开始拖拽时的事件回调 | (e: React.MouseEvent) => void |  | 1.0.0 |
| onMoveEnd | 分割线在拖拽结束时的事件回调| (e: MouseEvent) => void |  | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-split-panel-color-border | - | #d9d9d9 |
|  | --kd-c-split-panel-arrow-color-background | - | #999 |
|  | --kd-c-split-panel-arrow-color-background-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-split-panel-line-color-background | - | #d9d9d9 |
| radius | --kd-c-split-panel-arrow-radius-border-vertical | - | 8px |
|  | --kd-c-split-panel-arrow-radius-border-horizontal | - | 8px |
| sizing | --kd-c-split-panel-wrapper-sizing-border | - | 1px |
|  | --kd-c-split-panel-line-sizing-border | - | 1px |
|  | --kd-c-split-panel-arrow-sizing-border | - | 1px |
|  | --kd-c-split-panel-arrow-sizing-width-vertical | - | 16px |
|  | --kd-c-split-panel-arrow-sizing-height-vertical | - | 16px |
|  | --kd-c-split-panel-arrow-sizing-width-horizontal | - | 16px |
|  | --kd-c-split-panel-arrow-sizing-height-horizontal | - | 16px |
\n## 示例\n
\n### basic\n
---
title: 基本用法
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { SplitPanel } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function First() {
    return <div>first panel</div>
  }
  function Second() {
    return <div>second panel</div>
  }
  const onFold = (e, direction) => {
    console.log('onFold', e, direction)
  }
  return (
    <div className="demo-split" style={{ height: '200px', width: '600px' }}>
      <SplitPanel firstSlot={<First />} secondSlot={<Second />} onFold={onFold} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### nest\n
---
title: 嵌套使用
order: 2
---

<br>垂直模式和水平模式可以嵌套使用

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { SplitPanel } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function Top() {
    return <div>top panel</div>
  }
  function Bottom() {
    return <div>bottom panel</div>
  }
  function Left() {
    return <SplitPanel mode="vertical" style={{ border: 'none' }} firstSlot={<Top />} secondSlot={<Bottom />} />
  }
  function Right() {
    return <div>right panel</div>
  }
  return (
    <div className="demo-split" style={{ height: '200px', width: '600px' }}>
      <SplitPanel firstSlot={<Left />} secondSlot={<Right />} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### senior\n
---
title: 高级用法
order: 4
---

<br>通过设置`canFold`隐藏折叠 icon，通过`lineStyle`自定义分割线样式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { SplitPanel } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function First() {
    return <div>first panel</div>
  }
  function Second() {
    return <div>second panel</div>
  }
  const lineStyle = (mode) => {
    if (mode === 'horizontal') {
      return { width: '2px', background: 'transparent', borderLeft: '1px solid #ccc', borderRight: '1px solid #ccc' }
    }
  }
  return (
    <div className="demo-sp lit" style={{ height: '200px', width: '600px' }}>
      <SplitPanel firstSlot={<First />} secondSlot={<Second />} lineStyle={lineStyle} canFold={false} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### threshold\n
---
title: 定义阈值
order: 3
---

<br>可自定义`min`和`max`阈值，min 为第一个面板的最小宽度，max 为第二个面板的最小宽度

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { SplitPanel } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function First() {
    return <div>first panel</div>
  }
  function Second() {
    return <div>second panel</div>
  }
  const onFold = (e, direction) => {
    console.log('onFold', e, direction)
  }
  return (
    <div className="demo-spli t" style={{ height: '200px', width: '600px' }}>
      <SplitPanel firstSlot={<First />} secondSlot={<Second />} min={0.2} max={0.2} onFold={onFold} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### vertical\n
---
title: 上下分割
order: 1
---

<br>通过设置`mode`为`vertical`将分割容器转为上下分割模式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { SplitPanel } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function First() {
    return <div>first panel</div>
  }
  function Second() {
    return <div>second panel</div>
  }
  const onFold = (e, direction) => {
    console.log('onFold', e, direction)
  }
  return (
    <div className="demo-spli t" style={{ height: '200px', width: '600px' }}>
      <SplitPanel mode="vertical" firstSlot={<First />} secondSlot={<Second />} onFold={onFold} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# stepper
---
category: Components
type: 表单
order: 13
title: Stepper
subtitle: 步进器
---

步进器是一种在指定的数值范围内增减步进值的组件。

## 使用场景

- 数值范围较大或无上下限制的情况下

- 需要强化用户键入数字时，可采用嵌入式步进器

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| decimalLength | 小数位数 | number | `-` | `-` | 1.0.0 |
| digitLength | 数字的位数 | number | `-` | `-` | 1.0.0 |
| formatter | 指定输入框展示值的格式 | function(value: string): string | `-` | `-` | 1.0.0 |
| max | 最大值 | number | `-` | `-` | 1.0.0 |
| maxMark | 最大值比较符 | string | `]` | `)` \| `]` | 1.0.0 |
| min | 最小值 | number | `-` | `-` | 1.0.0 |
| minMark | 最小值比较符 | string | `(` | `(` \| `[` | 1.0.0 |
| mustInPrecisionScope | 输入限制在精度范围 | boolean | `true` | `true`\|`false` | 1.0.0 |
| mustInScope | 输入内容是否必须在设定的数字范围内(不在范围内则不允许输入) | boolean | `false` | `true`\|`false` | 1.0.0 |
| onChange | 输入框内容变化时的回调 | (event) => void | `-` | `-` | 1.0.0 |
| showDecimalTailZero | 是否显示小数尾部 0 | boolean | `false` | `true`\|`false` | 1.0.0 |
| step | 步长 | number | `1` | `-` | 1.0.0 |
| stepBtnClassName | 步进按钮样式 | string | `-` | `-` | 1.0.0 |
| symbol | 货币符号 | string | `-` | `-` | 1.0.0 |
| type | 步进器类型 | string | `base` | `embed` `base` | 1.0.0 |
| zeroShow | 为零是否显示 | boolean | `false` | `true` `false` | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-stepper-input-color | --kd-g-color-text-primary | #212121 |
|  | --kd-c-stepper-icon-color | --kd-g-color-text-secondary | #666 |
|  | --kd-c-stepper-icon-color-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-stepper-color-border-strong | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-stepper-embed-icon-color-background | - | transparent |
|  | --kd-c-stepper-icon-color-disabled | --kd-g-color-disabled | #b2b2b2 |
| font | --kd-c-stepper-input-font-size | - | 12px |
| motion | --kd-c-stepper-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-stepper-input-small-sizing-height | - | 20px |
|  | --kd-c-stepper-input-middle-sizing-height | - | 28px |
|  | --kd-c-stepper-input-large-sizing-height | - | 36px |
|  | --kd-c-stepper-padding-left | - | 9px |
|  | --kd-c-stepper-input-padding-left | - | 0px |
|  | --kd-c-stepper-sizing-height | - | 28px |
| spacing | --kd-c-stepper-input-spacing-padding-horizontal | - | 9px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Stepper } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <div style={{ width: '300px' }}>
      <p>基础步进器</p>
      <Stepper placeholder="基本使用" type="base" />
      <br />
      <p>嵌入式步进器</p>
      <Stepper placeholder="基本使用" type="embed" />
      <br />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### mask\n
---
title: 格式化展示
order: 2
---

通过 `formatter` 格式化数字

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Stepper } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Stepper style={inputStyle} placeholder="基本使用" formatter={value => `${value}`.replace(/\B(?=(\d{3})+(?!\d))/g, ',')} />
      <br />
      <Stepper style={inputStyle} placeholder="基本使用" formatter={value => `$ ${value}`} />
      <br />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### step\n
---
title: 配置步长
order: 1
---

配置 `step` 属性设置每次增减的数值

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Stepper } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const inputStyle = { marginBottom: 8, marginRight: 8, width: 230 }
  return (
    <div style={{ width: '300px' }}>
      <Stepper style={inputStyle} step={0.1} placeholder="基本使用" type="base" />
      <br />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# steps
---
category: Components
type: 导航
order: 3
title: Steps
subtitle: 步骤条
---

步骤条是一种显示任务进度或引导用户按照步骤完成任务的组件。

## 使用场景

当需要对复杂的任务进行拆解，按照固定顺序明确步骤

建议流程 2 ～ 5 个以内，且每个流程内容可以在当前页面完成。

如注册引导、初始化

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| canClickCurrentStep | 配置了 onChange 后点击 current 对应的当前步骤项是否可以触发 onChange 事件 | boolean | `false` | `true` `false` | 1.0.0 |
| current | 当前步骤 | number | - | - | 1.0.0 |
| direction | 步骤方向 | string | `horizontal` | `horizontal` `vertical` | 1.0.0 |
| icons | 各状态对应图标 | object {status: reactNode} | - | - | 1.0.0 |
| initial | 起始序号 | number | - | - | 1.0.0 |
| status | 当前步骤状态（Step 有设置时以子元素为准） | string | `process` | `wait`, `process`, `finish`, `error` | 1.0.0 |
| onChange | 步骤改变事件，当有配置该属性时步骤项将可点击，否则不可点击 | (current: number) => void | `false` | `true` `false` | 1.0.0 |

### Steps.Step

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| description | 描述 | ReactNode | - | - | 1.0.0 |
| icon | 图标 | ReactNode | - | - | 1.0.0 |
| icons | 各状态对应图标 | object {status: reactNode} | - | - | 1.0.0 |
| status | 步骤状态 | string | `process` | `wait`, `process`, `finish`, `error` | 1.0.0 |
| stepNumber | 步骤数值 | number | - | - | 1.0.0 |
| title | 标题 | ReactNode | - | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-steps-color-completed | --kd-g-color-success | #1ba854 |
|  | --kd-c-steps-color-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-steps-color-error | --kd-g-color-error | #fb2323 |
|  | --kd-c-steps-color-wait | - | #999 |
|  | --kd-c-steps-color-white | --kd-g-color-white | #fff |
|  | --kd-c-steps-icon-color-background | --kd-g-color-theme | #5582f3 |
| font | --kd-c-steps-font-size | --kd-g-font-size-small | 12px |
| motion | --kd-c-steps-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-steps-icon-sizing-width | - | 28px |
|  | --kd-c-steps-line-sizing-height | - | 1px |
|  | --kd-c-steps-horizontal-description-sizing-height | - | 60px |
|  | --kd-c-steps-vertical-description-sizing-width | - | 200px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Steps, Step } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Steps current={0}>
        <Step title="步骤条节点标题文本，我是比较长的文本" />
        <Step title="标题内容2" />
        <Step title="标题内容3" />
        <Step title="标题内容4" />
      </Steps>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### direction\n
---
title: 垂直模式
order: 1
---

通过配置属性 direction 为 vertical 可将步骤条调整为垂直模式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Steps, Step } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Steps style={{ width: 300, height: 400 }} current={2} status="error" direction="vertical">
        <Step title="Step1" description="hello word hello word hello word hello word hello word hello word" />
        <Step title="Step2" description="hello word" />
        <Step title="Step3" description="hello word" />
        <Step title="Step4" description="hello word" />
      </Steps>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### icons\n
---
title: 配置各个状态的图标
order: 3
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Steps, Step, Icon } from '@kdcloudjs/kdesign'
import type { IStepsProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const icons: IStepsProps['icons'] = {
    process: <Icon type="loadding" spin />,
    wait: <Icon type="wating" />,
    error: <Icon type="close-bold" />,
    finish: <Icon type="right-bold" />,
  }
  return (
    <>
      <Steps style={{ width: 800 }} current={2} status="error" icons={icons}>
        <Step title="Step1" description="hello word hello word hello word hello word hello word hello word" />
        <Step title="Step2" description="hello word" />
        <Step title="Step3" description="hello word" />
        <Step title="Step4" description="hello word" />
      </Steps>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### onChange\n
---
title: 可点击模式
order: 2
---

配置 onChange 回调后各个步骤项将可点击，点击后回传所点击步骤条的步骤索引到回调函数

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Steps, Step } from '@kdcloudjs/kdesign'
import type { IStepsProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
   const [current, setCurrent] = React.useState<IStepsProps['current']>(0)
  return (
    <>
      <Steps style={{ width: 800 }} current={current} onChange={setCurrent}>
        <Step title="Step1" description="hello word hello word hello word hello word hello word hello word" />
        <Step title="Step2" description="hello word" />
        <Step title="Step3" description="hello word" />
        <Step title="Step4" description="hello word" />
      </Steps>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### step-icon\n
---
title: 单独配置某个步骤项的图标
order: 4
---

给 Step 组件配置 icon 属性将可以直接将该项的图标指定为你所需要的，且不再受状态影响

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Steps, Step, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <Steps style={{ width: 800 }} current={2} status="error">
        <Step title="Step1" description="hello word hello word hello word hello word hello word hello word" />
        <Step title="Step2" description="hello word" icon={<Icon type="loadding" spin />} />
        <Step title="Step3" description="hello word" />
        <Step title="Step4" description="hello word" />
      </Steps>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# style
# svg-icon
---
category: Components
type: 基础
order: 0
title: SVGIcon
subtitle: 图标
---

超过 1400+的SVG图标， 按需加载。

## 使用方法

使用图标组件，你需要安装 @kdcloudjs/kdesign-icons 图标组件包：

```bash
yarn add @kdcloudjs/kdesign-icons
```
查找或者copy 图标代码，请访问https://kingdee.design/resource/iconpage
<img src="https://kui.kingdee.com/assets/image/iconpage_demo.png" alt="图片描述" width="200" height="auto">

## API

|  属性	  | 说明        |       类型         |   默认值         | 可选值 | 版本 |
| -------| ------------| ------------------| --------------- | ----- |-----|
| size   | 图标的大小   | string &#124; number|  '1em'         |      |1.0.0|
| fill   | 图标的颜色   | string              | 'currentColor' |      |1.0.0|
| spin   | 是否有旋转动画 | boolean           | false           |      |1.0.0|
| rotate | 图标旋转角度  | number             | 0              |      |1.0.0|

\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InspectionPassed, ShoppingBag, Search,Processing,Load,PieChart,Heart } from '@kdcloudjs/kdesign-icons'

const Demo: React.FC = () => {
  return (
    <div style={{fontSize:'24px'}}>
      <ShoppingBag />
      <Search />
      <InspectionPassed />
      <Processing />
      <Load />
      <PieChart />
      <Heart />
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```\n### fill\n
---
title: 图标颜色
order: 2
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InspectionPassed, ShoppingBag, Search,Processing } from '@kdcloudjs/kdesign-icons'

const Demo: React.FC = () => {
  return (
    <div style={{fontSize:'24px'}}>
      <ShoppingBag fill="#5582f3" />
      <Search fill="#212121" />
      <InspectionPassed fill="red" />
      <Processing fill="rgba(255,141,30,1)" />
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```\n### rotate\n
---
title: 旋转角度
order: 3
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Heart, View } from '@kdcloudjs/kdesign-icons'

const Demo: React.FC = () => {
  return (
    <div style={{ fontSize: '24px' }}>
      <Heart rotate={90} />
      <View rotate={180} />
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```
\n### size\n
---
title: 图标尺寸
order: 1
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { InspectionPassed, ShoppingBag, Search} from '@kdcloudjs/kdesign-icons'

const Demo: React.FC = () => {
  return (
    <div>
      <ShoppingBag size="20" />
      <Search size={20} />
      <InspectionPassed size="2em" />
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```\n### spin\n
---
title: 旋转动画
order: 4
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import {Processing,Load,Loading } from '@kdcloudjs/kdesign-icons'

const Demo: React.FC = () => {
  return (
    <div style={{fontSize:'24px'}}>
      <Processing spin />
      <Load spin />
      <Loading spin />
    </div>
  )
}
ReactDOM.render(<Demo />, mountNode)
```# switch
---
category: Components
type: 表单
order: 14
title: Switch
subtitle: 开关
---

开关是一种用于两种互斥状态之间进行切换的组件。

## 使用场景

需要触发激活或停用某些功能时，例如：“启用”和“不启用”。

## API

| 参数              | 说明                              | 类型                                     | 默认值 | 版本  |
| ----------------- | --------------------------------- | ---------------------------------------- | ------ | ----- |
| className         | Switch 器类名                     | string                                   | -      | 1.0.0 |
| checked           | 指定当前是否选中                  | boolean                                  | false  | 1.0.0 |
| checkedChildren   | 选中时的内容                      | string\|ReactNode                        |        | 1.0.0 |
| defaultChecked    | 初始是否选中                      | boolean                                  | false  | 1.0.0 |
| disabled          | 是否禁用                          | boolean                                  | false  | 1.0.0 |
| loading           | 加载中的开关                      | boolean                                  | false  | 1.0.0 |
| size              | 开关大小，可选值：`large` `small` | string                                   | small  | 1.0.0 |
| unCheckedChildren | 非选中时的内容                    | string\|ReactNode                        |        | 1.0.0 |
| onClick           | 点击时回调函数                    | Function(checked: boolean, event: Event) |        | 1.0.0 |
| onChange          | 变化时回调函数                    | Function(checked: boolean, event: Event) |        | 1.0.0 |

## Design Token

| 分类        | 组件 token                                       | 全局 token             | 默认值             |
| ----------- | ------------------------------------------------ | ---------------------- | ------------------ |
| color       | --kd-c-switch-color-on                           | --kd-g-color-theme-6   | rgb(85, 130, 243)  |
|             | --kd-c-switch-color-off                          | -                      | #B2B2B2            |
|             | --kd-c-switch-color-on-background-disabled       | --kd-g-color-theme-4   | rgb(181, 207, 255) |
|             | --kd-c-switch-color-off-background-disabled      | -                      | #D9D9D9            |
|             | --kd-c-switch-color-loading                      | --kd-g-color-ongoing   | #276ff5            |
|             | --kd-c-switch-color-font                         | --kd-g-color-white     | #fff               |
| font        | --kd-c-switch-small-font-size                    | --kd-g-font-size-small | 12px               |
|             | --kd-c-switch-large-font-size                    | --kd-g-font-size-small | 12px               |
|             | --kd-c-switch-inner-font-size-small              | --kd-g-font-size-small | 12px               |
| line-height | --kd-c-switch-large-line-height                  | -                      | 20px               |
|             | --kd-c-switch-small-line-height                  | -                      | 16px               |
| radius      | --kd-c-switch-small-radius-border                | -                      | 8px                |
| sizing      | --kd-c-switch-small-sizing-height                | -                      | 16px               |
|             | --kd-c-switch-small-sizing-width                 | -                      | 32px               |
|             | --kd-c-switch-large-sizing-height                | -                      | 20px               |
|             | --kd-c-switch-large-sizing-width                 | -                      | 40px               |
|             | --kd-c-switch-large-sizing-border-radius         | -                      | 10px               |
| spacing     | --kd-c-switch-inner-spacing-margin               | -                      | 0 5px 0 17px       |
|             | --kd-c-switch-inner-spacing-margin-checked       | -                      | 0 17px 0 5px       |
|             | --kd-c-switch-inner-spacing-margin-large         | -                      | 0 5px 0 21px       |
|             | --kd-c-switch-inner-spacing-margin-large-checked | -                      | 0 21px 0 5px       |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Switch } from '@kdcloudjs/kdesign'
import type { ISwitchProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function onChange(checked: boolean): ISwitchProps['onChange'] {
    console.log(`switch to ${checked}`)
  }

  return (
    <>
      <br />
      <Switch onChange={onChange} />

      <Switch checked={true} onChange={onChange} />

      <Switch defaultChecked onChange={onChange} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
order: 1
title: 禁用
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Switch } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <br />
      <Switch disabled />
      <Switch defaultChecked disabled />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### size\n
---
order: 4
title: 大小
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Switch } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <br />
      <Switch checkedChildren="开" unCheckedChildren="关" />
      <Switch size="large" checkedChildren="开" unCheckedChildren="关" />
      <Switch size="large" defaultChecked checkedChildren="开" unCheckedChildren="关" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### text\n
---
order: 3
title: 带文字
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Switch } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <br />
      <Switch checkedChildren="开启" unCheckedChildren="关闭" />
      <Switch checked={true} checkedChildren="开启" unCheckedChildren="关闭" />
      <Switch defaultChecked checkedChildren="开启" unCheckedChildren="关闭" />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### toggle\n
---
order: 2
title: 切换
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Switch, Button } from '@kdcloudjs/kdesign'
import type { ISwitchProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [checked, setChecked] = React.useState<ISwitchProps['checked']>(true)
  const [loading, setLoading] = React.useState<ISwitchProps['loading']>(false)

  const toggle = () => {
    setChecked(!checked)
  }
  const toggleToLoading = () => {
    setLoading(!loading)
  }

  const onChange: ISwitchProps['onChange'] = (checked) => {
    console.log(`switch to ${checked}`)
  }

  return (
    <>
      <br />
      <Switch checked={checked} defaultChecked onChange={onChange} />
      <br />
      <Button type="primary" onClick={toggle}>
        Toggle
      </Button>
      <br />
      <Switch loading={loading} checked={checked} defaultChecked onChange={onChange} />
      <br />
      <Button type="primary" onClick={toggleToLoading}>
        Toggle to loading
      </Button>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# table
---
category: Components
type: 展示
order: 11
title: Table
subtitle: 表格
---
## 使用场景
1. 当有大量的结构化的数据需要展现或对比时
2. 当需要对数据进行排序、搜索、分页、自定义操作等复杂行为时

## 如何使用
指定表格的数据源 `dataSource` 和列的定义 `columns` ，二者均为一个数组。

```javascript
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]

return <Table dataSource={dataSource} columns={columns} />
```

> 注意: 表格一般需要确定的宽高，如果未设置确定的宽高，则表格会根据内容以及父容器的宽高去自适应宽高

## API

### Table
表格配置项

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| useOuterBorder | 是否带边框 | boolean | `true` | `true` `false` | 1.0.0 |
| columns | 表格列的配置描述，具体项见下表 | ArtColumn[] | - | - | 1.0.0 |
| dataSource | 数据数组 | any[] | - | - | 1.0.0 |
| isLoading | 表格是否在加载中 | boolean | `false` | `true` `false` | 1.0.0 |
| style | 自定义内联样式 | CSSProperties | `-` | `-` | 1.0.0 |
| primaryKey | 用于指定每一行的 key，传入字符串表示从数据中获取对应字段的值作为 key，传入函数时将调用该函数来生成每一行的 key，不传该 prop 时，表格将使用下标作为每一行的 key | string \| (row) => string | - | - | 1.0.0 |
| hasHeader | 表格是否具有头部 | boolean | `true` | `true` `false` | 1.0.0 |
| emptyCellHeight | 数据为空时，单元格的高度 | number | - | - | 1.0.0 |
| useVirtual | 是否开启虚拟滚动 | boolean auto | `auto` | `true` `false` `auto` | 1.0.0 |
| estimatedRowHeight | 虚拟滚动开启情况下，表格中每一行的预估高度 | number | `48` | - | 1.0.0 |
| rowSelection | 行选中配置 | [rowSelection](#rowSelection) | `-` | - | 1.0.0 |
| filter | 过滤配置 | [filter](#filter) | - | - | 1.0.0 |
| sort | 排序配置 | [sort](#sort) | - | - | 1.0.0 |
| rowDetail | 详情行功能配置 | [rowDetail](#rowDetail) | - | - | 1.0.0 |
| treeMode | 树形数据展示配置 | [treeMode](#treeMode) | - | - | 1.0.0 |
| columnDrag | 拖动表头来调整列的位置配置 | [columnDrag](#columnDrag) | - | - | 1.0.0 |
| columnResize | 手动调整列宽的大小配置 | [columnResize](#columnResize) | - | - | 1.0.0 |
| rangeSelection | 范围选中功能配置 | [rangeSelection](#rangeSelection) | - | - | 1.0.0 |
| components | 表格内部组件替换 |  [组件替换](#组件替换) | - | - | 1.0.0 |
| getRowProps | 更新每一行的props | (record: any, rowIndex: number) => {}  | - | - | 1.0.0 |
| rowDrag | 行拖拽功能配置 | [rowDrag](#rowDrag)  | - | - | 1.0.0 |
<br/>


### Column
列配置项

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| name | 列的名称 | string | - | - | 1.0.0 |
| code | 在数据中的字段 | string | - | - | 1.0.0 |
| title | 列标题的展示名称；在页面中进行展示时，该字段将覆盖 name 字段 | ReactNode | - | - | 1.0.0 |
| width | 列的宽度，如果该列是锁定的，则宽度为必传项 | number | - | - | 1.0.0 |
| align | 单元格中的文本或内容的 对其方向 | string | `-` | `left` `center` `right` | 1.0.0 |
| verticalAlign | 单元格中的文本或内容的 垂直水平轴对其方向 | string | `middle` | `top` `bottom` `middle` | 1.0.0 |
| hidden | 是否隐藏(已经过时，如果需要隐藏该列，请传入时将其从 columns 数组中移除) | boolean | `false` | `true` `false` | 1.0.0 |
| lock | 是否锁列 | boolean | - | `HTMLTableCellElement` | 1.0.0 |
| headerCellProps | 表头单元格的 props | number | - | - | 1.0.0 |
| features | 功能开关, 具体项见下表 | { [key: string]: any } | - | - | 1.0.0 |
| estimatedRowHeight | 虚拟滚动开启情况下，表格中每一行的预估高度 | number | `48` | - | 1.0.0 |
| getValue | 自定义取数方法	| (record: any, rowIndex: number) => any | - | - | 1.0.0 |
| render | 自定义渲染方法 | (value: any, record: any, rowIndex: number) => ReactNode | - | - | 1.0.0 |
| getCellProps | 自定义的获取单元格 props 的方法 | (value: any, record: any, rowIndex: number) => any | - | - | 1.0.0 |
<br/>

### column.features
列功能配置项

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| sortable | 是否开启排序功能 | boolean \| (a,b)=>boolean | `false` | `true` `false`  | 1.0.0 |
| filterable | 是否开启过滤功能 | boolean \| (filterValue) => (value) =>boolean | `false` | `true` `false`  | 1.0.0 |
| resizeable | 是否开启表头拖拽功能 | boolean \| (a,b)=>boolean | `false` | `true` `false`  | 1.0.0 |
| flex | 按照 flex 值的比例将网格中的剩余空间分配给所有 flex 列 | number | `-` | `number` | 1.7.40 |
<br/>


### 虚拟滚动

数据量较大时，表格会自动开启虚拟滚动。你也可以通过表格的 useVirtual 属性来调整虚拟滚动功能，目前 useVirtual 支持以下几个值：

- 'auto' （默认值）表示根据表格的行数或列数自动调整是否开启虚拟滚动
  - 行数量超过 100 时，自动开启纵向虚拟滚动
  - 列数量超过 100 时，自动开启横向虚拟滚动
  - 表头的横向虚拟滚动默认关闭
- true 开启所有虚拟滚动
- false 关闭所有虚拟滚动
- 传入一个对象可以分别指定 横向/纵向/表头 是否开启虚拟滚动
  - 对象的结构为 { horizontal?: boolean | 'auto', vertical?: boolean | 'auto', header?: boolean | 'auto' }

此外，水平方向的虚拟滚动 要求「所有的列都有一个指定的宽度」。推荐设置 <BaseTable defaultColumnWidth={...} />，确保所有的列都有一个指定的宽度

> 注意设置表格的高度或最大高度（宽度同理），并设置 style.overflow = 'auto'

#### 虚拟滚动与单元格合并

在虚拟滚动开启的情况下，如果想要进行单元格合并，则要使用 column.getSpanRect 来进行设定：

- column.getSpanRect 返回一个 SpanRect 的对象来表示对应单元所处的合并后的位置。
- SpanRect 的具体类型为 { left: number, right: number, top: number, bottom: number }
  - 注意其中 left/top 是 inclusive 的，right/bottom 是 exclusive 的。

不开启虚拟滚动时，单元格合并可以通过 column.getCellProps(...) 返回 colSpan / rowSpan 进行实现。

#### 预估行高

在元素被渲染在页面之前，组件是无法获取该元素的尺寸的。为了展示尽量真实的滚动条，表格组件内部需要算出所有行的高度之和。在一行没有被渲染之前，表格内部会使用 props.estimatedRowHeight (默认值为 48）来作为该行的高度，从而计算所有行的高度和。

在实际使用时，实际行高可能与预估行高有较大出入，此时可以设置 estimatedRowHeight 来提升预估高度的准确性。


### rowSelection
行选择配置项

- 启用行选择功能之前，必须已经设置了 `primaryKey`, 未设置则选中行的`key`默认为下标`index`

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| defaultValue | 非受控用法：默认选中的值 | string[] | `-` | `-` | 1.0.0 |
| value | 受控用法：当前选中的 keys | string[] | `-` | `-` | 1.0.0 |
| type | 行选择类型 | string | `checkbox` | `checkbox` `radio` | 1.0.0 |
| onChange | 受控用法：状态改变回调 | (selectedRowKeys, actionRowkey, actionRowskeys, action) => void | `-` | `-` | 1.0.0 |
| fixed | 复选框所在列的位置 | string | `start` | `start` `end` | 1.0.0 |
| column | 复选框所在列的 column 配置，可指定 width，lock, title, align, features 等属性 | [Column](#Column) | `-` | `-` | 1.0.0 |
| isDisabled | 判断一行中的 checkbox 是否要禁用 | (row, rowIndex) => boolean| `-` | `-` | 1.0.0 |
| clickArea | 点击事件的响应区域 | string | `checkbox` | `checkbox` `cell` `row` | 1.0.0 |
| stopClickEventPropagation | 是否对触发 onChange 的 click 事件调用 event.stopPropagation() | boolean | `false` | `true` `false` | 1.0.0 |
| highlightRowWhenSelected | 是否高亮被选中的行 | boolean | `false` | `true` `false` | 1.6.15 |

<br/>

### filter
过滤配置项

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| defaultFilters | (非受控用法) 默认的过滤字段列表 | object[] | `-` | `[{code,filter}]` | 1.0.0 |
| filters | (受控用法) 过滤字段列表  | object[] | `-` | `[{code,filter}]` | 1.0.0 |
| onChangeFilters | 更新过滤字段列表的回调函数 | (nextFilters: FilterItem[], currentFilter:FilterItem) => void | `-` | `-` | 1.0.0 |
| keepDataSource | 是否保持 dataSource 不变 | boolean | `false` | `true` `false` | 1.0.0 |
| mode | 过滤模式。单选 single，多选 multiple | string | `multiple` | `single` `multiple` | 1.0.0 |
| stopClickEventPropagation | 是否对触发弹出过滤面板的点击事件阻止冒泡 | boolean | `false` | `true` `false` | 1.0.0 |

#### 更新排序字段列表的回调函数 onChangeFilters
- `nextFilters` 即将被更新的过滤字段列表数组。
- `currentFilter` 当前操作的过滤列。
- `FilterItem` 定义。
    - `code` 列标识。
    - `filter` 过滤值数组。
    - `filterCondition` 过滤条件标识，默认过滤面板使用。
<br/>

### sort
排序配置项

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| defaultSorts | (非受控用法) 默认的排序字段列表 | object[] | `-` | `[{code,order}]` | 1.0.0 |
| sorts | (受控用法) 排序字段列表  | object[] | `-` | `[{code,order}]` | 1.0.0 |
| onChangeSorts | 更新排序字段列表的回调函数 | (nextSorts: SortItem[], currentSort:SortItem) => void | `-` | `-` | 1.0.0 |
| orders | 排序切换顺序 | [] | `-` | [`desc` `asc` `none`] | 1.0.0 |
| keepDataSource | 是否保持 dataSource 不变 | boolean | `false` | `true` `false` | 1.0.0 |
| mode | 排序模式。单选 single，多选 multiple | string | `single` | `single` `multiple` | 1.0.0 |
| SortHeaderCell | 自定义排序表头 | React.ComponentType<SortHeaderCellProps> | `` | `` | 1.0.0 |
| highlightColumnWhenActive | 排序激活时 是否高亮这一列的单元格 | boolean | `false` | `true` `false` | 1.0.0 |
| stopClickEventPropagation | 是否对触发排序点击阻止冒泡 | boolean | `false` | `true` `false` | 1.0.0 |
| clickArea | 点击事件的响应区域 | string | `content` | `content` `icon` | 1.0.0 |

#### 更新排序字段列表的回调函数 onChangeSorts
- `nextSorts` 即将被更新的排序字段列表数组。
- `currentSort` 是当前被操作的的排序列。
- `SortItem` 定义
    - `code` 列标识。
    - `order` 本次排序状态，值为：['desc', 'asc', 'none']。
#### 自定义排序顺序 orders
可以用来指定排序切换顺序。该选项的默认值为 ['desc', 'asc', 'none']，即连续点击某一列的表头时，先按降序排序，然后按升序排序，最后取消排序；传入自定义的 orders 可以覆盖默认的切换顺序。

#### 自定义排序表头 SortHeaderCell
可用于自定义排序表头的内容和样式，组件接口如下：
```js
SortHeaderCellProps {
  /** 调用 features.sort(...) 时的参数 */
  sortOptions: object

  /** 在添加排序相关的内容之前 表头原有的渲染内容 */
  children: ReactNode

  /** 当前排序 */
  sortOrder: SortOrder

  /** 多列排序下，sortIndex 指明了当前排序字段起作用的顺序. 当 sortOrder 为 none 时，sortIndex 为 -1 */
  sortIndex: number

  /** 当前列的配置 */
  column: ArtColumn

  /** 切换排序的回调 */
  onToggle(): void
}
```
<br/>

### rowDetail
详情行功能

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| defaultOpenAll | (非受控用法) 是否默认展开所有详情单元格 | boolean | `false` | `true` &#124; `false` | 1.0.0 |
| defaultOpenKeys | (非受控用法) 默认展开的 keys  | string[] | `-` | `-` | 1.0.0 |
| openKeys | (受控用法) 当前展开的 keys | string[] | `-` | `-` | 1.0.0 |
| onChangeOpenKeys | (受控用法) openKeys 改变的回调 | (nextKeys: string[], key: string, action: 'expand' &#124; 'collapse') => void | `-` | `-` | 1.0.0 |
| renderDetail | 详情单元格的渲染方法 | (row: any, rowIndex: number) => ReactNode | `-` | `-` | 1.0.0 |
| hasDetail | 是否包含详情单元格 | (row: any, rowIndex: number) => boolean | `-` | `-` | 1.0.0 |
| getDetailKey | 获取详情单元格所在行的 key，默认为 `(row) => row[primaryKey] + '_detail'` | (row: any, rowIndex: number) => string | `-` | `-` | 1.0.0 |
| detailCellStyle | 详情单元格 td 的额外样式 | React.CSSProperties | `-` | `-` | 1.0.0 |
| clickArea | 点击事件的响应区域 | string | `cell` | `'cell'` &#124; `'content'` &#124; `'icon'` | 1.0.0 |
| stopClickEventPropagation | 是否对触发展开/收拢的 click 事件调用 event.stopPropagation() | boolean | `false` | `true` &#124; `false` | 1.0.0 |
| rowDetailMetaKey | 指定表格每一行元信息的记录字段 | string &#124; symbol | `Symbol('row-detail')` | `-` | 1.0.0 |
| expandColumnCode | 指定在哪一列设置展开按钮 | string | `-` | `-` | 1.0.0 |
<br/>

### treeMode
树形数据展示功能

- 启用功能之前，必须已经设置了 `primaryKey`。

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| defaultOpenKeys | (非受控用法) 默认展开的 keys  | string[] | `-` | `-` | 1.0.0 |
| openKeys | (受控用法) 当前展开的 keys | string[] | `-` | `-` | 1.0.0 |
| onChangeOpenKeys | (受控用法) openKeys 改变的回调 | (nextKeys: string[], key: string, action: 'expand' &#124; 'collapse') => void | `-` | `-` | 1.0.0 |
| isLeafNode | 自定义叶子节点的判定逻辑 | (node: any, nodeMeta: { depth: number; expanded: boolean; rowKey: string }) => boolean | `-` | `-` | 1.0.0 |
| icon | 展开折叠图标 | React.ReactNode | `-` | `-` | 1.0.0 |
| iconIndent | icon 的缩进值。一般为负数，此时 icon 将向左偏移，默认从 pipeline.ctx.indents 中获取 | number | `-` | `-` | 1.0.0 |
| iconGap | icon 与右侧文本的距离，默认从 pipeline.ctx.indents 中获取 | number | `-` | `-` | 1.0.0 |
| indentSize | 每一级缩进产生的距离，默认从 pipeline.ctx.indents 中获取 | number | `-` | `-` | 1.0.0 |
| clickArea | 点击事件的响应区域 | string | `cell` | `'cell'` &#124; `'content'` &#124; `'icon'` | 1.0.0 |
| stopClickEventPropagation | 是否对触发展开/收拢的 click 事件调用 event.stopPropagation() | boolean | `false` | `true` &#124; `false` | 1.0.0 |
| treeMetaKey | 指定表格每一行元信息的记录字段 | string &#124; symbol | `Symbol('treeMetaSymbol')` | `-` | 1.0.0 |
| expandColCode | 指定展开列 | string | 默认指定展开列为第一列 | `-` | 1.0.0 |
<br/>


### columnDrag

属性`columnDrag`为`true`或设置`ColumnDragOptions`时可以拖动表头来调整列的位置

ColumnDragOptions 接口类型如下
```ts
interface ColumnDragOptions { onColumnDragStopped?: (columnMoved: boolean, columns: ArtColumn[]) => void }
```

### columnResize

属性`columnResize`为`true`或设置`ColumnResizeOptions`时表头右侧会显示拖拽线，按住可以手动调整列宽的大小

```ts
interface ColumnResizeOptions { /** 列宽受控模式，此处优先级高于列定义的宽度 \*/ columnSize?: ColumnSize; /** 列的最小宽度，默认为 60 _/ minSize?: number; /\*\* 如果列宽数组中没有提供有效的宽度，fallbackSize 将作为该列的宽度，默认为 150 _/ fallbackSize?: number; /\*_ 列的最大宽度，默认为 1000 _/ maxSize?: number; onChangeSize?(nextSize: ColumnSize): void; afterChangeSize?(nextSize: ColumnSize, changedColumnSize: ChangedColumnSize[]): void }

interface columnSize { [key: string]: number } interface ChangedColumnSize { code: string; width: number; }
```

### rangeSelection

属性`rangeSelection`为`{}`或设置`TableRangeSelection`时表体内部可范围选中表格
```ts
interface TableRangeSelection { /** 范围选中回调函数 \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \*/ rangeSelectedChange?(params: any): void; /** 是否阻止 keydown 的默认行为 \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \*/ preventkDefaultOfKeyDownEvent?: boolean; }
```

### 组件替换
属性`components`可替换表格内部的一些子组件，如：加载动画图标、数据为空的展现效果。

```ts
interface Components { /** 表格加载时的加载图标 \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \*/ LoadingIcon?: React.ComponentType; /** 数据为空时，表格的展示内容。 \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \*/ EmptyContent?: React.ComponentType; }
```

### rowDrag
属性`rowDrag`为`{}`或设置`TableRowDrag`时可以开启表格拖拽功能
```ts
interface TableRowDrag {

/\*_ 拖拽开始事件 _/ onDragStart?:(event:RowDragEvent) => void,

/\*_ 拖拽移动事件 _/ onDragMove?:(event:RowDragEvent) => void,

/\*_ 拖拽结束事件 _/ onDragEnd?:(event:RowDragEvent) => void,

/\*_ 判断一行是否要禁用拖拽 _/ isDisabled?:(row: any, rowIndex: number) => boolean,

/\*_ 拖拽列定义 _/ rowDragColumn?: ArtColumn,

/\*_ 行高 _/ rowHeight?: number

}
```
\n## 示例\n
\n### a0_basic\n
---
title: 基本使用
order: 0
---
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]

    return <Table dataSource={dataSource} columns={columns} />
}


ReactDOM.render(<Demo />, mountNode)
```\n### a10_select\n
---
title: 行选择
order: 10
---
行选择：在每一行的左侧或右侧 渲染一个选择框，表示当前行是否被选中。

- 启用行多选功能之前，需设置`primaryKey`参数。
- 可以通过 `rowSelection.type` 属性指定选择类型，默认为 `checkbox`。
- 其他[配置项](#selection)



```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Radio,Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [ selected, setSelected ] = React.useState(['2'])
  const [ selectedType, setSelectedType ] = React.useState('checkbox')

  const handleSelectedTypeChange = e => {
    setSelected(selected.splice(0,1))
    setSelectedType(e.target.value)
  }

  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 150, align: 'right' },
    { code: 'balance', name: '应收余额', width: 150, align: 'right' }
  ]


  const rowSelection = {
     type: selectedType,
     value: selected,
     onChange: setSelected,
     column: { lock: true },
     highlightRowWhenSelected: true
  }


  return (
    <div style={{ width: 875 }}>
      <Radio.Group onChange={handleSelectedTypeChange} value={selectedType}>
        <Radio value={'checkbox'}>多选</Radio>
        <Radio value={'radio'}>单选</Radio>
      </Radio.Group>
      <br />
      <Table
        columns={columns}
        dataSource={dataSource}
        rowSelection={rowSelection}
        primaryKey={'id'}
      />
    </div>
  )
}



ReactDOM.render(<Demo />, mountNode)
```\n### a20_filterAndSort\n
---
title: 过滤和排序
order: 20
---


通过设置表格属性 `filter`来开启表格过滤功能，`filters` 或者 `defaultFilters` 属性来指定过滤字段列表，`onFilterChanged` 用于获得即将更新的过滤字段列表。对某一列可通过指定列的 `filterable` 属性可启动禁用该列的过滤功能，

通过设置表格属性 `sort` 来开启排序功能， `sorts` 或者 `defaultSortOrder` 属性来指定排序字段列表，`onChangeSorts` 用于获得即将更新的排序字段列表。对某一列可通过指定列的 `sortable` 属性可启动禁用该列的排序功能，

使用 `defaultSortOrder` 和 `defaultFilters` 属性，设置列的默认排序顺序和列的默认过滤，这是一种`非受控`的使用。


配置项：
- [过滤](#filter)
- [排序](#sort)

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: { sortable: true, filterable: true }},
    { code: 'from', name: '来户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'to', name: '往户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'amount', name: '应付金额', width: 100, align: 'right', features: { sortable: true, filterable: true } },
    { code: 'balance', name: '应收余额', width: 100, align: 'right', features: { sortable: true, filterable: true } }
  ]

  const filter = {
        defaultFilters:[
           {
              code:'order',
              filter:'AP-202009-00001',
              filterCondition:'contain'
           }
        ],
        onChangeFilters:function(nextFilters) {
          console.log('nextFilters', nextFilters)
        }
  }

  const sort = {
        mode: 'single',
        defaultSorts: [{ code: 'order', order: 'asc' }],
        highlightColumnWhenActive: true,
        sortIconHoverShow: true,
        onChangeSorts: function (nextSorts) {
          console.log('nextSorts', nextSorts)
        }
  }

  return <Table
    dataSource={dataSource}
    columns={columns}
    filter={filter}
    sort={sort}
  />
}

ReactDOM.render(<Demo />, mountNode)
```

\n### a21_filterAndSortWithControl\n
---
title: 受控的过滤和排序
order: 21
---


使用 `sorts` 和 `filters` 属性，设置列的过滤和排序，这是一种`受控`的使用。排序和过滤之后字段列表会通过`onChangeSorts` 和`onFilterChanged` 返回，用户需要自己管理过滤和排序的字段列表。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {


  const [ sorts, setSorts ] = React.useState([{ code: 'order', order: 'asc' }])
  const [ filters, setFilters ] = React.useState([{ code:'order',filter:'AP-202009-00001',filterCondition:'contain' }])

  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: { sortable: true, filterable: true }},
    { code: 'from', name: '来户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'to', name: '往户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'amount', name: '应付金额', width: 100, align: 'right', features: { sortable: true, filterable: true } },
    { code: 'balance', name: '应收余额', width: 100, align: 'right', features: { sortable: true, filterable: true } }
  ]

  const handleSortsChanged = (nextSorts) => {
    console.log('nextSorts', nextSorts)
    setSorts(nextSorts)
  }

  const handleFiltersChanged = (nextFilters) => {
    console.log('nextFilters', nextFilters)
    setFilters(nextFilters)
  }

   const filter = {
      filters,
      onChangeFilters:handleFiltersChanged
   }

   const sort = {
      mode: 'single',
      sorts,
      highlightColumnWhenActive: true,
      sortIconHoverShow: true,
      onChangeSorts: handleSortsChanged
    }



  return <Table
    dataSource={dataSource}
    columns={columns}
    filter={filter}
    sort={sort}
  />
}

ReactDOM.render(<Demo />, mountNode)
```

\n### a22_multiSort\n
---
title: 多列排序
order: 22
---

可以通过指定`option.mode`支持多列排序。
<br/>
同时你可以设置 `column.features.sortable` 为一个函数来作为该列的排序比较函数。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
    const [ sorts, setSorts ] = React.useState([{ code: 'order', order: 'desc' }])
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: { sortable: true }},
    { code: 'from', name: '来户', width: 200, features: { sortable: true } },
    { code: 'to', name: '往户', width: 200, features: { sortable: true } },
    { code: 'amount', name: '应付金额', width: 100, align: 'right', features: { sortable: true } },
    { code: 'balance', name: '应收余额', width: 100, align: 'right', features: { sortable: true } }
  ]

    const handleSortsChanged = (nextSorts) => {
        console.log('nextSorts', nextSorts)
        setSorts(nextSorts)
    }

    const resetSorts = () => setSorts([])

    const sort = {
        mode: 'multiple',
        sorts,
        highlightColumnWhenActive: true,
        onChangeSorts: handleSortsChanged
    }

    return <div style={{ height: 340 }}>
        <Button type="primary" onClick={resetSorts}>清除排序</Button>
        <br/>
        <br/>
            <Table
            dataSource={dataSource}
            columns={columns}
            sort={sort}
        />
    </div>
}

ReactDOM.render(<Demo />, mountNode)
```\n### a23_filterWithCustomPanel\n
---
title: 自定义过滤菜单
order: 23
---


通过 `filterPanel` 自定义的列过滤功能。
<br/>
同时你可以设置 `column.features.filterable` 为一个函数来作为该列的过滤函数。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table, Button, Input } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [ filters, setFilters ] = React.useState([{code:'order',filter:'AP-202009-00001'}])

  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const getColumnFilterPanelProps = () => {
    const filterPanel = (props) => {
      const { setFilter, filterModel, isFilterActive, hidePanel } = props
      const [filterValue, setFilterValue] = React.useState(filterModel && filterModel.filter ? filterModel.filter[0] : '')

      const handleSearch = (handleSearch) => {
        hidePanel()
        setFilter(filterValue)
      }

      const handleReset = () => {
        hidePanel()
        setFilter()
      }

      React.useEffect(()=>{
        setFilterValue(filterModel && filterModel.filter ? filterModel.filter[0] : '')
      },[filterModel])


      return (<div
          style={{
              display: 'flex',
              alignItems: 'center',
              padding: '5px'
          }}
        >
        <Input
          placeholder="输入过滤值"
          borderType="bordered"
          value={filterValue}
          onChange={e => setFilterValue(e.target.value ? [e.target.value] : [])}
        />
        <Button type="primary" onClick={handleSearch} style={{ marginLeft:'5px' }}>搜索</Button>
        <Button  onClick={handleReset} style={{ marginLeft:'5px' }}>重置</Button>
      </div>)
    }
    return {
        filterPanel
    }
  }

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: {
        filterable: true ,
        ...getColumnFilterPanelProps()
      }
    },
    { code: 'from', name: '来户', width: 200, features: {  filterable: true } },
    { code: 'to', name: '往户', width: 200, features: {  filterable: true } },
    { code: 'amount', name: '应付金额', width: 100, align: 'right', features: {
      filterable: (filterValue) => (value) => {
            if (value == null) {
                return false
            }
            if (typeof value === 'number') {
                value = value + ''
            }
            return value.includes(filterValue)
        },
        ...getColumnFilterPanelProps()
      }
    },
    { code: 'balance', name: '应收余额', width: 100, align: 'right'}
  ]


  const handleFiltersChanged = (nextFilters) => {
    console.log('nextFilters', nextFilters)
    setFilters(nextFilters)
  }


   const filter = {
      filters,
      onChangeFilters:handleFiltersChanged
   }

   return <Table
    dataSource={dataSource}
    columns={columns}
    filter={filter}
  />
}

ReactDOM.render(<Demo />, mountNode)
```

\n### a24_filterWithCustomPanel\n
---
title: 自定义过滤菜单案例
order: 24
---


通过 `filterPanel` 自定义的列过滤功能。
<br/>
同时你可以设置 `column.features.filterable` 为一个函数来作为该列的过滤函数。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table, Button, DatePicker, RangePicker, Icon } from '@kdcloudjs/kdesign'
import { isSameDay, isSameWeek, isSameMonth, isEqual, sub, add, isWithinInterval, format } from 'date-fns'

const Demo: React.FC = () => {
  const FILTER_OPTIONS = [
    {
      title: '今天',
      key: 'TODAY',
    },
    {
      title: '本周',
      key: 'THISWEEK',
    },
    {
      title: '本月',
      key: 'THISMONTH',
    },
    {
      title: '上月',
      key: 'LASTMONTH',
    },
    {
      title: '过去一个月',
      key: 'LASTONEMONTH',
    },
    {
      title: '过去三个月',
      key: 'LASTTHREEMONTH',
    },
    {
      title: '从...到...',
      key: 'RANGE',
    },
    {
      title: '等于',
      key: 'EQUALS',
    },
  ]

  const getColumnFilterPanelProps = () => {
    const filterPanel = (props) => {
      const { setFilter, filterModel, hidePanel } = props
      // eslint-disable-next-line react-hooks/rules-of-hooks
      const [selectedValue, setSelectedValue] = React.useState(filterModel && filterModel.filter ? filterModel.filterCondition : '')

      const initRangeValue = filterModel && filterModel.filterCondition === 'RANGE' ? filterModel.filter : ['', '']
      // eslint-disable-next-line react-hooks/rules-of-hooks
      const [rangeValue, setRangeValue] = React.useState(initRangeValue)

      // 根据condition的值判断初始化的dateValue
      const initDateValue = filterModel && filterModel.filterCondition === 'EQUALS' ? filterModel.filter[0] : undefined
      console.log(initDateValue, typeof initDateValue, new Date(initDateValue))
      // eslint-disable-next-line react-hooks/rules-of-hooks
      const [dateValue, setDateValue] = React.useState(initDateValue)

      const handleSearch = (handleSearch) => {
        hidePanel()
        let realValue = null
        if (selectedValue === 'RANGE') {
          realValue = rangeValue
        } else if (selectedValue === 'EQUALS') {
          realValue = [dateValue]
        } else {
          realValue = [selectedValue]
        }
        setFilter(realValue, selectedValue)
      }
      const handleReset = () => {
        hidePanel()
        setFilter()
      }

      const handleClick = (option) => {
        setSelectedValue(option.key)
      }

      const handleRangeChange = (value) => {
        setRangeValue(value)
      }

      const handleDateChange = (value) => {
        setDateValue(value)
      }

      return (
        <div
          className="customFilter"
          style={{
            display: 'flex',
            flexDirection: 'column',
            width: '100%',
          }}>
          <div className="filter-option-list">
            <ul>
              {FILTER_OPTIONS.map((option, index) => (
                // eslint-disable-next-line jsx-a11y/no-noninteractive-element-interactions
                <li key={index} className={option.key === selectedValue ? 'active' : ''} onClick={() => handleClick(option)}>
                  {option.title}
                  <Icon type="right" className="filter-option-list-icon" />
                </li>
              ))}
            </ul>
          </div>
          {selectedValue === 'EQUALS' ? (
            <div style={{ padding: '0 12px', marginBottom: '12px' }}>
              <DatePicker placeholder="输入日期" borderType="bordered" value={dateValue} onChange={handleDateChange} allowClear showTime />
            </div>
          ) : null}
          {selectedValue === 'RANGE' ? (
            <div style={{ padding: '0 12px', marginBottom: '12px' }}>
              <RangePicker style={{ padding: '0 12px' }} value={rangeValue} borderType="bordered" onChange={handleRangeChange}></RangePicker>
            </div>
          ) : null}
          <div className="filter-footer" style={{ padding: '10px 12px', borderTop: '1px solid #ccc' }}>
            <Button
              onClick={handleReset}
              style={{
                margin: '0 6px',
              }}>
              重置
            </Button>
            <Button
              onClick={handleSearch}
              type="primary"
              style={{
                margin: '0 6px',
              }}>
              确定
            </Button>
          </div>
        </div>
      )
    }
    return {
      filterPanel,
    }
  }

  const [filters, setFilters] = React.useState([
    {
      code: 'order',
      filter: 'A',
      filterCondition: 'TODAY',
    },
  ])
  const dataSource = [
    {
      id: '1',
      No: 1,
      order: format(add(new Date(), { days: 3 }), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '5,200.00',
    },
    {
      id: '2',
      No: 2,
      order: format(new Date(), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '1,500.00',
    },
    {
      id: '3',
      No: 3,
      order: format(new Date('2023-05-23'), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '5,300.00',
    },
    {
      id: '4',
      No: 4,
      order: format(add(new Date(), { days: 16 }), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '5,400.00',
    },
    {
      id: '5',
      No: 5,
      order: format(sub(new Date(), { days: 15 }), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '1,500.00',
    },
    {
      id: '6',
      No: 6,
      order: format(sub(new Date(), { months: 1 }), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '1,500.00',
    },
    {
      id: '7',
      No: 7,
      order: format(sub(new Date(), { months: 2 }), 'yyyy-MM-dd'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '1,500.00',
    },
    {
      id: '8',
      No: 8,
      order: format(new Date(), 'yyyy-MM-dd HH:mm:ss'),
      from: '陕西环宇科技',
      to: '深圳环球科技',
      balance: '1,500.00',
    },
  ]
  const columns = [
    {
      code: 'No',
      name: '序号',
      width: 60,
      align: 'center',
    },
    {
      code: 'order',
      name: '单据创建时间',
      width: 200,
      features: {
        filterable: (value, { filterCondition: condition }) => {
          return (data) => {
            console.log(data, value, condition)
            if (data === null || !condition) {
              return false
            }
            switch (condition) {
              case 'TODAY':
                return isSameDay(new Date(), new Date(data))
              case 'THISWEEK': {
                return isSameWeek(new Date(), new Date(data), { weekStartsOn: 1 })
              }
              case 'THISMONTH':
                return isSameMonth(new Date(), new Date(data))
              case 'LASTMONTH':
                return isSameMonth(sub(new Date(), { months: 1 }), new Date(data))
              case 'LASTONEMONTH':
                return isWithinInterval(new Date(data), { start: sub(new Date(), { months: 1 }), end: new Date() })
              case 'LASTTHREEMONTH':
                return isWithinInterval(new Date(data), { start: sub(new Date(), { months: 3 }), end: new Date() })
              case 'RANGE': {
                const [start, end] = value
                return isWithinInterval(new Date(data), { start: start, end: end })
              }
              case 'EQUALS':
                if (Array.isArray(value) && value.length === 1) {
                  return isEqual(value[0], new Date(data))
                } else {
                  return isEqual(value, new Date(data))
                }
              default:
                return false
            }
          }
        },
        ...getColumnFilterPanelProps(),
      },
    },
    {
      code: 'from',
      name: '来户',
      width: 200,
      features: {
        filterable: true,
      },
    },
    {
      code: 'to',
      name: '往户',
      width: 200,
      features: {
        filterable: true,
      },
    },
    {
      code: 'balance',
      name: '应收余额',
      width: 100,
      align: 'right',
    },
  ]
  const handleFiltersChanged = (nextFilters) => {
    console.log('nextFilters', nextFilters)
    setFilters(nextFilters)
  }
  const filter = {
    filters,
    onChangeFilters: handleFiltersChanged,
  }
  return <Table dataSource={dataSource} columns={columns} filter={filter} />
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.customFilter .filter-option-list ul{
  list-style: none;
  padding: 0;
}

.customFilter .filter-option-list ul li{
  height: 32px;
  line-height: 32px;
  padding: 0 15px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  cursor: pointer;
}
.customFilter .filter-option-list ul li.active {
  background-color: #f2fff9;
  color: #29c392;
}

.customFilter .filter-option-list ul li .filter-option-list-icon {
  display: none;
}

.customFilter .filter-option-list ul li.active .filter-option-list-icon {
  display: block;
}

.customFilter .filter-footer {
  display: flex;
  justify-content: center;
}

```

\n### a30_loadding\n
---
title: 数据加载中
order: 30
---

通过指定表格参数`isLoading`来显示加载中效果。


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
    const [ isLoading, setIsLoadding ] = React.useState(false)
    const [dataSource,setDataSource] = React.useState([])

    const columns = [
        { code: 'No', name: '序号', width: 60, align: 'center' },
        { code: 'order', name: '单据号', width: 200 },
        { code: 'from', name: '来户', width: 200 },
        { code: 'to', name: '往户', width: 200 },
        { code: 'amount', name: '应付金额', width: 100, align: 'right' },
        { code: 'balance', name: '应收余额', width: 100, align: 'right' }
    ]

    const requestDataMock = () => {
        const dataSource = [
            {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
            {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
            {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
            {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
            {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
        ]
        return new Promise((resolve, reject) => {
            setTimeout(() => {
                resolve(dataSource)
            },2000)
        })
    }

    const showLoadding = () => {
        setIsLoadding(true)
    }

    const hideLoadding = () => {
        setIsLoadding(false)
    }

    React.useEffect(() => {
        setIsLoadding(true)
        requestDataMock().then(data => {
            setDataSource(data)
            setIsLoadding(false)
        })
    },[])

    return <div>
        <Button type="primary" onClick={showLoadding}>显示加载动画</Button>
        <Button  onClick={hideLoadding} style={{ marginLeft:'5px' }}>隐藏加载动画</Button>
        <br/>
        <br/>
        <Table
            dataSource={dataSource}
            columns={columns}
            isLoading={isLoading}
        />
    </div>
}

ReactDOM.render(<Demo />, mountNode)
```

\n### a31_noData\n
---
title: 数据为空
order: 31
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const columns = [
      { code: 'No', name: '序号', width: 60, align: 'center' },
      { code: 'order', name: '单据号', width: 200 },
      { code: 'from', name: '来户', width: 200 },
      { code: 'to', name: '往户', width: 200 },
      { code: 'amount', name: '应付金额', width: 100, align: 'right' },
      { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]
  return <Table dataSource={[]} columns={columns} />
}

ReactDOM.render(<Demo />, mountNode)
```\n### a40_cellSpan\n
---
title: 单元格合并
order: 40
---
通过 `column.getCellProps(...)` 返回 colSpan/rowSpan 可实现单元格合并。

除了 colSpan, rowSpan 之外，getCellProps 也可以返回 td 元素的其他 props，例如 className, style, onClick 等。
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
   const dataSource = [
      {"No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
      {"No":2,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
      {"No":3,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
      {"No":4,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
      {"No":5,"order":"AP-202009-00005","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
    ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center'},
    { code: 'order', name: '单据号', width: 200,
      getCellProps(value, record, rowIndex) {
        if (rowIndex === 1) {
          return {
            rowSpan: 2,
            colSpan: 2,
          }
        }
      },
    },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]
  return <Table dataSource={dataSource} columns={columns} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### a41_cellSpanWithSelect\n
---
title: 合并行选择和悬浮联动
order: 41
---
通过 `column.getCellProps(...)` 返回 `rowSpan` 实现跨行单元格的合并后，部分使用者的会将其视为合并行视为整体，期望合并行的行选择和悬浮效果联动起来，此时可以通过对行选中进行受控方式使用及增加行鼠标事件来达到预期效果。
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [ selected, setSelected ] = React.useState([])

  const dataSource = [
    { id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00" },
    { id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00" },
    { id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00" },
    { id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00" },
    { id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00" }
  ]

  const rowSpanData = {
     '2': 2,
     '3': 1
  }
  const rowSpanKeys = ['2','3']
  const rowSpanGroupMap = {
    '2': rowSpanKeys,
    '3': rowSpanKeys
  }

  const createRowPropsGetter = (rowSpanData) => (record) => {
    // 合并行鼠标悬浮效果联动
    if (rowSpanData[record.id]) {
      const createHoverHandle = (rowSpanMouseHandle) => (e) => {
          const rowSpanGroup = rowSpanGroupMap[e.currentTarget.dataset.rowId]
          if (Array.isArray(rowSpanGroup)) {
            rowSpanGroup.forEach(key => rowSpanMouseHandle(key, e.currentTarget.parentNode))
          }
      }
      return {
        'data-row-id': record.id,
        onMouseEnter: createHoverHandle((key, tbody) => {
          tbody.querySelector(`tr[data-row-id="${key}"]`).classList.add('row-hover')
        }),
        onMouseLeave: createHoverHandle((key, tbody) => {
          tbody.querySelector(`tr[data-row-id="${key}"]`).classList.remove('row-hover')
        })
      }
    }
  }

  const createCellPropsGetter = (rowSpanData) => (value, record) => {
    if (rowSpanData[record.id]) {
      return {
        rowSpan: rowSpanData[record.id]
      }
    }
  }


  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center'},
    { code: 'order', name: '单据号', width: 200, getCellProps: createCellPropsGetter(rowSpanData) },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]

  const handleSelected = (keys, actionRowkey, actionRowskeys, action ) => {
    // 合并行选择状态联动
    if (Array.isArray(rowSpanGroupMap[actionRowkey])) {
      if (action === 'check') {
        setSelected(Array.from(new Set(keys.concat(rowSpanGroupMap[actionRowkey]))))
      } else {
        const rowSpanKeysSet = new Set(rowSpanGroupMap[actionRowkey])
        setSelected(keys.reduce((result, key) => {
          if (!rowSpanKeysSet.has(key)) {
            result.push(key)
          }
          return result
        },[]))
      }
    } else {
      setSelected(keys)
    }
  }

  const rowSelection = {
     type: 'checkbox',
     value: selected,
     onChange: handleSelected,
     column: {
      lock: true,
      getCellProps: createCellPropsGetter(rowSpanData)
     },
     clickArea: 'row',
     highlightRowWhenSelected: true
  }

  return <Table
    primaryKey={'id'}
    dataSource={dataSource}
    columns={columns}
    rowSelection={rowSelection}
    getRowProps={createRowPropsGetter(rowSpanData)}
  />
}

ReactDOM.render(<Demo />, mountNode)




```
\n### a44_autoRowSpan\n
---
title: 自动合并多行
order: 44
---
在设置 `column.features.autoRowSpan` 之后，如果该列中相连的两个单元格的值相等，则自动合并这两个单元格。如果连续的多个单元格的值都相等，则合并这些单元格。

`column.features.autoRowSpan` 也可以设置为一个比较函数，用来自定义「两个单元格中的值相等」的判断逻辑。其函数签名为 `(v1: any, v2: any. row1: any, row2: any) => boolean`

注意: autoRowSpan 会覆盖原有的 `column.getSpanRect`，要注意避免冲突。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {"No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {"No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {"No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {"No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {"No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: { autoRowSpan: true}},
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]
  return <Table dataSource={dataSource} columns={columns}  autoRowSpan ={true} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### a47_autoRowHeight\n
---
title: 行高自适应
order: 47
---
默认情况下，表格的行高是根据行内容自适应的，行的高度取决于该行高度最高的单元格。
如果要限制自适应的最大高度，可通过自定义单元格的方式达到。
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const longText = '色彩是设计的表现手法之一。在商业设计中，色彩是十分重要的视觉元素，它决定了视觉效果，能激发情感，影响消费者的心情和行为。色彩作为一种视觉语言能快速抓住人们的眼球，并映入人们的脑海。色彩在视觉传达中有着不可忽视的作用。除此之外，色彩还传达着一定的情感。不同的色彩对人的心理有不同的影响，因此为了达到预期的效果，应该有策略地去选择和使用每一种色彩。'

  const dataSource = [
    { mark:'正常显示', autoA: longText, autoB: longText.slice(0,60) },
    { mark:'正常显示',autoA: longText.slice(0,60), autoB: longText.slice(0,60), },
    { mark:'限制最大高度',autoA: longText, autoB: longText.slice(0,60), },
  ]

  const renderAutoHeightCell = (value, record, rowIndex) => {
    return  <div
      style={{
          maxHeight:rowIndex === 2 ? '80px' : '',
          overflow:'hidden'
        }}
      >
      {value}
    </div>
  }

  const columns = [
    { code: 'index', name: '序号', width: 80, render: (value, record, rowIndex) => {
        return rowIndex + 1
      }
    },
    {
     code: 'mark', name: '说明', width: 100,
    },
    { code: 'autoA', name: '自适应1', width: 250 , render: renderAutoHeightCell },
    { code: 'autoB', name: '自适应2', width: 250 , render: renderAutoHeightCell }
  ]


  return <Table  dataSource={dataSource} columns={columns} />
}

ReactDOM.render(<Demo />, mountNode)
```\n### a50_tree\n
---
title: 树形数据展示
order: 50
date: 2021-04-06
---
让表格支持树形数据的展示，当数据中有 children 字段时会自动展示为树形表格。可以通过设置 indentSize 以控制每一层的缩进宽度。

[配置项](#treeMode)
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function renderOptions () {
    return (
      <div style={{display: 'flex'}}>
        <div style={{marginRight: '5px', cursor: 'pointer', color: '#5582F3'}}>编辑</div>
        <div style={{cursor: 'pointer', color: '#fb2323'}}>删除</div>
      </div>
    )
  }
  function makeChildren (prefix) {
    return [
      {
        id: `${prefix}-1`,
        title: '二级标题',
        dept: '应用部',
        dest: '云南大理',
        guide: 'Douglas Lee',
        children: [
          { id: `${prefix}-1-1`, title: '三级标题', dept: '平台大前端-UED', dest: '云南大理', guide: 'Douglas Lee' },
          { id: `${prefix}-1-2`, title: '三级标题', dept: '平台大前端-前端', dest: '云南大理', guide: 'Douglas Lee' },
        ],
      },
      {
        id: `${prefix}-2`,
        title: '二级标题',
        dept: '应用部',
        dest: '云南大理',
        guide: 'Douglas Lee',
        children: [
          { id: `${prefix}-2-1`, title: '三级标题', dept: '平台大前端-UED', dest: '云南大理', guide: 'Douglas Lee' },
          { id: `${prefix}-2-2`, title: '三级标题', dept: '平台大前端-前端', dest: '云南大理', guide: 'Douglas Lee' },
        ],
      },
      { id: `${prefix}-3`, title: '二级标题', dept: '应用部', dest: '云南大理', guide: 'Douglas Lee' },
    ]
  }
  const dataSource = [
    {
      id: '1',
      title: '一级标题',
      dept: '云苍穹-前端',
      dest: 'South Maddison',
      guide: 'Don Moreno',
      children: makeChildren('1'),
    },
    {
      id: '2',
      title: '一级标题',
      dept: '云苍穹-模型',
      dest: 'Emilhaven',
      guide: 'Douglas Richards',
      children: makeChildren('2'),
    },
    {
      id: '3',
      title: '一级标题',
      dept: '云苍穹-基础',
      dest: '云南大理',
      guide: 'Douglas Lee',
      children: makeChildren('3'),
    },
    {
      id: '4',
      title: '一级标题',
      dept: '云苍穹-体验',
      dest: '杭州千岛湖',
      guide: 'Eric Castillo',
      children: makeChildren('4'),
    },
    { id: '5', title: '一级标题', dept: '云苍穹-运营', dest: 'East Karl', guide: 'Herbert Patton' }
  ]
  const columns = [
    { code: 'title', name: '标题', width: 200 },
    { code: 'dept', name: '部门名称', width: 180 },
    { code: 'dest', name: '团建目的地', width: 160 },
    { code: 'guide', name: '当地导游', width: 160 },
    { lock: true, name: '操作', render: renderOptions, width: 200 }
  ]
  const [openKeys, onChangeOpenKeys] = React.useState(['4', '4-2'])

  const treeMode = {
      openKeys,
      onChangeOpenKeys
  }
  return (
    <div>
      <Table dataSource={dataSource} columns={columns} primaryKey={'id'} treeMode={treeMode} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### a60_columnLock\n
---
title: 锁定列
order: 60
---
设置 `column.lock=true` 即可锁列,锁定方向 取决于该列在 columns 中的下标：
- 下标为 0, 1, 2, ... 左侧锁定
- 下标为 n-1, n-2, n-3, ... 右侧锁定

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center', lock: true, },
    { code: 'order', name: '单据号', width: 200},
    { code: 'from', name: '来户', width: 200},
    { code: 'to', name: '往户', width: 200},
    { code: 'amount', name: '应付金额', width: 100, align: 'right'},
    { code: 'balance', name: '应收余额', width: 100, align: 'right', lock: true, }
  ]

  return <Table  style={{ width: 800, overflow: 'auto' }} dataSource={dataSource} columns={columns}  />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### a70_columnGroup\n
---
title: 列分组
order: 70
---
在 `columns.children=[...]` 中添加子节点，`<Table />` 会绘制相应的嵌套表头结构。
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [ expandStatus, setExpandStatus ] = React.useState({personTotal:true})
  const onChangeExtendStatus = (curStatus,changeValue) => {
      setExpandStatus(curStatus)
  }
  const occupations = ['UED', '客服', '产品', '运营', '前端', '数据']
  const dataSource = occupations.map((occupation) => ({
    occupation,
    hc_2014: 104,
    hc_2015: 168,
    hc_lfl: 50,
    age_2014: 30,
    age_2015: 32,
    age_lfl: 15,
    rate_2014_0: 0.3,
    rate_2014_1: 0.3,
    rate_2015_0: 0.45,
    rate_2015_1: 0.45,
    rate2_2014: 0.33,
    rate2_2015: 0.48,
  }))
  const columns = [
    { code: 'occupation', name: '职务', width: 120, align: 'center' },
    {
      name: '人数',
      width: 240,
      align: 'center',
      code: 'personTotal',
      features:{
         showExtendIcon:true,
      },
      children: [
        { code: 'hc_2014', name: '2014年', width: 80,align: 'center' },
        { code: 'hc_2015', name: '2015年', width: 80, align: 'center' },
        { code: 'hc_lfl', name: '同比增长', width: 80, align: 'center' },
      ],
    },
    {
      name: '年龄',
      code: 'age',
      width: 240,
      align: 'center',
      children: [
        { code: 'age_2014', name: '2014年' , width: 80, align: 'center' },
        { code: 'age_2015', name: '2015年' , width: 80, align: 'center' },
        { code: 'age_lfl', name: '同比增长' , width: 80, align: 'center' },
      ],
    },
    {
      name: '占比',
      code: 'percent',
      width: 160,
      align: 'center',
      children: [
        { code: 'rate_2014_0', name: '2014年' , width: 80, align: 'center' },
        { code: 'rate_2015_0', name: '2015年' , width: 80, align: 'center' },
      ],
    },
    {
      name: '占比2',
      code: 'percent_02',
      width: 160,
      align: 'center',
      children: [
        { code: 'rate_2014_1', name: '2014年', width: 80, align: 'center' },
        { code: 'rate_2015_1', name: '2015年', width: 80, align: 'center' }
      ]
    }
  ]
  return <Table className="bordered" dataSource={dataSource} columns={columns} columnResize={true} columnGroupExtend={{extendStatus:expandStatus,onChangeExtendStatus:onChangeExtendStatus}}/>
}

ReactDOM.render(<Demo />, mountNode)
```
\n### a80_columnDrag\n
---
title: 拖拽列排序
order: 80
---
属性[columnDrag](#columnDrag)配置时可以开启拖动表头来调整列的位置，目前支持受控的方式设置新的列顺序，否则顺序不会改变。

```jsx
import { Table } from '@kdcloudjs/kdesign'
import { useState } from 'react'
const Demo: React.FC = () => {
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const _columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, },
    { code: 'from', name: '来户', width: 200,  },
    { code: 'to', name: '往户', width: 200,  },
    { code: 'amount', name: '应付金额', width: 100, align: 'right',  },
    { code: 'balance', name: '应收余额', width: 100, align: 'right',  }
  ]

  const [columns, setColumns] = useState(_columns)

  const handleColumnDragStopped = (columnMoved, nextColumns) => {
     const columnSeq = nextColumns.reduce((result, col, colIndex) => {
        result[col.code] = colIndex
        return result
     }, {})

     setColumns(
       _columns.reduce((result, col) => {
          result[columnSeq[col.code]] = { ...col }
          return result
       }, [])
     )
  }


  return <Table dataSource={dataSource} columns={columns} columnDrag={{ onColumnDragStopped: handleColumnDragStopped }} />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### a90_columnResize\n
---
title: 列宽拖拽
order: 90
---
属性[columnResize](#columnResize)为`true`或`ColumnResizeOptions`时可以拖动表头来调整列的位置。
启用该功能后，`column.width`依然会生效，但优先级将低于`ColumnResizeOptions.columnSize`，会导致拖动过的列宽无法通过`column.width`去二次修改。如果希望列宽完全受控，可配置`ColumnResizeOptions.columnSize`和`ColumnResizeOptions.onChangeSize`来实现。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  // 此处配置的单据号列宽度100，优先级高于column配置的200
  const [columnSize, setColumnSize] = React.useState({ 'order': 100 })

  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, },
    { code: 'from', name: '来户', width: 200,  },
    { code: 'to', name: '往户', width: 200,  },
    { code: 'amount', name: '应付金额', width: 100, align: 'right',  },
    { code: 'balance', name: '应收余额', width: 100, align: 'right',  }
  ]

  return <Table
          dataSource={dataSource}
          columns={columns}
          columnResize={{
            maxSize: 500,
            columnSize,
            minSize: 60,
            onChangeSize: (newColumnSize) => setColumnSize(newColumnSize)
          }}
          style={{ width:640 }}
        />
}

ReactDOM.render(<Demo />, mountNode)
```\n### b100_editTable\n
---
title: 可编辑表格
order: 100
---
带单元格编辑功能的表格, 具体逻辑可以根据实际场景定制
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const initDataSource = [
    {"No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {"No":2,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {"No":3,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {"No":4,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {"No":5,"order":"AP-202009-00005","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const initColumns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, editable: true  },
    { code: 'from', name: '来户', width: 200, editable: true  },
    { code: 'to', name: '往户', width: 200, editable: true  },
    { code: 'amount', name: '应付金额', width: 100, align: 'right'},
    { code: 'balance', name: '应收余额', width: 100, align: 'right'}
  ]

  const [dataSource,setDataSource] = React.useState(initDataSource)
  const [activeCell, setActiveCell] = React.useState({ row: -1, col: -1 });

  const getCellProps = (col) => (value, record, rowIndex) => {
      return {
        style: {
        },
        onClick(event) {
          const { row: preRow, col: preCol } = activeCell
          if (preRow !== rowIndex || preCol !== col) {
            setActiveCell({ row: rowIndex, col })
          }
        }
      };
    };

  const style = {
      width:'100%',
      height:'30px',
      padding: '2px 10px',
      border: '1px solid #cccccc',
      borderRadius:'2px'
  }

  const Editor = ({ value, colIndex, rowIndex }) => {
    const [cellValue, setValue] = React.useState(value);
    const onChange = (event) => {
      setValue(event.target.value);
    };
    React.useEffect(() => {
      setValue(value);
    }, [value]);

    const onBlur = () => {
      const code = initColumns[colIndex].code
      const newData = [...dataSource]
      newData.splice(rowIndex,1,{ ...dataSource[rowIndex],[code]:cellValue })
      setDataSource(newData)
      setActiveCell({ row: -1, col:-1 })
    };

    return (
      <input
        style={{...style, fontSize: 12}}
        value={cellValue}
        autoFocus
        onChange={onChange}
        onBlur={onBlur}
      />
    );
  };

  const transAction = (col, colIndex) => {
      col.getCellProps = getCellProps(colIndex);
      if (!col.editable) {
          return col
      }
      col.render = (value, record, rowIndex) => {
      if (activeCell.row === rowIndex && activeCell.col === colIndex) {
          return  <Editor
                colIndex={colIndex}
                rowIndex={rowIndex}
                value={value}
              />
      } else {
          return <div style={{...style, display: 'flex' , 'alignItems': 'center'}}>{value}</div>;
      }
      };
      return col;
  };

  const columns = initColumns.map(transAction)

  return <Table dataSource={dataSource} columns={columns}  />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### b110_rowDetail\n
---
title: 行展开
order: 110
---
当表格内容较多不能一次性完全展示时，可设置行展开来展示。

[配置项](#rowDetail)
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id:"1","No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id:"2","No":2,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id:"3","No":3,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id:"4","No":4,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id:"5","No":5,"order":"AP-202009-00005","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]

  const rowDetail = {
      defaultOpenKeys: ['2'],
      hasDetail(row) {
        return ['1', '2', '3'].includes(row.id)
      },
      renderDetail(row) {
        return (
          <div style={{ margin: '8px', textAlign: 'left'  }}>
              <p>应付金额：{row.amount}</p>
              <p>应收余额：{row.balance}</p>
          </div>
        )
      },
   }

  return <Table
        columns={columns}
        dataSource={dataSource}
        primaryKey={'id'}
        rowDetail = {rowDetail}
    />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### b111_nestedTable\n
---
title: 嵌套子表格
order: 111
---
通过 options.renderDetail 渲染 BaseTable 可以实现表格嵌套。
```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id:"1","No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id:"2","No":2,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id:"3","No":3,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id:"4","No":4,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id:"5","No":5,"order":"AP-202009-00005","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]
  const rowDetail = {
      defaultOpenKeys: ['2'],
      renderDetail() {
        return (
          <Table
              style={{ boxShadow: '0 0 4px 1px #33333333', margin: 8 }}
              hasHeader={false}
              className="bordered compact"
              dataSource={dataSource}
              columns={columns}
            />
        )
      },
   }
  return <Table
        columns={columns}
        dataSource={dataSource}
        primaryKey={'id'}
        rowDetail = {rowDetail}
    />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### b150_pinnedRow\n
---
title: 合计行
order: 150
---

为表格设置footerDataSource来添加底部固定行。
footerDataSource与dataSource的格式一致

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id:"1","No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id:"2","No":2,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id:"3","No":3,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id:"4","No":4,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id:"5","No":5,"order":"AP-202009-00005","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' , aggType: 'sum' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' , aggType: 'avg' }
  ]

  // 获取合计行数据
  const getFooterDataSource = (dataSource, columns, seqField) => {
    const aggregateColumns = columns.filter(item => {
      return !!item.aggType
    })
    let footerDataSource = getCalculateData(dataSource, aggregateColumns)
    footerDataSource = Object.assign(footerDataSource, { [seqField]: '合计' })
    return Object.keys(footerDataSource).length === 0 ? [] : [footerDataSource]
  }

  const getFormatValue = (v) => {
    const reg = /(?=(\B\d{3})+$)/g //以三个数字结尾前面的空格
     v = (v+'').replace(reg,',')
     return v + '.00'
  }

  const getCalculateData = (rowdatas, aggregateColumns) => {
    const data = {}
    if (aggregateColumns && aggregateColumns.length > 0 && rowdatas) {
      aggregateColumns.forEach(l => {
        let colResult = 0
        let colNaNValCount = 0
        rowdatas.forEach((row, i) => {
          let v
          const temporaryVal = parseFloat(row[l.code].replace(',',''))
          if (isNaN(temporaryVal)) {
            v = 0
            if (!['avg', 'count'].includes(l.aggType)) {
              return
            }
            if (l.aggType === 'avg') { // 平均数需要记录空值的行
              colNaNValCount += 1
            }
          } else {
            v = temporaryVal
          }
          switch (l.aggType) {
            case 'sum': {
              if (v !== 0 || (!isNaN(temporaryVal) && v === 0)) {
                colResult = colResult + v
              }
              break
            }
            case 'min':
              colResult = Math.min(v, colResult)
              break
            case 'max':
              colResult = Math.max(v, colResult)
              break
            case 'avg': {
              colResult = colResult + v
              // 仅计算存在值的行
              const numberValRowCount = rowdatas.length - colNaNValCount
              if (i === rowdatas.length - 1 && numberValRowCount !== 0) {
                colResult = (colResult / numberValRowCount).toFixed(2)
              }
              break
            }
            case 'count':
              colResult = rowdatas.length
              break
            default:
              break
          }
        })
        data[l.code] = typeof colResult === 'string' ? getFormatValue(colResult) : getFormatValue(colResult.toString())
      })
    }
    return data
  }

  const footerDataSource = getFooterDataSource(dataSource,columns, 'seq')
  return <Table dataSource={dataSource} columns={columns}  footerDataSource={footerDataSource}/>
}

ReactDOM.render(<Demo />, mountNode)
```
\n### b170_rangeSelection\n
---
title: 范围选中
order: 170
---


长按单元格，然后拖动会有一个范围选中的效果。当`dataSource`更新时，选中效果会重置。属性`rangeSelection`为`{}`或设置`TableRangeSelection`时生效。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: { sortable: true, filterable: true }},
    { code: 'from', name: '来户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'to', name: '往户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'amount', name: '应付金额', width: 100, align: 'right', features: { sortable: true, filterable: true } },
    { code: 'balance', name: '应收余额', width: 100, align: 'right', features: { sortable: true, filterable: true } }
  ]

  const rangeSelection = {
    rangeSelectedChange:(params) => {
      console.log('rangeSelection params:', params)
    },
    preventkDefaultOfKeyDownEvent: true
  }

  return <Table
    dataSource={dataSource}
    columns={columns}
    rangeSelection={rangeSelection}
  />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### b171_rowDrag\n
---
title: 行拖拽
order: 303
---
给表格设置[rowDrag](#rowDrag)开启拖拽功能。长按拖拽单元格，可以拖动行位置进行插入，插入位置会在拖拽过程中有蓝色线标注

用法:
pipeline.use(features.rowDrag())


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

function Demo() {
  const dataSource = [
    {id: "1", "No":1,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"},
    {id: "2", "No":2,"order":"AP-202009-00001","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"},
    {id: "3", "No":3,"order":"AP-202009-00002","from":"陕西环宇科技","to":"深圳环球科技","amount":"246,800.00","balance":"5,300.00"},
    {id: "4", "No":4,"order":"AP-202009-00003","from":"陕西环宇科技","to":"深圳环球科技","amount":"216,800.00","balance":"5,400.00"},
    {id: "5", "No":5,"order":"AP-202009-00004","from":"陕西环宇科技","to":"深圳环球科技","amount":"236,800.00","balance":"1,500.00"}
  ]

  const columns = [
    { code: 'No', name: '序号', width: 60, align: 'center' },
    { code: 'order', name: '单据号', width: 200, features: { sortable: true, filterable: true }},
    { code: 'from', name: '来户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'to', name: '往户', width: 200, features: { sortable: true, filterable: true } },
    { code: 'amount', name: '应付金额', width: 100, align: 'right', features: { sortable: true, filterable: true } },
    { code: 'balance', name: '应收余额', width: 100, align: 'right', features: { sortable: true, filterable: true } }
  ]

  const rowDrag = {
    onDragEnd:(event) => {
      console.log('drag End:', event)
    }
  }

  return <Table
    dataSource={dataSource}
    columns={columns}
    rowDrag={rowDrag}
  />
}

ReactDOM.render(<Demo />, mountNode)
```
\n### b180_virtual\n
---
title: 虚拟列表
order: 180
---

数据量较大时，表格会自动开启虚拟滚动。你也可以通过表格的 [useVirtual](#虚拟滚动) 属性来调整虚拟滚动功能

> 注意虚模式需要表格有确定的宽高，所以你可以：
> 1. 设置表格自身的高度或最大高度（宽度同理），同时设置样式： style.overflow = 'auto'
> 2. 通过flex布局或者设置使父容器的宽高，使表格的宽高是确定的，并设置表格的样式： style.overflow = 'auto'


```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const data = React.useMemo(() => (
    Array.from(Array(100000)).map((item, index) => (
      {
        "id": index,
        "No":index,
        "order":"AP-202009-0000"+index,"from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"
      }
    ))
  ), [])

  const baseColumns = [
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]
  const columns = React.useMemo(() => (
    Array.from(Array(10)).reduce((acc, cur, index) => (
      acc.concat(baseColumns.map(item=>{
        return {...item, name: item.name + index}
      }))
    ),[{ code: 'No', name: '序号', width: 60, align: 'center', lock: true }])
  ),[])

  return (
    <div style={{ marginRight: 12 }}>
      <Table
      style={{ height: 600, width: 800, overflow: 'auto' }}
      isLoading={false}
      dataSource={data}
      columns={columns}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### b190_horizontalVirtual\n
---
title: 双向虚拟列表
order: 190
date: 2021-04-06
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Table } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const data = React.useMemo(() => (
    Array.from(Array(100000)).map((item, index) => (
      {
        "id": index,
        "No":index,
        "order":"AP-202009-0000"+index,"from":"陕西环宇科技","to":"深圳环球科技","amount":"26,800.00","balance":"5,200.00"
      }
    ))
  ), [])

  const baseColumns = [
    { code: 'order', name: '单据号', width: 200 },
    { code: 'from', name: '来户', width: 200 },
    { code: 'to', name: '往户', width: 200 },
    { code: 'amount', name: '应付金额', width: 100, align: 'right' },
    { code: 'balance', name: '应收余额', width: 100, align: 'right' }
  ]
  const columns = React.useMemo(() => (
    Array.from(Array(10)).reduce((acc, cur, index) => (
      acc.concat(baseColumns.map(item=>{
        return {...item, name: item.name + index}
      }))
    ),[{ code: 'No', name: '序号', width: 60, align: 'center', lock: true }])
  ),[])

  return (
    <div>
      <Table
        useVirtual={true}
        style={{ height: 600, width: 800, overflow: 'auto' }}
        dataSource={data}
        columns={columns}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# tabs
---
category: Components
type: 导航
order: 4
title: Tabs
subtitle: 页签
---

页签是一种将多个大块内容进行分组和隐藏的组织方式

## 使用场景

当有多个大块并列内容，且可以被分组和隐藏时

1、当内容区块太少时，不适合使用页签，建议使用折叠面板

2、页签不太适合2个以上层级的展示，层级过多时可以考虑将内容重组/选择树形菜单

3、信息之间不应该存在对比或并行关系，否则用户会在便签之间不断切换

## API

### Tabs

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| activeKey | 当前激活tabs面板的key | string\|number | - | 1.0.0 |
| className | tabs 器类名 | string | - | 1.0.0 |
| defaultActiveKey | 默认激活的tabs面板的key | string\|number | - | 1.0.0 |
| disabled | 禁用，tabs的禁用是禁用所有选项 | boolean | false | 1.0.0 |
| effect | 内置走马灯的切换动效`scrollx`,`fade`,`none` | string | none | 1.0.0 |
| noContainer | 是否不展示内容部分 | boolean | false | 1.0.0 |
| position | tabs显示位置，目前只支持设置`left` | string | - | 1.0.0 |
| size | tabs的尺寸，可选值：`middle` `small` | string | middle | 1.0.0 |
| type | tabs的类型，可选值`line`,`card`,`grid`,`dynamic` | string | line | 1.0.0 |
| onChange | 变化时回调函数 | Function(id: string\|number, event: Event) |  | 1.0.0 |

### Tabs.TabPane

单个tab页签，被标签包裹的部分会当成内容进行渲染，如果没有内容则把tab传入的当做内容来渲染

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| className | tabs 器类名 | string | - | 1.0.0 |
| disabled | 禁用当前的页签，禁用的页签会移至末尾 | boolean | false | 1.0.0 |
| key | 对应 activeKey | string | - | 1.0.0 |
| specialPane | 用于插入图标的位置，仅在`type='dynamic'`时生效，可选值`left`,`right`,`contextMenu`，`contextMenu`是右键下拉菜单内容 | string | - | 1.0.0 |
| tab | 当前tab显示的内容 | React.ReactNode | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-tabs-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-tabs-line-color-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tabs-card-color-background | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-tabs-color-background-disabled | - | transparent |
|  | --kd-c-tabs-color-text | --kd-g-color-text-secondary | #666 |
|  | --kd-c-tabs-color-text-active | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tabs-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tabs-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
| font | --kd-c-tabs-pane-font-size | --kd-g-font-size-middle | 14px |
| line-height | --kd-c-tabs-pane-height | - | 48px |
| motion | --kd-c-tabs-motion-timing-function | - | cubic-bezier(0.42, 0, 1, 1) |
|  | --kd-c-tabs-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-tabs-sizing-height | - | 48px |
|  | --kd-c-tabs-sizing-border | - | 1px |
|  | --kd-c-tabs-pane-sizing-height | - | 48px |
|  | --kd-c-tabs-pane-type-line-sizing-height-small | - | 32px |
|  | --kd-c-tabs-pane-type-line-sizing-height-middle | - | 32px |
|  | --kd-c-tabs-pane-type-dynamic-sizing-height | - | 32px |
|  | --kd-c-tabs-pane-text-sizing-max-width | - | - |
| spacing | --kd-c-tabs-pane-line-paddinng-horizontal | - | 20px |
|  | --kd-c-tabs-pane-card-paddinng-horizontal | - | 18px |
|  | --kd-c-tabs-pane-grid-paddinng-horizontal | - | 20px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  const [curKey, setCurKey] = React.useState<number>(1)
  const data = [
    { id: 1, name: 'TabPane1', content: 'TabPane1 Content' },
    { id: 2, name: 'TabPane2', content: 'TabPane2 Content' },
  ]
  const tabStyle = {
    marginBottom: '15px',
  }

  const showChange = (id) => {
    console.log('change id>>', id)
    setCurKey(id)
  }

  return (
    <>
      <div style={{ width: '500px' }}>
        <Tabs style={tabStyle} activeKey={curKey} onChange={showChange}>
          {data.map((item) => (
            <Tabs.TabPane key={item.id} tab={item.name}>
              {item.content}
            </Tabs.TabPane>
          ))}
        </Tabs>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### card\n
---
order: 1
title: 卡片类型
---

通过设置 `type = 'card'` 可变为卡片页签

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <div style={{ width: '500px' }}>
        <Tabs type="card" defaultActiveKey="TabPane1">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### disabled\n
---
order: 7
title: 禁用态
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const showChange = (id) => {
    console.log('id change =>', id)
  }
  return (
    <>
      <div style={{ width: '500px' }}>
        <Tabs disabled defaultActiveKey="TabPane1" onChange={showChange}>
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
        <br />
        <Tabs defaultActiveKey="TabPane1">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" disabled />
        </Tabs>
        <br />
        <Tabs type="card" disabled defaultActiveKey="TabPane1">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
        <br />
        <Tabs type="card" defaultActiveKey="TabPane2">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" disabled />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### dynamic\n
---
order: 8
title: 动态页签
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs, Button, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [panes, setPanes] = React.useState([
        { name: 'TabPane1', value: '1' },
        { name: 'TabPane2', value: '2' },
        { name: 'TabPane3', value: '3' },
        { name: 'TabPane4', value: '4' },
      ])
  const [activeKey, setActiveKey] = React.useState<number>(1)
  const [newTabIndex, setNewTabIndex] = React.useState<number>(0)

  const backHome = () => {
    setActiveKey((panes[0] && panes[0].value) || 0)
  }
  const add = () => {
    const activeKey = `newTab${newTabIndex + 1}`
    const newPanes = [...panes]
    newPanes.push({
      name: `new tab${newTabIndex}`,
      value: activeKey,
    })
    setPanes(newPanes)
    setActiveKey(activeKey)
    setNewTabIndex(newTabIndex + 1)
  }
  const remove = (target) => {
    const newPanes = panes.filter((pane) => {
      return String(pane.value) !== String(target)
    })
    setPanes(newPanes)
    setActiveKey((newPanes[0] && newPanes[0].value) || 0)
  }
  const setActive = (key) => {
    setActiveKey(key)
  }
  const closeOther = (key) => {
    const newPane = panes.find((pane) => {
      return String(pane.value) === String(key)
    })
    setPanes([newPane])
    setActiveKey((newPane && newPane.value) || 0)
  }
  const closeTrigger = (key) => {
    console.log('click key ==>', key)
    const newPanes = panes.filter((pane) => {
      return String(pane.value) !== String(key)
    })
    setPanes(newPanes)
    setActiveKey((newPanes[0] && newPanes[0].value) || 0)
  }
  const removeBtn = (
      <Button type="text" onClick={remove}>
        <Icon type="close" />
      </Button>
    )
  return (
    <>
        <div style={{ width: '500px' }}>
         <Button type="primary" onClick={add}>
          新建页签
        </Button>
          <Tabs type="dynamic" showScrollArrow activeKey={activeKey} onChange={setActive}>
            <Tabs.TabPane specialPane="left">
              <Icon type="workbench" onClick={backHome} style={{ color: '#999999' }} />
            </Tabs.TabPane>
            {panes.map((pane) => {
              return (
                <Tabs.TabPane key={pane.value} tab={pane.name} operations={[removeBtn]}>
                  {pane.name}
                </Tabs.TabPane>
              )
            })}
            <Tabs.TabPane specialPane="right">
              <Icon type="tips" className="tabs-right-operations-icon" />
              <Icon type="expand" className="tabs-right-operations-icon" />
              <Icon type="setting" className="tabs-right-operations-icon" />
            </Tabs.TabPane>
            <Tabs.TabPane specialPane="contextMenu">
              <div onClick={closeTrigger}>关闭当前</div>
              <div onClick={closeOther}>关闭其他</div>
            </Tabs.TabPane>
          </Tabs>
        </div>
      </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
```css
.tabs-right-operations-icon {
  font-size: 18px;
}
```\n### effect\n
---
order: 9
title: 内置切换效果
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const data = [
    { id: 1, name: 'TabPane1', content: 'TabPane1 Content' },
    { id: 2, name: 'TabPane2', content: 'TabPane2 Content' },
  ]
  return (
    <>
      <div style={{ width: '500px' }}>
        <div>默认：无动画</div>
        <Tabs defaultActiveKey={1} style={{ marginBottom: '10px' }}>
          {data.map((item) => (
            <Tabs.TabPane key={item.id} tab={item.name}>
              <div style={{ lineHeight: '30px', background: 'green', color: '#fff' }}>{item.content}</div>
            </Tabs.TabPane>
          ))}
        </Tabs>
        <br />
        <div>滑动</div>
        <Tabs defaultActiveKey={1} effect="scrollx" style={{ marginBottom: '10px' }}>
          {data.map((item) => (
            <Tabs.TabPane key={item.id} tab={item.name}>
              <div style={{ lineHeight: '30px', background: 'green', color: '#fff', textAlign: 'center' }}>
                {item.content}
              </div>
            </Tabs.TabPane>
          ))}
        </Tabs>
        <div>渐显</div>
        <Tabs defaultActiveKey={1} effect="fade" style={{ marginBottom: '10px' }}>
          {data.map((item) => (
            <Tabs.TabPane key={item.id} tab={item.name}>
              <div style={{ lineHeight: '30px', background: 'green', color: '#fff' }}>{item.content}</div>
            </Tabs.TabPane>
          ))}
        </Tabs>
      </div>
      <br />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### grid\n
---
order: 2
title: 栅格类型
---

通过设置 `type = 'grid'` 可变为栅格页签

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const carouselRef = React.useRef()
  const [curKey, setCurKey] = React.useState<number>(1)
  const [curBigKey, setCurBigKey] = React.useState<number>(1)
  const data = [
    { id: 1, name: 'TabPane1', content: 'TabPane1 Content' },
    { id: 2, name: 'TabPane2', content: 'TabPane2 Content' },
  ]
  const bigData = Array(20)
    .fill(0)
    .map((v, i) => {
      return {
        name: `TabPane${i}`,
        value: i,
      }
    })
  const tabStyle = {
    marginBottom: '15px',
  }
  const itemStyle = {
    height: '160px',
    lineHeight: '160px',
  }

  const showChange = (id) => {
    console.log('change id>>', id)
    setCurKey(id)
  }

  const showBigChange = (id) => {
    console.log('change id>>', id)
    setCurBigKey(id)
  }

  return (
    <>
      <div style={{ width: '500px' }}>
        <Tabs type="grid" style={tabStyle} activeKey={curKey} onChange={showChange}>
          {data.map((item) => (
            <Tabs.TabPane key={item.id} tab={item.name}>
              {item.content}
            </Tabs.TabPane>
          ))}
        </Tabs>

        <Tabs type="grid" style={tabStyle} disabled activeKey={curKey} onChange={showChange}>
          {data.map((item) => (
            <Tabs.TabPane key={item.id} tab={item.name} />
          ))}
        </Tabs>

        <Tabs type="grid" style={tabStyle} activeKey={curBigKey} onChange={showBigChange}>
          {bigData.map((item) => (
            <Tabs.TabPane key={item.value} tab={item.name} />
          ))}
        </Tabs>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### more\n
---
order: 5
title: 超长滚动
---

- 当页签过多超出容器宽度时，多余的页签会被收纳到更多按钮中
- 通过设置 `showScrollArrow` 可显示和隐藏两端的翻页按钮

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const data = Array(20)
    .fill(0)
    .map((v, i) => {
      return {
        name: `TabPane${i}`,
        value: i,
      }
    })
  const showChange = (id) => {
    console.log('id change =>', id)
  }
  return (
    <>
      <br />
      <div style={{ width: '500px' }}>
        <Tabs type="card" showScrollArrow defaultActiveKey={4}>
          {data.map((v) => (
            <Tabs.TabPane key={v.value} tab={v.name} />
          ))}
        </Tabs>
        <br />
        <Tabs showScrollArrow defaultActiveKey={2} onChange={showChange}>
          {data.map((v, i) => (
            <Tabs.TabPane key={v.value} tab={v.name} disabled={i === 2}/>
          ))}
        </Tabs>
      </div>
      <br />
      <div style={{ width: '500px', height: '300px' }}>
        <Tabs type="card" position="left" defaultActiveKey={0}>
          {data.map((v) => (
            <Tabs.TabPane key={v.value} tab={v.name} />
          ))}
        </Tabs>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### position-line\n
---
order: 4
title: 线型页签-页签位置
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [position, SetPosition] = React.useState('top')

  const setPosition = (position) => {
    setPosition(position)
  }
  const style = { marginRight: '10px' }
  const boxStyle =
      position === 'left' || position === 'right'
        ? { width: '120px', height: '300px' }
        : { width: '500px' }
  return (
    <>
        <div style={{ marginBottom: '20px', width: '350px'  }}>
          <Button type="primary" style={style} onClick={() => setPosition('top')}>
            top
          </Button>
          <Button
            type="primary"
            onClick={() => {
              setPosition('bottom')
            }}>
            bottom
          </Button>
          <div>position = {position}</div>
        </div>
        <div style={boxStyle}>
          <Tabs position={position} defaultActiveKey="TabPane1">
            <Tabs.TabPane key="TabPane1" tab="TabPane1" />
            <Tabs.TabPane key="TabPane2" tab="TabPane2" />
          </Tabs>
        </div>
      </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### position\n
---
order: 3
title: 卡片类型-页签位置
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [position,setPosition] = React.useState('left')

  const style = { marginRight: '10px' }
  const boxStyle =
      position === 'left' || position === 'right'
        ? { width: '500px', height: '300px' }
        : { width: '500px' }

  return (
    <>
        <div style={{ marginBottom: '20px', width: '300px' }}>
          <Button type="primary" style={style} onClick={() => setPosition('top')}>
            top
          </Button>
          <Button
            type="primary"
            style={style}
            onClick={() => {
              setPosition('left')
            }}>
            left
          </Button>
          <Button
            type="primary"
            style={style}
            onClick={() => {
              setPosition('right')
            }}>
            right
          </Button>
          <Button
            type="primary"
            onClick={() => {
              setPosition('bottom')
            }}>
            bottom
          </Button>
          <div>position = {position}</div>
        </div>
        <div style={boxStyle}>
          <Tabs type="card" position={position} defaultActiveKey="TabPane1">
            <Tabs.TabPane key="TabPane1" tab="TabPane1" />
            <Tabs.TabPane key="TabPane2" tab="TabPane2" />
          </Tabs>
        </div>
      </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### size\n
---
order: 6
title: 小尺寸样式
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tabs } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <>
      <div style={{ width: '500px' }}>
        <Tabs size="small" defaultActiveKey="TabPane1">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
        <br />
        <Tabs type="card" size="small" defaultActiveKey="TabPane1">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
      </div>
      <br />
      <div style={{ width: '500px', height: '300px' }}>
        <Tabs type="card" position="left" size="small" defaultActiveKey="TabPane1">
          <Tabs.TabPane key="TabPane1" tab="TabPane1" />
          <Tabs.TabPane key="TabPane2" tab="TabPane2" />
        </Tabs>
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# tag
---
category: Components
type: 展示
order: 4
title: Tag
subtitle: 标签
---

标签是一种用于标记和选择的标识元素
## 使用场景
- 需要突出标记和选择时
- 视觉样式要与按钮严格区分

## API

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| clickable | 是否可以点击 | boolean | false | - | 1.0.0 |
| closable | 是否可关闭, 只有当 `type` 为 `edit` 时才生效 | boolean | false | - | 1.0.0 |
| closeIcon | 关闭按钮 | ReactNode | - | `<Icon type="close">` | 1.0.0 |
| color | 标签色.自定义颜色值，比如 `#f00` ,只有 `type` 为 `attribute` 时才生效 | string | `process` | `process` `success` `warning` `error` `end` `expired` | 1.0.0 |
| disabled | 是否禁用, 只有当 `type` 为 `edit` 时才生效 | boolean | `false` | - | 1.0.0 |
| icon | 设置图标 | ReactNode | - | `<Icon type="tips">` | 1.0.0 |
| size | 标签大小 | string | `middle` | `small` `middle` `large` | 1.0.0 |
| type | 标签类型 | string | `status` | `status` `attribute` `text` `edit` | 1.0.0 |
| onClick | 点击时的回调,只有当 `clickable` 设置为 `true` 时才能触发 | function(e:Event) | - | - | 1.0.0 |
| onClose | 关闭时的回调 | function(e:Event) | - | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-tag-color-process | --kd-g-color-ongoing | #276ff5 |
|  | --kd-c-tag-color-success | --kd-g-color-success | #1ba854 |
|  | --kd-c-tag-color-warning | --kd-g-color-warning | #ff991c |
|  | --kd-c-tag-color-error | --kd-g-color-error | #fb2323 |
|  | --kd-c-tag-color-end | --kd-g-color-end | #666 |
|  | --kd-c-tag-color-expired | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-tag-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-tag-attribute-color-text | --kd-g-color-white | #fff |
|  | --kd-c-tag-edit-color-border | --kd-g-color-text-placeholder | #ccc |
|  | --kd-c-tag-edit-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-tag-edit-color-border-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tag-edit-cloesWrapper-color-background-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tag-edit-cloesWrapper-color-text-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tag-edit-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-tag-edit-color-background-disabled | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-tag-edit-color-text-disabled | --kd-g-color-border-strong | #d9d9d9 |
| font | --kd-c-tag-font-size-small | --kd-g-font-size-small | 12px |
|  | --kd-c-tag-font-size-middle | --kd-g-font-size-small | 12px |
|  | --kd-c-tag-font-size-large | --kd-g-font-size-middle | 14px |
| motion | --kd-c-tag-motion-duration | --kd-g-duration | 0.3s |
| radius | --kd-c-tag-radius-border | - | 10px |
| sizing | --kd-c-tag-sizing-height-small | - | 20px |
|  | --kd-c-tag-sizing-height-middle | - | 20px |
|  | --kd-c-tag-sizing-height-large | - | 24px |
|  | --kd-c-tag-sizing-max-width | - | - |
|  | --kd-c-tag-sizing-min-width | - | - |
| spacing | --kd-c-tag-spacing-padding-horizontal-small | - | 6px |
|  | --kd-c-tag-spacing-padding-horizontal-middle | - | 7px |
|  | --kd-c-tag-spacing-padding-horizontal-large | - | 8px |
\n## 示例\n
\n### attribute\n
---
title: 属性标签
order: 2
---

表示角色或单据的多种属性

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }
  return (
    <div>
      <Tag type="attribute" color="process" style={demoTagStyle}>
        司龄8年
      </Tag>

      <Tag type="attribute" color="success" style={demoTagStyle}>
        狮子座
      </Tag>

      <Tag type="attribute" color="warning" style={demoTagStyle}>
        深圳
      </Tag>

      <Tag type="attribute" color="error" style={demoTagStyle}>
        旅游
      </Tag>

      <Tag type="attribute" color="end" style={demoTagStyle}>
        猪猪女孩
      </Tag>

      <Tag type="attribute" color="expired" style={demoTagStyle}>
        颜值控
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### basic\n
---
title: 基本用法
order: 0
---

标签有三种类型：状态标签、属性标签、列表状态标签、可关闭标签

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }

  return (
    <div>
      <Tag type="status" style={demoTagStyle}>
        状态标签
      </Tag>

      <Tag type="attribute" style={demoTagStyle}>
        属性标签
      </Tag>

      <Tag type="text" style={demoTagStyle}>
        列表状态标签
      </Tag>

      <Tag type="edit" style={demoTagStyle}>
        动态标签
      </Tag>

      <Tag type="edit" closable style={demoTagStyle}>
        动态可编辑标签
      </Tag>

      <Tag type="edit" closable disabled style={demoTagStyle}>
        动态标签禁用态
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### click\n
---
title: 可操作的标签
order: 7
---

通过添加 clickable 和 closable 变为可点击和可关闭标签

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag, Message } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }

  function log() {
    Message.success({
      content: 'click',
      closable: true,
    })
  }

  function close() {
    Message.success({
      content: 'close',
      closable: true,
    })
  }

  function cancelClose(e) {
    e.preventDefault()
    Message.success({
      content: 'cancel close',
      closable: true,
    })
  }

  return (
    <div>
      <Tag type="attribute" clickable onClick={log} style={demoTagStyle}>
        click
      </Tag>

      <Tag type="edit" closable onClose={close} style={demoTagStyle}>
        close
      </Tag>

      <Tag type="edit" closable onClose={cancelClose} style={demoTagStyle}>
        cancelDefaultClose
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### color\n
---
title: 自定义颜色的标签
order: 4
---

只有当 `type = "attribute"` 才能设置自定义颜色

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }

  return (
    <div>
      <Tag type="attribute" color="#56a4ff" style={demoTagStyle}>
        #56a4ff
      </Tag>

      <Tag type="attribute" color="#41c6c7" style={demoTagStyle}>
        #41c6c7
      </Tag>

      <Tag type="attribute" color="#5f7feb" style={demoTagStyle}>
        #5f7feb
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### edit\n
---
title: 可编辑的标签
order: 8
---

标签有三种类型：状态标签、属性标签、列表状态标签、可关闭标签

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { margin: '0 6px 2px 0', pointerEvents: 'none' }
  const [tags, setTags] = React.useState<Array<string>>(['tag1', 'tag2', 'tag3'])

  const editWrapperStyle = {
    borderBottom: '1px solid #ccc',
    width: '300px',
    display: 'flex',
    flexWrap: 'wrap',
    padding: '4px 0 2px 0',
  }
  const inputStyle = {
    outline: 0,
    width: '4px',
    border: 0,
    fontSize: '12px',
    flex: 1,
    padding: 0,
    height: '18px',
    lineHeight: '18px',
    marginBottom: '4px',
  }

  const textInput = React.useRef(null)
  const editWrapper = React.useRef(null)
  const tagsNode = tags.map((v, i) => (
    <Tag type="edit"closable key={i} className="customTag" style={demoTagStyle} data-id={i} onClose={(e) => handleTagRemove(e)}>
      {v}
    </Tag>
  ))

  let mouseClientX = 0;
  let mouseClientY = 0;

  function handleWrapperClick(e) {
    if (e.target !== e.currentTarget) {
      return
    }
    textInput.current.focus()
  }

  function handleWrapperMousemove(e) {
    if (tags.length === 0 || editWrapper.current.querySelector('.customTag').style.pointerEvents === 'auto') {
      return
    }
    if (mouseClientX !== e.clientX && mouseClientY !== e.clientY) {
      mouseClientX = e.clientX
      mouseClientY = e.clientY

      Array.from(editWrapper.current.querySelectorAll('.customTag')).map((dom) => {
        dom.style.pointerEvents = 'auto'
      })
    }
  }

  function handleKeyDown(e) {
    Array.from(editWrapper.current.querySelectorAll('.customTag')).map((dom) => {
      dom.style.pointerEvents = 'none'
    })
    if (e.keyCode !== 8 && e.keyCode !== 13 && e.keyCode !== 46) {
      return
    }

    if (e.keyCode === 8 || e.keyCode === 46) {
      const text = textInput.current.value
      if (!text) {
        const newV = tags.filter((v, i, self) => i !== self.length - 1)
        setTags(newV)
      }
    }

    if (e.keyCode === 13) {
      const text = textInput.current.value.trim()
      if (text) {
        addTag(text)
      }
    }
  }

  function handleTagRemove(e) {
    e.preventDefault()
    const index = +e.currentTarget.parentNode.getAttribute('data-id')
    const newV = tags.filter((v, i) => i !== index)
    setTags(newV)
  }

  function handleInputBlur(e) {
    const text = e.target.value
    if (text) {
      addTag(text)
    }
  }

  function addTag(text) {
    if (text.length > 25) {
      text = text.substring(0, 25) + '...'
    }
    const newV = tags.concat([text])
    setTags(newV)

    textInput.current.value = ''
  }

  return (
    <>
      <div
        className="editWrapper"
        style={editWrapperStyle}
        onClick={handleWrapperClick}
        ref={editWrapper}
        onMouseMove={handleWrapperMousemove}>
        {tagsNode}
        <input type="text" style={inputStyle} onKeyDown={handleKeyDown} onBlur={handleInputBlur} ref={textInput} />
      </div>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### icon\n
---
title: 带图标的标签
order: 5
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }
  const demoIconStyle = { marginLeft: '8px' }

  return (
    <div>
      <Tag type="status" icon={<Icon type="add-solid" />} style={demoTagStyle}>
        状态标签
      </Tag>

      <Tag type="attribute" icon={<Icon type="add-solid" />} style={demoTagStyle}>
        属性标签
      </Tag>

      <Tag type="status" style={demoTagStyle}>
        标签 <Icon type="add-solid" style={demoIconStyle} />
      </Tag>

      <Tag type="attribute" style={demoTagStyle}>
        标签 <Icon type="add-solid" style={demoIconStyle} />
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### size\n
---
title: 标签大小
order: 6
---

标签有大、中、小三种尺寸：small、 middle、 large

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }

  return (
    <div>
      <Tag type="status" style={demoTagStyle}>
        状态标签
      </Tag>

      <Tag type="status" size="middle" style={demoTagStyle}>
        状态标签
      </Tag>

      <Tag type="status" size="large" style={demoTagStyle}>
        状态标签
      </Tag>

      <Tag type="text" style={demoTagStyle}>
        列表状态标签
      </Tag>

      <Tag type="text" size="middle" style={demoTagStyle}>
        列表状态标签
      </Tag>

      <Tag type="text" size="large" style={demoTagStyle}>
        列表状态标签
      </Tag>

      <Tag type="edit" closable style={demoTagStyle}>
        可关闭标签
      </Tag>

      <Tag type="edit" closable size="middle" style={demoTagStyle}>
        可关闭标签
      </Tag>

      <Tag type="edit" closable size="large" style={demoTagStyle}>
        可关闭标签
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### status\n
---
title: 状态标签
order: 1
---

状态标签分为 6 种：

- `process` 标示审核中或者等待种的状态（例如：审核中、等待付款、等待审核）
- `success` 标示已完成或者成功、通过等状态（例如：已提交、审核通过、已付款）
- `warning` 轻度警示：紧急/催办/提醒
- `error` 轻度警示：驳回/超期/禁用
- `end` 标示暂停或者终止等状态（例如：暂存、提交终止）
- `expired` 标示已废弃或者过期等的状态（例如：已废弃、已过期）

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }
  return (
    <div>
      <Tag type="status" color="process" style={demoTagStyle}>
        在办
      </Tag>

      <Tag type="status" color="success" style={demoTagStyle}>
        提交/最新/转交/已启用
      </Tag>

      <Tag type="status" color="warning" style={demoTagStyle}>
        紧急/重要/催办
      </Tag>

      <Tag type="status" color="error" style={demoTagStyle}>
        驳回/已禁用
      </Tag>

      <Tag type="status" color="end" style={demoTagStyle}>
        暂存/未启用
      </Tag>

      <Tag type="status" color="expired" style={demoTagStyle}>
        过期
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### text\n
---
title: 列表状态标签
order: 3
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tag } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const demoTagStyle = { marginRight: '8px' }
  return (
    <div>
      <Tag type="text" color="process" style={demoTagStyle}>
        等待付款
      </Tag>

      <Tag type="text" color="success" style={demoTagStyle}>
        审核通过
      </Tag>

      <Tag type="text" color="warning" style={demoTagStyle}>
        催办
      </Tag>

      <Tag type="text" color="error" style={demoTagStyle}>
        驳回
      </Tag>

      <Tag type="text" color="end" style={demoTagStyle}>
        暂存
      </Tag>

      <Tag type="text" color="expired" style={demoTagStyle}>
        过期
      </Tag>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# timeline
---
category: Components
type: 展示
order: 9
title: Timeline
subtitle: 时间轴
---

时间轴是一种按时间顺序展示信息的组件。

## 何时使用

- 当有一系列信息需按时间排列时，可正序和倒序。
- 需要有一条时间轴进行视觉上的串联时。

## API

### Timeline

时间轴。

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| labelWidth | label的宽度 | number | 70 | 1.0.0 |
| lineHeight | Item内容区的行高 | number | 18 | 1.0.0 |
| mode | 通过设置 `mode` 可以改变时间轴和内容的相对位置 | `left` \| `alternate` \| `right` | - | 1.0.0 |
| pending | 指定最后一个幽灵节点是否存在或内容 | boolean \| string \| ReactNode | false | 1.0.0 |
| pendingDot | 当最后一个幽灵节点存在時，指定其时间图点 | string \| ReactNode | &lt;LoadingOutlined /> | 1.0.0 |
| reverse | 节点排序 | boolean | false | 1.0.0 |

### Timeline.Item

时间轴的每一个节点。

| 参数     | 说明                                                        | 类型                | 默认值 | 版本 |
| -------- | ----------------------------------------------------------- | ------------------- | ------ | --- |
| color    | 指定圆圈颜色 `blue`, `red`, `green`, `gray`，或自定义的色值 | string              | `blue` | 1.0.0 |
| dot      | 自定义时间轴点                                              | string \| ReactNode | -      | 1.0.0 |
| label    | 设置标签                                                    | ReactNode           | -      | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-timeline-finished-color | --kd-g-color-theme | #5582f3 |
|  | --kd-c-timeline-error-color | --kd-g-color-error | #fb2323 |
|  | --kd-c-timeline-success-color | --kd-g-color-success | #1ba854 |
|  | --kd-c-timeline-disabled-color | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-timeline-line-color | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-timeline-label-color-text | - | #666666 |
|  | --kd-c-timeline-content-color-text | --kd-g-color-text-primary | #212121 |
| font | --kd-c-timeline-content-font-size | --kd-g-font-size-small | 12px |
| sizing | --kd-c-timeline-sizing-width | - | 1px |
|  | --kd-c-timeline-content-sizing-max-width | - | - |
|  | --kd-c-timeline-content-sizing-min-width | - | - |
| spacing | --kd-c-timeline-spacing-padding-bottom | - | 24px |
\n## 示例\n
\n### alternate\n
---
order: 3
title: 交替展现
---

内容在时间轴两侧轮流出现。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Timeline mode="alternate">
      <Timeline.Item>节点内容一 2021-10-01</Timeline.Item>
      <Timeline.Item color="green">节点内容二 2021-10-01</Timeline.Item>
      <Timeline.Item dot={<Icon type="waiting" style={{ fontSize: 16 }} />}>
       节点内容三 2021-10-01
      </Timeline.Item>
      <Timeline.Item color="red">节点内容四 2021-10-01</Timeline.Item>
      <Timeline.Item>节点内容五 2021-10-01</Timeline.Item>
      <Timeline.Item dot={<Icon type="waiting" style={{ fontSize: 16 }} />}>节点内容六 2021-10-01</Timeline.Item>
    </Timeline>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
order: 0
title: 基本用法
---

基本的时间轴。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Timeline>
      <Timeline.Item>节点内容一</Timeline.Item>
      <Timeline.Item>节点内容二</Timeline.Item>
      <Timeline.Item>节点内容三</Timeline.Item>
      <Timeline.Item>节点内容四</Timeline.Item>
    </Timeline>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### color\n
---
order: 1
title: 圆圈颜色
---

圆圈颜色，绿色用于已完成、成功状态，红色表示告警或错误状态，蓝色可表示正在进行或其他默认状态，灰色表示未完成或失效状态。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Timeline>
      <Timeline.Item color="green">创建服务站点 2021-11-01</Timeline.Item>
      <Timeline.Item color="green">创建服务站点 2021-11-01</Timeline.Item>
      <Timeline.Item color="red">
        <p>解决初始网络问题 1</p>
        <p>解决初始网络问题 2</p>
        <p>解决初始网络问题 3 2021-11-02</p>
      </Timeline.Item>
      <Timeline.Item>
        <p>技术测试 1</p>
        <p>技术测试 2</p>
        <p>技术测试 3 2021-11-02</p>
      </Timeline.Item>
      <Timeline.Item color="gray">
        <p>技术测试 1</p>
        <p>技术测试 2</p>
        <p>技术测试 3 2021-11-02</p>
      </Timeline.Item>
      <Timeline.Item color="gray">
        <p>技术测试 1</p>
        <p>技术测试 2</p>
        <p>技术测试 3 2021-11-02</p>
      </Timeline.Item>
    </Timeline>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### custom\n
---
order: 4
title: 自定义时间轴点
---

可以设置为图标或其他自定义元素。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Timeline>
      <Timeline.Item dot={<Icon type="right-solid" />} color="green">
        Done
      </Timeline.Item>
      <Timeline.Item>Ongoing</Timeline.Item>
      <Timeline.Item>Started</Timeline.Item>
      <Timeline.Item>Not Started</Timeline.Item>
    </Timeline>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### label\n
---
order: 6
title: 标签
---

使用 `label` 标签单独展示时间。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline, Radio } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [mode, setMode] = React.useState<string>('left')

  const onChange = (e) => {
    setMode(e.target.value)
  }

  return (
    <>
      <Radio.Group
        onChange={onChange}
        value={mode}
        style={{
          marginBottom: 20,
        }}>
        <Radio value="left">Left</Radio>
        <Radio value="right">Right</Radio>
        <Radio value="alternate">Alternate</Radio>
      </Radio.Group>
      <Timeline mode={mode} style={{ width: 500 }}>
        <Timeline.Item label="2021-11-01">创建服务站点</Timeline.Item>
        <Timeline.Item label="2021-11-01 09:12:11">解决初始网络问题</Timeline.Item>
        <Timeline.Item>技术测试</Timeline.Item>
        <Timeline.Item label="2021-11-01 09:12:11">正在解决的网络问题</Timeline.Item>
      </Timeline>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### pending\n
---
order: 2
title: 最后一个及排序
---

当任务状态正在发生，还在记录过程中，可用幽灵节点来表示当前的时间节点，当 pending 为真值时展示幽灵节点，如果 pending 是 React 元素可用于定制该节点内容，同时 pendingDot 将可以用于定制其轴点。reverse 属性用于控制节点排序，为 false 时按正序排列，为 true 时按倒序排列。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline, Button } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  const [reverse, setReverse] = React.useState<boolean>(false)

  const handleClick = () => {
    setReverse(!reverse)
  }

  return (
    <div>
        <Timeline pending="Recording..." reverse={reverse}>
          <Timeline.Item>创建服务站点 2021-11-01</Timeline.Item>
          <Timeline.Item>解决初始网络问题 2021-11-01</Timeline.Item>
          <Timeline.Item>技术测试 2021-11-01</Timeline.Item>
        </Timeline>
        <Button type="primary" style={{ marginTop: 16 }} onClick={handleClick}>
          Toggle Reverse
        </Button>
      </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### right\n
---
title: 右侧时间轴点
order: 5
---

时间轴点可以在内容的右边。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Timeline } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Timeline mode="right">
      <Timeline.Item>创建服务站点 2021-11-01</Timeline.Item>
      <Timeline.Item>解决初始网络问题 2021-11-01</Timeline.Item>
      <Timeline.Item color="red">技术测试 2021-11-01</Timeline.Item>
      <Timeline.Item>正在解决的网络问题 2021-11-01</Timeline.Item>
    </Timeline>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# tooltip
---
category: Components
type: 反馈
order: 4
title: Tooltip
subtitle: 文字提示
---

文字提示是一种显示内容帮助信息的气泡式弹出框。

## 使用场景

### 在以下情况下使用文字提示

- 解释图标按钮时使用。
- 文字显示不全时使用。
- 显示帮助信息时使用。

### 在以下情况请勿使用文字提示

帮助信息中包含判断操作时，建议使用气泡确认框。

## API

| 参数 | 说明     | 类型                         | 默认值 | 版本  |
| ---- | -------- | ---------------------------- | ------ | ----- |
| tip  | 提示文字 | ReactNode \| () => ReactNode | -      | 1.0.0 |

### 共享 API

以下为 Tooltip、Popconfirm、Dropdown 共享的 API。

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| arrow | 是否显示浮层小箭头 | boolean | true | 1.6.14 |
| defaultVisible | 默认显隐 | boolean | false | 1.0.0 |
| disabled | 是否禁用 | boolean | false | 1.0.0 |
| getPopupContainer | 浮层渲染父节点，默认渲染到 body 上 | function(locatorNode) | () => document.body | 1.0.0 |
| getTriggerElement | 触发显示浮层的元素, 默认就是定位元素 | function(locatorNode) | (locatorNode) => locatorNode | 1.0.0 |
| mouseEnterDelay | 延时显示浮层秒数 | number | 0.1 | 1.0.0 |
| mouseLeaveDelay | 延时隐藏浮层秒数 | number | 0.1 | 1.0.0 |
| popperClassName | 浮层类名 | string | - | 1.0.0 |
| popperStyle | 浮层样式 | object | - | 1.8.13 |
| popperOuterClassName | 浮层最外层类名 | string | - | 1.8.13 |
| popperOuterStyle | 浮层最外层样式 | object | - | 1.0.0 |
| placement | 浮层位置，可选 `top` `left` `right` `bottom` `topLeft` `topRight` `bottomLeft` `bottomRight` `leftTop` `leftBottom` `rightTop` `rightBottom` | string | `top` | 1.0.0 |
| scrollHidden | 滚动时浮层是否可关闭 | boolean | false | 1.0.0 |
| clickToClose | 点击浮层是否可关闭 | boolean | true | 1.0.0 |
| trigger | 触发行为，有 `hover` \| `focus` \| `click` \| `contextMenu` 四个行为可选，可使用数组设置多个触发行为 | string \| string\[] | `hover` | 1.0.0 |
| visible | 手动控制浮层显隐 | boolean | false | 1.0.0 |
| onVisibleChange | 显示隐藏的回调 | (visible, reason:IReason, payload:IPayload) => void | - | 1.8.29 |
| autoPlacement | 溢出边界时改变 placement，默认镜向翻动 | boolean | true | 1.8.10 |
| autoPlacementList | 溢出边界时，placement 备选展示位置参考 placement | placement\[] | - | 1.8.10 |
| customerModifiers | 自定义修饰符 [参考 popper](https://popper.js.org/docs/v2/modifiers/) | (modifiers: Partial<Modifier<any, any>>\[]) => Partial<Modifier<any, any>>\[] | - | 1.8.10 |



# Ref
- 1.7.59 后对Tooltip进行了全面升级，ref也进行了升级，升级前需注意对DOM元素获取的变化

| 参数 | 说明 | 类型 | 版本 |
| --- | --- | --- | --- |
| dom | 弹窗DOM | HTMLElement \| null | 1.7.59 |
| triggerOpen | 内部弹窗开关方法 | (nextOpen: boolean, reason?: IReason, delay?: number, payload?: IPayload) => void | 1.8.29 |
| visible | 内部visible | boolean | 1.7.59 |
| subPopupRefs | 嵌套弹窗 Ref 集合 | - | 1.8.29 |


# onVisibleChange.IReason

- 其它组件:（如 `Dropdown` / `Select` / `DatePicker` / `ColorPicker` / `CityPicker` / `Cascader`）使用时也会触发 IReason，下列简称`其它组件`

| 参数             | 说明                                                     | 版本   |
| ---------------- | -------------------------------------------------------- | ------ |
| click            | 点击，仅在 placement 为 click 时出现                     | 1.8.28 |
| hover            | 悬停，仅在 placement 为 hover 时出现                     | 1.8.28 |
| focus            | 聚集，仅在 placement 为 focus 时出现                     | 1.8.28 |
| contextMenu      | 点击右键，仅在 placement 为 contextMenu 时出现           | 1.8.28 |
| clickToClose     | 再次次点击触发元素关闭，仅在 clickToClose 为 true 时出现 | 1.8.28 |
| clickOutside     | 点击外部关闭                                             | 1.8.28 |
| parentHidden     | 嵌套 tooltip 中，父级关闭                                | 1.8.28 |
| scroll           | 滚动导致的关闭，仅在 scrollHidden 为 true 时出现         | 1.8.28 |
| selectPopperItem | `其它组件` 选中弹窗选项触发关闭                          | 1.8.28 |
| keyEnter         | `其它组件` 点击回车或其它按键时触发关闭，payload中传入键名   | 1.8.29 |
| unknown          | 受控或其它情况值的改变                                   | 1.8.28 |

# onVisibleChange.IPayload
- payload 在触发条件为 clickOutside、otherEnter 时会传值
- 内部 clickOutside 触发条件： isPopper（弹窗本身）、isReference（触发元素） 、isSubPopper（嵌套弹窗） 均为false

| 参数 | 说明 | 版本 |
| --- | --- | --- |
| event | 事件 event | 1.8.29 |
| popperDom | 弹窗DOM，clickOutside时传值 | 1.8.29 |
| referenceDom | 触发元素DOM，clickOutside时传值 | 1.8.29 |
| subPopupRefs | 嵌套弹窗ref集合，clickOutside时传值 | 1.8.29 |
| enterKey | 触发键名，otherEnter时传值 | 1.8.29 |


## Design Token

| 分类    | 组件 token                                | 全局 token                | 默认值  |
| ------- | ----------------------------------------- | ------------------------- | ------- |
| color   | --kd-c-tooltip-color-text                 | --kd-g-color-text-primary | #212121 |
|         | --kd-c-tooltip-color-background           | --kd-g-color-background   | #fff    |
| font    | --kd-c-tooltip-color-text                 | --kd-g-font-size-small    | 12px    |
| radius  | --kd-c-tooltip-radius-border              | --kd-g-radius-border      | 2px     |
| sizing  | --kd-c-tooltip-sizing-max-width           | -                         | 360px   |
| spacing | --kd-c-tooltip-spacing-padding-vertical   | -                         | 8px     |
|         | --kd-c-tooltip-spacing-padding-horizontal | -                         | 12px    |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

简单用法。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tooltip } from '@kdcloudjs/kdesign'
import type { ITooltipProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const hover: ITooltipProps['trigger'] = 'hover'

  return (
    <Tooltip trigger={hover} tip="一行最多显示20个字符，超过的字符可折行显示，建议最多不要超过40个字符">
      <span>Mouse over will show Tooltip</span>
    </Tooltip>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### controll\n
---
title: 受控显示
order: 0
---

受控显示

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tooltip, Switch, Input } from '@kdcloudjs/kdesign'
import type { ITooltipProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [visible, setVisible] = React.useState<ITooltipProps['visible']>(false)

  return (
  <>
    <Tooltip tip="一行最多显示20个字符，超过的字符可折行显示，建议最多不要超过40个字符" visible={visible} trigger="click">
      <Input borderType="bordered" prefix="KDesign" suffix="Kdesign" />
    </Tooltip>
    <Switch checkedChildren="显示" unCheckedChildren="隐藏" onChange={(value) => setVisible(value)} />
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### function\n
---
title: 显示隐藏的回调
order: 0
---

显示隐藏的回调, 打开控制台查看。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tooltip, Button } from '@kdcloudjs/kdesign'
import type { ITooltipProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [test, setTest] = React.useState(0)
  const onClick = () => {
    const t = test + 1
    console.log('test', t)
    setTest(t)
  }
  const onVisibleChange: ITooltipProps['onVisibleChange'] = (visible, reason, payload) => {
    console.log('onVisibleChange', visible, reason, payload, test)
  }

  return (
    <Tooltip
      tip={
        <div>
          <Button onClick={onClick}>test</Button>
        </div>
      }
      trigger="click"
      onVisibleChange={onVisibleChange}>
      <span>Mouse over will show Tooltip</span>
    </Tooltip>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### placement\n
---
order: 1
title: 位置
---

有12个位置可供选择。

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tooltip, Button } from '@kdcloudjs/kdesign'
import type { ITooltipProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const text: ITooltipProps['tip'] = <span>一行最多显示20个字符，超过的字符可折行显示，建议最多不要超过40个字符</span>
  const buttonWidth = 70
  const buttonStyle = {
    width: 70,
    marginRight: 8,
    marginBottom: 8,
  }
  return (
    <div className="demo">
      <div style={{ marginLeft: buttonWidth + 4, whiteSpace: 'nowrap' }}>
        <Tooltip placement="topLeft" tip={text}>
          <Button style={buttonStyle}>TL</Button>
        </Tooltip>
        <Tooltip placement="top" tip={text}>
          <Button style={buttonStyle}>Top</Button>
        </Tooltip>
        <Tooltip placement="topRight" tip={text}>
          <Button style={buttonStyle}>TR</Button>
        </Tooltip>
      </div>
      <div style={{ width: buttonWidth, float: 'left' }}>
        <Tooltip placement="leftTop" tip={text}>
          <Button style={buttonStyle}>LT</Button>
        </Tooltip>
        <Tooltip placement="left" tip={text}>
          <Button style={buttonStyle}>Left</Button>
        </Tooltip>
        <Tooltip placement="leftBottom" tip={text}>
          <Button style={buttonStyle}>LB</Button>
        </Tooltip>
      </div>
      <div style={{ width: buttonWidth, marginLeft: buttonWidth * 4 + 24 }}>
        <Tooltip placement="rightTop" tip={text}>
          <Button style={buttonStyle}>RT</Button>
        </Tooltip>
        <Tooltip placement="right" tip={text}>
          <Button style={buttonStyle}>Right</Button>
        </Tooltip>
        <Tooltip placement="rightBottom" tip={text}>
          <Button style={buttonStyle}>RB</Button>
        </Tooltip>
      </div>
      <div style={{ marginLeft: buttonWidth + 4, clear: 'both', whiteSpace: 'nowrap' }}>
        <Tooltip placement="bottomLeft" tip={text}>
          <Button style={buttonStyle}>BL</Button>
        </Tooltip>
        <Tooltip placement="bottom" tip={text}>
          <Button style={buttonStyle}>Bottom</Button>
        </Tooltip>
        <Tooltip placement="bottomRight" tip={text}>
          <Button style={buttonStyle}>BR</Button>
        </Tooltip>
      </div>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### trigger\n
---
title: 点击触发
order: 0
---

点击触发

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tooltip } from '@kdcloudjs/kdesign'
import type { ITooltipProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const click: ITooltipProps['trigger'] = 'click'

  return (
  <>
    <Tooltip tip="一行最多显示20个字符，超过的字符可折行显示，建议最多不要超过40个字符" trigger={click}>
      <span>Mouse over will show Tooltip</span>
    </Tooltip>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### visiable\n
---
title: 默认显隐
order: 0
---

默认显示

```tsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tooltip } from '@kdcloudjs/kdesign'
import type { ITooltipProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const click: ITooltipProps['trigger'] = 'click'
  return (
  <>
    <Tooltip tip="一行最多显示20个字符，超过的字符可折行显示，建议最多不要超过40个字符" defaultVisible trigger="click">
      <span>Mouse over will show Tooltip</span>
    </Tooltip>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# transfer
---
category: Components
type: 表单
order: 15
title: Transfer
subtitle: 穿梭框
---
穿梭框是一种将两组数据进行互换的组件。
## 何时使用

- 穿梭模式：当两组互斥的数据需要进行数据转移时。
- 比起 Select 和 TreeSelect，穿梭框占据更大的空间，可以展示可选项的更多信息。

<br />
穿梭选择框用直观的方式在两栏中移动元素，完成选择行为。
<br />
选择一个或以上的选项后，点击对应的方向键，可以把选中的选项移动到另一栏。其中，左边一栏为 `source`，右边一栏为 `target`，API 的设计也反映了这两个概念

## API

### Transfer

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| dataSource | 数据源，其中的数据将会被渲染到左边一栏中，`targetKeys` 中指定的除外 | TransferItem: \{ key: string; title?: string; description?: string; disabled?: boolean; [name: string]: any \}\[] | \[] | 1.0.0 |
| disabled | 是否禁用 | boolean | false | 1.0.0 |
| filterOption | 接收 `inputValue` `option` 两个参数，当 `option` 符合筛选条件时，应返回 true，反之则返回 false | (inputValue, option): boolean | - | 1.0.0 |
| footer | 底部渲染函数 | (props) => ReactNode | - | |
| listStyle | 两个穿梭框的自定义样式 | object\|({direction: `left` \| `right`}) => object | - | 1.0.0 |
| noDataContent | 两个穿梭框无数据时候的展示 | ReactNode\|({direction: `left` \| `right`}) => ReactNode | 暂无数据 | 1.0.0 |
| oneWay | 展示为单向样式 | boolean | false | 1.0.0 |
| operations | 操作文案集合，顺序从上至下 | string\[] | \[`>`, `<`] | 1.0.0 |
| pagination | 使用分页样式，自定义渲染列表下无效 | boolean \| { pageSize: number } | false | 1.0.0 |
| searchPlaceholder | 搜索框placeholder集合，顺序从左至右 | string\[] | \[`请输入需要搜索的内容`, `请输入需要搜索的内容`] | 1.6.2 |
| render | 每行数据渲染函数，该函数的入参为 `dataSource` 中的项，返回值为 ReactElement。或者返回一个普通对象，其中 `label` 字段为 ReactElement，`value` 字段为 title | (record) => ReactNode | - | 1.0.0 |
| selectedKeys | 设置哪些项应该被选中 | string\[] | \[] | 1.0.0 |
| showSearch | 是否显示搜索框 | boolean | false | 1.0.0 |
| showSelectAll | 是否展示全选勾选框 | boolean | true | 1.0.0 |
| targetKeys | 显示在右侧框数据的 key 集合 | string\[] | \[] | 1.0.0 |
| titles | 标题集合，顺序从左至右 | string\[] | \[`可选列表`, `已选列表`] | 1.0.0 |
| onChange | 选项在两栏之间转移时的回调函数 | (targetKeys, direction, moveKeys): void | - | 1.0.0 |
| onSearch | 搜索框内容时改变时的回调函数 | (direction: `left` \| `right`, value: string): void | - | 1.0.0 |
| onSelectChange | 选中项发生改变时的回调函数 | (sourceSelectedKeys, targetSelectedKeys): void | - | 1.0.0 |

## 方法
| 名称 | 描述 | 参数 | 版本 |
| --- | --- | --- |
| clearSearch | 清空某个面板的搜索关键词 | -/'left'/'right',指定需要清空的左右/左/右面板的搜索框 | 1.6.5 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-transfer-color-background-disabled | --kd-g-color-background-contain-disabled | #f5f5f5 |
|  | --kd-c-transfer-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-transfer-list-item-color-background-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-transfer-header-color-background | - | #f5f5f5 |
| font | --kd-c-transfer-font-size | - | 12px |
| sizing | --kd-c-transfer-list-item-sizing-height | - | 32px |
|  | --kd-c-transfer-list-item-content-sizing-height | - | 320px |
|  | --kd-c-transfer-header-sizing-height | - | 36px |
|  | --kd-c-transfer-search-sizing-height | - | 32px |
|  | --kd-c-transfer-pagination-sizing-height | - | 36px |
|  | --kd-c-transfer-list-sizing-width | - | 250px |
| spacing | --kd-c-transfer-spacing-horizontal | - | 14px |
| text | --kd-c-transfer-list-item-color-text-checked | --kd-g-color-theme | #5582f3 |
|  | --kd-c-transfer-list-item-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-transfer-search-icon-color-text-prefix | - | #999 |
|  | --kd-c-transfer-search-icon-color-text-suffix | - | #bbb |
|  | --kd-c-transfer-search-icon-color-text-suffix-hover | - | #999 |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本用法
---

<br>基本的穿梭框。

展示了 `dataSource`、`targetKeys`、每行的渲染函数 `render` 以及回调函数 `onChange` `onSelectChange` 的用法。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Transfer } from '@kdcloudjs/kdesign'
import type { ITransferProps } from '@kdcloudjs/kdesign'

const Demo = () => {
  const mockData: ITransferProps['dataSource'] = []
  for (let i = 1; i < 20; i++) {
    mockData.push({
      key: i.toString(),
      title: `选项${i}`,
      description: `选项描述${i}`,
      disabled: i % 6 === 0
    })
  }
  const oriTargetKeys: ITransferProps['targetKeys'] = mockData.filter((item) => + item.key % 3 >= 1).map((item) => item.key)
  const [targetKeys, setTargetKeys] = React.useState(oriTargetKeys)
  const [selectedKeys, setSelectedKeys] = React.useState<ITransferProps['selectedKeys']>([])
  const handleChange: ITransferProps['onChange'] = (nextTargetKeys, direction, moveKeys) => {
    setTargetKeys(nextTargetKeys)
    console.log('targetKeys: ', nextTargetKeys)
    console.log('direction: ', direction)
    console.log('moveKeys: ', moveKeys)
  }
  const handleSelectChange: ITransferProps['onSelectChange'] = (sourceSelectedKeys, targetSelectedKeys) => {
    setSelectedKeys([...sourceSelectedKeys, ...targetSelectedKeys])
    console.log('sourceSelectedKeys: ', sourceSelectedKeys)
    console.log('targetSelectedKeys: ', targetSelectedKeys)
  }
  return (
    <Transfer
      dataSource={mockData}
      targetKeys={targetKeys}
      selectedKeys={selectedKeys}
      onChange={handleChange}
      onSelectChange={handleSelectChange}
      render={(item) => item.title}
      style={{
        marginBottom: 16
      }}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### oneway\n
---
order: 1
title: 单向模式
---

<br>通过`oneWay`属性将穿梭框转为单向模式

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Transfer } from '@kdcloudjs/kdesign'
import type { ITransferProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const mockData: ITransferProps['dataSource'] = []
  for (let i = 1; i < 20; i++) {
    mockData.push({
      key: i.toString(),
      title: `选项${i}`,
      description: `选项描述${i}`,
      disabled: i % 6 === 0,
    })
  }
  const oriTargetKeys = mockData.filter((item) => +item.key % 3 >= 1).map((item) => item.key)

  const [targetKeys, setTargetKeys] = React.useState<ITransferProps['targetKeys']>(oriTargetKeys)
  const [selectedKeys, setSelectedKeys] = React.useState<ITransferProps['selectedKeys']>([])
  const handleChange: ITransferProps['onChange'] = (nextTargetKeys, direction, moveKeys) => {
    setTargetKeys(nextTargetKeys)
    console.log('targetKeys: ', nextTargetKeys)
    console.log('direction: ', direction)
    console.log('moveKeys: ', moveKeys)
  }

  const handleSelectChange: ITransferProps['onSelectChange'] = (sourceSelectedKeys, targetSelectedKeys) => {
    setSelectedKeys([...sourceSelectedKeys, ...targetSelectedKeys])
    console.log('sourceSelectedKeys: ', sourceSelectedKeys)
    console.log('targetSelectedKeys: ', targetSelectedKeys)
  }

  return (
    <Transfer
      dataSource={mockData}
      targetKeys={targetKeys}
      selectedKeys={selectedKeys}
      onChange={handleChange}
      onSelectChange={handleSelectChange}
      render={(item) => item.title}
      style={{ marginBottom: 16 }}
      oneWay
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### pagination\n
---
order: 4
title: 分页
---

<br>大数据下使用分页。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Transfer } from '@kdcloudjs/kdesign'
import type { ITransferProps } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const mockData: ITransferProps['dataSource'] = []
  for (let i = 1; i < 20; i++) {
    mockData.push({
      key: i.toString(),
      title: `选项${i}`,
      description: `选项描述${i}`,
      disabled: i % 6 === 0,
    })
  }
  const oriTargetKeys = mockData.filter((item) => +item.key % 3 >= 1).map((item) => item.key)

  const [targetKeys, setTargetKeys] = React.useState<ITransferProps['targetKeys']>(oriTargetKeys)
  const [selectedKeys, setSelectedKeys] = React.useState<ITransferProps['selectedKeys']>([])
  const handleChange: ITransferProps['onChange'] = (nextTargetKeys) => {
    setTargetKeys(nextTargetKeys)
  }

  const handleSelectChange: ITransferProps['onSelectChange'] = (sourceSelectedKeys, targetSelectedKeys) => {
    setSelectedKeys([...sourceSelectedKeys, ...targetSelectedKeys])
  }

  return (
    <Transfer
      dataSource={mockData}
      targetKeys={targetKeys}
      selectedKeys={selectedKeys}
      onChange={handleChange}
      onSelectChange={handleSelectChange}
      render={(item) => item.title}
      pagination
      style={{ marginBottom: 16 }}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### render-item\n
---
order: 3
title: 自定义渲染行数据
---

<br>自定义渲染每一个 Transfer Item，可用于渲染复杂数据。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Transfer } from '@kdcloudjs/kdesign'
import type { ITransferProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const mockData: ITransferProps['dataSource'] = []
  for (let i = 1; i < 20; i++) {
    mockData.push({
      key: i.toString(),
      title: `选项${i}`,
      description: `选项描述${i}`,
      disabled: i % 6 === 0,
    })
  }
  const oriTargetKeys = mockData.filter((item) => +item.key % 3 >= 1).map((item) => item.key)

  const [targetKeys, setTargetKeys] = React.useState<ITransferProps['targetKeys']>(oriTargetKeys)
  const [selectedKeys, setSelectedKeys] = React.useState<ITransferProps['selectedKeys']>([])
  const handleChange: ITransferProps['onChange'] = (nextTargetKeys) => {
    setTargetKeys(nextTargetKeys)
  }

  const handleSelectChange: ITransferProps['onSelectChange'] = (sourceSelectedKeys, targetSelectedKeys) => {
    setSelectedKeys([...sourceSelectedKeys, ...targetSelectedKeys])
  }

  const renderItem: ITransferProps['render'] = (item) => {
    const customLabel = (
      <span className="custom-item">
        {item.title} - {item.description}
      </span>
    )
    return {
      label: customLabel, // lable需要使用ReactNode类型用于渲染item
      value: item.title, // 用于标题还有搜索过滤
    }
  }

  return (
    <Transfer
      dataSource={mockData}
      targetKeys={targetKeys}
      selectedKeys={selectedKeys}
      onChange={handleChange}
      onSelectChange={handleSelectChange}
      render={renderItem}
      style={{ marginBottom: 16 }}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### senior\n
---
order: 5
title: 高级功能
---

<br>穿梭框高级用法，可配置操作文案，可配置穿梭框标题，可配置无数据展示，可定制宽高。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Transfer, Button } from '@kdcloudjs/kdesign'
import type { ITransferProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const mockData: ITransferProps['dataSource'] = []
  const oriTargetKeys: ITransferProps['targetKeys'] = []

  const [targetKeys, setTargetKeys] = React.useState<ITransferProps['targetKeys']>(oriTargetKeys)
  const [selectedKeys, setSelectedKeys] = React.useState<ITransferProps['selectedKeys']>([])
  const handleChange: ITransferProps['onChange'] = (nextTargetKeys) => {
    setTargetKeys(nextTargetKeys)
  }

  const handleSelectChange: ITransferProps['onSelectChange'] = (sourceSelectedKeys, targetSelectedKeys) => {
    setSelectedKeys([...sourceSelectedKeys, ...targetSelectedKeys])
  }

  const listStyle = {
    width: '300px',
    height: '400px',
  }

  const noDataContent: ITransferProps['noDataContent'] = ({ direction }) => {
    if (direction === 'left') {
      return <div>Source is empty~</div>
    } else {
      return <div>Target is empty~</div>
    }
  }

  const renderFooter = () => (
    <Button size="small" style={{ float: 'right', margin: 5 }}>
      reload
    </Button>
  )

  return (
    <Transfer
      dataSource={mockData}
      targetKeys={targetKeys}
      selectedKeys={selectedKeys}
      onChange={handleChange}
      onSelectChange={handleSelectChange}
      render={(item) => item.title}
      listStyle={listStyle}
      titles={['Source', 'Target']}
      operations={['to right', 'to left']}
      noDataContent={noDataContent}
      footer={renderFooter}
      style={{ marginBottom: 16 }}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### show-search\n
---
order: 2
title: 带搜索框
---

<br>带搜索框的穿梭框，可以通过 `filterOption` 自定义搜索函数，对正确的结果需返回 `true`,反之返回`false`。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Transfer } from '@kdcloudjs/kdesign'
import type { ITransferProps, ITransferRef } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const mockData: ITransferProps['dataSource'] = []
  for (let i = 1; i < 20; i++) {
    mockData.push({
      key: i.toString(),
      title: `选项${i}`,
      description: `选项描述${i}`,
      disabled: i % 6 === 0,
    })
  }
  const oriTargetKeys = mockData.filter((item) => +item.key % 3 >= 1).map((item) => item.key)

  const [targetKeys, setTargetKeys] = React.useState<ITransferProps['targetKeys']>(oriTargetKeys)
  const [selectedKeys, setSelectedKeys] = React.useState<ITransferProps['selectedKeys']>([])
  const transerDom = React.useRef<ITransferRef>(null)
  React.useEffect(() => {
    // transerDom.current?.clearSearch()
  }, [])
  const handleChange: ITransferProps['onChange'] = (nextTargetKeys) => {
    setTargetKeys(nextTargetKeys)
  }

  const handleSelectChange: ITransferProps['onSelectChange'] = (sourceSelectedKeys, targetSelectedKeys) => {
    setSelectedKeys([...sourceSelectedKeys, ...targetSelectedKeys])
  }

  const filterOption: ITransferProps['filterOption'] = (inputValue, option) => {
    return option.title.includes(inputValue)
  }

  return (
    <Transfer
      dataSource={mockData}
      targetKeys={targetKeys}
      selectedKeys={selectedKeys}
      onChange={handleChange}
      onSelectChange={handleSelectChange}
      render={(item) => item.title}
      showSearch
      filterOption={filterOption}
      searchPlaceholder={['自定义的左placeholder', '自定义的右placeholder']}
      style={{ marginBottom: 16 }}
    />
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# tree-select
---
category: Components
type: 表单
title: TreeSelect
subtitle: 树选择器
---

## 使用场景

## API

| 属性 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| allowClear | 支持清除 | boolean | false | 1.7.0 |
| autoFocus | 默认获取焦点 | boolean | false | 1.7.0 |
| borderType | 边框类型 | `underline` `bordered` `none` | `underline` | 1.7.0 |
| clearIcon | 自定义的清空图标 | ReactNode | - | 1.7.0 |
| defaultOpen | 是否默认展开下拉菜单 | boolean | false | 1.7.0 |
| defaultValue | 指定默认选中的条目 | string \| string\[]<br />number \| number\[] | - | 1.7.0 |
| disabled | 是否禁用 | boolean | false | 1.7.0 |
| dropdownClassName | 下拉菜单的 className 属性 | string | - | 1.7.0 |
| dropdownRender | 自定义下拉框内容 | (originNode: ReactNode) => ReactNode | - | 1.7.9 |
| dropdownStyle | 下拉菜单的 style 属性 | CSSProperties | - | 1.7.0 |
| filterTreeNode | 根据输入项进行筛选，默认用 treeNodeFilterProp 的值作为要筛选的 TreeNode 的属性值 | function(treeNode: TreeNode, inputValue: string) (函数需要返回 bool 值) | - | 1.7.0 |
| getPopupContainer | 菜单渲染父节点。默认渲染到 body 上，如果你遇到菜单滚动定位问题，试试修改为滚动的区域，并相对其定位。[示例](https://codesandbox.io/s/4j168r7jw0) | function(triggerNode) | () => document.body | 1.7.0 |
| listHeight | 设置弹窗最大滚动高度 | number | - | 1.7.21 |
| maxTagCount | 最多显示多少个 tag | number | - | 1.7.0 |
| maxTagPlaceholder | 隐藏 tag 时显示的内容 | ReactNode \| function(omittedValues) | - | 1.7.0 |
| mode | 下拉框模式（设置单选或多选） | `single` `multiple` | `single` | 1.7.0 |
| notFoundContent | 当下拉列表为空时显示的内容 | ReactNode | `暂无数据` | 1.7.0 |
| treeNodeFilterProp | 输入项过滤对应的 treeNode 属性 | string | title | 1.7.0 |
| treeNodeLabelProp | 作为显示的 prop 设置 | string | title | 1.7.0 |
| placeholder | 选择框默认文字 | string | - | 1.7.0 |
| showArrow | 是否显示下拉小箭头 | boolean | true | 1.7.0 |
| showSearch | 是否展示搜索框 | boolean | true | 1.7.0 |
| showTreeIcon | 是否展示节点图标 | boolean | false | 1.7.0 |
| virtual | 是否开启虚滚动 | boolean | `true` | `true` `false` | 1.7.0 |
| size | 选择框大小 | `large` \| `middle` \| `small` | `middle` | 1.7.0 |
| status | 设置校验状态 | string | `-` | `error` | 1.7.37 |
| suffixIcon | 自定义的选择框后缀图标 | ReactNode | - | 1.7.0 |
| switcherIcon | 自定义树节点的折叠/展开图标 | ReactNode \| [ReactNode, ReactNode] | - | 1.7.0 |
| tagRender | 自定义 tag 内容，多选时生效 | (props) => ReactNode | - | 1.7.0 |
| treeCheckStrictly | checkable 状态下节点选择是否完全受控 | boolean | `false` | 1.7.0 |
| treeData | treeNodes 数据 | array<{value, title, children, [disabled, selectable, checkable]}> | - | 1.7.0 |
| treeDefaultExpandAll | 默认展开所有树节点 | boolean | false | 1.7.0 |
| treeExpandedKeys | 设置展开的树节点 | string[] | - | 1.7.0 |
| treeExpandOnClickNode | 是否在点击节点的时候展开或者收缩节点， 默认值为 false，只有点箭头图标的时候才会展开或者收缩节点 | boolean | `false` | `true` `false` | 1.7.0 |
| treeIcon | 自定义树节点图标 | ReactNode \| (props) => ReactNode | - | 1.7.0 |
| treeLoadData | 异步加载数据 | function(node) | - | 1.7.0 |
| value | 指定当前选中的条目 | string \| string\[] | - | 1.7.0 |
| onBlur | 失去焦点时回调 | function | - | 1.7.0 |
| onChange | 选中树节点时调用此函数 | function(key, node) | - | 1.7.0 |
| onClear | 清除内容时回调 | function | - | 1.7.0 |
| onFocus | 获得焦点时回调 | function | - | 1.7.0 |
| onlyExpandOnClickIcon | 是否通过点击图标进行展开收起 | boolean | - | 1.7.16 |
| onSearch | 文本框值变化时回调 | function(value: string) | - | 1.7.0 |
| onSelect | 被选中时调用 | function(value, {checked: bool, node, event}) | - | 1.7.0 |
| onTreeExpand | 展示节点时调用 | function(expandedKeys, {event, node}) | - | 1.7.0 |
| onVisibleChange | 显示隐藏的回调 | (visible) => void | - | 1.7.0 |

更多属性请参考 [Tooltip](/components/tooltip/#API)。

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-tree-select-dropdown-color-background | --kd-g-color-background | #fff |
|  | --kd-c-tree-select-item-color-background-disabled | - | #fff |
|  | --kd-c-tree-select-color-background | - | #f5f5f5 |
|  | --kd-c-tree-select-color-background-selected | --kd-g-color-theme-3 | rgb(227, 238, 255) |
|  | --kd-c-tree-select-color-border | --kd-g-color-input | #999 |
|  | --kd-c-tree-select-color-border-foucs | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tree-select-color-border-hover | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tree-select-border-color-border | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-tree-select-placeholder-color-text | - | #b2b2b2 |
|  | --kd-c-tree-select-item-color-text-selected | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tree-select-footer-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-tree-select-footer-color-text-selected | - | #0e5fd8 |
|  | --kd-c-tree-select-item-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-tree-select-color-background-disabled | - | #f5f5f5 |
|  | --kd-c-tree-select-color-text-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-tree-select-arrow-icon-color-text-disabled | - | #b2b2b2 |
|  | --kd-c-tree-select-single-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-tree-select-icon-clear-color-text | - | #d9d9d9 |
|  | --kd-c-tree-select-icon-clear-color-text-hover | - | #999 |
|  | --kd-c-tree-select-color-error | --kd-g-color-error | #fb2323 |
| font | --kd-c-tree-select-dropdown-font-size | - | 12px |
|  | --kd-c-tree-select-font-size-large | - | 16px |
|  | --kd-c-tree-select-font-size-middle | - | 14px |
|  | --kd-c-tree-select-font-size-small | - | 12px |
| line-height | --kd-c-tree-select-dropdown-line-height | - | 22px |
|  | --kd-c-tree-select-line-height-large | - | 28px |
|  | --kd-c-tree-select-line-height-middle | - | 22px |
|  | --kd-c-tree-select-line-height-small | - | 14px |
| radius | --kd-c-tree-select-radius-border | --kd-g-radius-border | 2px |
|  | --kd-c-tree-select-bordered-radius-border | - | 2px |
| sizing | --kd-c-tree-select-item-sizing-height | - | 22px |
|  | --kd-c-tree-select-sizing-height-large | - | 36px |
|  | --kd-c-tree-select-sizing-height-middle | - | 32px |
|  | --kd-c-tree-select-sizing-height-small | - | 24px |
| spacing | --kd-c-tree-select-bordered-spacing-padding-left | - | 8px |
|  | --kd-c-tree-select-wrapper-spacing-padding | - | 1px 28px 1px 0 |
|  | --kd-c-tree-select-dropdown-node-spacing-padding-horizontal | - | 16px |
|  | --kd-c-tree-select-dropdown-spacing-padding-vertical | - | 8px |
| z-index | --kd-c-tree-select-z-index | --kd-g-z-index-popper | 1050 |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本使用
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }
  const [value, setValue] = React.useState<string>('')
  const handleChange = (value) => {
    setValue(value)
  }

  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={data}
        value={value}
        allowClear
        placeholder="请输入名称"
        style={style}
        onChange={handleChange}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### borderType\n
---
order: 3
title: 边框类型
---

我们提供带下边框、全边框和无边框三种边框类型的输入框，配置属性 borderType 即可在这三种类型间切换。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: 230,
    marginRight: 20,
  }

  const borderTypes = ['none', 'underline', 'bordered']
  return (
    <>
      {borderTypes.map((type) => (
        <TreeSelect key={type} borderType={type} treeData={data} allowClear placeholder="请输入名称" style={style} />
      ))}
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
order: 2
title: 禁用
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }
  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={data}
        defaultValue={'0-1'}
        allowClear
        disabled
        placeholder="请输入名称"
        style={style}/>
      <br />
      <br />
      <TreeSelect
        treeData={data}
        disabled
        defaultValue={['0-1']}
        allowClear
        mode="multiple"
        placeholder="请输入名称"
        style={style}/>
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### loadData\n
---
order: 8
title: 异步加载
---

数据量较大时使用异步加载，需要在数据中传入 isLeaf 标明叶子节点

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
  },
  {
    key: '1',
    title: '1',
  },
  {
    key: '2',
    title: '2',
    isLeaf: true,
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }

  const [treeData, setTreeData] = React.useState(data)
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>([])

  const onExpand = (expandedKeys) => {
    setExpandedKeys(expandedKeys)
  }

  const updateTreeData = (list, key, children) => {
    return list.map((node) => {
      if (node.key === key) {
        return { ...node, children }
      }
      if (node.children) {
        return { ...node, children: updateTreeData(node.children, key, children) }
      }
      return node
    })
  }

  const onLoadData = ({ key, children }) => {
    return new Promise((resolve) => {
      if (children) {
        resolve()
        return
      }
      setTimeout(() => {
        setTreeData((origin) =>
          updateTreeData(origin, key, [
            {
              title: `${key}-0`,
              key: `${key}-0`,
            },
            {
              title: `${key}-1`,
              key: `${key}-1`,
            },
          ]),
        )
        resolve()
      }, 1000)
    })
  }

  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={treeData}
        allowClear
        style={style}
        virtual={false}
        expandedKeys={expandedKeys}
        treeLoadData={onLoadData}
        onTreeExpand={onExpand} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### maxTagCount\n
---
order: 4
title: 限制多选tag
---

最多显示多少个 tag, 以及隐藏 tag 时显示的内容

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }
  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={data}
        defaultValue={['0', '0-1', '0-0']}
        allowClear
        mode="multiple"
        maxTagCount={2}
        maxTagPlaceholder={(data) => `总共${data.length}项`}
        placeholder="请输入名称"
        style={style}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### multiple\n
---
order: 1
title: 多选
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }
  const [value, setValue] = React.useState<Array<string>>([])
  const handleChange = (value) => {
    console.log('value', value)
    setValue(value)
  }
  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={data}
        value={value}
        allowClear
        mode="multiple"
        placeholder="请输入名称"
        style={style}
        onChange={handleChange} />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### switcherIcon\n
---
order: 6
title: 自定义展开、收起图标
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect, Icon } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }
  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={data}
        allowClear
        switcherIcon={[<Icon type="unfold" key="unfold" />, <Icon type="fold" key="fold" />]}
        placeholder="请输入名称"
        style={style}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### treeIcon\n
---
order: 5
title: 自定义树节点图标
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect, Icon } from '@kdcloudjs/kdesign'

const data = [
  {
    key: '0',
    title: '0',
    children: [
      {
        key: '0-0',
        title: '0-0',
        children: [],
      },
      {
        key: '0-1',
        title: '0-1',
        children: [],
      },
    ],
  },
  {
    key: '1',
    title: '1',
    children: [
      {
        key: '1-0',
        title: '1-0',
        children: [],
      },
      {
        key: '1-1',
        title: '1-1',
        children: [
          {
            key: '1-1-0',
            title: '1-1-0',
            children: [
              {
                key: '1-1-0-0',
                title: '1-1-0-0',
                children: [],
              },
            ],
          },
          {
            key: '1-1-1',
            title: '1-1-1',
            children: [
              {
                key: '1-1-1-0',
                title: '1-1-1-0',
                children: [],
              },
            ],
          },
        ],
      },
      {
        key: '1-2',
        title: '1-2',
        children: [],
      },
    ],
  },
  {
    key: '2',
    title: '2',
    children: [],
  },
  {
    key: '3',
    title: '3',
    children: [],
  },
]

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }

  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={data}
        allowClear
        showTreeIcon
        treeIcon={<Icon type="notice" />}
        placeholder="请输入名称"
        style={style}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### virtual\n
---
order: 7
title: 大数据
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { TreeSelect } from '@kdcloudjs/kdesign'

const dataFactory = (leafLength = 1000, level = 0, maxLevel = 3, preKey = 0) => {
  const treeData = []
  for (let i = 0; i < leafLength; i++) {
    const key = preKey ? `${preKey}-${i}` : `${i}`
    let _level = level
    const node = { title: key, key }
    if (_level <= maxLevel) {
      _level++
      node.children = dataFactory(3, _level, maxLevel, key)
    }
    treeData.push(node)
  }
  return treeData
}

const Demo: React.FC = () => {
  const style = {
    width: '100%',
  }

  return (
    <div style={{ width: '300px' }}>
      <TreeSelect
        treeData={dataFactory(200, 0, 2)}
        allowClear
        placeholder="请输入名称"
        style={style}
        virtual={true}
        dropdownStyle={{ height: 200 }}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# tree
---
category: Components
type: 导航
order: 6
title: Tree
subtitle: 树控件
---

树是一种可以展示多个层级，且具有收起展开功能的组件。

## 使用场景

需要查看大量、具有层级关系的数据时。

## API
### Tree props

| 属性 | 说明 | 类型 | 默认值 | 可选值 | 版本 |
| --- | --- | --- | --- | --- | --- |
| checkable | 是否可选，为 true 时会在节点前添加复选框 | boolean | `false` | `true` `false` | 1.0.0 |
| checkedKeys | （受控）已选树节点 | string[] | - | - | 1.0.0 |
| checkStrictly | checkable 状态下节点选择是否完全受控 | boolean | `false` | `true` `false` | 1.0.0 |
| defaultExpandAll | 默认展开所有节点 | boolean | `false` | `true` `false` | 1.0.0 |
| defaultExpandedKeys | 默认展开指定的树节点 | string[] | - | - | 1.0.0 |
| defaultExpandParent | 默认展开父节点 | boolean | `false` | `true` `false` | 1.0.0 |
| defaultExpandRoot | 默认展开根节点 | boolean | `false` | `true` `false` | 1.0.0 |
| defaultSelectedKeys | 默认选中的树节点 | string[] | [] | - | 1.0.0 |
| disabled | 禁用树，开启后所有节点将不能选中和拖拽 | boolean | `false` | `true` `false` | 1.0.0 |
| draggable | 设置节点可拖拽 | boolean | `false` | `true` `false` | 1.0.0 |
| expandedKeys | （受控）展开指定的树节点 | string[] | - | - | 1.0.0 |
| expandOnClickNode | 是否在点击节点的时候展开或者收缩节点， 默认值为 true，如果为 false，则只有点箭头图标的时候才会展开或者收缩节点 | boolean | `true` | `true` `false` | 1.5.5 |
| expandOnFilterNode | 过滤时是否显示过滤节点的下级 | boolean | `false` | `true` `false` | 1.7.46 |
| filterTreeNode | 对树节点进行筛选时执行的方法，返回 true 表示这个节点可以显示，返回 false 则表示这个节点会被隐藏 | function(node) | - | - | 1.5.3 |
| filterValue | 节点过滤关键字 | string | - | - | 1.5.3 |
| height | 设置虚拟滚动容器高度 | number | - | - | 1.0.0 |
| icon | 自定义树节点图标 | ReactNode \| (props) => ReactNode | - | - | 1.0.0 |
| loadData | 异步加载数据 | function(node) | - | 1.5.5 |
| scrollToKey | 滚动到某个树节点 | string | - | - | 1.0.0 |
| selectedKeys | （受控）设置选中的树节点 | string[] | - | - | 1.0.0 |
| showIcon | 是否展示节点图标 | boolean | `false` | `true` `false` | 1.0.0 |
| switcherIcon | 自定义树节点的折叠/展开图标 | ReactNode \| \[ReactNode, ReactNode\] | - | - | 1.0.0 |
| treeData | 树节点数据 | array<{key, title, children, [disabled, selectable]}> | - | - | 1.0.0 |
| virtual | 是否开启虚滚动 | boolean | `true` | `true` `false` | 1.0.0 |
| onCheck | 点击复选框触发的回调 | function(checkerKeys, {checked: bool, node, event, halfCheckedKeys}) | - | - | 1.0.0 |
| onDragEnd | dragend 触发时调用 | function({event, node}) | - | - | 1.0.0 |
| onDragEnter | dragenter 触发时调用 | function({event, node}) | - | - | 1.0.0 |
| onDragLeave | dragleave 触发时调用 | function({event, node}) | - | - | 1.0.0 |
| onDragOver | dragover 触发时调用 | function({event, node}) | - | - | 1.0.0 |
| onDragStart | 开始拖拽时调用的回调 | function({event, node}) | - | - | 1.0.0 |
| onDrop | drop 触发时调用 | function({event, node, dragNode, dragNodesKeys, dropPosition: -1 \| 0 \| 1}) | - | - | 1.0.0 |
| onExpand | 展开/收起节点时触发的回调 | function(expandedKeys, {expanded: bool, node}) | - | - | 1.0.0 |
| onSelect | 点击树节点触发 | function(selectedKeys, {checked: bool, node, event}) | - | - | 1.0.0 |
| setTreeNodeStyle | 渲染树节点触发 | (node) => Map<string, string> | - | - | 1.0.0 |
| setTreeNodeClassName | 渲染树节点触发 | (node) => String | - | - | 1.0.0 |
| estimatedItemSize | 树节点高度 | number | 28 | - | 1.0.0 |
| renderExtra | 渲染树节点额外内容 | (props: node) => ReactNode | - | - | 1.8.16 |

### TreeNode props

| 属性         | 说明                      | 类型                              | 默认值  | 可选值         | 版本   |
| ------------ | ------------------------- | --------------------------------- | ------- | -------------- | ------ |
| checkable    | 节点是否展示 Checkbox     | boolean                           | `false` | `true` `false` | 1.0.0 |
| disabled     | 禁用                      | boolean                           | `false` | `true` `false` | 1.0.0 |
| icon         | 自定义树节点图标          | ReactNode \| (props) => ReactNode | -       | -              | 1.0.0 |
| key          | 用于标识节点的唯一 key 值 | string                            | -       | -              | 1.0.0 |
| selectable   | 节点是否可被选中          | boolean                           | `true`  | `true` `false` | 1.0.0 |
| switcherIcon | 自定义节点展开/收起图标   | ReactNode \| (props) => ReactNode | -       | -              | 1.0.0 |
| title        | 标题                      | ReactNode                         | -       | -              | 1.0.0 |
| style | 树节点样式 | Map<string, string> | - | - | 1.0.0 |
| className | 树节点样式名 | String | - | - | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-tree-color-text | --kd-g-color-text-primary | #212121 |
|  | --kd-c-tree-node-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-tree-node-color-border-disabled | --kd-g-color-border-disabled | #ccc |
|  | --kd-c-tree-color-theme | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tree-node-color-backgroung-checked | --kd-g-color-theme-3 | rgb(227, 238, 255) |
|  | --kd-c-tree-node-color-text-checked | --kd-g-color-theme | #5582f3 |
|  | --kd-c-tree-node-color-backgroung-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-tree-node-icon-color-text | - | #666666 |
|  | --kd-c-tree-node-drag-over-color-border | - | #5582f3 |
|  | --kd-c-tree-node-drag-over-color-background | - | #E3EBFF |
|  | --kd-c-tree-node-drag-line-color-background | - | #276FF5 |
| font | --kd-c-tree-font-size | --kd-g-font-size-small | 12px |
|  | --kd-c-tree-node-icon-font-size | - | 16px |
| motion | --kd-c-tree-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-tree-expand-icon-sizing-height | - | 16px |
|  | --kd-c-tree-expand-icon-sizing-width | - | 16px |
|  | --kd-c-tree-expand-icon-loading-sizing-height | - | 16px |
|  | --kd-c-tree-expand-icon-loading-sizing-width | - | 16px |
|  | --kd-c-tree-node-icon-sizing-height | - | 16px |
|  | --kd-c-tree-node-icon-sizing-width | - | 16px |
|  | --kd-c-tree-root-sizing-max-width | - | - |
|  | --kd-c-tree-root-sizing-min-width | - | - |
| spacing | --kd-c-tree-spacing-margin-left | - | 0px |
|  | --kd-c-tree-spacing-padding-vertical | - | 3px |
\n## 示例\n
\n### basic\n
---
order: 0
title: 基本
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]
  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        onSelect={onSelect}
        onCheck={onCheck}
        onExpand={onExpand}
        virtual={false}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### checkStrictly\n
---
order: 2
title: 勾选不受控
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]

  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        checkStrictly={true}
        checkable={true}
        virtual={false}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### checkable\n
---
order: 1
title: 可勾选、节点可选中以及不可选中
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      checkable: false,
      selectable: false,
      children: [
        {
          key: '0-0',
          title: '0-0',
          selectable: false,
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]
  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        selectedKeys={selectedKeys}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
        virtual={false}
        checkable={true}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### disabled\n
---
order: 3
title: 禁用节点
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'



const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          disabled: true,
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      disabled: true,
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          disabled: true,
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]

  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        checkStrictly={true}
        virtual={false}
        checkable={true}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### draggable\n
---
order: 4
title: 节点可拖拽
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]
  const [treeData, setTreeData] = React.useState(data)
  const newData = [...treeData]

  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  const onDrop = (info) => {
    const { node, dragNode, dragNodesKeys, dropPosition } = info
    console.log('onDrop', info)
    const dropKey = node.key
    const dragKey = dragNode.key
    if (dragNodesKeys.includes(dropKey)) {
      return;
    }
    let dragObject
    if (dropKey === dragKey) return
    const loopDelete = (data, dropKey, dragKey) => {
      for (let i = 0; i < data.length; i++) {
        if (data[i].key === dragKey) {
          dragObject = data[i]
          data.splice(i, 1)
        } else {
          data[i].children && loopDelete(data[i].children, dropKey, dragKey)
        }
      }
    }
    const loopAdd = (data, dropKey, dragKey) => {
      for (let i = 0; i < data.length; i++) {
        if (data[i].key === dropKey) {
          // dropPosition 指的是被拖拽节点被 drop 的位置，如插入在节点前则为 -1，在节点后则为 1，落在其上则为 0
          if (dropPosition === 1) {
            data.splice(i + 1, 0, dragObject)
          } else if (dropPosition === -1) {
            data.splice(i, 0, dragObject)
          } else {
            data[i].children = data[i].children || [];
            data[i].children.push(dragObject);
          }
          break
        } else {
          data[i].children && loopAdd(data[i].children, dropKey, dragKey)
        }
      }
    }
    loopDelete(newData, dropKey, dragKey)
    loopAdd(newData, dropKey, dragKey)
    setTreeData(newData)
  }

  const onDragStart = (info) => {
    console.log('onDragStart', info)
  }

  const onDragOver = (info) => {
    console.log('onDragOver', info)
  }

  const onDragLeave = (info) => {
    console.log('onDragLeave', info)
  }

  const onDragEnter = (info) => {
    console.log('onDragEnter', info)
  }

  const onDragEnd = (event, info) => {
    console.log('onDragEnd', info)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={treeData}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        checkStrictly={true}
        checkable={true}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
        virtual={false}
        draggable
        onDrop={onDrop}
        onDragStart={onDragStart}
        onDragOver={onDragOver}
        onDragLeave={onDragLeave}
        onDragEnter={onDragEnter}
        onDragEnd={onDragEnd}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### expandOnClickNode\n
---
order: 7
title: 缩进模式可配置
---

树控件点击下拉按钮展开子节点内容；点击菜单行选中该节点，可根据需要进行配置

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]
  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        onSelect={onSelect}
        selectedKeys={selectedKeys}
        onExpand={onExpand}
        virtual={false}
        expandOnClickNode={false}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### filter\n
---
order: 10
title: 节点过滤
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree, Input } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>([])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const [value, setValue] = React.useState<string>('')
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '家具',
      children: [
        {
          key: '0-0',
          title: '沙发',
          children: [],
        },
        {
          key: '0-1',
          title: '餐桌',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '电子产品',
      children: [
        {
          key: '1-0',
          title: '商用电子',
          children: [],
        },
        {
          key: '1-11',
          title: '日用电子',
          children: [
            {
              key: '1-1-0',
              title: '手机',
              children: [
                {
                  key: '1-1-0-0',
                  title: '华为',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '电脑',
              children: [
                {
                  key: '1-1-1-0',
                  title: '笔记本',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '研发电子',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '食品',
      children: [],
    },
    {
      key: '3',
      title: '服装',
      children: [],
    },
  ]
  const onSelect = (selectedKeys) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onExpand = (expandedKeys) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  const filterTreeNode = (node) => {
    if (node.title.includes(value)) {
      return true
    }
    return false
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Input placeholder="输入关键字进行过滤" onChange={(e) => setValue(e.target.value)} />
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        onSelect={onSelect}
        selectedKeys={selectedKeys}
        onExpand={onExpand}
        filterTreeNode={filterTreeNode}
        filterValue={value}
        virtual={false}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### icon\n
---
order: 5
title: 自定义节点图标
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree, Icon } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'



const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]

  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        virtual={false}
        defaultExpandRoot
        icon={<Icon type="notice" />}
        showIcon={true}
        checkStrictly={false}
        checkable={true}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### load\n
---
order: 8
title: 异步加载
---

数据量较大时使用异步加载，需要在数据中传入 isLeaf 标明叶子节点

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
    },
    {
      key: '1',
      title: '1',
    },
    {
      key: '2',
      title: '2',
      isLeaf: true,
    },
  ]

  const [treeData, setTreeData] = React.useState(data)
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>([])

  const onExpand = (expandedKeys) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  const updateTreeData = (list, key, children) => {
    return list.map((node) => {
      if (node.key === key) {
        return { ...node, children }
      }
      if (node.children) {
        return { ...node, children: updateTreeData(node.children, key, children) }
      }
      return node
    })
  }

  const onLoadData = ({ key, children }) => {
    return new Promise((resolve) => {
      if (children) {
        resolve()
        return
      }
      setTimeout(() => {
        setTreeData((origin) =>
          updateTreeData(origin, key, [
            {
              title: `${key}-0`,
              key: `${key}-0`,
            },
            {
              title: `${key}-1`,
              key: `${key}-1`,
            },
          ]),
        )
        resolve()
      }, 1000)
    })
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        onExpand={onExpand}
        expandedKeys={expandedKeys}
        treeData={treeData}
        virtual={false}
        expandOnClickNode={false}
        loadData={onLoadData}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### renderExtra\n
---
order: 12
title: 定制额外节点
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree, Icon } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        renderExtra={(nodeData) => {
          return (
            <span className="kd-tree-node-extra">
              <Icon type="delete" />
              <Icon style={{ marginLeft: 10 }} type="add-child" />
            </span>
          )
        }}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

```css
.kd-tree-node-extra {
  position: absolute;
  right: 10px;
  font-size: 14px;
  visibility: hidden;
}
.kd-tree-node-item:hover .kd-tree-node-extra {
  visibility: visible;
}
```
\n### showLine\n
---
order: 11
title: 连接线
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['0'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
  ]
  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        onSelect={onSelect}
        onExpand={onExpand}
        selectedKeys={selectedKeys}
        virtual={false}
        showLine
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### switcherIcon\n
---
order: 6
title: 自定义展开、收起图标
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree, Icon } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'


const Demo: React.FC = () => {
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['1-1'])
  const data: TreeNodeData[] = [
    {
      key: '0',
      title: '0',
      children: [
        {
          key: '0-0',
          title: '0-0',
          children: [],
        },
        {
          key: '0-1',
          title: '0-1',
          children: [],
        },
      ],
    },
    {
      key: '1',
      title: '1',
      children: [
        {
          key: '1-0',
          title: '1-0',
          children: [],
        },
        {
          key: '1-1',
          title: '1-1',
          children: [
            {
              key: '1-1-0',
              title: '1-1-0',
              children: [
                {
                  key: '1-1-0-0',
                  title: '1-1-0-0',
                  children: [],
                },
              ],
            },
            {
              key: '1-1-1',
              title: '1-1-1',
              children: [
                {
                  key: '1-1-1-0',
                  title: '1-1-1-0',
                  children: [],
                },
              ],
            },
          ],
        },
        {
          key: '1-2',
          title: '1-2',
          children: [],
        },
      ],
    },
    {
      key: '2',
      title: '2',
      children: [],
    },
    {
      key: '3',
      title: '3',
      children: [],
    },
  ]

  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={data}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        switcherIcon={[<Icon type="unfold" key="unfold" />, <Icon type="fold" key="fold" />]}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### virtual\n
---
order: 9
title: 大数据启用虚模式
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Tree } from '@kdcloudjs/kdesign'
import type { TreeNodeData } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const dataFactory = (leafLength = 1000, level = 0, maxLevel = 3, preKey = 0) => {
    const treeData: TreeNodeData[] = []
    for (let i = 0; i < leafLength; i++) {
      const key = preKey ? `${preKey}-${i}` : `${i}`
      let _level = level
      const node = { title: key, key }
      if (_level <= maxLevel) {
        _level++
        node.children = dataFactory(3, _level, maxLevel, key)
      }
      treeData.push(node)
    }
    return treeData
  }
  const [expandedKeys, setExpandedKeys] = React.useState<Array<string>>(['0-1', '0', '1'])
  const [checkedKeys, setCheckedKeys] = React.useState<Array<string>>(['1-1'])
  const [selectedKeys, setSelectedKeys] = React.useState<Array<string>>(['0'])
  const [treeData, setTreeData] = React.useState<Array<TreeNodeData>>(dataFactory(200, 0, 2))
  const onSelect = (selectedKeys, info) => {
    setSelectedKeys(selectedKeys)
    console.log('onSelect', selectedKeys)
  }

  const onCheck = (checkedKeys, info) => {
    console.log('checkedKeys', checkedKeys)
    setCheckedKeys(checkedKeys)
  }

  const onExpand = (expandedKeys, info) => {
    console.log('onExpand', expandedKeys)
    setExpandedKeys(expandedKeys)
  }

  const [scrollToKey, setScrollToKey] = React.useState('16-0')
  return (
    <div style={{ width: '300px', height: '300px' }}>
      <Tree
        treeData={treeData}
        expandedKeys={expandedKeys}
        checkedKeys={checkedKeys}
        selectedKeys={selectedKeys}
        scrollToKey={scrollToKey}
        virtual={true}
        onCheck={onCheck}
        onExpand={onExpand}
        onSelect={onSelect}
      />
    </div>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# typography
---
category: Components
type: 基础
order: 4
title: Typography
subtitle: 排版
---
## 使用场景

- 当需要展示标题、段落、列表内容时使用，如文章/博客/日志的文本样式。

## API

### Typography.Text

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| code | 添加代码样式 | boolean | false | 1.0.0 |
| delete | 添加删除线样式 | boolean | false | 1.0.0 |
| disabled | 禁用文本 | boolean | false | 1.0.0 |
| keyboard | 添加键盘样式 | boolean | false | 1.0.0 |
| mark | 添加标记样式 | boolean | false | 1.0.0 |
| onClick | 点击 Text 时的回调 | (event) => void | - | 1.0.0 |
| strong | 是否加粗 | boolean | false | 1.0.0 |
| italic | 是否斜体 | boolean | false | 1.0.0 |
| type | 文本类型 | `second` \| `success` \| `warning` \| `danger` \| `assist` | - | 1.0.0 |
| underline | 添加下划线样式 | boolean | false | 1.0.0 |

### Typography.Title

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| code | 添加代码样式 | boolean | false | 1.0.0 |
| delete | 添加删除线样式 | boolean | false | 1.0.0 |
| disabled | 禁用文本 | boolean | false | 1.0.0 |
| level | 重要程度，相当于 `h1`、`h2`、`h3` | number: 1, 2, 3 | 1 | 1.0.0 |
| mark | 添加标记样式 | boolean | false | 1.0.0 |
| onClick | 点击 Title 时的回调 | (event) => void | - | 1.0.0 |
| italic | 是否斜体 | boolean | false | 1.0.0 |
| type | 文本类型 | `second` \| `success` \| `warning` \| `danger` \| `assist` | - | 1.0.0 |
| underline | 添加下划线样式 | boolean | false | 1.0.0 |

### Typography.Paragraph

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| code | 添加代码样式 | boolean | false | 1.0.0 |
| delete | 添加删除线样式 | boolean | false | 1.0.0 |
| disabled | 禁用文本 | boolean | false | 1.0.0 |
| mark | 添加标记样式 | boolean | false | 1.0.0 |
| onClick | 点击 Paragraph 时的回调 | (event) => void | - | 1.0.0 |
| strong | 是否加粗 | boolean | false | 1.0.0 |
| italic | 是否斜体 | boolean | false | 1.0.0 |
| type | 文本类型 | `second` \| `success` \| `warning` \| `danger` \| `assist` | - | 1.0.0 |
| underline | 添加下划线样式 | boolean | false | 1.0.0 |

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-typography-title-color-text | - | #276ff5 |
|  | --kd-c-typography-color-text-primary | --kd-g-color-text-primary | #212121 |
|  | --kd-c-typography-color-text-secondary | --kd-g-color-text-secondary | #666 |
|  | --kd-c-typography-color-text-third | --kd-g-color-text-third | #999 |
|  | --kd-c-typography-color-warning | --kd-g-color-warning | #ff991c |
|  | --kd-c-typography-color-error | --kd-g-color-error | #fb2323 |
|  | --kd-c-typography-color-success | --kd-g-color-success | #1ba854 |
|  | --kd-c-typography-color-disabled | --kd-g-color-disabled | #b2b2b2 |
|  | --kd-c-typography-color-text-link | --kd-g-color-text-link | #0e5fd8 |
|  | --kd-c-typography-color-text-link-hover | --kd-g-color-text-link-hover | #3987ed |
|  | --kd-c-typography-color-text-link-active | --kd-g-color-text-link-active | #0041b0 |
| font | --kd-c-typography-title-font-weight | - | 600 |
|  | --kd-c-typography-font-size-1 | - | 40px |
|  | --kd-c-typography-font-size-2 | - | 28px |
|  | --kd-c-typography-font-size-3 | - | 18px |
| motion | --kd-c-typography-motion-duration | --kd-g-duration | 0.3s |
| sizing | --kd-c-typography-sizing-width-max | - | 830px |
| spacing | --kd-c-typography-title-spacing-margin-top | - | 1.2em |
|  | --kd-c-typography-title-spacing-margin-bottom | - | 0.5em |
|  | --kd-c-typography-paragraph-spacing-margin-bottom | - | 24px |
|  | --kd-c-typography-spacing-margin-bottom | - | 80px |
|  | --kd-c-typography-spacing-margin-bottom-1 | - | 12px |
|  | --kd-c-typography-spacing-margin-bottom-2 | - | 24px |
|  | --kd-c-typography-spacing-margin-bottom-3 | - | 12px |
\n## 示例\n
\n### basic\n
---
title: 基本使用
order: 0
---

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Typography } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  const { Title, Paragraph, Text } = Typography

  return (
    <Typography>
      <Paragraph>
        <Title>输入框 input</Title>
        <Title level={2}>介绍</Title>
        <Text>输入框是一种允许用户输入跟编辑文本或者数字值的文本区；包含2种输入框类型：</Text>
        <ul>
          <li>基础输入框</li>
          <li>多行文本输入框</li>
        </ul>
      </Paragraph>
    </Typography>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### text\n
---
title: 文本与超链接组件
order: 2
---

内置不同样式的文本

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Typography } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const style = { display: 'block'}
  const { Text } = Typography

  return (
    <>
      <Text style={style} >KDesign (default)</Text>
      <Text style={style} type="second">KDesign (secondary)</Text>
      <Text style={style} type="success">KDesign (success)</Text>
      <Text style={style} type="warning">KDesign (warning)</Text>
      <Text style={style} type="danger">KDesign (danger)</Text>
      <Text style={style} type="assist">KDesign (assist)</Text>
      <Text style={style} disabled>KDesign (disabled)</Text>
      <Text style={style} mark>KDesign (mark)</Text>
      <Text style={style} code>KDesign (code)</Text>
      <Text style={style} keyboard>KDesign (keyboard)</Text>
      <Text style={style} underline>KDesign (underline)</Text>
      <Text style={style} delete>KDesign (delete)</Text>
      <Text style={style} strong>KDesign (strong)KDesign</Text>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

\n### title\n
---
title: 标题组件
order: 1
---

通过设置 level 可以展示不同级别的标题

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Typography } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {

  const { Title } = Typography
  return (
    <>
      <Title>h1. KDesign</Title>
      <Title level={2}>h2. KDesign</Title>
      <Title level={3}>h3. KDesign</Title>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```# upload
---
category: Components
subtitle: 上传
order: 16
type: 表单
title: Upload
---

文件选择上传和拖拽上传控件。

## 何时使用

上传是将信息（网页、文字、图片、视频等）通过网页或者上传工具发布到远程服务器上的过程。

- 当需要上传一个或一些文件时。
- 当需要展现上传的进度时。
- 当需要使用拖拽交互时。

## API

| 参数 | 说明 | 类型 | 默认值 | 版本 |
| --- | --- | --- | --- | --- |
| accept | 接受上传的文件类型, 详见 [input accept Attribute](https://developer.mozilla.org/en-US/docs/Web/HTML/Element/input/file#accept) | string | - | 1.0.0 |
| action | 上传的地址 | string \| (file) => Promise&lt;string> | - | 1.0.0 |
| beforeUpload | 上传文件之前的钩子，参数为上传的文件，若返回 `false` 则停止上传。支持返回一个 Promise 对象，Promise 对象 reject 时则停止上传，resolve 时开始上传（ resolve 传入 `File` 或 `Blob` 对象则上传 resolve 传入对象）。**注意：IE9 不支持该方法** | (file, fileList) => boolean \| Promise&lt;File> | - | 1.0.0 |
| data | 上传所需额外参数或返回上传额外参数的方法 | object\|(file) => object \| Promise&lt;object> | - | 1.0.0 |
| defaultFileList | 默认已经上传的文件列表 | object\[] | - | 1.0.0 |
| directory | 支持上传文件夹（[caniuse](https://caniuse.com/#feat=input-file-directory)） | boolean | false | 1.0.0 |
| disabled | 是否禁用 | boolean | false | 1.0.0 |
| fileList | 已经上传的文件列表（受控） | object\[] | - | 1.0.0 |
| itemRender | 自定义上传列表项 | (originNode: ReactElement, file: UploadFile, fileList?: object\[]) => React.ReactNode | - | 1.0.0 |
| listType | 上传列表的内建样式，支持二种基本样式 `text`, `picture` | string | `text` | 1.0.0 |
| method | 上传请求的 http method | string | `post` | 1.0.0 |
| multiple | 是否支持多选文件，`ie10+` 支持。开启后按住 ctrl 可选择多个文件 | boolean | false | 1.0.0 |
| name | 发到后台的文件参数名 | string | `file` | 1.0.0 |
| showUploadList | 是否展示文件列表 | boolean | true | 1.0.0 |
| transformFile | 在上传之前转换文件。支持返回一个 Promise 对象 | function(file): string \| Blob \| File \| Promise<string \| Blob \| File> | - |  1.0.0 |
| withCredentials | 上传请求时是否携带 cookie | boolean | false | 1.0.0 |
| onChange | 上传文件改变时的状态，详见 [onChange](#onChange) | function | - | 1.0.0 |
| onPreview | 点击文件链接或预览图标时的回调 | function(file) | - | 1.0.0 |
| onRemove   | 点击移除文件时的回调，返回值为 false 时不移除。支持返回一个 Promise 对象，Promise 对象 resolve(false) 或 reject 时不移除               | function(file): boolean \| Promise | -   | 1.0.0 |
| onStart | 开始上传触发的回调 | function(file) | - | 1.0.0 |

### onChange

> 上传中、完成、失败都会调用这个函数。

文件状态改变的回调，返回为：

```js
{
  file: { /* ... */ },
  fileList: [ /* ... */ ],
  event: { /* ... */ },
}
```

1. `file` 当前操作的文件对象。

   ```js
   {
      uid: 'uid', // 文件唯一标识，建议设置为负数，防止和内部产生的 id 冲突
      name: 'xx.png', // 文件名
      status: 'done', // 状态有：uploading done error removed，被 beforeUpload 拦截的文件没有 status 属性
      response: '{"status": "success"}', // 服务端响应内容
      linkProps: '{"download": "image"}', // 下载链接额外的 HTML 属性
   }
   ```

2. `fileList` 当前的文件列表。

3. `event` 上传中的服务端响应内容，包含了上传进度等信息，高级浏览器支持。

### UploadInstance

| 参数 | 说明 | 类型 | 版本     |
| --- | --- | --- |--------|
| fileList | 组件fileList属性 | file[] | 1.7.19 |
| uploadFiles | 上传文件 | (files: files) => void | 1.7.19 |
| reUploadFile | 重新单个文件| (file: file) => void | 1.7.19 |
| removeFile | 删除单个文件| (file: file) => void | 1.7.19 |
| abortFile | 中断单个上传文件，传入空为中断所有| (file?: file) => void | 1.7.19 |
| input | input Ref | - | 1.7.19 |

## FAQ

### 服务端如何实现？

- 服务端上传接口实现可以参考 [jQuery-File-Upload](https://github.com/blueimp/jQuery-File-Upload/wiki#server-side)。
- 如果要做本地 mock 可以参考这个 [express 的例子](https://github.com/react-component/upload/blob/master/server.js)。

### 如何显示下载链接？

请使用 fileList 属性设置数组项的 url 属性进行展示控制。

## Design Token

| 分类 | 组件token | 全局token | 默认值 |
| --- | --- | --- | --- |
| color | --kd-c-upload-color | --kd-g-color-text-third | #999 |
|  | --kd-c-upload-error-color | --kd-g-color-error | #fb2323 |
|  | --kd-c-upload-color-background-error | --kd-g-color-background-error | #fff2f4 |
|  | --kd-c-upload-color-border-error | --kd-g-color-border-error | #fc808B |
|  | --kd-c-upload-color-border | --kd-g-color-border-weak | #e5e5e5 |
|  | --kd-c-upload-division-color | --kd-g-color-border-strong | #d9d9d9 |
|  | --kd-c-upload-color-border-active | --kd-g-color-text-link | #0e5fd8 |
|  | --kd-c-upload-color-background | --kd-g-color-background-contain | #fafafa |
|  | --kd-c-upload-color-background-ongoing | --kd-g-color-background-ongoing | #f2f9ff |
|  | --kd-c-upload-color-background-hover | --kd-g-color-hover | #f5f5f5 |
|  | --kd-c-upload-panel-button-color | - | #0E5FD8 |
|  | --kd-c-upload-panel-color | --kd-g-color-text-primary | #212121 |
| font | --kd-c-upload-font-size | --kd-g-font-size-middle | 14px |
|  | --kd-c-upload-picture-action-font-size | --kd-g-font-size-small | 12px |
| motion | --kd-c-upload-motion-duration | --kd-g-duration | 0.3s |
| radius | --kd-c-upload-radius-border | --kd-g-radius-border | 2px |
| sizing | --kd-c-upload-list-item-height | - | 44px |
| spacing | --kd-c-upload-text-list-margin-top | - | 16px |
|  | --kd-c-upload-text-list-item-padding-horizontal | - | 20px |
|  | --kd-c-upload-text-list-item-name-padding-left | - | 4px |
|  | --kd-c-upload-text-list-item-name-padding-right | - | 8px |
\n## 示例\n
\n### avatar\n
---
order: 1
title: 用户头像
---

点击上传用户头像，并使用 `beforeUpload` 限制用户上传的图片格式和大小。

> `beforeUpload` 的返回值可以是一个 Promise 以支持异步处理，如服务端校验等：[示例](http://react-component.github.io/upload/examples/beforeUpload.html)。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  function getBase64(img, callback) {
    const reader = new FileReader()
    reader.addEventListener('load', () => callback(reader.result))
    reader.readAsDataURL(img)
  }

  function beforeUpload(file) {
    const isJpgOrPng = file.type === 'image/jpeg' || file.type === 'image/png'
    if (!isJpgOrPng) {
      console.error('You can only upload JPG/PNG file!')
    }
    const isLt2M = file.size / 1024 / 1024 < 2
    if (!isLt2M) {
      console.error('Image must smaller than 2MB!')
    }
    return isJpgOrPng && isLt2M
  }

  const [loading, setLoading] = React.useState<boolean>(false)
  const [imageUrl, setImageUrl] = React.useState<string>('')

  const handleChange = (info) => {
    if (info.file.status === 'uploading') {
      setLoading(true)
      setImageUrl('')
    } else if (info.file.status === 'done') {
      getBase64(info.file.originFileObj, (imageUrl) => {
        setLoading(false)
        setImageUrl(imageUrl)
      })
    }
  }

  const uploadButton = (
    <div>
      {loading ? (
        <Icon type="loadding-circle" spin />
      ) : (
        <Icon type="add" style={{ fontSize: 16, color: '#666', fontWeight: 'bolder' }} />
      )}
      <div>上传头像</div>
    </div>
  )

  return (
    <Upload
      listType="picture"
      className="avatar-uploader"
      showUploadList={false}
      action="https://www.mocky.io/v2/5cc8019d300000980a055e76"
      beforeUpload={beforeUpload}
      onChange={handleChange}
      style={{ width: 500 }}>
      {imageUrl ? <img src={imageUrl} alt="avatar" style={{ width: '100%' }} /> : uploadButton}
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### basic\n
---
order: 0
title: 文件上传
---

经典款式，用户点击按钮弹出文件选择框。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon } from '@kdcloudjs/kdesign'
import type { UploadProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const props: UploadProps = {
    name: 'file',
    multiple: true,
    action: 'https://www.mocky.io/v2/5cc8019d300000980a055e76',
    headers: {
      authorization: 'authorization-text',
    },
    onChange(info) {
      if (info.file.status !== 'uploading') {
        console.log(info.file, info.fileList)
      }
      if (info.file.status === 'done') {
        console.log(`${info.file.name} file uploaded successfully`)
      } else if (info.file.status === 'error') {
        console.log(`${info.file.name} file upload failed.`)
      }
    },
  }
  return (
    <Upload {...props} style={{ width: 500 }}>
      <Button icon={<Icon type="upload" />}>
        上传文件
      </Button>
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```

\n### default-file-list\n
---
order: 2
title: 已上传的文件列表
---

使用 `defaultFileList` 设置已上传的内容。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon } from '@kdcloudjs/kdesign'
import type { UploadProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const props: UploadProps = {
    action: 'https://www.mocky.io/v2/5cc8019d300000980a055e76',
    onRemove(file) {
      console.log(file)
      return true
    },
    onChange({ file, fileList }) {
      if (file.status !== 'uploading') {
        console.log(file, fileList)
      }
    },
    defaultFileList: [
      {
        uid: '1',
        size: '100',
        status: 'done',
        name: 'xxx.png',
        response: 'Server Error 500',
        url: 'http://www.baidu.com/xxx.png',
      },
      {
        uid: '2',
        size: '100',
        name: 'yyy.png',
        status: 'done',
        url: 'http://www.baidu.com/yyy.png',
      },
      {
        uid: '3',
        size: '100',
        name: 'zzz.png',
        status: 'error',
        response: 'Server Error 500',
        url: 'http://www.baidu.com/zzz.png',
      },
    ],
  }

  return (
    <Upload {...props} style={{ width: 500 }}>
      <Button icon={<Icon type="upload" />}>
        Upload
      </Button>
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### directory\n
---
order: 6
title: 文件夹上传
---

支持上传一个文件夹里的所有文件。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  return (
    <Upload action="https://www.mocky.io/v2/5cc8019d300000980a055e76" style={{ width: 500 }} directory>
      <Button icon={<Icon type="upload" />}>
        Upload Directory
      </Button>
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### drag\n
---
order: 5
title: 拖拽上传
---

把文件拖入指定区域，完成上传，同样支持点击上传。

设置 `multiple` 后，在 `IE10+` 可以一次上传多个文件。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Icon } from '@kdcloudjs/kdesign'
import type { UploadProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const props: UploadProps = {
    name: 'file',
    multiple: true,
    action: 'https://www.mocky.io/v2/5cc8019d300000980a055e76',
    onChange(info) {
      const { status } = info.file
      if (status !== 'uploading') {
        console.log(info.file, info.fileList)
      }
      if (status === 'done') {
        console.info(`${info.file.name} file uploaded successfully.`)
      } else if (status === 'error') {
        console.error(`${info.file.name} file upload failed.`)
      }
    },
  }
  const dragButton = (
    <div>
      <Icon type="add" style={{ fontSize: 16, color: '#666', fontWeight: 'bolder' }} />
      <div>点击或拖拽上传</div>
    </div>
  )
  return (
    <Upload.Dragger {...props} style={{ width: 500 }}>
      {dragButton}
    </Upload.Dragger>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### file-list\n
---
order: 4
title: 完全控制的上传列表
---

使用 `fileList` 对列表进行完全控制，可以实现各种自定义功能，以下演示二种情况：

1. 上传列表数量的限制。

2. 读取远程路径并显示链接。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon } from '@kdcloudjs/kdesign'
import type { UploadFile } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const initFiles = [
    {
      uid: '-1',
      name: 'xxx.png',
      status: 'done',
      size: 2345,
      url: 'http://www.baidu.com/xxx.png',
    },
  ]
  const [fileList, setFileList] = React.useState<Array<UploadFile>>(initFiles)
  const handleChange = (info) => {
    let fileList = [...info.fileList]

    // 1. Limit the number of uploaded files
    // Only to show two recent uploaded files, and old ones will be replaced by the new
    fileList = fileList.slice(-2)

    // 2. Read from response and show file link
    fileList = fileList.map((file) => {
      if (file.response) {
        // Component will show file.url as link
        file.url = file.response.url
      }
      return file
    })

    setFileList(fileList)
  }

  const props = {
    action: 'https://www.mocky.io/v2/5cc8019d300000980a055e76',
    onChange: handleChange,
    multiple: true,
  }

  return (
    <Upload {...props} fileList={fileList} style={{ width: 500 }}>
      <Button icon={<Icon type="upload" />}>
        Upload
      </Button>
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### itemRender\n
---
order: 10
title: 文件上传
---

通过 itemRender 来实现自定义上传列表。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon, Space } from '@kdcloudjs/kdesign'
import type { UploadProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const action = () => {
    return Promise.resolve('https://www.mocky.io/v2/5cc8019d300000980a055e76')
  }
  const itemRender = (originNode, file, fileList) => {
    const errStyle = {
      color: 'red',
    }
    return (
      <Space>
        <span>{file.name}</span>
        <span style={{color:'red'}}>{file.status === 'error' && '上传失败'}</span>
      </Space>
    )
  }
  const props: UploadProps = {
    name: 'file',
    action,
    method: 'put', //默认为post
    itemRender,
    withCredentials: true,
    defaultFileList: [
      {
        uid: 1,
        size: '100',
        status: 'done',
        name: 'xxx.png',
        response: 'Server Error 500',
        url: 'http://www.baidu.com/xxx.png',
      },
      {
        uid: 2,
        size: '100',
        name: 'yyy.png',
        status: 'done',
        url: 'http://www.baidu.com/yyy.png',
      },
      {
        uid: 3,
        size: '100',
        name: 'zzz.png',
        status: 'error',
        response: 'Server Error 500',
        url: 'http://www.baidu.com/zzz.png',
      },
    ],
    onChange(info) {
      if (info.file.status !== 'uploading') {
        console.log(info.file, info.fileList)
      }
      if (info.file.status === 'done') {
        console.log(`${info.file.name} file uploaded successfully`)
      } else if (info.file.status === 'error') {
        console.log(`${info.file.name} file upload failed.`)
      }
    },
    onStart(file) {
      console.log('onStart', file)
    },
  }
  return (
    <Upload {...props} style={{ width: 500 }}>
      <Button icon={<Icon type="upload" />}>上传文件</Button>
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### picture-card\n
---
order: 3
title: 照片墙
---

用户可以上传图片并在列表中显示缩略图。当上传照片数到达限制后，上传按钮消失。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Icon } from '@kdcloudjs/kdesign'
import type { UploadFile } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const initFiles = [
    {
      uid: '-1',
      name: 'image1.png',
      status: 'done',
      size: 1234,
      url: 'https://kui.kingdee.com/assets/image/img01.jpg',
    },
    {
      uid: '-2',
      name: 'image2.png',
      status: 'done',
      size: 5678,
      url: 'https://kui.kingdee.com/assets/image/img02.jpg',
    },
    {
      uid: '-3',
      name: 'image3.png',
      status: 'done',
      size: 345,
      url: 'https://kui.kingdee.com/assets/image/img03.jpg',
    },
    {
      uid: '-xxx',
      percent: 50,
      name: 'image5.png',
      status: 'uploading',
      url: 'https://kui.kingdee.com/assets/image/img04.jpg',
    },
    {
      uid: '-4',
      name: 'image6.png',
      status: 'error',
      url: 'https://kui.kingdee.com/assets/image/img03.jpg'
    },
  ]

  const [fileList, setFileList] = React.useState<Array<UploadFile>>(initFiles)

  const handleChange = ({ fileList }) => setFileList(fileList)

  const uploadButton = (
    <div>
      <Icon type="add" style={{ fontSize: 16, color: '#666', fontWeight: 'bolder' }} />
      <div>Upload</div>
    </div>
  )
  return (
    <>
      <Upload
        action="https://www.mocky.io/v2/5cc8019d300000980a055e76"
        listType="picture"
        fileList={fileList}
        style={{ width: '100%' }}
        onChange={handleChange}>
        {fileList.length >= 8 ? null : uploadButton}
      </Upload>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```\n### upload-manually\n
---
order: 7
title: 手动上传
---

`beforeUpload` 返回 `false` 后，手动上传文件。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon, Alert } from '@kdcloudjs/kdesign'
import type { UploadFile } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [fileList, setFileList] = React.useState<Array<UploadFile>>([])
  const [uploading, setUploading] = React.useState<boolean>(false)
  const [msg, setMsg] = React.useState<string>('')
  const [type, setType] = React.useState<string>('')

  const handleUpload = () => {
    const formData = new FormData()
    fileList.forEach((file) => {
      formData.append('files[]', file)
    })

    setUploading(true)

    // You can use any AJAX library you like
    fetch('https://www.mocky.io/v2/5cc8019d300000980a055e76',{
      method: 'POST',
      body: formData,
    })
      .then((res) => res.json())
      .then(() => {
        setFileList([])
        setUploading(false)
        setType('success')
        setMsg('upload successfully.')
      })
      .catch(() => {
        setUploading(false)
        setType('error')
        setMsg('upload failed.')
      })
  }

  const props = {
    onRemove: (file) => {
      const index = fileList.indexOf(file)
      const newFileList = fileList.slice()
      newFileList.splice(index, 1)
      setFileList(newFileList)
    },
    beforeUpload: (file) => {
      setFileList([...fileList, file])
      return false
    },
    fileList,
  }

  return (
    <>
      <Alert message={msg} type={type} closable={true} showIcon={true} />
      <Upload {...props} style={{ width: 500 }}>
        <Button icon={<Icon type="upload" />}>
          Select File
        </Button>
      </Upload>
      <Button
        onClick={handleUpload}
        disabled={fileList.length === 0}
        loading={uploading}
        style={{ marginTop: 16 }}>
        {uploading ? 'Uploading' : 'Start Upload'}
      </Button>
    </>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
\n### upload-png-only\n
---
order: 7.1
title: 只上传 png 图片
---

`beforeUpload` 返回 `false` 或 `Promise.reject` 时，只用于拦截上传行为，不会阻止文件进入上传列表。如果需要阻止列表展现，可以参照此例配合 `onChange` 进行实现。

```jsx
import React from 'react'
import ReactDOM from 'react-dom'
import { Upload, Button, Icon } from '@kdcloudjs/kdesign'
import type { UploadFile } from '@kdcloudjs/kdesign'
import type { UploadProps } from '@kdcloudjs/kdesign'

const Demo: React.FC = () => {
  const [fileList, updateFileList] = React.useState<Array<UploadFile>>([])
  const props: UploadProps = {
    fileList,
    action: 'https://www.mocky.io/v2/5cc8019d300000980a055e76',
    beforeUpload: (file) => {
      if (file.type !== 'image/png') {
        console.error(`${file.name} is not a png file`)
      }
      return file.type === 'image/png'
    },
    onChange: (info) => {
      console.log(info.fileList)
      // file.status is empty when beforeUpload return false
      updateFileList(info.fileList.filter((file) => !!file.status))
    },
  }
  return (
    <Upload {...props} style={{ width: 500 }}>
      <Button icon={<Icon type="upload" />}>
        Upload png only
      </Button>
    </Upload>
  )
}

ReactDOM.render(<Demo />, mountNode)
```
# view-container
# virtual-list
