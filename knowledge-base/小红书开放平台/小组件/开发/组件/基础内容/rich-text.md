---
title: rich-text
source_id: DO304606
directory_id: DC160788
update_time: 2025-12-09 15:38:50
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 基础内容 > rich-text
---

## rich-text
富文本。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|nodes|array,string|||节点列表/HTML String|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/46cbeeaf6a2aa5c20476e9f648d4438d627a6688/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caserich-textrich-text.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/d7aa8bd93e72d9f10b6c461267d71e7197e1b397.jpg" width="411" />

<img src="https://picasso-static.xiaohongshu.com/fe-platform/5dddacf71ca71cefdfb7e286bb09581859076083.jpg" width="411" />

::CodeGroup

```xhsml
  <view class="container">
  <showbox title="通过HTML文本渲染">
    <box pad="10px">
      <rich-text nodes="{{rt1}}"></rich-text>
    </box>
  </showbox>

  <showbox title="通过节点渲染">
    <box pad="10px">
      <scroll-view scroll-x style="width: auto;">
        <view>
          {{nodeSnip}}
        </view>
      </scroll-view>
      <view>渲染效果：</view>
      <rich-text nodes="{{nodes}}" style="overflow: hidden;"></rich-text>
    </box>
  </showbox>
</view>

```

```css
.page-content {
  width: auto;
  margin: 15px 0;
  padding: 0 25px;
}

.code-fragment {
  height: 325px;
}

.code-textarea {
  width: auto;
  height: 325px;
  border: 1px solid #1AAD19;
}

.p {
  color: #1AAD19;
  margin-top: 15px;
}

.space {
  display: inline-block;
  background: red;
  width: 5px;
}

scroll-view {
  height: 325px;
  border: 1px solid red;
  white-space: pre;
  padding: 5px;
  box-sizing: border-box;
  border-radius: 8px;
  color: #777777;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
const htmlSnip = `<div class="div_class">
  <h1>Title</h1>
  <p class="p">
    Life is&nbsp;<i>like</i>&nbsp;a box of
    <b>&nbsp;chocolates</b>.
  </p>
</div>
`;
const nodeSnip = `Page({
  data: {
    nodes: [{
      name: 'div',
      attrs: {
        class: 'div_class',
        style: 'line-height: 60rpx; color: #1AAD19;'
      },
      children: [{
        type: 'text',
        text: 'You never know what you're gonna get.'
      }]
    }]
  }
})
`;
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'rich-text',
      path: 'page/component/pages/rich-text/rich-text'
    };
  },
  onLoad() {
    setTimeout(() => {
      this.removeSkeleton?.();
    }, 1000);
  },
  data: {
    htmlSnip,
    nodeSnip,
    renderedByHtml: false,
    renderedByNode: false,
    nodes: [{
      name: 'div',
      attrs: {
        class: 'div_class',
        style: 'line-height: 60rpx; color: red;'
      },
      children: [{
        type: 'text',
        text: 'You never know what you\'re gonna get.'
      }]
    }],
    rt1: `
      <h1>h1标题</h1>
      <h2>h2标题</h2>
      <h3>h3标题</h3>
      <h4>h4标题</h4>
      <h5>h5标题</h5>
      <h6>h6标题</h6>
      <hr />
      <i>斜体</i>
      <br />
      <img alt="alt" src="http://www.3xiayou.com/upload/upload/1528174589.jpg" width="100px" height="100px" />
      <br />
      <p>这是一个段落p标签</p>
      <br />
      <q>引号标签</q>
      <br />
      <span>span标签</span>
      <br />
      <strong>strong标签</strong>
      <br />
      <sub>sub标签</sub>
      <br />
      <sup>sup标签</sup>
      <br />
    `
  },
  renderHtml() {
    this.setData({
      renderedByHtml: true
    });
  },
  renderNode() {
    this.setData({
      renderedByNode: true
    });
  },
  enterCode(e) {
    console.log(e.detail.value);
    this.setData({
      htmlSnip: e.detail.value
    });
  }
}, __templateJs));
```

```json
{"navigationBarTitleText":"富文本","usingComponents":{"showbox":"../../common/component/showbox/index","box":"../../common/component/container/index"}}
```

::
