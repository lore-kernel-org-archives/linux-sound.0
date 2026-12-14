Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211974;
	b=THEBUDr/R06KBdMyQm+EH8zeZmedKXaDy1pDoq2wQYyxrmkztMCT6vM4RP2i5ksuNW0/
	 2fGWJYdkBA9K979ySer5YNuhGGzkPY7JAeiB7SHfCwLOfdyj/X4YKV9A0mxnp0iJiNFWo
	 iPPSjPLRe0BTt/mwI8+0OpglZBj9HxSxrfVW31cgdWK7lyu+IM1hwBaTaboWyaR+9DGPp
	 FZ4kEQYyGLpxnpFNiH396QIjAToUjW0TzSICJqkMg6Nhrvl/Lf8MM6cNivcyFqbtZxFnu
	 POZ3BGOErhYSyb4iLe4jvO8OYpbQ4Q5SmwxmWzYn3wSHlkmL+F3QpdqkpJIMf2xJ2eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211974;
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
	bh=sVFOr5XfTxBAF3CQFOr+6tcQS3+Af95/LatLRIwyLPI=;
	b=06XL+c3Yb7o8nNX/65bGRI00Z2iGZ205UQNxQrfy4J7L+SRgq4kl79N+wv1a5hpUHCAs
	 ODx5cjijYoATN/Z0NSBDOYbGiBVlYABEkh3wSWxoyFfvttepIrEtyPkJHPTKsiDCJP1il
	 QiJy6/+w3Vm3AiajNlkQqj0bVdLGgl55MPkCQW/5ywsVqdv6F9xp591Xb66w/wE32p0Gq
	 GZz0TkUEfSP8G/bO33CZY6Q3U/3TwkXFerp1cj1/WOtVONTLcM9beoK5nJ0Y+S08TS2TO
	 SBlQ9FyGUHlWeQI8+HG79FdAzYjaMtucw+leo4bgVbMT5kMbIAyelua+XhKoO5v2qhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mcTRHkRk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.17
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010017.outbound.protection.outlook.com [52.101.229.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CE7606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mcTRHkRk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qpb5spTFtpf6HsuQJ35NmpoxI2WH3HUiBxn2x8KpsFG+sBe9MUgjRFLiAQxDjKyz3HQd7TTkSSErGaahVj1X9sJ7LrlWyKm2eNHA7wmcKiJhB1vwOS1/gLavY9O0RGK88AFlXluxU1FFVipz9TL+0C69GUvO6BeQ8U9qJuCK30I6eTVhErGFTY/0Ga3/wuBxkfa+V30DAKpoqjF9UZhqWhbhKVVe7obpvb9iP8Wq/LQzwjZFl6ko+s/KmQsgohoW/sXgtWpP1zXkGVdXywWhrmM24mNe5bnO/I1nN9/hK2oSpOSKhNXfXmDrfNO2CP2gWIWiVurlj19DYukM9u3xNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sVFOr5XfTxBAF3CQFOr+6tcQS3+Af95/LatLRIwyLPI=;
 b=kSg/YsOdioKVUCLfaONZQxeHrnu4nWigxrh0sHLcmMKBgNmIZwvWTc44bbu4lqYsjq9i+EA9YcanLdGhe0xaw7QVFaZTCyfr6J3cU8rR6bTdQq4hYmdnnDQYDfafPZObyoCtOXMTaSO1MTkca5/5bweExROFxi2D9GfOAVEEocQhHK6QsGoQho9Ke4FjQEk80DXZM79iMcdv9vQrYPsnzyz7efsOpA06zQ9HoymtUdZe0a71wBCYeIRxZElt2GI/h7mSAtgL1pr8bkgPHprWyNga4Qyd3tsp+q+hVH/Nyx4GWfqLWE24aBmf/hrCpelpbT10eHu0V2x7ui85V3mEtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sVFOr5XfTxBAF3CQFOr+6tcQS3+Af95/LatLRIwyLPI=;
 b=mcTRHkRk7Nznq3jOd7VWZbUvnFPZwZBiPo2qKmKUvXg96QImfKY69TAlKXBhWpBD5GCGcMCuAIQFoJWACwA/nw7R/4v845lyaMoeCoizCO2+epPQ4+RbS+5s7zWUltpXjjrd5tk6RA5OMBVylNNcKm1nFRcgKmWPtLYmO0TgqSs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:32:52 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:32:52 +0000
Message-ID: <87tskgbq9t.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 04/23] ASoC: soc-card: move snd_soc_card_mutex_xxx() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:32:50 +0000
X-ClientProxiedBy: MW4PR03CA0006.namprd03.prod.outlook.com
 (2603:10b6:303:8f::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB402449:EE_
X-MS-Office365-Filtering-Correlation-Id: 2dc85842-5a2c-43be-df18-08df59822b44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	pRhW6qwg3Fr1B/3kTLsGrSBgxcuG5yzKOQ1sObKmbEzn8f9lqcgVqGy9DsAdZmbukktVVc9TPcho3M0HiOjzj3bQrPUIgpl9gTylGNIxgBxE5qrfzEQ5Z+vMNtwc9KKkgYfzjqhYdEYJoUW1NcndcjoKd60yMRtenpDgwILeWEIQaPBKDTLXJqdOXnAuMOkQLDZ0UNn0R1c+nsNZzxrL3U53OMnhdJUekvGAMOB+8tgZ5Dq1akjcykjthy/FKDaIyefICaXfkgYTPOWvRyTlQkTAwi+Zm0r431gbgtK0c7U1hnmZ0ivTsLts7h66ldTDTPjY6sfAsy8j8BxSgaoY0aBRPGsVz9bKihhIvCmyvkgCvz8O805d9//vvAMCWnfRjRQGhM6Q6FvQQto0zluW4cVtFXENLnDb9cV+oCT+VuMOn66LjJ7II63arDXtjxC3GowHQ5nxqeIHCqXlJ0+AiDW/5Bi4/bAKdCSYQT6l2X4L1A3TMMMmuW9/6x118KUYeyI7AL1JHdPLovyayTntDrfHK7gECoh8qAyCNszzeZpoJ/pyG1s6TsNGvlyVrNNuCGV8EZrjnNiroNOvs55ObRe6tXLvGGRHm6/oz8Z4lJCUejTuJN/MCoLbW8MES2bAcBiSM/nZVVUX3OtZsPkLqYJhD1OibeCnO58ZvH0aRihF8T4YhEXeGgQgH6Ti/nMvVC8s5YQp+oU1wOcyMr2o+WzXF5TX9Q3zI1YFTeOOAV4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jaFDtIFnW373XRNQrN9sYcBLe3nJY4wlckTapZeWHWk+ys34kAI4ZP7rmc+L?=
 =?us-ascii?Q?0CV9qd/JUbbp0Ni8zcN4tO+TaoWo0Ns++NTvL36EMDwZfF9pWoZfzs5G5NK9?=
 =?us-ascii?Q?XnQTZTBIjVBlTsgx5MzLYX+bYtnB7a/1ytty4fYAeJgDCZRFvWIQq5+la1pZ?=
 =?us-ascii?Q?dqtaiHLYZqh3ct8PWryNMUyvaG8vaMA4gCL8uYmAsGNuePVBWSQ44Vbv8zix?=
 =?us-ascii?Q?ma2QpJq/n+fOwgeHLHvT9lYoOcqrUm5w1OyIyBJXkHfYrcvlntuasL8/ZEUM?=
 =?us-ascii?Q?vTKMFUQmHlHMnuQsSnanLMvQlNkPpdf9oVqyvJo8X5k8GGx96i16Ad86qEIM?=
 =?us-ascii?Q?+J3RkLKDR2+1wRO46BhJCGblBVV/980jgeqGSGJIN448H2Uit4EqrUWhIqwy?=
 =?us-ascii?Q?2RY1HKjlegzaz4Hj/b/UfFaudxYPac8/+Dg1F4TxXeIWI2/yLRuycCaQsnZd?=
 =?us-ascii?Q?BXZ/uGYErcMMIMvwbKxXRUa17j0P26S7JKJN7+qztkNMb5IlhPQvFSxdvbP2?=
 =?us-ascii?Q?P6gLjRwDF7i2/UYmrzFIo6THCz7jGZdhrGRe8JuPFstLxpGGClga5MYWs19j?=
 =?us-ascii?Q?m3Xl6Zs5LEhT5OYzMMraau804gqwVMSvoiIHhE9AjC/e0XWZLAtFkFBTASBi?=
 =?us-ascii?Q?/6y0ajhXAGKTRWDYtM9C1iFsxlzG8QeLbhAqKTIPwI0GmEcRRSZkaHx2fBs3?=
 =?us-ascii?Q?kmkk1xXKux+J3HZHHLHt5+LcxkAMcAtzH5e8ngSOWlfILm2RKTTfSoGYvMVP?=
 =?us-ascii?Q?+bDB8ETIH0oMBK/0WglOMFCybJUJKZMg+/y/eg12ErhEQ3jgWszM2nUmWvhC?=
 =?us-ascii?Q?D4PqXyQscZafUEM71oRVH3+ULMOPMF8smzC7qenhACGt1YyjHXsWOYi0xneg?=
 =?us-ascii?Q?QZUgLlISLioI9T9Ib7f98puTTcOZmKlCjPz44Fmrxf8dHH/BjwAth2gDHH3U?=
 =?us-ascii?Q?FQJir2IPUDpAYDybKVX6IuP6PtSUqDdS3FipEgr50qunMHm1nlLnOQnvfPkM?=
 =?us-ascii?Q?rABs9XO0CPHjaBxegfz87XECe/nYfY2MxVFe0ZuGEtYdPC/8QP4Isfsx19+E?=
 =?us-ascii?Q?D0lofzL0wLNso3dLt+hFwCOCMUqKV3KLVAuGs2RrMQUGGvZUt+gC/6Zhybg3?=
 =?us-ascii?Q?7x474eew7JIbgwK1s+cjYtbHEcvuRyyeAxsfHY6JUHVllOvoeDL8OVgYokbJ?=
 =?us-ascii?Q?5Pq79dxG76dt9Lwru6EzQZwaxKhR/0IlQv3LSnnPp8TDB36tC/0NYExX3Kie?=
 =?us-ascii?Q?TiNWd/2uYwInnv/VkGYIGPhsi3qLsJWaCZJfsmS4R6viYOwFoiOni5LK1WLu?=
 =?us-ascii?Q?ufehzMSDhO6bZyVzzHKPVYfREtwk9Vi3EbpGlXnlejhKKJ7dkU8X4eM03XRg?=
 =?us-ascii?Q?VCkJmUMk/N60hqtfeactQd/sP1Akv37rCgxjACXZZqnLuwTvNQPxM2uK5oZq?=
 =?us-ascii?Q?1U7AT09IMPlCNAq1Pejlk2NsztCwDWvlTaV0AwlQLZxN2v0qNx1Xbcreq5Xs?=
 =?us-ascii?Q?gvA9qTO1CzzMcp9sX9bGEerCbe06n3gKH1NUybzcmsoXKUuhy2ZdzWcWt1YL?=
 =?us-ascii?Q?8g0vqFQLxy7sUtTiIgh0BkLLlB0mDU6pB7n+zL+J/mUKwyw5eeiaNX1peJzG?=
 =?us-ascii?Q?+q8j8TBwFVGtp1acVUVmkphst2q23DtEjbnN2FhA67lwnPXV+J/OGAZ/IgqQ?=
 =?us-ascii?Q?ldBLd89hPUdt1lx5yPI3I7d7Ys9nZNw61Yz1TtfXJu6g0fdhfGsIZohx2DN2?=
 =?us-ascii?Q?UaL0LkFW2K2eY+1pZCBFbRm8GFLmXb8=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dc85842-5a2c-43be-df18-08df59822b44
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:32:51.9746
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3IWdW7LhqQJKOq8WW4+WPlpbvWuPfoshH9AJ3noAE2dhqBvyb90hK9tBZiCASV51dSA4dXUuBC5r/w6xAgDcQrxT37S88LQHJvZ2wh35Z9YOq1Pp21vhjcDYH102OtWA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_mutex_xxx() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 15 ---------------
 sound/soc/soc-card.c     | 15 +++++++++++++++
 sound/soc/soc-internal.h |  4 ++++
 3 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index ce2b8653f67d3..8dd1abcca8016 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -13,21 +13,6 @@ enum snd_soc_card_subclass {
 	SND_SOC_CARD_CLASS_RUNTIME	= 1,
 };
 
-static inline void snd_soc_card_mutex_lock_root(struct snd_soc_card *card)
-{
-	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_ROOT);
-}
-
-static inline void snd_soc_card_mutex_lock(struct snd_soc_card *card)
-{
-	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_RUNTIME);
-}
-
-static inline void snd_soc_card_mutex_unlock(struct snd_soc_card *card)
-{
-	mutex_unlock(&card->mutex);
-}
-
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
 			      const struct snd_kcontrol_new *controls, int num_controls);
 struct snd_kcontrol *snd_soc_card_get_kcontrol(struct snd_soc_card *soc_card,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e858e91aee404..80e70823383cf 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1131,3 +1131,18 @@ int snd_soc_card_bind_call(struct snd_soc_card *card)
 		return devm_snd_soc_card_bind(card->devres_dev, card);
 	return snd_soc_card_bind(card);
 }
+
+void snd_soc_card_mutex_lock_root(struct snd_soc_card *card)
+{
+	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_ROOT);
+}
+
+void snd_soc_card_mutex_lock(struct snd_soc_card *card)
+{
+	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_RUNTIME);
+}
+
+void snd_soc_card_mutex_unlock(struct snd_soc_card *card)
+{
+	mutex_unlock(&card->mutex);
+}
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index a3957c43e744a..bc2908c3b5d9f 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -37,6 +37,10 @@ void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse);
 void snd_soc_card_rebind(void);
 int snd_soc_card_bind_call(struct snd_soc_card *card);
 
+void snd_soc_card_mutex_lock_root(struct snd_soc_card *card);
+void snd_soc_card_mutex_lock(struct snd_soc_card *card);
+void snd_soc_card_mutex_unlock(struct snd_soc_card *card);
+
 /*
  * In soc-ops
  */
-- 
2.53.0

