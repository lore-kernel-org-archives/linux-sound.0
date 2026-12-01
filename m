Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092266;
	b=EtGvSWVORUi5yBQI/jXevl85TPO945cntNG61NO9RJL0h5SkapQD7L5NrzFUshybIzmx
	 z5k3uf7SsHTtD53gpkJdLV664BXKY97jaNdsjp+3+EHXSCis5Ld7oiWWyWHoSfBVdfq3y
	 BRKfP38twvEyQiGp2nt2bzri4nYh5aBw2yamh9eiiXegLVt2ytQ1RChdQ7LMW4uFXxigi
	 4KGT6Hrcr2ospjgRWGZ0qazRWKqlN086eo25CbMmTxeemJqTMwrQpcc2cIoLk+QPRI1b4
	 YycG4qARl+2AO7+U1Hx5ZBB8JpmnRpd1L/V6sZ4t23eHSszejLqjcKZ07RS/GoIIuHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092266;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:Date:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fjBipSlJeBruxyBY9+cqHU2s+zE6vohiRLJDqGW6QRg=;
	b=W4VMrpUKlFmpfOPwlZ1dvJ6ik9hA2TkcsZ8LnHlF//nBDjTwv2nMyjNmbwRryYmDdVmj
	 I4CFbZH+QWiSOgA8FB39RsoCQe0TjT54Akzc0FLmkuHcUZcmpWRJEsp6cXrFfHrLiSMT1
	 5muRRMBrbq2ML1l8dKhpmHUNdY65UuzjYkF5DqAR+UOwVNKSsHeTew0pXIIl1p+l7ip3p
	 xcvzOkg9A8ZTMDph6WJbnzOKPS/4HTH/Xoh686Ea6YUppE/TSR9DXy4y0R/OPnU784/Mf
	 /AGFvxCJu44tYjqoONzN57KrxM+DyxM+gyAAXRciqZE4JcjB5k5udHuOUlayc+0/WyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wpe4UbYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.6
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011006.outbound.protection.outlook.com [52.101.125.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B855606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wpe4UbYp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c3ntLa87ZFuwV4Ow0o2VNdl8Pl6XSY9ceGaOiyU9g8V3lhu/2JRtHyvYkDXGbvlm1+16p04pQsYXjVc/Hm1ypQnpEDl8QQOsWrzEwDkK2xPlr5SLJe+d3mKopIFQe5q0ICbsED/msAQj1FoQJ3Q69hzSUTvNThDx2T1QC1SOc2Fy2brYaI81mE3ZqfljG/b9grk2tsWW9c+S5PnqBPba0xUjMiy9FtQZrRbHodCPCcmU0A0z+C/rHNmMavC2exExk9gmlGYkfcYpOt+2LvPwRYu+dpJDVUwiEvTSF6XlJ913vEqkUPra/zogeaLN2Z72UaY5YFfRe5P0t1z2Aoj/Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fjBipSlJeBruxyBY9+cqHU2s+zE6vohiRLJDqGW6QRg=;
 b=PHWoOBeSvu2f8v998lkCBy2TDhumU4HIn0uViHdabQmuAh1Sy24ex+dtYZFZXfP5H9bfctJj19n61EJ/w4vyA/CdiZ3D1FPZY0KSMyG7oU7a9XC2ai8XiM6oqZd59OMGLDFkQRumHclgURDrhN7z45YfNMbcDr5zc5q5r7qpJdxqbp6I7CPNBQTH27qa/gKkXcDYg040dOPLOkkACQbh4YlMWmxWmIQtPH1sGpnT/2JSm0nMuMAZwTyW4LSKrLRLcXovtFoMZ9pKY+m1vSGOVF5yXZkbf0VsfqOjNg/HDw5ZQx2WmABgmdZPZMjLAt66wKzzkZovA/3RrYGC0PK5uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fjBipSlJeBruxyBY9+cqHU2s+zE6vohiRLJDqGW6QRg=;
 b=Wpe4UbYp9OIgHhIxOqhB5ihaFJxjohQkCtuH8OSZqkAD3bWj65pct+rDpBi3ET/sDCXg64nwzk/GvlbwDQnh8UelVRn4GbgO/DX/lYLB7goDTxhgM5goLlShaKe+E7ywx+x/7E/aaWuYVA5U/lWVbbyxD6ybTvAzix5NZgjt1O8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9618.jpnprd01.prod.outlook.com
 (2603:1096:400:193::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:31:04 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:31:04 +0000
Message-ID: <87ecc1pw9k.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 09/11] ASoC: soc-dapm: rename list to path_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:31:04 +0000
X-ClientProxiedBy: TY4P286CA0052.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9618:EE_
X-MS-Office365-Filtering-Correlation-Id: ed93abd0-0771-48c3-fad0-08df4f5325ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|376014|38350700014|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	b2V/UmuPXddnYdJ8bnB/zCMD0xgHUCAz+i8VooLRnhqsowZwf4b2/4D4m7wrJBY9V700hQRelxQWF6HaAo8O7nqv9GqdHxYTIENPJ1XRg/u9Vje9zflkt5m5/0eABXMTX3K9/kX27SxErYk965oFirzUYGGfPS4slSfMYR5egEDmfN0xmCtQjF2DcxbmYuMlRxM5Z4X3EI/PSjXrlzqqY//oUmCC257f7N9b6bGnvBuBEZR+6GGxXy9lC7Fdl0tiPw1D8QTp6UanlnYqXDXK3MH0uKI19I1QT6iqxhrpQcGZPd5mQa0HWR6fj6QRwbzma4YfElhVbh2CT4q1Dae4JL/eM+LTmhgStyAYSioWlDksmOYBvBkkHEm28FNPD6dsQ8lELqZLarI45sZtZgFqw4noAiZWH7NPpH6kN80U3rOips8S7uLCn/h6XoJkrxbha/NCY3kb+siemp8ksLmAW9jV6SgBNkEYADNklJcjs67O+OGwIaA5++bC1Wo8sKN+u7vxhKN7y70vzVZRa8uKc+nazcRz3Sx+GATEgQ29mOFZTVH4XR6OTqt3kxubde1kmuH/vIdEyaCrM87+mNJOFQv7SjkpZZsQ3c0RLzYqh+vVI0mtRPWSmAYgp2EYRb4G/ncENrtQuNL5NYOyM8DUOF83MRUUa0BCro7Sl7GdyG0VnGYAOXUfyvEWXQlIY9mXOCbMO/WkX8OTGAVrLD4GDEcKnqNRhELpTj71xXMWJ2I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?+0MrCv1DQkHKS/PLZiZXTaiGdMfdTLpnswDA4xykh08SHpJKcM0t4UyGqR?=
 =?iso-8859-2?Q?YtEOZjK6hBC4ofLGKzTIDIJBGAKTjPz2qTBEyp6WZS7AYpmRuPNwlT/IXZ?=
 =?iso-8859-2?Q?N4RMCPKY2jAi1swqIehNeK//IXb5xVvpGcmaH9sPYA394uuwkX8YTrHPKr?=
 =?iso-8859-2?Q?/16bsmRMu1Uh88fhntTfcQXVzm+yVeKi8X0vP4Ee0rtdu2QJMimYsK5V9T?=
 =?iso-8859-2?Q?oB5VOtOAgNATkoO4fS41efLXVpwzaYXBYNYw+1QvIVZ2aGffhPO417aQZy?=
 =?iso-8859-2?Q?z+vvvFlwiiID3CyWGzVbQOKAdet2ofCEf7AH2LfdLBE4NEpp//BKtfzrLM?=
 =?iso-8859-2?Q?yDT19bKIIpE8S3z02d45BmwroaeWnRIXLRkZBbb9YBt3rE/Av8jGEauKuG?=
 =?iso-8859-2?Q?mlqS2YtA7OfBLUByEeh+PwOrXxceOlf1lXKn9o8Ooe6Wu5MvgMntY+xm4R?=
 =?iso-8859-2?Q?u3kWet7aj0UJYKzCheblLDQmPMCbjSu5j6vour72g+5MphJoO8OTAUhCwH?=
 =?iso-8859-2?Q?qGEVE5FRP2ZOILL/ViA2zX7nG2yh9EtEQPjPl7ak23rDpCLE9e2OASBeVY?=
 =?iso-8859-2?Q?G1hQyjeOLbY5RrX0K8LIWUsf6/x1JxA6FIkdPhrG018N9bjJQ8T2OuCerB?=
 =?iso-8859-2?Q?4T6a4vvWLNQ1p0J44e53sjkfU4tJhXKNiFbsjmbXKyj63rziYPuCrFJC3C?=
 =?iso-8859-2?Q?HNqEd9634muoKuqB1Qun09etnNtRaZEIsdagWb347szK0turcGmMIOHa/g?=
 =?iso-8859-2?Q?YY5GxECKRbi7WvEUtF/j8JSC8Zugo9vsAzTmw5G0HfLRiDEyS4kEY7ZO9A?=
 =?iso-8859-2?Q?V99q7Zjbe07KJTn8REC0PQXyFZ4bogLV6Jg4wuaYds3UiD9K8dtn2FHRYV?=
 =?iso-8859-2?Q?LYeJ0Crx4SAfIFiulhjnHLigC/jIsuqo8vlOYEn989kPcBwLkFqwXm1igb?=
 =?iso-8859-2?Q?lTXl6YWRMVO3ieCpVW375SzJo+bHSVkqr2mE23RUiiYYQzeW00oqIpijV+?=
 =?iso-8859-2?Q?1bdFTpG5onZMjoFlLfCd3sGBvaL+IFMGKvBAe50SgQvLa++XtejJJYcTPP?=
 =?iso-8859-2?Q?g+L4ASOFuVrB0xjz6bz4K17rWKg2zuCct36ovo0ojtZqrE6iEzeXwvVE78?=
 =?iso-8859-2?Q?lh7KB555T1Ob44NO+Kwp/JQk90BXwDMWFQwhC05iCRPQXG4u29k2zwwOBZ?=
 =?iso-8859-2?Q?ll0tN+Qt2g/2DfV8H51Rb52/KL2ybVDGYIuMwiQD55yZVbsB+OcODl//6v?=
 =?iso-8859-2?Q?BhyBFMJRQkFNLfLZ+suh9Te8FGeRHDnv4946YisFMay87nr5S0EEwagLxn?=
 =?iso-8859-2?Q?u319b2REtlpMf8qPyicoYNEWexEG3oHxsEQLgjAVBd/9RacpmeHD8beOXq?=
 =?iso-8859-2?Q?wjRS/aCYNsLPpA3x8US30yg33H3nTaagxQtLE2f/wh3rFTTn3D8lWs4/tD?=
 =?iso-8859-2?Q?aMciogZZ/0HWGMQJHbRSGBPUPJ9WnnN+x1hDY2AX5pVS9vBxhj8YVPYlrR?=
 =?iso-8859-2?Q?OyNGFZ2JxaICmqJwlOs9fteDTXLTtCRNPqeLZRvEo1n+vvv0uOvED4CS4x?=
 =?iso-8859-2?Q?upKtGkpnk89mvQSYILahRaOPxWdbRZhZTnkwaT/SPex4PqAiN7vFV89xJB?=
 =?iso-8859-2?Q?/0ATHHn+/SoMt7rg5+ktNc5UOKWng180moZaMxbV5lLkb3ExwtBAr7Bx+w?=
 =?iso-8859-2?Q?vpFzLCZPsLjNhwZj3L+BBI0+yoneSvUUXNZ/XKeMXILZkLvAGBdqMN2Kvb?=
 =?iso-8859-2?Q?rwkJNlkT2PD1lYqhgBfec+WzcXk96R8MlKSqowe+ZmbbzhEK3vrUQjdU/L?=
 =?iso-8859-2?Q?JqsGy2dnRiKn4zSEt6zCZB15uTfmPh0hKiqXZYvWnyUOSzO/lA/D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed93abd0-0771-48c3-fad0-08df4f5325ba
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:31:04.4675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X/alZsWqmnvFmiJEnm/n4tV7/TEbSYrYbfDusLQlQgsVjgYzZbgAfQPqtrILVHdep8Kiycu1ZKtqIERmwPOzibmHMK5xe+17qZaq5HE/AXcRdvB1sNkCprqXXQojbEIQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9618

Current DAPM widget is using "list" to connecting to "paths".

It is unclear and confusable naming. Let's rename it as
"path_list" and "path_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 drivers/staging/greybus/audio_helper.c | 2 +-
 include/sound/soc-dapm.h               | 2 +-
 include/sound/soc.h                    | 2 +-
 sound/soc/soc-core.c                   | 2 +-
 sound/soc/soc-dapm.c                   | 8 ++++----
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/greybus/audio_helper.c b/drivers/staging/greyb=
us/audio_helper.c
index 0de46577090c0..e7a6eefb08735 100644
--- a/drivers/staging/greybus/audio_helper.c
+++ b/drivers/staging/greybus/audio_helper.c
@@ -83,7 +83,7 @@ static void gbaudio_dapm_free_path(struct snd_soc_dapm_pa=
th *path)
 	list_del(&path->list_node[SND_SOC_DAPM_DIR_IN]);
 	list_del(&path->list_node[SND_SOC_DAPM_DIR_OUT]);
 	list_del(&path->list_kcontrol);
-	list_del(&path->list);
+	list_del(&path->path_list);
 	kfree(path);
 }
