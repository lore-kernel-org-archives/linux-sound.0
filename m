Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813285;
	b=M0BkjP2BK+8zyVFV/CxI7R+kK2XZDfcmFvSRKbHwbWHa+wKfTcpG0APDordAB25g7Kz8
	 X9/sO3X5PFrFbR9Iu+wSThtC8DyVFcd2Ogs8GvXer8UbS+FAoaQoBTXVJTUuTyMrfxzA3
	 GKv9KLkQ/uiGD3iMXiUr8Y4jmmg3bEpqyMsVsekrpFfCt7ipqcW1Wd0lEtY6Pf55PNNyS
	 +vM3wDNq3oxFSs4c0y3R4wBiAof9dOpEMeJRhWH0ciIRyktUsFs86EdWTyN5c09fVjzQT
	 3lK0U2vBZkkUZ+IaQDgB3CclPgiYBKgxpuCS4Wmtcj0RFvNBqmRFYKgIiBQoBgVWfZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813285;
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
	bh=/TS5M6m63YvmdCwbiXB5b4x/NU2NEc2bD/C76+79/Lo=;
	b=BufkRQynMl68BdGd7l2DqYgW3fukjts8sV00CohQEQIHzD1H2TagavwVgJx9QAop84JC
	 OPZMjIpNuHhvApgxO+BRDJ3nrjwUR5gZ1Mt/SjUcI9SgWWxK1PPRKiAeLw0RGyx79+or5
	 cuFB8BKLJaDqLA6ex/1vUXgeyZ15LWFys+O6g08JZrJf4QHtoqUoyUsph84sp3ZFvCogm
	 KfwVONfykyWmU1yGK6ZyU6sppS+vN1y6UnrTfKm8/jkvbX4XOE9ky+lbZo1TkevFcKYp0
	 xFXodfe9vp21S+dHJI7AneLJq3Bn7CakfhRuYWfIy8TNTzGxo5UmukSnJx3jXAHIoHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=REwLCZLB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.31
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010031.outbound.protection.outlook.com [52.101.229.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE753606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE753606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=REwLCZLB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EPEKzuiS0S5+79yLJZddc6nLBLxvgHRaiswpT4qqxGjQ25nsFVH8OVrI2K0lgzuHKyoJ9biTkZAB7vBc8feyoDrRRXak9pyAjckdbkwfaE6W7IwVdIV78ucq6rw3lDu9OdtkEhAYkQRbL181gOS/yQN9PE44fzOGma+500bQDL6KE2nX61x0rvYvTRAkf8O8eOoX6nvzuul155aXgezX3IgKLPk4AO3Oom0+sKr+DQekco0fC98zRvetttk/ZwQT53V0NXudwcxjVeqCFfCF2IKXgXW85vOCstchuCbquMVAiRARW8CXdwMjE+NifqD1qlhOl3wmEsKK/xk3CBV/Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/TS5M6m63YvmdCwbiXB5b4x/NU2NEc2bD/C76+79/Lo=;
 b=dRP6z6+3KIiBpzMz0+B0E7SVPDhwZHzMFxGn/prq2YLbneAxlNSvmoSfrR9jYSgpGg4Jmv1w2z8AVZG0w+eWCYqBCr4eypomsAFkYa5KL6w4Fb1fkxVCzDs0k5S1i1PKJsm2VrcWaA3tUT+kPWMKw9B8t4qFQeH5FIBzXfRkECwSID4EDJQVn3FAK2kctc64T7IwsgcouGpYx/+UOYN3sfXo3JGpiSWCFMqFl9wdyilEQDCd4jxZKR6azqnpQMWcxehlOxrHAPkC3addUl7XqKeQ/s5OaETJgCzPB9B+2/6I/wvm3+WYfmLisDcrF2wIO9pwy2wylmpUWZNlkKQQEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/TS5M6m63YvmdCwbiXB5b4x/NU2NEc2bD/C76+79/Lo=;
 b=REwLCZLBQz9f30looMM+sZ8MN3h1l/1GdBpKDp2JZfaZbDafRN7OmjYOE6JpvQufW0M4BUg0pBa8SdpqSljDzblxumoIWrVDkG1qcmfbKfCI1nYSgUr9UZc67sQrDzo0mXx+TRwL8WjAy61TK6tJtCkLiim7nWZ3CXJhwQx5c20=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:42 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:42 +0000
Message-ID: <87ik0nbhem.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 12/26] ASoC: soc-card: add snd_soc_card_alloc()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:42 +0000
X-ClientProxiedBy: TY4P286CA0136.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: dd3e7d2f-f6fa-45e9-4f2d-08df5efa3460
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261102130727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UVsYqct0W8aYSEiXBA2TMwEbVT+0VS2yjuwt+o5SJyQg0nntzx6RWZTI8ARbkkLbbN0zehb6aMCTaeP7ffK/PbxYbgax4ZlFpn/Fsd4EwI7z75TzQW6K0RMoxg5y0MNOBuBTuiPsJ9/Vj0ZK6MbOxkvx5Ee66vWoOhsVPGkzajE6qthdO9qhpyHSTXhXnqX8YJL4lUSxJUskxcEZMNWuheFZ0gC6yGFvdM68bPP1Zx6iTg1ayGZNb5T+ti0F/O6QhyAmcVjeENLIHaP8BriZaetGUst+7rhBv3t9an/K7ubEo4DB6aps/DsUMwbQD8V+N0nMnNuLqPbfipGnVLP+aIGZjN5BNrIZ39ck0hkpOKwdnQMYh1Aj/L7yWk038nmJUT5gbcxxvbUTwR6ITsIEM3mgFSOXDXGTyABGfRcfd9Q7PlOK7yNWh0gqDC4U3ozxUii8vdAOJ5N2L21gJ8LzDxfDW5mfRJ5sryuYpbULgqW6m6HlhJTxcGA4BqIlkc5WgCmAYKLfwtJgbBfG7G0RHnDH43BpfU1lCUD+a+dBcngQohzfJ/Ix3ZzKk4Za+9/B+ug7t+EEXAi5py0/norMil68C/NWT8cQetggJqtxVdNsOEqKa11kVCbuTnjhJ+19rLWQwb5M3dnMNi1dLTt56hRwbPnCRYo2h75mXi/8r111TDe9f8A6sEiBNTDPFfs6RCh9XYJdIfLp+f5PsRL/wVqtEDxkYO8y10m0nhqdNlk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261102130727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?M/nuJbLK9wh3Xt9wR9Vcc5ULuX1qsuxTwdsZY3jJSrNCQ3FPgtIv8vbib32k?=
 =?us-ascii?Q?yy1+iXe7ZY8ETO3ZZDruN5uDjpZcCCX1cQpHPDU2LZI7kzq2gc8IJBUubb2G?=
 =?us-ascii?Q?Ellg4xs030HLXXO8vh6Sm/6H0gndluTeYUCAnpCHwHm6tF/XJ412GaWlIupM?=
 =?us-ascii?Q?2XwihmPkhmMUeKqU9t+gGCMYAihX/2xEHU58LOq6XPTE0Q8/IsPhrfapCt4I?=
 =?us-ascii?Q?0fUSRI+CDY+EnJq1hWU+migHIOhx2BrFgLg9nq7FErEsXmHavvCAPXFcxB+v?=
 =?us-ascii?Q?5BsHyFxAkxxbsgS5glhIlwQgKANde+8C6cXluDac44LYAkHiNEVsRk9RBPo3?=
 =?us-ascii?Q?0FbsFV8JxU/uVXfRtfEECO7vUdSVM+TYzQD7ip57eBcUCx29ksZrX/KhZ2o0?=
 =?us-ascii?Q?w5hEj6JNLucM287KqoTwioZhaadVZiZqCXyS3g0fGYpBeY3Umk9mnZ8m00GW?=
 =?us-ascii?Q?HZ0leXrE00DyeYw1PO3QpKPNKl0BIML3k97y4T0htTl1Yb0NdUU+vbq645DT?=
 =?us-ascii?Q?yImh7rUKHLM7ghZMXnJoffz1lT7CfCP56JJRilXQOSQZMlgFBJgSDOOtvkm5?=
 =?us-ascii?Q?PjS3xOwaN3qx0paUCXUje2DA2TZRKYpgf2lHhIuQCRilHU3bc3DKtPdIW+TQ?=
 =?us-ascii?Q?Xgp1yuzAKeuvEp3B0oQcsRVK9O+JxaC6B5Vlj5bQMEvXeH9ZnW1BN1+MQFAh?=
 =?us-ascii?Q?310ZtmAZN1Zcls1eQa/T0Db4zB5ncJWpq5q1/HxbftNWsvAd/jKQYaykhOWG?=
 =?us-ascii?Q?Mag2pBViweWC8uzCB6Jb2q2J+6Rn80CGbOJH/h3qMHWBHC1potT0gUut1NBZ?=
 =?us-ascii?Q?EgW/KkwPnzHOnN6n2sK8FWHlBYhJgv5DDtC2wqKYF9ECXu66xe+46cul5LZZ?=
 =?us-ascii?Q?R0w7GZ8RCihqNs5aWjgW5epYZEFpt8Cx2kKstC9+JYRn55GLv5SNlz5Dmhgy?=
 =?us-ascii?Q?RqxPJxuDiFuqeGRfJ5riPL7cZVik7P9fh5ZgIKt//lBjC7n42oEWQDXChxSy?=
 =?us-ascii?Q?+Wn6SkQ04Al9T3OeD8Pt+Ab4NbjR2//8kpY3eScY6wN8ULBCfMA+M0Bv3ZE4?=
 =?us-ascii?Q?nYLy4/2bZROkA3GQx13myggDv8TKdAZqKH82+Rr5sZWApL9K6NO97IlIdTb3?=
 =?us-ascii?Q?tBulQz4ek6pmUjzxZhk46T3gPury2+y+TBAc8uYhHuAf4e05nJbA0pOA7AMb?=
 =?us-ascii?Q?umqtBcjv5Z33NgfDQ29fLJTrcvx8Wj2+YMw8yess/WEP8i+ZKNloTiqb5K8v?=
 =?us-ascii?Q?z26k2NkAiF5ZlAFnYQm8yxISsucZkrVaAL5XaG8lk9utbsh2xoNJQqkSiiUb?=
 =?us-ascii?Q?qVLrHKHNsgXrzI9Y9yZmUGyC1aygF8kzccsP+WS2DAvSoYu5/H/mKlVwUW+b?=
 =?us-ascii?Q?TfhLnaWH1c5Nxt8g5OYZUyONfjN3gFW/l4rO0rOIm4vQCUVhzWdn0wPheFhm?=
 =?us-ascii?Q?R3J/nu8J8Zo1HWeEyDBcVfwjPeaJSTZM+EwF5EOzuYgiRMKTja9aSdQXRGUo?=
 =?us-ascii?Q?U/rW2cE3rqGwjLg5izvpzdclUyLLCpD1YcTSpkIQxGKHJcLrQVq6Y+g1IOuk?=
 =?us-ascii?Q?ViSj3vHdi2hZYdSBNN7fuSSAEC2sPngnOaGmhyAisHjs2weeYFF64cE1X09A?=
 =?us-ascii?Q?jx1P65/n4ceCF5+aImPyBdc5wIDOXJzV5JrLnTw5tMwK1f5OSnZQb43K4Ps5?=
 =?us-ascii?Q?fHY2sEymR4IUz8+z3UaxiF6kKEtWwSq0lIMnTIhwqI9WDAGbIU795LTJee4H?=
 =?us-ascii?Q?/G7zZreDpCh3enuXCzw84K0EesdrGLPw8rBGsAPvGUIGe/kswPU7?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd3e7d2f-f6fa-45e9-4f2d-08df5efa3460
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:42.4743
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PKDhK7CKmMOb8byZ3QoZj1UB3WjQh09Q/1l/ZO2ss9wZYooBfbRiq8xAon4+ivEPnNa4eY7R3u/uC6yEbcsizN9qcaM/OfifVT/8aSxjP3mihLOpbVZ4zIHGOEh2nDaL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, then, we will can't alloc
it. Adds snd_soc_card_alloc() to alloc it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 sound/soc/soc-card.c     | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 4366781a97c9a..4758650f03702 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -93,6 +93,7 @@ void snd_soc_card_set_long_name(struct snd_soc_card *card, const char *long_name
 void snd_soc_card_set_components(struct snd_soc_card *card, const char *components);
 void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, const char *topology_shortname);
 
+struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index d94dcffa07f0a..84c374831c81a 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1339,6 +1339,39 @@ void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card)
 		flush_delayed_work(&rtd->delayed_work);
 }
 
+struct snd_soc_card *snd_soc_card_alloc(struct device *dev)
+{
+	struct snd_soc_card *card;
+	struct snd_soc_dapm_context *dapm;
+
+	card = devm_kzalloc(dev, sizeof(*card), GFP_KERNEL);
+	dapm = snd_soc_dapm_alloc(dev);
+	if (!card || !dapm)
+		return NULL;
+
+	card->dev		= dev;
+	card->instantiated	= 0;
+	card->dapm		= dapm;
+
+	dev_set_drvdata(card->dev, card);
+
+	INIT_LIST_HEAD(&card->widget_list_head);
+	INIT_LIST_HEAD(&card->path_list_head);
+	INIT_LIST_HEAD(&card->dapm_list_head);
+	INIT_LIST_HEAD(&card->dapm_dirty_list_head);
+	INIT_LIST_HEAD(&card->aux_list_head);
+	INIT_LIST_HEAD(&card->component_list_head);
+	INIT_LIST_HEAD(&card->unbound_list);
+	INIT_LIST_HEAD(&card->rtd_list_head);
+
+	mutex_init(&card->mutex);
+	mutex_init(&card->dapm_mutex);
+	mutex_init(&card->pcm_mutex);
+
+	return card;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_alloc);
+
 /**
  * snd_soc_register_card - Register a card with the ASoC core
  *
-- 
2.53.0

