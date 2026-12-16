Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394998;
	b=FHeLDzbBASLNYZYV9txBsMTTplKo+zKJI29juZb0yTKKFQedZgJFj7rG9KLpocT+JSc0
	 lPyRaYWy3zxO5ImvHOm+s/kUJF24C9yMwVTPD/b6rp22mMA+ZNZiQemXT1RwbG8T8WzGg
	 GAfiXDGvcoBAGbWZ+WskYcwtoLAXq+MWNWBRhmZFgl0s7f1QQwFst4m0zYemw+VkD5p+3
	 OOeM0nX0ejKnyjPvp5msWjSYV47uee112pri/8ZSG67Ihl56to/s7exNvGVHC5V/V3QQf
	 rUSSA68c1jRmTkPBjB9J2ycibRBaYzVS3OcNQwSKWCPQ2kxtWagDo6zCNj0mXaUZYjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394998;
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
	bh=NCrvx5FKFPvYOAQgiSZq0AOBAX1RWs2wSUbPZ+g/WeE=;
	b=fZJtddhPWB6e05gsBzd5RFXuq6rhiLaI7a9a/GUvK/QVwf9wlzZmRSMsT6GIYggbn3cI
	 eQC1aRF4Lt0mFsfNRSV2m30XucVna7VWWh/oDuRiZumBFXVYfufG7dIKVNXY7weF/wQ6i
	 tWDKw1h3KjonwT8l+ruHt+MwwbBH8pUh+D80t4lXsRkW37STxHYOePmS0FDKVZOCKmoee
	 fhLKAVCPrQ8ruVO7wRVRx+Q8R+e2Yh8P/jGTnLyG5rIacFuVouP1DK7MmO17DaYogGjMC
	 R7+29lZrMBEh+XtYiqvOJQk4AH6XzEFXw0HBY5cEQ+wW0cr9JE7eELqyTnptXs+PhYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DGpG1KHn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.45
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011045.outbound.protection.outlook.com [52.101.125.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15380606A324
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15380606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DGpG1KHn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NUFMw9+rVOU5FAcOSW/W4inwm2Eb8X6DJRuxD4jQIVprGdli9Rx28z2BOMWLSCwcLC/2FudC6JFBb+mRWXUcescTPDSTMWIZBHLQV00d28AM+leyVGmBMh3XwySrUZtJ5qy56+OiGoSBTNVqScXSXMJPw2LHAqrAGLFPA5aJLLLHW7I8nmXVCgIB535xU2FBUfT0GlgwPQ+9PBi7g1TGKv3VVJ56Ig65T94uMiqRVRSk43340yQFjEQZMLmgajvgHlFRHZGl6lpmvGbkLaafyhdQWFBuAYSsVyZJmwkuGygXK2H9cUFz8SogJKTNwJ0rJQXnYXTrwRcyQ+pYxr+T/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NCrvx5FKFPvYOAQgiSZq0AOBAX1RWs2wSUbPZ+g/WeE=;
 b=LRgZ1wT8QjM9hB7skZWwdSDyancUy1CzxCOXCNtlunWJKoi1h2bp9f3tBKW22Ajx2TopY1AO4CNEh0/tBuCKT0IP6OBLNB7QP5hKl0/7P8tuIWvxXpLvLYgdboH20m5Nm2fXXdldKKmN/igI11VVhiIISKJN8mwhrap3KqRp7O4C9+rVBTz9ff3YeqlSjGgcyEfgJ1YK4Ghraa0EzIBFa7WOg/lQ6t2hl7dmCs/33jNsVajUdfgAghdjDdAO9xz9BSrb1wrg405O7qcggWApBkS0g2u9/0RtlXv7A6Wu8nx4PCrAEOZTwhFFeggGcbmWykBoza9siTxjPQcEEC5GPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NCrvx5FKFPvYOAQgiSZq0AOBAX1RWs2wSUbPZ+g/WeE=;
 b=DGpG1KHnvtJk/LE2tq78vB4EWsMHkqhkW4L2mCN6lNMzv7Nz/WmVxQJ5ZyQ7ngDOQb8DRUfn4palNVS7yPXzqzMK2BBaAS/OIwMc0DyB96Wxj7E3ICQ/IqXlZtoU/0FDyPhRVvo0OlEaM5CT2Nui187+d6BgAsGUDHv657I+bKQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB10004.jpnprd01.prod.outlook.com
 (2603:1096:400:1e8::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 04:23:16 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:23:16 +0000
Message-ID: <87tskdyhu3.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 26/26] ASoC: soc-card: tidyup for_each_card_widgets()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:23:16 +0000
X-ClientProxiedBy: OSTP286CA0004.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:223::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB10004:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d0f9433-3814-4941-8235-08df5b2c4e90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|56012099006|11063799006|18002099003|22082099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	OBzZ4rx0BtFeXsHqTizLaqMRAz9j1UD/4gmUroXrEdYacJ5Jhwoph6UIkUJNbjb+TZI36leDOzphdcIr2hTwTXJrmp2tTnwz18fABVd2EXy/u0Ext39vVidrEWeLD7Ope2P/LKkCN9IoF+kAjtJfz1C/x+J6iqdTHqkG/cup6aedUtlhZ69k8oUW1vVQSUEIIR0/lOdunIcqm1vQNrZ0467vp0GKrrmumjLsBpKTbWG9QcDXdLdddWt9Fx3VKRIynxUVPVQXwh4Dgoh12EncPsurnXAigYkewWzy5uccFPT00VFO+ojvM8JP8cfsGVxclFFDcHcyuOA+LypDP018YWSTg2/DBIo/5Ba2bnZWi9Je2GzNwuyB9YETvHLE9STA0KUotcUhhFOFJUGZG5ZILmSdX1Mn6rGEcKlFXajv/9n1BLqdF4sxE53NGDDFwt+hFnjqfaQo22XTEf6o41weHvUeR4RaNTdReeWRbU4KxCEL7OYXwoP1RhvTdNXEEG2Hl00SeI5A5l9UrPcfXW2G1Bgs3Li8/ZufKHv+fjejYodJ7UN6f2No3eR4OKaqPzr69dZufVRd1YxiK0B4hsbymC5aJarNaSxI3V6kj23C+5u2fUBPFaNm6CXko64gdLqZNbq4BsAojOa4DVeFIPph7eLuS1i4ZCz64s5XM8tBFdKdGoMrvLLEkIMwwCBcbrcpFoVicsVYxIzdJOvz8BU2b1UUFQzMOXyAhnouj3a3WmY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2H5UJLiDy/ugH7YqGXezJxKUYvBs1xbqaTGNBbYFeqK5j8XqATm8Z42rN/24?=
 =?us-ascii?Q?L3vTwEpDx5+hAAkSf4/DxhFA0tL3I0LBfnc9RKoGQVWjO8c3cqsOEGWC3HNZ?=
 =?us-ascii?Q?ynCHa5GRaSAJ89EtogIx8eR7nFanPMHgQxug5SYkkL9vUL1e9mJ804dEbgvK?=
 =?us-ascii?Q?ELYfufJnCetSMHzPnsufo4OPY2ZwdUkm7S+ad0PTxIg73swzoEMBWtwOHM81?=
 =?us-ascii?Q?e4HR4Uw6v8DoyT3k1FVCoVE2kKWTvTsqL7gMG/myYwj7zaUhs9QX6+csTpxI?=
 =?us-ascii?Q?fgK2ueCq8nvAi/lJJvyi7ZWaVCjx5Y0WHxJEkEQuC9eu0pvSMUcAop6TLJTz?=
 =?us-ascii?Q?1uRNCEDFOIL1Zqb7FIduFnX5ugzSFoU1gC4XOjxckGyXVaQubeSE36tDjLuD?=
 =?us-ascii?Q?8iNqN4ud2IzrWXDZMOrTv31Vhx7xVLXfNgP/QtjQu+vK7Y60XV5xCk9icoRQ?=
 =?us-ascii?Q?qi3honwdHS3HnBoBQ2zDSmST9YC7oY03mHwtLXET7uKzHBhWRDW4Ns2ZIyG/?=
 =?us-ascii?Q?CHr+m1Mpz1wEHlYf32BHxYf20zsHknD1+HGA8CCFe91F5Y3NJON7b4B4EVM2?=
 =?us-ascii?Q?4tb0DHLZ/7QjvwepSJWwu/hxk/YJglMxXIA+7Ce4NZIhsJ6YGQJHEWrd0O7g?=
 =?us-ascii?Q?7zldBTG9T0gPj4rnenUo1EkSO36b6z/DnUIF6DtI58Adad+pwhH4VQu3sJD2?=
 =?us-ascii?Q?/zGoW+7OtkM57hAdZvLBgqsY/OuRbAabD0VHPPfOj6uhtJeEk+ZwOpdeSsHV?=
 =?us-ascii?Q?V/ZzAeeVckxQqfaUO3QMZtAMc1Pg91DhnxTxK3l9bqBTUAgAtSbtqRj+OExU?=
 =?us-ascii?Q?0iVvPmICtj6wO2l0Xr3RTrDL0ITUFt07FdHLbMhPC535ecLQIqdrfchUESuX?=
 =?us-ascii?Q?+u+/O56nzv6NplVPje5rlyVJA0+fBzTuvj/KEeeVR7bd0TcrkYrr15sRDTT4?=
 =?us-ascii?Q?tqrclmTCosmnPBp7ogQpXcYWLTqoQeLHrWn1xCNIBWh2kVVLQz8WrrIhGxf8?=
 =?us-ascii?Q?tygYWbRlzYtPSohq4BTXuJPqaLowEZrkr3aHUoyz3Nlp0b/mTdYSyaKhFmem?=
 =?us-ascii?Q?yTwfmgMbEBUCQ13cEcEKfI7ZcF0LhbE05tmG0+/u56JWixsybP5cp+Yv2vbY?=
 =?us-ascii?Q?dzxJvYdf3OLPNyOxhSojG1L2WaIUPzoVrrvnaqrGfq5+TPZzz6MlNxKWYYHy?=
 =?us-ascii?Q?YHwwS1OKZVuZygkvoq6/bMtx6hlSaXmRlOYzcT8GpZjMH0W7Gm0G9GZQcPgk?=
 =?us-ascii?Q?grEOp/8xpWCLPCugQAIrrnXFW3sovjjYPuFolkgGD/l6W6lx+RqP+uxq4xWm?=
 =?us-ascii?Q?xDaco4CnnPsA4PqM1OkJXdUmV3dQcNmsdVXdt8Bpu4ysothSxUz2195b4Hoa?=
 =?us-ascii?Q?ojrgjZlQ/+FvgunL47/T6WiaJJqMngUvw0+FzP8Jv64wOrCb0te2qXw2nlfQ?=
 =?us-ascii?Q?OktFxL5r3H+L1F9ftOlJdcxSqxyTXFUtFE2r6PHt9Eko878iNyu4EEtR5u+Q?=
 =?us-ascii?Q?cxPsoC3dr6iBXZZzEVHzLdPihEp4SmektddG6bl1AEBL5/iZfeRuOg+ggDK4?=
 =?us-ascii?Q?WGLNP1HuGXwAizVc6Cna3wo5GSREJHh11cjiK+MgO7/tciP8Y8shnWzPqpWx?=
 =?us-ascii?Q?bR/goNWXe6FoQq04RdKbPGRcIY9eMuQNw9fFnAHBGcpGnNn2iyKS3ipjD0NW?=
 =?us-ascii?Q?lPHy0nfat8yi/3vvgz83dTCz8r24gXGYsXBAlCyXerWYyVaWXfGIgEdh5EY5?=
 =?us-ascii?Q?AH+72+nbA+qlEmh4/oYj4ECe887WBwXo5cUHbIYfu8fxlT11g9Df?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d0f9433-3814-4941-8235-08df5b2c4e90
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:23:16.5367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I7xEt1ZX9cEfqltK2kuZOn+F5Yydra9TNvgJWUd3e+61SMg3ACx4BmIozJFqfLsWGK9KcY7GcPtZjMKNslUz40An9KRt7wgQH+yYRradtJO7mVxBUxBP0uS4cOSaymj1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10004

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index bfde390e40002..a37472f0d04b6 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -264,9 +264,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	list_for_each_entry(dapm, snd_soc_card_to_dapm_list_head(card), dapm_list)
 
 #define for_each_card_widgets(card, w)					\
-	list_for_each_entry(w, &card->widget_list_head, widget_list)
+	list_for_each_entry(w, snd_soc_card_to_widget_list_head(card), widget_list)
 #define for_each_card_widgets_safe(card, w, _w)				\
-	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
+	list_for_each_entry_safe(w, _w, snd_soc_card_to_widget_list_head(card), widget_list)
 
 /* REMOVE ME */
 #define snd_soc_card_set_drvdata	snd_soc_card_set_priv
-- 
2.53.0

