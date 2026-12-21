Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813274;
	b=HGQV0VWK01fGVrN85vneasxKeqlvAC+DW9Ox9TSIoRSR7owDj83Hxr9NfupgfUwXx376
	 xUauuur9IMJNwVP8VnJMU4miGZhSxaO4dOQQWWeUge9ygtiqacy5ADTeEbFSVXZ2PeVaH
	 29ZmqlkdNKFLIDGZWOIsAr+C3grFsMN26LK5VJGf35maAl8TQqN/8kvKcxGFCXtoZptlX
	 niZZs/ugoffWYsnAnKIEM7BXuLwlk4WBnvRX+MyeKjc9+7tmy/l4Vs0nSYr2WPdbosqdg
	 q5zXqcvdZqASU19u0TP22zNOThnYPrG4GAO1HEy9Y2CvrlQHkgojAxF+5iJE8wjj7/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813274;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lfFuQfmSms4xlN9VXVYHUvUQKuZPVcIoxWirmHcDPJc=;
	b=n3nTO9qnO+1Nduz8C9J1wsp92dwILKuoblBNrbzerVGHQ9OruwwI961HhCs3T+3Kgofs
	 9dQGpHjLj2qJR2IQI09lxgtZgtMN/QJdEjhJ3pvdzh83tFd18nQIrsbt7/WbhyQJLqSEY
	 eWXAjCRkybocL3FzIVAo3lja+/JE7ANvsdp/12FaRMO+RoZgvK5TLSyPo1aKOYDiZ4t5t
	 i50GKD4bnhHI8PxGYBRBqNfPJsUqlHu0+TasPQYKrAwWzeSRCnO9OsaFHnm9gv2zlN4Yo
	 l2fcZAieG/h2aWrB86dWcTrVMxc0M5rNXmh9wAg+J781WA3nAO3nkabw0dHJz4NS8ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SStY9207;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.54
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011054.outbound.protection.outlook.com [40.107.74.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5AE606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SStY9207
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fck3gxF1rwYtXC3nIu0RI/pfZamzWpljiAxa0/HiQbSNjhPRgzAYNOxp0PVdZwi6Fb0O7PeQRlyGlY4TIScwM2nHVlEN2Eh3PVsSHNwKXv1HwRP24TEfOUqkf9o9Ue2RD8cpM5dHe9uwGjaBuFX2/i9WKe2V0X7G5e5lhaY3+amItvWEtMNw4Aiv9fFNnvWi4sXueX0VOVNFH76RwqMnzHa42i4SY3JBh9V7L8Q2lFYnPU2XiyBtNAj2Zo+pZBD9KngbsvBz9l5xbqQ39Q2gVKpOlIy0s1PJIWpAWVp1X8x6ZDqw4Ob1FPnmMWF8aIQwE8EgMBHU611Vfl+2PIsJtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lfFuQfmSms4xlN9VXVYHUvUQKuZPVcIoxWirmHcDPJc=;
 b=MGw/z/obl+bL+7Oed0eNtjnCtI/Ai5KAHDbLdScGKZcx9zA4L+uYzxuIaj3vm0KsYhs2TmC4NGpJg3VxfGBpe3uNzq9kFlZK7Lyd/6G8GHQKrb7wiLQQpOqCUpTfaLWvRW6GQtDHTK8+ljEGTV0zDTj5Y/5UvVWbdj1CWMKsk8AlLmbytA83i5kYAFilWMGVPWjTA4RxWELoe5c8iCpwlNfilcyoNQWadZqaEdvlDm4MqS8s74m7AHV+4xnrz4UZsp6bbc+uT8IadD9cNoQrG8Ww0XNOvPaCrJ7IZClrVKThrbDKzOBqxIz+nGr/8fKA6S0eGS79gM7ryzE7JHuReg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lfFuQfmSms4xlN9VXVYHUvUQKuZPVcIoxWirmHcDPJc=;
 b=SStY9207Q3sEZgpIVHMpbW60lbGSaigpXPXL1vziNoEA4iLmXwPDyvoyNvSLYh4VjVP9D+UQ1aooz1nfLSpJs9Sdnp4Plr5ac680B5/e1AEfsM4oevdLr0vJDkbI4yEzX5dJsdlJRVekgPSLEV+YoJ6psXiXmsUN07BDF839HdY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:31 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:31 +0000
Message-ID: <87mrpzbhex.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 09/26] ASoC: soc-card: add snd_soc_card_to_dapm_stats()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:31 +0000
X-ClientProxiedBy: TYWP286CA0016.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::21) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYWPR01MB9678:EE_
X-MS-Office365-Filtering-Correlation-Id: ecb5d34d-55dd-4be6-56e8-08df5efa2da8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|261102130727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9pklZvTx8cz5hbA0TedFD/yMMokBXbUndJjw3ISVh7rC0EKmDGqQiQuLfWMDNUh/q/q8VKe8akCIuo3vgjwnS/d5QwRzIjamxCV7UihNhj94nE/JXYN48AjYS1QJwFtxAxrv02JTnmoKwuZPC/b1wnBdxdImeJX8PHLZoZAogY+Ac5mIfmO9F1ZfHDWtHnzoBMe9zCAMvhRaVKm4pwg+aDeCjALHfenQUtobKoyGpcGwUMTAY7HI0g/DfCqm+up/J22RpUQrCFl8gU5JgbUPAnBoLuAAqUi4t/XOIuDFZGwq6BkKA0tQwyz8zNgJMV9hvQRMnhY+JP/gyaWeOafO2Cfe30CP/w8D8Jdh0zhxDNsKH9nCj1uetxTyk+Y64/gs7xC+m2ceierIo6OJzyZ9fRt9QCujfl4tmWYyrgCiaM80qbImII2CBpjX3XCDoEmGVcMCLPqKOWhUFjRrLpP6U4F9gr0WA5s9jih/sR41CD4Iszbr90ffjmQmwcgumBllG6r7aS7JQFLOq9Zjx984xu424R3XtE9TGQ4Gi3J3MbMQQlOzg9D8arWeSu/mqac3ymV0vG+uhSuYsbBukCKmXIiaple9iTPXqSe5o7d50mSloqIkKUCTYKVJh2kK/StMdOazI9Qxh0t0qyGeF+tvWHNiO2p75mh8z8xCljcfsBn9M4LZ8L/q0o/kuiCazLL8GZ+slFvkmLjvcpuEFeaHnv22bx7XADSd+w4KLcj6IfM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(261102130727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VfpWG79TnWut3lXKQ7Z9y/pi0Po25fj5QBzx2vQqVii9aGHnl78mxM4TLL8X?=
 =?us-ascii?Q?bUJyxvbpJA6DO8/+zZIKnJD+x++hLyW06ilCNY5U5gRWBJVKrl8q6MrWDfab?=
 =?us-ascii?Q?gVItCLIa0ZzftFKIsdxKtjFEA10sQbOkJF0QJivL5wq59+f7SB3tkbdB6lEd?=
 =?us-ascii?Q?KEjcmRKSosn8+XTiGddqeFRsVt4/BeZKKA6r3wq0YAUn+fsWwU2F1HfYBywc?=
 =?us-ascii?Q?UeTuBfcVeLan4NuQn8E5vmVmz28z5IC0eM+fpw9SNByWkDXDFzwLsmjLdN8z?=
 =?us-ascii?Q?9EK1QS7GYFYjEMTD9Fnta7UmH/fmrqjtkHpqoomNmJ8riy+600z1Ln0zxOHY?=
 =?us-ascii?Q?fZ44CTI9yiR3hTAU49aNzk09m16N2E8ZzZPk9PR5NWh7w19ECJ2xqNSIuRTk?=
 =?us-ascii?Q?EOEWVGFBooVsek7RHXD+9i8Gn42lbYWye8H+TJSg5srb30haCyFN/fZXCrHh?=
 =?us-ascii?Q?S7XF2oWd17FA/sUGxyKIY4ZQzjb5Asu7bkUMZpjmza4JhYjXYtQMSrKkKOML?=
 =?us-ascii?Q?/hypZ7gAgmJ8S5tuEm49LDbjnUrdh/uoeLqfTLBSj2vr/m1iknqJ4vQexxrP?=
 =?us-ascii?Q?RFjDQX+vIAGsT3X+wFlvy8ldEd0y4CoeQFaAojM8xQ9nZCl2PvuRPET6fHcz?=
 =?us-ascii?Q?gIJTIMWtRKTAGBt3qFH/4A8oYnuoPidEzN4SSWQlbzZO2ePRzOO1obsml+YR?=
 =?us-ascii?Q?PKsAIA8bHw/jqI6ueGa4dpoZzuWuU9K3HQjqdWg6xQquuPUu55ONfrYlyNRI?=
 =?us-ascii?Q?ka5P04R6NAQf/qb+Oon6ojWJRaRE0DOr9KMzzwdqrJz4HZWCUbAM0dNzocWq?=
 =?us-ascii?Q?dvzY3EeF9L20Yt76ZufPrTDY2L7IAFVH6zqheiw9Oe2xRa5bWOSEGLENBDEb?=
 =?us-ascii?Q?oTKJud7yIccg0nQe1/3SUTzja0s/P2vzEtCo3rkClXn/CwkbwBf4yJDfcEwm?=
 =?us-ascii?Q?nxHtODORM3fGpmt+xu2BuPkFj/SQ6l/hpO1rbzx9P81VZk3RiIIqdkgtcRsl?=
 =?us-ascii?Q?u8/kbiXPV9KgKENnva5i/lNbjVpwM7h8rjgryoKSVT20Zf3oLaSBkPJ2IwLz?=
 =?us-ascii?Q?DxGputHVbw9lGhdFZ5vTiaV4WCLz+UGmAmEq+iq6qjmmU5HGPqeomh08kJdp?=
 =?us-ascii?Q?HCYI6OHXdL6QHx4jsCY3fW7RVN/KbycuJppo8Fn4fHvP1lUJbdB9UuoYCCeq?=
 =?us-ascii?Q?98cUAGEeffO+wY4HdF/+i/CftzEBATOu3DH+IGmUA9DikItzPXOKV0Y1fxfM?=
 =?us-ascii?Q?Jx9CAb8Yg7DKGjRM0BGP+4mraY3cDS+G00mUOX48azAKUZWr4Mhrj8dU2ZEq?=
 =?us-ascii?Q?z6Kt5etgMtYxA8HjvlRIztPn21znYXU4/NVa6po/bQu5yA94Cyss/FSm6Qkn?=
 =?us-ascii?Q?eJyG4Zs7Ig4nHOSvOBecwoI+cM/pYPpvskfyxiw9ICH/vZj56fhixh3GY28d?=
 =?us-ascii?Q?r2x7e2pd/ac9K5Cl58rKasI/xHYhSBHcCVgRa0SSRA141J6YexZYTBLJeqms?=
 =?us-ascii?Q?G23P/Mkec/Zo+y4rfY4r/c7h+0EBYn28axmNz4DKk9f4ZuersRUeeSgMY3pN?=
 =?us-ascii?Q?4HzJrE/DN6rvLhUrVzFkHEzzcwG8XnnEgID/xUkgQ4K1JbkK4rYkxfEA4kcw?=
 =?us-ascii?Q?0CGUl+eSyDD6efEAWJm7gkMrYMgsyKgfcJvZq4HQcTzJGmBAa5UjanKGZPcQ?=
 =?us-ascii?Q?a0R1sEfLyx7KP/uOsmrre64KhMxD1np+avZIKvg3+PwSyeIX5OZ1v9ihyCVx?=
 =?us-ascii?Q?6n6s5xmUOnz8moyTA6ZQ6srzKKGBE7EpvzI74+42kRfTQgMQP0rr?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecb5d34d-55dd-4be6-56e8-08df5efa2da8
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:31.1435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 41LM5rtu7G5eXQIGgFeWA15OqlMAbYrFYMPoqPM/B0DQB8/2GEYuTFGijxjpmsa6vUhuqfvQsyh7H7AeCLZcbdxZ0osh2JcLHPk5xKc2lAJQCW74gqEPMTHD84HxdZfE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds snd_soc_card_to_dapm_stats()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 8b564bb9d75fb..e2033a36b597b 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -96,6 +96,7 @@ struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
+struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 247d21ab53d31..88267ed689a3d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -33,6 +33,11 @@ struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
 
+struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_card *card)
+{
+	return &card->dapm_stats;
+}
+
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data)
 {
 	card->priv = data;
-- 
2.53.0

