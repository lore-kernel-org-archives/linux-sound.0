Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394844;
	b=HhT57ncQxDkzp883sUt4MoHcJK9pA1qDU9p7Gd2vN7dmrbOXMWUCOoRIkyHBNkXvMFXG
	 VmdWuBfS0qMvoSH7CevRlkBVWYjqKUU9q2TyX4EA0y8sfQFMV+e48sQ9wdmZtp9NH4Eql
	 SQceFYm5N8AvtRnhChp6jE26hJqiCHyrprmyoBlFl67gFzm+5sqjToHogJpOc7CZeHQIp
	 noI80USe0wOagoLbGmegvAP5GgKbWod2FlmVJEQSADs4RkO4Fth06wjXJZhcWsS5gQv6A
	 XtGas8QgcDSwkcUNbu+mUhn2C6RF4IUxrBtWbHg3pxB4X/I6uusqyljkNI/0vZMPxKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394844;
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
	bh=EnJcpDiPM7Oj+iDBcHHAUuQdlbPlc5yD/rdlXr0BriY=;
	b=W7hmZvLQdgkWZ9g2UWYyarob/0Cvo7Yfemb/9J69dvgEHQS8zfYR/Tik3NB9cGZZoYm9
	 kxIw+eFgQBI1osMJyJnRLdXe8d0v1TKqbTZjy1nFiITczkq7YgYNq9Rz9ro5qHAylRNho
	 BMrdkvi6jR1t9AfsomJc2CVRCYNQe8KxDHoTzb5IA/FjsX6zQrcaXMMhRi3cU1o1CRmLu
	 EkTM7BbMnwFsUyM/5upDRhQEiKqViQ/wvFJhthYkEKTPLEQ0pe4vduw4Mcu30+IHq0naI
	 qlHBAagEhPnGQSsym0Rz4yuhewbQxGwFPr2nb5w3dl73rJShlFY4A5k1MYF+Tvoa+ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TAvgxBeh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.63
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010063.outbound.protection.outlook.com [52.101.229.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EB9606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TAvgxBeh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksQEVbgm1C44qClpdZUsrvXEECO1fOUJhg7M22jBgigpaPNTFHy6SdX+yLQ+M07ji1+va6MXlLfBX0fKzeQkf3b3Mugve5SbPC5KvABhiKIv05iQ1+8yq/Q56AE59Lqji9SBFYry8k0ftuSlXqsuVeu1ONA0hqJ6ycLBc7v++2+ftE/5BcO55Q6ZDsnsaHQkM3V56kxY6/1NYqzTbiXr68swHCOyRGooajXhzxRTO5nQ4cVFS25O24rKSvBtsOyLc/mBg8ndtKcYpFRA1xivSEOde9vXbcU65+vpPhVdEqazSmsg/++r4yUYMcxQPeXX8Ybj1C3pZOj7malU560iVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EnJcpDiPM7Oj+iDBcHHAUuQdlbPlc5yD/rdlXr0BriY=;
 b=mD79zHaceGADOEJQsl4zUdZPy9oFMiekh8imXymYsBon3G1IF+p3lWx+c40nRoszWpoSaXsjXuUi+5OZKkZPU4QZDJp4DVEM0g71EF2FtzCrSG74mlaeSeXEvzKszmLixJnhimzteNuRKqiISwkzMlrvxSb10bNAOoPpNVmwLHLy7UDu/slplC7Q5/CK0d5BQvmfNsHafI1MbUDnfmhx/AEEDA2PkO03KSwfqGCm+CXdigK3HCm53+aObZTkkFfABgB2OmTprRZgZLFvpEpY5G1Zdm9nbYiM0Xfn9gPdCFk9kARwTRei5mfO2vEUsQpqD3rWr/LkJHzUV5FUXoSzKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EnJcpDiPM7Oj+iDBcHHAUuQdlbPlc5yD/rdlXr0BriY=;
 b=TAvgxBehBcTVUiAEZlCf6W/hVk7oA6e32xGaqaPz4zSgSZbrAz4x8pcUgGlLDSyg0CWe1fz+5Ti5aTkTQJz1RvYzM5Z0jl2q6EddqydJEavyjxqdQNR5LodgbyuLktW/j+F/tHQAbniqA3MRbUdV0kSHQf+QOcBwJTbcfF5O6g4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:42 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:42 +0000
Message-ID: <87pkv1zwiu.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 04/26] ASoC: soc-card: add snd_soc_card_connect_rtd()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:41 +0000
X-ClientProxiedBy: TYZPR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:405:1d1::21) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB16925:EE_
X-MS-Office365-Filtering-Correlation-Id: 109a5693-9c18-47ae-7ac8-08df5b2bf275
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	m2gqNsLIoFtfy5wTAt+W6huKrc/14HzRC4z9Pml1FCV0Hy4dtRKPIMiKLkjsrc+PNKHxOMlbz1mBnUYJ3RUWL2Lk3V8cVnJwtz8tAtSORSSBI75WTU9ph30cmKMAcmNW5A+mU9MTU+e3tz8jGLTukUFlriNdHoaqBbKl1r/SFRxf3q43XqYbV8ShjkeIxe9kuQuXXFE3or440plOxJ1GrzKpotX3ISjLXyqnpo/4T4x0d9HzDipNbWAtNlpbBQ6CVTHNgblqgMjh9zivBxJWjmC+iMpV2PUrMh8cxD2rcUAv1O5rdkVtwF6ZZTHS+syDrCzONoKv2aKGBRTbhF1mpcW34qn7ngx3ajoNdsrNnG0Hyi96YzRjj1wxy9o2/3Pku2JgIPZIZ7iCIxL2tpgUZBiXB9PNy60z8QXkgX1L9XvmkxIVAGYtnZU/2A07tTqrICT1Cu/04KrDGud0mAaccXycPQ1Ix13Ayw+rwrp9kAwWxRO45tMXwoSScb56z5G6o+4fo1CPBLRsW7DDx4MviYFUSv0Nd/IdsnGxJhyCw8jrd0uSwKQA12s8IeCg3Kz/v9Xra7FbFfrqsA7ZFf0/e6C4V2cNnnge10wUQ2z90AYil9NfB4bDwOJGz1lQBasidBQLvNFImYbB2Aq/zjWxJyZ7QtzwADsy/rExciAiYZ5TpUNjDidwcAn3OBJlI1ZniyHC73tT7Rlm+73wKXGEpQAOY9gndduXa1pDJkNpxwY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CXG3PGt6RqhS3+vT3mmDs4pPqucO4IOubKs53lCc1xvicEpec3JurC14lwIH?=
 =?us-ascii?Q?2ty/m3VioSaVsLmHfvTMmr6Ma2IxFyBay9Lt444Kx5n+VGLtEBC3E9rJEjoe?=
 =?us-ascii?Q?aMFYk+YH9jewbBtJp1yCadjy7EVBumNhulVi8D8h85JjIUacrFORtuCYfzt9?=
 =?us-ascii?Q?o/hSguDuhtwbi6snVRnDjZqX/oNuOiomVlOHtO2jHDtAldqRGrUubkw+RKuZ?=
 =?us-ascii?Q?Y3oLgYkOx1p7aNOztMn4ZbyWMe+DLdGrDlzz+G4XhDzzxykXc4hCPqSrdsQ7?=
 =?us-ascii?Q?ICACrcJ9v+ky/myEINAjkvbfXknbEY5W5eZiS1Ig+7dhBc4O784tBcwNk5me?=
 =?us-ascii?Q?Bcd80EmO3illbKmXm5nd1xb2vlaVKD51tKK5btddzPZyz6P9bbbnR/DsaDkW?=
 =?us-ascii?Q?hkrORkJtZs2u46yUsuxyvmndOD6sJik9zD+ulCEytP8kGlU758WGLHU45t4L?=
 =?us-ascii?Q?UuabtpxYvq7OX8suTNjEpXKmD+kLzSB5w0IpPmomcTJzfu9N2ccDaaKR6Uac?=
 =?us-ascii?Q?yQf6IiZVql8lwK/ri99K7PqTOsfpzBENB5eWSa/talmtRWg7ao6raYShaY9D?=
 =?us-ascii?Q?CdVZCKbOSCa+RU3Wj0bIPx9ii0UfIE+XT7KFhPTEurLG8JPm8GLPUqLpateH?=
 =?us-ascii?Q?7f4nJHSNeMlyzuO0RnXpCm/X5vb9mKTSbE/syMg+mFLpIapXOciSb8vDPL8V?=
 =?us-ascii?Q?wuQrGyydvlUqN+wcYoAaeXuwwR6Qk9IWS46+JHjJIM3oRRCuavto0sVTGBtg?=
 =?us-ascii?Q?n7P4hz9i85N3AccC0wtSvp9VyzwGm0+E/7CH/DCNZx+Z7OgzUsng3FE/HUqW?=
 =?us-ascii?Q?OOkwJUnqG4hh0ZPS6xt+WsCxjBesB5saXIw2X1cpeQ5haoD3GbAuW98sJg5B?=
 =?us-ascii?Q?/IzAWZ9ohu5fp9Wur4y6VnNkBh5KNcqJotq9zcVf86duyjR38Fv5anXiOb4v?=
 =?us-ascii?Q?X/hRsg8Qu2xNPMtT/lKw/L45lZL5hweMJIplppfrBZX/U+Mipm1hxDPYfjac?=
 =?us-ascii?Q?2GNl07RzocBXcLSObFFTp0CTzO6Jgt9nA293alJ3tvxH2dc91oMkosRV0hEk?=
 =?us-ascii?Q?b8TOab1NkK4FNRv0HpEMqQZDL2FLZZs+n8FynYaYanbH4fBek1iHjK80CUe3?=
 =?us-ascii?Q?jMoRDKTF+BW9Rvom3PG2MTo4EJqq7cor+SY3ahpfUuqcFaJls3aWJYTF7gSm?=
 =?us-ascii?Q?5dPLm1CWzqDiP9A8LBBgzpZMuaKcMicw2X0nAcdgebz94HbuvxLkDA1yRf5B?=
 =?us-ascii?Q?9sOgrV4bgpC31brhwtuK0UA5ACua+SfMuZxPm6OvcuZOS5McMmPgd22gFsCU?=
 =?us-ascii?Q?5vJ5z6zjVsgb2q4kYs3IXbhCwVUn7U8ia8ITN73IC1t1AtWYk4GE6Q+S/9zK?=
 =?us-ascii?Q?7727nvug+RMVmwV1Vcbs0A87qOfU2SuRr57jTtxUPJLuSwn1FrSDp3hUK0EQ?=
 =?us-ascii?Q?Zl99OoWirmDDbWMX3W8mURrtQaKWDNPKyBEeCcCELFwi6tAVyh4CQDeKTw8L?=
 =?us-ascii?Q?2zvvWhd/mPXetfK6yrDjhwWAhzEUuAGXz4sA7jVTGI4lTzkvBj7pajSrpE8K?=
 =?us-ascii?Q?5yzbAy07gOC/uTprMEbbWArMGCDC3VHV+ZvefNyygfumW7sdAe9BZMjBSVIP?=
 =?us-ascii?Q?l4yLvBGORA4mURA8sTNPY0N7Z1vl6poKfzBL+4VIuQqlMrQ7Zpi5/NTrU1gb?=
 =?us-ascii?Q?E4eAda504BD34tvZEAB3N2083gXlNfB1vW2TxEakwENYhX4DSDFw7qlmdzpS?=
 =?us-ascii?Q?dgToAcSdoNUuxyVhSX2sks7dIrR8ABE=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 109a5693-9c18-47ae-7ac8-08df5b2bf275
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:41.9969
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PCxeUH0yTnP4vN78EBqXyrecCJYapIoXB/gi+zZgF9Zkq//HZpygFNfW+EjXZl2BGMslqeLqM7AmpaRLTAcI7Z2DrwC9Kj989GliHVHTDU+GZCcADdXX9E/IbgsP3kMw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

