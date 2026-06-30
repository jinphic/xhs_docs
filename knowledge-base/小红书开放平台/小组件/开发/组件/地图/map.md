---
title: map
source_id: DO288471
directory_id: DC219266
update_time: 2025-12-09 14:52:23
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 地图 > map
---

## map
地图

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|longitude|number|0||中心经度|
|latitude|number|0||中心纬度|
|scale|number|16||缩放级别，取值范围为3-20|
|min-scale|number|3||最小缩放级别|
|max-scale|number|20||最大缩放级别|
|markers|array|||标记点|
|rotate|number|0||旋转角度，范围 0 ~ 360, 地图正北和设备 y 轴角度的夹角|
|skew|number|0||倾斜角度，范围 0 ~ 40 , 关于 z 轴的倾角|
|enable-3d|boolean|false||展示3D楼块(工具暂不支持)|
|show-compass|boolean|false||显示指南针|
|show-scale|boolean|false||显示比例尺(工具暂不支持)|
|enable-rotate|boolean|false||是否支持旋转|
|bindtap|eventhandle|||点击地图时触发|
|bindmarkertap|eventhandle|||点击标记点时触发|
|bindlabeltap|eventhandle|||点击label时触发|
|bindcallouttap|eventhandle|||点击标记点对应的气泡时触发|



## 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/44809073d51ee92090ea5d385533e759a480567c/xhsdiscoverminiapp63e30be6f5674e00017a4576component-casemapmap.png" width="200" height="200">

## 组件示例

::CodeGroup

``` xhsml
 <view class="container">
  <showbox title="地图组件">
    <box>
      <view>
        <map
          id="mapId"
          data-testid="mapId"
          subkey="{{subKey}}"
          style="width: 100%; height: 300px;"
          latitude="{{latitude}}"
          longitude="{{longitude}}"
          scale="{{18}}"
          markers="{{markers}}"
          covers="{{covers}}"
          enable-3D="{{enable3d}}"
          show-compass="{{showCompass}}"
          enable-zoom="{{enableZoom}}"
          enable-rotate="{{enableRotate}}"
          enable-satellite="{{enableSatellite}}"
          enable-traffic="{{enableTraffic}}"
          enable-overlooking="{{enableOverlooking}}"
          enable-scroll="{{enableScroll}}"
          polygons="{{drawPolygon ? polygons : []}}"
          bindtap="bindtap"
          bindlabeltap="bindlabeltap"
          bindmarkertap="bindmarkertap"
          bindcallouttap="bindcallouttap"
        >
        </map>
      </view>
    </box>
  </showbox>
</view>

```

```css

._cred {
  display: inline;
}

._dflex button {
  margin: 10px 0;
  background-color: red;
  color: white;
}
```

```js
Page({
  onShareAppMessage() {
    return {
      title: 'map',
      path: 'page/component/pages/map/map',
    };
  },

  data: {
    latitude: 31.215815,
    longitude: 121.474845,
    markers: [
      {
        latitude: 31.215815,
        longitude: 121.474845,
        name: '上海小红书',
        id: '1',
        callout: {
          display: 'ALWAYS',
          content: '上海小红书总部',
          color: 'red',
        },
      },
    ],
    covers: [
      {
        latitude: 23.099994,
        longitude: 113.34452,
        iconPath: '/image/location.png',
      },
      {
        latitude: 23.099994,
        longitude: 113.30452,
        iconPath: '/image/location.png',
      },
    ],
    polygons: [
      {
        points: [
          {
            latitude: 23.099994,
            longitude: 113.32452,
          },
          {
            latitude: 23.098994,
            longitude: 113.32352,
          },
          {
            latitude: 23.098994,
            longitude: 113.32552,
          },
        ],
        strokeWidth: 3,
        strokeColor: '#FFFFFFAA',
      },
    ],
    subKey: 'B5QBZ-7JTLU-DSSVA-2BRJ3-TNXLF-2TBR7',
    enable3d: false,
    showCompass: false,
    enableOverlooking: false,
    enableZoom: true,
    enableScroll: true,
    enableRotate: false,
    drawPolygon: false,
    enableSatellite: false,
    enableTraffic: false,
  },
  toggle3d() {
    this.setData({
      enable3d: !this.data.enable3d,
    });
  },
  toggleShowCompass() {
    this.setData({
      showCompass: !this.data.showCompass,
    });
  },
  toggleOverlooking() {
    this.setData({
      enableOverlooking: !this.data.enableOverlooking,
    });
  },
  toggleZoom() {
    this.setData({
      enableZoom: !this.data.enableZoom,
    });
  },
  toggleScroll() {
    this.setData({
      enableScroll: !this.data.enableScroll,
    });
  },
  toggleRotate() {
    this.setData({
      enableRotate: !this.data.enableRotate,
    });
  },
  togglePolygon() {
    this.setData({
      drawPolygon: !this.data.drawPolygon,
    });
  },
  toggleSatellite() {
    this.setData({
      enableSatellite: !this.data.enableSatellite,
    });
  },
  toggleTraffic() {
    this.setData({
      enableTraffic: !this.data.enableTraffic,
    });
  },
  onReady() {
    setTimeout(() => {
      this.mapContext = xhs.createMapContext('mapId');
      this.mapContext?.getScale({
        success: console.log,
      });
      this.mapContext?.getRegion({
        success: console.log,
        fail: console.error,
      });
      this.mapContext?.includePoints({
        success: console.log,
        fail: console.error,
      });
    }, 5000);
  },
  bindtap(e) {
    console.log('bindtap ===>', e);
  },
  bindmarkertap(e) {
    console.log('bindmarkertap ==>', e);
  },
  bindcallouttap(e) {
    console.log('bindcallouttap ==>', e);
  },
  bindlabeltap(e) {
    console.log('bindlabeltap ===>', e);
  },
});
```

```json
{
    "navigationBarTitleText": "地图",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
