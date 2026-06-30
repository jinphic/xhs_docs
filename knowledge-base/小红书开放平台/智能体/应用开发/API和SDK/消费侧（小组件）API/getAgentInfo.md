---
title: getAgentInfo
source_id: DO853960
directory_id: DC370000
update_time: 2025-11-13 17:39:57
path: 小红书开放平台 > 智能体 > 应用开发 > API和SDK > 消费侧（小组件）API > getAgentInfo
---

### getAgentInfo
> 使用示例
```ts
const agent = this.getAgent();
if (!agent) return;
const agentInfo = await agent.getAgentInfo();
console.log("res", agentInfo);
```

#### 类型声明
```ts
const agentInfo = await agent.getAgentInfo();
```

#### 返回值
|属性名|类型|说明|最低支持版本|
|-|-|-|-|
|agentInfo|object|智能体信息|x.x.x|
|hasConversation|boolean|是否存在会话|x.x.x|

#### AgentInfo 类型说明: 
|属性名|类型|说明|最低支持版本|
|-|-|-|-|
|agent_name|string|智能体名称|x.x.x|
|agent_id|string|智能体id|x.x.x|
|agent_icon|string|智能体图标|x.x.x|
