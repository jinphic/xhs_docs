---
title: navigator
source_id: DO695931
directory_id: DC678830
update_time: 2025-12-09 15:06:54
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 导航组件 > navigator
---

## navigator
navigator组件

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|url|string|||当前小程序内的跳转链接|
|open-type|string|navigate||跳转方式|
|delta|number|1||当 open-type 为 &#39;navigateBack&#39; 时有效，表示回退的层数|
|hover-class|string|navigator-hover||指定点击时的样式类，当hover-class=none时，没有点击态效果|
|hover-stop-propagation|boolean|false||指定是否阻止本节点的祖先节点出现点击态|
|hover-start-time|number|50||按住后多久出现点击态，单位毫秒|
|hover-stay-time|number|600||手指松开后点击态保留时间，单位毫秒|
|bindsuccess|eventhandle|||跳转小程序成功回调|
|bindfail|eventhandle|||跳转小程序失败回调|
|bindcomplete|eventhandle|||跳转小程序完成回调|

### open-type 的合法值
|值|说明|
|----|----|
|navigate|对应 xhs.navigateTo 的功能|
|redirect|对应 xhs.redirectTo 的功能|
|switchTab|对应 xhs.switchTab 的功能|
|reLaunch|对应 xhs.reLaunch 的功能|
|navigateBack|对应 xhs.navigateBack 的功能|
|exit|对应 xhs.exitMiniProgram 的功能|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/0e4b2cb2023b816b077f8732f246ae4f6f6af184/xhsdiscoverminiapp63e30be6f5674e00017a4576component-casenavigatornavigator.png" width="200" height="200">

### 组件示例

::CodeGroup

``` xhsml
  <view class="container">
    <showbox title="通过navigator组件跳转(open-type不同)">
      <box>
        <view class="_ui-space">
          <navigator url="./navigate" open-type="navigate">
            <button class="_ui-button" hover-class="_ui-button-hover">navigate</button>
          </navigator>
          <navigator url="./navigate" open-type="redirect">
            <button class="_ui-button" hover-class="_ui-button-hover">redirect</button>
          </navigator>
          <navigator url="/entry/component/component" open-type="switchTab">
            <button class="_ui-button" hover-class="_ui-button-hover">switchTab</button>
          </navigator>
          <navigator url="/entry/component/component" open-type="reLaunch">
            <button class="_ui-button" hover-class="_ui-button-hover">reLaunch</button>
          </navigator>
          <navigator open-type="navigateBack">
            <button class="_ui-button" hover-class="_ui-button-hover">navigateBack</button>
          </navigator>
          <navigator open-type="exit">
            <button class="_ui-button" hover-class="_ui-button-hover">exit</button>
          </navigator>
        </view>
      </box>
    </showbox>
</view>
```

```css


._dflex navigator button {
  margin: 10px 0;
}
```

```js
Page({
  data: {
    apiData: {
      content: '',
      success: false,
      fail: false,
      complete: false,
    },
  },

  resetApiData() {
    this.setData({
      apiData: {
        success: false,
        fail: false,
        complete: false,
        content: '',
      },
    });
  },

  updateApiData(type, content) {
    console.log('------', content);
    const apiData = { ...this.data.apiData };
    apiData[type] = true;
    apiData.content = content;
    this.setData({ apiData });
  },

  navigateTo() {
    xhs.navigateTo({
      url: './navigator',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  navigateToError() {
    xhs.navigateTo({
      url: './navigatorerror',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  navigateBack() {
    xhs.navigateBack({
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  navigateBack1() {
    xhs.navigateBack({
      delta: -1,
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  redirectTo() {
    xhs.redirectTo({
      url: './navigator',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  redirectToError() {
    xhs.redirectTo({
      url: './navigatorxxxx',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  switchTab() {
    xhs.switchTab({
      url: '/page/component/index',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  switchTabError() {
    xhs.switchTab({
      url: '/page/component/indexerror',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  reLaunch() {
    xhs.reLaunch({
      url: '/page/component/index',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },

  reLaunchError() {
    xhs.reLaunch({
      url: '/page/component/indexerror',
      success: res => {
        this.updateApiData('success', res);
      },
      fail: res => {
        this.updateApiData('fail', res);
      },
      complete: res => {
        this.updateApiData('complete', res);
      },
    });
  },
});

```

```json
{
  "navigationBarTitleText": "页面导航组件",
  "usingComponents": {
    "showbox": "../../common/component/showbox/index",
    "box": "../../common/component/container/index"
  }
}
```

::
