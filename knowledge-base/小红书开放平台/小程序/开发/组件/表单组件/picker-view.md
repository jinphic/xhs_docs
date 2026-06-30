---
title: picker-view
source_id: DO891723
directory_id: DC905287
update_time: 2025-12-09 15:35:26
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 表单组件 > picker-view
---

## picker-view
嵌入页面的滚动选择器。其中只可放置 picker-view-column组件，其它节点不会显示。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|value|array|||数组中的数字依次表示 picker-view 内的 picker-view-column 选择的第几项（下标从 0 开始），数字大于 picker-view-column 可选项长度时，选择最后一项。|
|indicator-style|string|||设置选择器中间选中框的样式|
|indicator-class|string|||设置选择器中间选中框的类名|
|mask-style|string|||设置蒙层的样式|
|mask-class|string|||设置蒙层的类名|
|bindchange|eventhandle|||滚动选择时触发change事件，event.detail = {value}；value为数组，表示 picker-view 内的 picker-view-column 当前选择的是第几项（下标从 0 开始）|
|bindpickstart|eventhandle|||当滚动选择开始时候触发事件|
|bindpickend|eventhandle|||当滚动选择结束时候触发事件|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/f9456f966f265825afd990e57893b74f6727d469/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentpicker-viewpicker-view.png" width="200" height="200">

### 组件示例

::CodeGroup

``` xhsml
  <view class="container">
  <showbox title="基础使用">
    <box>
      <view>当前选择: {{year}}年{{month}}月{{day}}日{{isDaytime ? "白天" : "夜晚"}}</view>
      <view class="_my8">
        <picker-view
          indicator-style="{{indicatorStyle}}"
          mask-style="{{maskStyle}}"
          style="width: 100%; height: 300px;"
          value="{{value}}"
          bindchange="bindChange"
          bindpickstart="bindpickstart"
          bindpickend="bindpickend"
    
        >
          <picker-view-column>
            <view xhs:for="{{years}}" style="line-height: 50px; text-align: center;color:black;">{{item}}年</view>
          </picker-view-column>
          <picker-view-column>
            <view xhs:for="{{months}}" style="line-height: 50px; text-align: center;color:black;">{{item}}月</view>
          </picker-view-column>
          <picker-view-column>
            <block  xhs:for="{{days[value[1]]}}">
              <view style="line-height: 50px; text-align: center;color:black;">{{item}}日</view>
            </block>
          </picker-view-column>
          <picker-view-column>
            <view class="icon-container">
              白天
            </view>
            <view class="icon-container">
              黑夜
            </view>
          </picker-view-column>
        </picker-view>
      </view>
    </box>
  </showbox>
</view>

```

```css
.selected-date {
  text-align: center;
  margin: 15px;
}

.icon-container {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}

.picker-icon {
  width: 25px;
  height: 25px;
}

._dflex > button {
  margin: 10px 0;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
const date = new Date();
const years = [];
const months = [];
const mapDays = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
const days = [];
for (let i = 1990; i <= date.getFullYear(); i++) {
  years.push(i);
}
for (let i = 1; i <= 12; i++) {
  months.push(i);
}
for (let i = 0; i <= mapDays.length; i++) {
  days.push(new Array(mapDays[i]).fill(0).map((item, index) => index + 1));
}
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'picker-view',
      path: 'page/component/pages/picker-view/picker-view'
    };
  },
  data: {
    years,
    year: date.getFullYear(),
    months,
    month: 2,
    days,
    day: 2,
    value: [9999, 1, 1],
    isDaytime: true,
    indicatorStyle: 'height: 50px;',
    maskStyle: '',
    bindpickstartTime: '',
    bindpickendTime: '',
    daysMap: {
      0: [1, 2],
      1: [1, 2, 3, 4],
      2: [1, 2, 3, 4, 5, 6]
    }
  },
  setDefaultValue() {
    this.setData({
      value: [1, 1, 1]
    });
  },
  setChangeIndicatorHeight() {
    this.setData({
      indicatorStyle: 'height: 70px;'
    });
  },
  setChangeMaskStyle() {
    this.setData({
      maskStyle: 'background-image: none;'
    });
  },
  bindChange(e) {
    const val = e.detail.value;
    this.setData({
      year: this.data.years[val[0]],
      month: this.data.months[val[1]],
      day: this.data.days[val[1]][val[2]],
      isDaytime: !val[3]
    });
  },
  bindpickstart(e) {
    this.setData({
      bindpickstartTime: e.timeStamp
    });
  },
  bindpickend(e) {
    this.setData({
      bindpickendTime: e.timeStamp
    });
  }
}, __templateJs));
```

```json
{
  "navigationBarTitleText": "滚动选择器",
  "usingComponents": {
      "showbox": "../../common/component/showbox/index",
      "box": "../../common/component/container/index"
  }
}
```

::