rtd will be connected to card. We need to have such function.
Adds snd_soc_card_connect_rtd() for it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c     | 7 +++++++
 sound/soc/soc-core.c     | 5 +----
 sound/soc/soc-internal.h | 1 +
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index c42fe8cc5af95..5f4ffbff1c7be 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -60,6 +60,13 @@ struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_rtd);
 
+int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runtime *rtd)
+{
+	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
+
+	return card->num_rtd++; /* return total number of rtd */
+}
+
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 45f9585812c40..1432cc815f401 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -391,12 +391,9 @@ static struct snd_soc_pcm_runtime *soc_new_pcm_runtime(
 	 */
 	rtd->card	= card;
 	rtd->dai_link	= dai_link;
-	rtd->id		= card->num_rtd++;
+	rtd->id		= snd_soc_card_connect_rtd(card, rtd);
 	rtd->pmdown_time = pmdown_time;			/* default power off timeout */
 
-	/* see for_each_card_rtds */
-	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
-
 	ret = device_add_groups(dev, soc_dev_attr_groups);
 	if (ret < 0)
 		goto free_rtd;
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 4d25a7ea74c2d..0e1785d8d3eb8 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -42,6 +42,7 @@ void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
 void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);
+int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runtime *rtd);
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_card_deferred_resume(struct snd_soc_card *card);
 #endif
-- 
2.53.0

