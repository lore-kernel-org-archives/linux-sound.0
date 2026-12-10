Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880758;
	b=pZxK1Gh7ShcvueRM4CRetIccVjS10E7nF2W5g3+HrsSHIVMlGqRwbFgoLHW4ZlbbmEv1
	 rlmSIElvNP/36UV5LKD+oP6JojZpg101S9nMjRE/7uyjShmZiuunvrzTktJkEOeSgxgJe
	 63+vcb235gqijFlpWmdV8II9+y7QlqH4D5/LGpMWJinaRYcXX++ecdAuL2KU0iAaGZMHk
	 cHiUmrs1jSXBgQ9Ugg2JT/UVnmcy973gXvMys3ndcQ3NYRbpqmqzaiEsI+NIolfUdHZEJ
	 Y/3tFT8+isrugtuOEBG/e8LeILiUl37aW3lX8UvoW+orCtBIbxCGso+v1kNoDfcEsDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880758;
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
	bh=SP3ViG5VoA2HoLB0PbGcPKp/ZC3GO7zcmlGeuhZ32Tk=;
	b=USgmwQxt/VUQWiKsC7nbEmGyO1hyl6RnpErxWD9ozJy4Q2TnNP0LSgGxuHXvYypSixSD
	 WrV+5aAj0wzRpGp0AABAbGVXDGI1q1N9lvqkPkGvR/MRCWHXmP58TKvU7onWFv1tZUKjw
	 KzA2hrMSDH5DX0JomEiHBytTz2ldPUAxjAaExRqtjFdVZgSav68m3vSBGLaY6QNE24/cw
	 TXz9NV6X4Dotlqc3+ZnqHgdEvcULNVlW8pJYJONYtlxYYSvnzOCFdrb8K5MojUMt8Yc8V
	 9mABfcoNE5QKvrbGqDpJ80d3Dw5fNqgmtRHq8PXSGdrUFHto9X1xkDuRglHiS9b1ETQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Qjiwhwvr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010007.outbound.protection.outlook.com [52.101.229.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13543606A327
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13543606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Qjiwhwvr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aHWHS9HgtoPsKl7QJm2HymFNS63oMeNXVpcPs4WIAoHTH/yH1Yy0eaSn3wNDeqxlxe4F8oIAN6JzZmOTllOcfcvv6AHk9+NHrqPQyb0CLPV3X0kOBK6NkR4BMZSHVywX3CfamrDQTn9Mq74WgsqMvSnQrxvysXa1JjN22NC2KOfMgG7ZQI/PavrhwTIw7qXgd1h2X5o908BMY2TbZiQ9Oh/zsRGQ0LrV9O+iskLl2z8ZFAfpyGFV/X1WzQY9Fs2m3ZvPc0ytZmNmUcJQL4yCxl36PLafYMJE5Y9PQqPiwINOBEkYUhE8Zof+tlXoJ9lc2eztru21X3jfPkPoSNJ3WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SP3ViG5VoA2HoLB0PbGcPKp/ZC3GO7zcmlGeuhZ32Tk=;
 b=bm5QjKkpV8m2m447M2KpTUBj57qZJoGvA7blFa0ULuo9BHOjc+Rt3uKcgBSvzDIS4Jsf7lXcnYmK0tlDTibdY7gtcTxIFFvAk+U1u78R4fB2MhApPvKDBE5ZannET7siiKaqzb3/UZAo4Lo0su27keNDrAy/B8lrHew2ViDC+/D2wJjkaaXmoEEyLYyZcBkCP/KBWY5e48xNjZHvnbw0TAeAc9/6Nxr8IBhBtA4FJYMNPr/KxDvnuVT6VEvdV7K3vKKZEReLXxjJIFyE8Kcmp1W18ay/ycsRpVupo7qaAAtIycVWlxKY+1/VY6feRNfOBDgx8PQNK99d06+ec7Kxtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SP3ViG5VoA2HoLB0PbGcPKp/ZC3GO7zcmlGeuhZ32Tk=;
 b=QjiwhwvrVeIl0GZ7sLAbHO0dokjhQlSntQWmN4XFHlfa5UDJLeu04wo72G/dIdFd1QKKxKxN3kEyNR3JoHzWRtWKnbHiT2qcR4Hyf8zn+UPuAcx4/c7OlAgKA0uiZ402JkAW8yJ1xF9zG/njNfujQ5f5U/m2oeTZAeUidK4wPY4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:36 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:36 +0000
Message-ID: <87mrqd4s5n.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 07/23] ASoC: soc-card: move snd_soc_card_to_dapm() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:36 +0000
X-ClientProxiedBy: TY4P286CA0123.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB15469:EE_
X-MS-Office365-Filtering-Correlation-Id: bd78cfa7-3671-4e9e-97ba-08df567effba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|260925021311599003|260925021911599003|261102130727099003|260925022911599003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sKPbN9OKSKnJUI49i40qRmefmnHatXB/qIK6tBWTGTMPWXuz+UT2xWjzmeUrlQuJkhNzTuUiEXWJg6wsTRxXEgXCsg4Nc6No6FWzaZd+iYrKniGSOHmYB4kFTyeBlwR6iZ42kUefcVCiuSOsA7CLAMnXPzfpbC8g+oLX+qhj+kvVGcrdVFUBDuQUshYA1ElZBj9n57opbwhRmcqMAp44yH42k7uEH/CBhs2zmal60Tpl+ZS6vcUeIV8Ft/D+OSuVKyALOM2rjvqD7TtGxX3/ZIa/q0G1PE6YF0PcMvM1bvj+Weu2YSnV/mhLUYAVpk/NpY2aX5vgwhAVFLD2p0H2DNAfAGWkJyJCJKcFBi3q0GAML84OQOehWMxsO7wNXOF5skpne2+FIP+lHHxEw23FfAoFdynm6+OBWU2Wr8BSvajuzY6WAT+o64mCwRxPfJbVZpqgIOdjl97Adci+Ek+7beIi63cArbCj6y1JfKWYCA/pR7mTJipzsfR5wYmFiB3aSlvreIkkK9pntaxKQhYXUBUKwkIvyuEo1VOa50Psb+xdhr6YZF2byO0CcNCU2lzkc3PLe3/dNB7v8+7H/reZ5O2VsOsGhcY7m/AXGyZ4s87Oc81Uoa20PHCK9KSXx8ptcpQzMF/J9ICsoPp4uYJx56MpBNdhtm6pN6IBt6SAlazWhWL6AA7/euuvaOa3mchgU7FNAvxYmDKu5KxjmGyIzAv954j79VLhUYnfAfwae8o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(261102130727099003)(260925022911599003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IHKR2GEcZ0IFrNpi1qaKL+LC08HT1UPzgJLABJaCqvAMMuXtfOPJbAG3KBlM?=
 =?us-ascii?Q?X+VIc0ho7mGCpByNozUlCI+hVIjQBN/AfvIhTT7KGDrqkKvz/cVFbhApLE4i?=
 =?us-ascii?Q?eT/vpQVAkh1rjaEAF0Y2EFAMd+npKYC3aqdrGFmYJNlRkCwGNiuzwTGA3Q2H?=
 =?us-ascii?Q?3STwjI+DjquxfTqU1shO0ceCfefkDtGGqUrms1ETC6lAoW80HEnwLtmIXxIO?=
 =?us-ascii?Q?NhjbQnFKmodVkKblpvrx/wy6CoVis4VhQ/jHSMvfbzV8YD4byeJxWI+cqJsj?=
 =?us-ascii?Q?mmNWXcZM8QrydZ/MejM8WUaSWaWvCbDMZchzqqBnWgJSXmRrcvIIYZO5kFBF?=
 =?us-ascii?Q?0Jn0dmYebfZYp4REtUcfApQmGh50EhSYSAo3n7s/aw5eFVoqFYrvhlhknymt?=
 =?us-ascii?Q?SRWcqdNks4Vqu+VeaJt8O6twAlvkz7JD+sWGgyChuhrnZusX0CrNpdFnoJ5p?=
 =?us-ascii?Q?/svlehc/R7s7NdEocqP26KjKujhJSrcF3hh4Kt/6W8mMGSDtm6s9fFOZI79o?=
 =?us-ascii?Q?EqenREmzvELfe7xPeaKLHGGaQgokhZo5QCi+FaQeLT2JXofwgggMpsKCPFdl?=
 =?us-ascii?Q?mieEt/KcTcA8ClCZtFhRC0ch3cVLWAEJgAuARMdgQ+wMXFx+1uOLfn1swWF1?=
 =?us-ascii?Q?IRFctfQXETPI8Wt66ACz/guJdIkEIqQN0MxfDc5uy/oUiLqzWExMLXR1lqAh?=
 =?us-ascii?Q?xArTLcd7Jmzzn7kOxW5lZ/mj59ISlAXbFCBOnUiuP4QV0XSRwtL6yIPBz0Fx?=
 =?us-ascii?Q?hhmz2EiN5EDPnYiNJfpxhFD7jEBIBJ4gbxhsZE02Lj+HrFruqLrC0mgvUnlJ?=
 =?us-ascii?Q?TuAeIQa/kosqw24mt3GUoizpuxAgkICJdhqLM1DPkdgKgpflhbv2rDAGnr1q?=
 =?us-ascii?Q?tq88qgFikc4wF441ZErmZapoaphpAMX1+G3IEJc2WoaM8XTKx9w1BVz9kNVh?=
 =?us-ascii?Q?zQYgtN6eMW2bM/l1kLcc3gPyIZ3Obd0/HBNGQQg5aEKLsax9R4ZEtJJA0i7m?=
 =?us-ascii?Q?YpzGvMp/MJOnXaqT7yX51fkf4DmrS8VkCphTdiOSaGdhlJQoXU4VBRtgnw9V?=
 =?us-ascii?Q?04APp2oUaaM3WrV7kdTRul09PiKsxDQyIio0FioNoJV8zVv9a2ytrcQJUq0O?=
 =?us-ascii?Q?xtaDdiEMuhPIP3EwtdrtJDKFOidzmXYwKXsQ785mF7/uW4d1loTShnTmazup?=
 =?us-ascii?Q?3wcPjTfweT0M4V/jRJJgbqP8OHPFg5ItAMoc346YvDANhj37QpqVBrVYtQlr?=
 =?us-ascii?Q?ULOUzqgt55MhQpP7jVq8ly42V7fR7fU4e29BnBcNlWMz9QmH5xvcNXiZ4WB2?=
 =?us-ascii?Q?qgVL5fbL9OaeOmDU3u1vppSSQrrfd3wdVoPIR0ZhM3qIyL1/+pUmME76DKq5?=
 =?us-ascii?Q?lcMa6LTMGMkuhj+Ocnj+IOqwuhTFJ0Li7aGaeQ6ruWJ9o9ibJeG5v3380E6f?=
 =?us-ascii?Q?zNaxyYaEiTvd7YxxKOLo+hAxQ05PcfNiE+5iNChfQnIY9dwjlBML6OpgsPr0?=
 =?us-ascii?Q?PxyabGIF/Uqz3uCpfmmtuq5pwx7e3+On9iReQwwneh939ww24lVipZJDspvA?=
 =?us-ascii?Q?vyFWYhWnf+KjUgPwnxWEd0gRvd5Q1iwAjcbMGJ8N2Rqy0m26pJUU8u5Q1+Bd?=
 =?us-ascii?Q?3cbX4c55GUejK5tYh9zMPnPp7RLJxl/lXkvZTnj5LTLL9e5ZzQ/M7rCngfC9?=
 =?us-ascii?Q?nMyRBBvNVDNzyOlGkG5dxTGArg4J97Sfjvo5EBw9p9KvIC/nYR7JgMKKaybc?=
 =?us-ascii?Q?ALO1U114+lPVwJo6wrFTfTdOP6V1cvskkzFRi74QEtSi7g1wNsvz?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd78cfa7-3671-4e9e-97ba-08df567effba
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:36.6896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2sjwAb2G4PXeRknMBIyCDtNJaNCayvbyo4iYQD8Zy7SzRbOyw0B10KtdVBk8vNFY+h/kTP/ZrWYk/x8JpUwZU2KKQD4xsItLw8WKBph/vRVD1jGeSgQIQm8+2yFnYpfN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_to_dapm() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 include/sound/soc.h      | 5 -----
 sound/soc/soc-card.c     | 7 +++++++
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 08b4422934312..a4452009d414a 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -117,5 +117,6 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 2dec156448cc8..a6439871c229e 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1097,11 +1097,6 @@ struct snd_soc_card {
 	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
 
 
-static inline struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
-{
-	return card->dapm;
-}
-
 /* SoC machine DAI configuration, glues a codec and cpu DAI together */
 struct snd_soc_pcm_runtime {
 	struct device *dev;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 9e7ec7abf34e4..7b61ff2b14fd1 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -27,6 +27,13 @@ static inline int _soc_card_ret(struct snd_soc_card *card,
 			   "at %s() on %s\n", func, card->name);
 }
 
+struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
+{
+	return card->dapm;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
+
+
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
-- 
2.53.0

