---
title: getConversations
source_id: DO893278
directory_id: DC599507
update_time: 2025-11-13 17:39:53
path: 小红书开放平台 > 智能体 > 应用开发 > API和SDK > 消费侧（小组件）API > getConversations
---

### getConversations
> 使用示例
```ts
 
const agent = this.getAgent();
if (!agent) return;
const agentInfo = await agent.getConversations();
console.log("res", agentInfo);
```

#### 类型声明
```ts
const agentInfo = await agent.getConversations();
```

#### 返回值
```ts
export interface Conversation {
    id: string;
    createAt: string;
}
export interface GetConversationsData {
    conversations: Conversation[];
}
```

|属性名|类型|说明|最低支持版本|
|-|-|-|-|
|conversations|数组|会话列表|x.x.x|

|属性名|类型|说明|最低支持版本|
|-|-|-|-|
|id|string|会话 id|x.x.x|
|createAt|string|会话创建时间|x.x.x|