=20
diff --git a/include/sound/soc-dapm.h b/include/sound/soc-dapm.h
index ca456e3ac9e56..1f5bb3a92fe08 100644
--- a/include/sound/soc-dapm.h
+++ b/include/sound/soc-dapm.h
@@ -510,7 +510,7 @@ struct snd_soc_dapm_path {
=20
 	struct list_head list_node[2];
 	struct list_head list_kcontrol;
-	struct list_head list;
+	struct list_head path_list;
 };
=20
 /* dapm widget */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 7a68a2362789a..068f801bee8fa 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1040,9 +1040,9 @@ struct snd_soc_card {
 	/* lists of probed devices belonging to this card */
 	struct list_head component_list_head;
 	struct list_head widget_list_head;
+	struct list_head path_list_head;
=20
 	struct list_head unbound_list;
-	struct list_head paths;
 	struct list_head dapm_list;
 	struct list_head dapm_dirty;
=20
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 45712e75722be..fce4ff88800ab 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1277,7 +1277,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	dev_set_drvdata(card->dev, card);
=20
 	INIT_LIST_HEAD(&card->widget_list_head);
-	INIT_LIST_HEAD(&card->paths);
+	INIT_LIST_HEAD(&card->path_list_head);
 	INIT_LIST_HEAD(&card->dapm_list);
 	INIT_LIST_HEAD(&card->aux_list_head);
 	INIT_LIST_HEAD(&card->component_list_head);
diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index f2e739ad8f31b..5ccb9e087c6e8 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -652,7 +652,7 @@ static int dapm_add_path(
 	path->node[SND_SOC_DAPM_DIR_OUT] =3D wsink;
=20
 	path->connected =3D connected;
-	INIT_LIST_HEAD(&path->list);
+	INIT_LIST_HEAD(&path->path_list);
 	INIT_LIST_HEAD(&path->list_kcontrol);
=20
 	if (wsource->is_supply || wsink->is_supply)
@@ -691,7 +691,7 @@ static int dapm_add_path(
 		}
 	}
=20
-	list_add(&path->list, &dapm->card->paths);
+	list_add(&path->path_list, &dapm->card->path_list_head);
=20
 	dapm_for_each_direction(dir)
 		list_add(&path->list_node[dir], &path->node[dir]->edges[dir]);
@@ -2857,7 +2857,7 @@ static void dapm_free_path(struct snd_soc_dapm_path *=
path)
 	list_del(&path->list_node[SND_SOC_DAPM_DIR_IN]);
 	list_del(&path->list_node[SND_SOC_DAPM_DIR_OUT]);
 	list_del(&path->list_kcontrol);
-	list_del(&path->list);
+	list_del(&path->path_list);
 	kfree(path);
 }
=20
@@ -3255,7 +3255,7 @@ static int snd_soc_dapm_del_route(struct snd_soc_dapm=
_context *dapm,
 	}
=20
 	path =3D NULL;
-	list_for_each_entry(p, &dapm->card->paths, list) {
+	list_for_each_entry(p, &dapm->card->path_list_head, path_list) {
 		if (strcmp(p->source->name, source) !=3D 0)
 			continue;
 		if (strcmp(p->sink->name, sink) !=3D 0)
--=20
2.53.0

