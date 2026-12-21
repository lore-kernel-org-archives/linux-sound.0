Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813267;
	b=QYR0HKG+o+Jn/0g/iRXp+RZVkhc59F/d0BEARjUp2loPPDZSp9tiWsBC8r3Xb8Lb88yA
	 ZTPRn3vNHisXd3NXheEttstg03gyf2hDeAGAW8lgVuAQoeb6hF/UAzTXkXqDy0hzx6GdN
	 4dmmvBZ3ZU2yqCoTjHSEsVPhy3cBlgl3X0nefdUoTU1XdDxwZGfNPlPPlXTfIESpS1Wib
	 2BRU9y48LFqv3afh4aSYyxfgu/dRv1BDrDWhYTBtOzQzMcUdG//7F7/AQ0D0S1bQZpFCo
	 3jr+OlLK7Suaho5BvBSpfig+qMhG/Dx6clc7i3eu0H5mjYZ8yjkUgq5S5EZwYMudGaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813267;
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
	bh=3wL3BoQwaOs1NacWqluUKNCUSv5EqSRukDD/AzWiAyc=;
	b=AOy+KdN0O6sq3KgOwKeUD7OlAuZ0IsezMktFUbu43I4Te2NV6M/iFjfbI4PpJmKNnD04
	 V67VtLVHTt24c9gJU6yBH0wjjm7cU90pUhs6XR+CNGGEpif+LbwgKKKnxtX1ifIXo8aO9
	 Ox9ZOzwpLA+PzucbEXbmAvNN+TuhNKaOECEXpGX1/wDIwab8FZOVUu+M4VtQ46rJVNmiS
	 f5TaUdqD72usU7ADWKcKxWEU+bRdBMQPBeVv0nin5a4oXH5oqlt9V5g/LfTqVthu78eLd
	 3M4K1pgMfseq9YEkRZ0UI3ut2jhTvdpraNo3rv+Vb/Y2V9bkhw2RwFIW2ngtBQ3uSQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NGW4Fpvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010007.outbound.protection.outlook.com [52.101.229.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78714606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78714606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NGW4Fpvj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r3T1DN2KQt/EbtdNlDSTWkNiCKTrgiP77hTBk0pPLN9Bg0pjYjsXAD+7cvv3Tm/Ou74EwxAtfiSxmoIoRTnGKXCVp/ncX/b67kQtRXDPYJdU3baRTM0VVs+UVhHOPm88b1VfSlHhy6FZPzTmx3oglKftCDSQDZDNdz/Pr4VgQ3wdWaHPAIjKtexUC/xrMPWDiMT1GjbTSU6l2ztbAKJkHX1zza6/HIk9WwG0dskFmWOgVxRctBuYfc0ZtsV55YsPwhJBflF87R+L5ZJbwZtbAV0ySwJ8nMMWXAx2SJ2DpijI4etU0wWupaGSs1mAJJ0l2ffZQ2UjM0+pfWpB3vNAcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3wL3BoQwaOs1NacWqluUKNCUSv5EqSRukDD/AzWiAyc=;
 b=mlsEbi0iF/susIHhySh6NVEN8ISnzWHSF6qeOalhu9guEWbcb+FZbspVmdLPlF4cqMOaqj5Ow69L3NUymMF+wAF1d/M0sf2ZWuxjsWQKyPQCDmJlwVpMHXlrbPpHxUjAeGOyP85ypxQBJAkdMZdWPs6l4LiqZYKkRirsWAyDZOcLXjq8TKMU3m6CpOA+d3EiEfTmzDfN4cQ/KmqBTbNHmqnlryxb8oiC/2XT1MnxETRFjV1prxQjLUqC+K3Dv7x7PQN3i/yxU6/HgS6DSVmwLQMmqc/7H7NM7fB7OQ+QpOfkscjGWJR61IeHTmiDZftYudyOdYVdFRqmOHxuXhMgjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3wL3BoQwaOs1NacWqluUKNCUSv5EqSRukDD/AzWiAyc=;
 b=NGW4Fpvj3AFaHoNPG18dabIdkwzCtmSIuBpckdE2YenJMdAkGkR5dLYDJONxL/wnaxrMiFYZbsIUjMLGcWjSjK1fcCe/gyuDqfrKzX8eGdMcwcMjrxUMKHcLoxrpdhUhgN1AaYHKZpUhK+N26Dpp8sBt1GaBZCaCGoHOpHPmsxA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:23 +0000
Message-ID: <87pkuvbhf4.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 07/26] ASoC: soc-card: add snd_soc_card_to_snd_card()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:23 +0000
X-ClientProxiedBy: TY4PR01CA0082.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 8cc7c830-cd68-44ae-d722-08df5efa291d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261102130727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lAIOQJnZxXaXLaPBR5fQxLwVTZjyuETuEhaMowJsOqosjyoqBEz6kX93VB1vcJRlkFwvkV9nouguivTrafvIzP5Cz5xURrdkBYKe2anmIiErSx1+LCuYD02fdH0VKGK8x7il5ji56NJOPfeQq6tTZhapqxuqPhLMdFRtmS0RMgAOMCjptc3iwaaGf3dbRAfLMTM1k5Kfy6xW9r/CB0FIFvv4WfXnfKiFpUeBeNSg4/wfyRXxLi+n3T6kINhk3chITXV84tFwXPt5R/+1Gxb24ogijddx06KiFN0kROx+sfnzX/lJcfiYuRay9KkLZrgnfwOZbsD2mdmQtSsrU6TIdLQJoOw5VbeedCA+uJMdf3OhSbemnwyKPveLg2+iqLZulwkGEjVZCb+TKdlnT6XGPq6VyIEBMrcesUA+5z5mMxgo1GSl2PsLw69QBtWy647uIOjWagyauSP3px5uruKgPS91ZIeR5u+xUbmlDnV2/Eu8Q/9WZJMy7CTC4ThGJ6ipAcDipEdIrydmCww/nnrq/MBO+OslrZGeWJLpC0Fu7xDBAAz2yPL26qOjZUuj7FxZ44ImVSqEZtZo4k2sI6k1+PLZNzhQTRoj2B4vrwIcaesTPn3igGGhfJzdH0NnEvcsD733GZeqIfKeOPwwWks7zqrHPNacwAKEF8T8qw01HQ12IwGPnVDbUVSv1gIkDobrdn+RaA5SLr5k8oGf+XnNZU+tqPfxdiDqYtutPY6Wmgg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102130727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dbhb+s+lDV5TaW5O+TjCkyEcCdZJJaEC2FVbKVo70mdky0L/eOjyj3R8o87W?=
 =?us-ascii?Q?4Lqdcuq7CnYUIwnPQmkBMu+QWgXnSHoRgHn9q8qIROC0KL74sNQ8LlN1C+Ci?=
 =?us-ascii?Q?rcfhDYZTLBvWYwfDzplp0NLU+mBFgcpQdynOAu1NzPgObsnsNLMe2lsSsAnr?=
 =?us-ascii?Q?6dezALpi4r5GIqhVwS8xZJaXqTUJFNt1csce3LF7PA0ggpomzBCXEL0znwl7?=
 =?us-ascii?Q?nIUn+vxgrlTHflw2Dm2sdtBrUmHzbOCF4EhNCE8ne8hZDVH3xkrHJZoV9Njk?=
 =?us-ascii?Q?GEGm7fGzakYEm4MwkacGc5SKRtJm99SlQuNnRBwsPjvEaSXx30sLl3SZTPQZ?=
 =?us-ascii?Q?0O4tcv6WlyuyMHSsgoiI8SMQHE46FZzYnxgzr6o8GL3cQv3QDFVU0acHhew4?=
 =?us-ascii?Q?GeHEGw/TNKuWoB1P2Mpf+5Jj1iE6M56DRDFfaA4jYTVN6mkgqq7j6aTefzKh?=
 =?us-ascii?Q?MH9c1sOS1USMEZOSShP0o6tqh2YDenhLqnU+jZbHtgNzaS0lVBmJ+4RMsr8B?=
 =?us-ascii?Q?BTfoeCQfRDBrnzYsMcNby59OubEC/AYLgBz6tmZqhpV3zZ1uut6XQHK/JXmJ?=
 =?us-ascii?Q?tKQC5fSFOtbvdKOJFP60GDGquLKhVFERSnN7VWEu3L5kqaEtyKyCjj7hc5Nd?=
 =?us-ascii?Q?j5za56FtZx4yuVBxfisUEHFOQ2WwShaC5gRwJe8yteJfX+KPZ7riW+Sf8tVk?=
 =?us-ascii?Q?noFtMza1W0IzlAgSe+hwenjPTneVLGhpr3EZeMnGyM415bN+V9eYGf+qSGuW?=
 =?us-ascii?Q?S9dicN+R36bzAZu0ici/0YHc15gXMEdI8TWjQk+3N7nFrBoN17hwhKIBrhOP?=
 =?us-ascii?Q?jlwpmB9cphYwnGmqSGTnsPpxPskK5mHSI29NuOzb4Cvio5TdSkgf+THQrXr8?=
 =?us-ascii?Q?j38NYTsP2siYYI52YaxCm+OYj+Znw/iYmCtADxuBP+swFtnkl+OvY9TYOEEr?=
 =?us-ascii?Q?O54ax7WdmXdnNbF47laI3AB2QXiFDBQoSd9R4MERrgjDXwgWzHO5SxaqtQ4H?=
 =?us-ascii?Q?BVUI0MDfY/218ALQizJfzea4jvZCcVmCw9Ts/3fcZD80Sek63g5z90XAKv59?=
 =?us-ascii?Q?4a9sGXIKMYpK2IxUog06QwCzD/qgw4AcJ0DwhxN8cPQDgzGbkwIru8Z1qmwa?=
 =?us-ascii?Q?8pA//pDOeajsYG4nrHxJD5Yng/MEbJkBaB4nv+nSVyUri0sUaCDPinp0afXR?=
 =?us-ascii?Q?7gp/zKSh2m5uysPL86hIrLOlXh3DaCsQTXko6Su9qgo84wYay9Q51kELj1R1?=
 =?us-ascii?Q?HQIUjn/i85dtxxOJ6QjSZyL7ZEY3109vzsDffqZg54A922UFMeGOD49+tnTx?=
 =?us-ascii?Q?sjMHpVRab8cAPb/anXtrj+EZRIMO9b7QL6Y7ZnvbmogJuGl9z7FA6X//367c?=
 =?us-ascii?Q?oORjB3Qei87AowTb46CbFzoPfH8P+xyFF0Y0gDc3JF8NU+fp1cfMjsXq0VMF?=
 =?us-ascii?Q?IgaoGoj7igQuR6bUamSjWBt0ZZyInbYVjxAcXx7LXtrz774td9JKcOFSYmmF?=
 =?us-ascii?Q?KZl/gAlibaF/wGofgAX4FoCKUJ1l6Gbp8c3d+ogKrdlaKSg6HJDf2HTlgSd5?=
 =?us-ascii?Q?6CF533fTtWdsR3JBnzrebwvGKS/2YX6m/rTO20/dFQAty8GyGpg/DPqiiNKe?=
 =?us-ascii?Q?iSWbaV4VwiJAxgcfBBSsQuC5bjdPfR2zRGkkkcFjNNT1+i+7YaISR2Kkk7iz?=
 =?us-ascii?Q?ETO7eYbfpBZcEG/TjkzmqlL3O7mxnxAVfyZPI5L3rWSAo6EfVMOqRXWjK5f8?=
 =?us-ascii?Q?R+u5KsPYD/A0hfVb9Qmhi1RatohOX0ZdsUz7hNus4G28ceLLoTG4?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cc7c830-cd68-44ae-d722-08df5efa291d
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:23.5324
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZRhCY4ey/D8I0INadHIShhq8VhB3iLigW1H8OU0bblAQkDV+KIPB9TaTVx5FONAq0j4lZ/YPO+cAf+fB8uMK7/gFLM0YoWiMfMQrcwaQJCCLTeXVXKA1+FDARzSKx5Lv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

This patch adds snd_soc_card_to_snd_card() to get card->snd_card.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index f725f6d709a56..8b564bb9d75fb 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -92,6 +92,7 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
 struct device *snd_soc_card_to_dev(struct snd_soc_card *card);
+struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index fc8e39919cf6e..7f422517a4f0f 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -51,6 +51,12 @@ struct device *snd_soc_card_to_dev(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_dev);
 
+struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card)
+{
+	return card->snd_card;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_snd_card);
+
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						struct snd_soc_dai_link *dai_link)
 {
-- 
2.53.0

