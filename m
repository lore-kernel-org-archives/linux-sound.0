Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212044;
	b=E7IcZEChj/NQGsrh9qhhxUDC4GLcqCrXBARnzMgagxxjmS8kf0SbZDty5vL5j3AXR5qR
	 P+t+TOjHMtYmocVPqQ1abjpy86I5iqpGSgCtmKMrPlJno/4Uzoya3VjSPSwbHqVWEIQtd
	 B8hylyMUvyKrTXJT0Ds++wRDNUysm8ymeUHKvO7xtNV0KuN1ZGrLRHkxnq84wybxZDl8O
	 5fpdAzz3t6CaavJqXPtmooVWVwVBkA1Dv1CxmDkiwDhyImrexAPFPSREKe4h/z+Ua5yZl
	 Wggw0964/efKwXLxqSssmooil5ED8dl1QlBI1+arq71t/4L20SH4h+u7GRxgvFwhfgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212044;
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
	bh=4BPggPIcWcS1p3qVgZl9MyunBw+685NkmyNZpfW5ShU=;
	b=4O8CvgKodvhuRbNAnXKATu9gEBffohABfofxIea1gRspHgpWZUXRdKeXjWCVPOnqBbxB
	 kfCMWhEnmSGvybCOZB/+QsfT8bP0Wf8u+Xuyf36nmmJg3CJon1OzcTQ7HaELDHj2DiG3J
	 3ZNCScFNMss5OJ49fK6IJ/g9LPgYeTY/fxWnc/6f29Q3uNa32BE4CG5TNZqD8385gpAFq
	 axbs7L2YglDDdxPH08j1juKJiRTuwSCWQRxehXs7Oxqma8XebIlU7N/7qpynVszruh+xJ
	 DLjfEKgN4OGIItcVm0jd5sQsS3rkVBoNZkTx7/p7w9KmPHhL5nL2KvUEhKAeFmnoFWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="V/h0zOqt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.4
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011004.outbound.protection.outlook.com [40.107.74.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67569606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67569606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=V/h0zOqt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RgnbFXEiid7Dq1IDBsB2HqNV8uF8N0dEufYZ1RUy3Bt4cZOX7JHJX1B4sKSkHOw+ymlM1w1NpnDaWpbLRrfLBIHpaII+rllL8+Tfj4kQvlP7VbSJWQkZqv7cMNThLco94EX46TetAzrWHExflQ6LFEQ6rK4raIzCu2p/rmyzCsqQyRCwFuOg8lvZ/dRud0EgQpuPfKFWqxE4A1mA+p9C4Xp1/B/k1B7dQgx7Sgg+/mf3Ggmv8PBD6z8SWnCper6hRiwMZFU6XCSOPzi4F+QT61DooUPoBWS9mVzncEpCAofFUG2DN+cgNa77p3a6K1k7r52GMjWIu29pPHXogvIodQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4BPggPIcWcS1p3qVgZl9MyunBw+685NkmyNZpfW5ShU=;
 b=BWxA8KZHTKie0xNbNB1TUL75DIbTs1m5rQzYVI34iP/oNa4YJHMZUr4sfJymfS17TcnbjYOgMVEkxN4uEEWToF/dItNhBGGN7jL92o93tJXJx1M1wH7niaxkEbia5REarhNekaIpHI0Lj5gNSGWP/7LVMxFXm+tvrlz7j/zWcrITx2IUrLbzWihrjqbvrOys10U1wQDSUC3mFZw92FRH2Buq1VhVpSC/5JPBRT09Yu5BVx3VQdRCiXdBzWswmosCRqva432FaEowt2XjzCXsQZ5UcduHcsqnTd4DiE/rVt8qQz+cTfZZZo5M6EnvnfDW0U+HhgT9G5yTSXz25eFQ7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4BPggPIcWcS1p3qVgZl9MyunBw+685NkmyNZpfW5ShU=;
 b=V/h0zOqtXcMds2QtH+S1m5pLrCba6IzwfO4Bq7xCobpV7ZWbM+LVtXuzzIlaPshrceTIKeZK7b/AIFdysozeoAp/TiNB8PpHQdJAbgAie3DGZZJyGuzwfWlAAQ3EACAbkxGsUQcVca7zf+tCptIxGCpFWLWQXlpjzh07hv06ojM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:02 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:02 +0000
Message-ID: <87jylcbq7q.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 11/23] ASoC: soc-card: move snd_soc_card_get_codec_dai() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:01 +0000
X-ClientProxiedBy: OS7PR01CA0242.jpnprd01.prod.outlook.com
 (2603:1096:604:24b::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9290:EE_
X-MS-Office365-Filtering-Correlation-Id: 47258314-edf6-4b2a-16a1-08df5982551c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	39w87tBRIL9mAwF4yt1/KDjjgqVSrlPSG2AX4aNPX+s/BSt5DrCQw4qW4m972HOgELeJFknLgT26EMSYfO9fObRQP6sPLnVWHkzFRNZ9XH5Mx4Ne9EKF5Ln930LRzBcAY2M52k+o5SGwR9aksDXRDKUAn6jfLwPEZ4wE9T12P8GKnjfzbBLNmPz3xenqK2V4/1THidIqa6CQkf0J6XhapyVETdP890NeTWTdU0v3045Wmc5yUrA3UTKiNwwR53coifsWMSw62lNqjvT9zlItkWWDLAtH3mNCmsE4JWOpvoBa4RWoX7P43jzvU8KL5s53LArfZFyNWslP+Sj6/aMt7IKxWSwVNPq8Gm0MOCL/dkezel0G3bk9BbfM5QSoL8KYPlAuD4Dho0xzhpFz/Eiv3iSmn/xkQ/i4C39TQZEohlLpaiE/B681YLVlXvDPfUG12GKzmfni3WlORlCZvXltYfW/ICz02ffb97x1CSlexLMqH+9WJd7MRO89Y1+bO/2tKyXmlq00Y/CNUCw8bnVobC57i2T3VpzgL5QD4x6O8GqgFf5WQV5YAmHpLD6/E/OpTTxkGg5HmOOXA7rVQUppNUChUq5dtlvFNyPrXRWqI1e21Z05U7f5mAzMpPqnD8I/f1apZDIYCjZUer8oY859yJz4RKGywABvYRpyf8itlPuTeTVirux0rwqOqXEWDdhkoFmTGH1G0RLkA3XZxRE9HlhsEToWg8Uw2gtsGZBoJ+Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2OsZgrB7nS9C5fVvNOF7zbxuR1zmv/L7Mm1N4Xeq9VK4PgT52DVV7a2byV6n?=
 =?us-ascii?Q?JVp4ydtB9ivwF/TJJsgpkatsbB1hsSZ3QtqSoLII4nSL5i0av4bUXqtm1Jx6?=
 =?us-ascii?Q?6+CMkB2jVfyeqnBrOXapGtYc5c69TE6kOQyh6EBSBdFBwrszRVgeES6MQEdZ?=
 =?us-ascii?Q?LPfBtDSzUBrRbOCYdOqbctlMd43YiyeCwDVpb+D0zHQsLEZKYu1TuYib1Hx/?=
 =?us-ascii?Q?sht6E1rud5XTsLQy64BQQA4BEdamdX0KCWTvPqfED9Fix7DU/Ra6OS5DgBH9?=
 =?us-ascii?Q?xcWLMsCDObbbbQePbVgjsLYl9F15QRNjC7D+d544XnEVtKymJwkmufZHOrt4?=
 =?us-ascii?Q?zwbuUabBfv+3r5iVovPLdL9go0wE+LmdfFNmgfrtCsg/gLh/P/NUT/hchCL4?=
 =?us-ascii?Q?iXZ8sZ3ZNBLJ4EmpzEMBuwsZHjifOUlf87dqeDgYonTnWUEWmhTmI5SqLeEp?=
 =?us-ascii?Q?rQg4HK+r+a8TzZYSnu7ODb/t73VS1ZeMpwxG1lMDMTWG1YB5Gv3OHUn7fzTl?=
 =?us-ascii?Q?vXhBXW7My7Ui6BYbo1SJe2hu+q2MD0Woix9urlmya5FPz5KqalMhY5TBzKz9?=
 =?us-ascii?Q?fCfK8UuF9JkmAUeWz8w7ufvmep/S7PiYmMLhFxIoigBdnphCH17JpxGGFMrM?=
 =?us-ascii?Q?VzHqI5tCINrf2x7sCmt8sFk6fsrVv+/mTDK+y42Ks5+B6mBaNR6F2gpuuCUD?=
 =?us-ascii?Q?Gj+ePeT3w1JymUndvk+jHU97DJit+d6jqJrrdzUkealRyb7ohEZo9l9gtapF?=
 =?us-ascii?Q?g3MzN0Exd1gwuytVSP66sD4ZsRODdEIEuUPZQEfphbJsbHg4MU8hm6yg1xwa?=
 =?us-ascii?Q?trs/stiTcwAasaqqL+x5D4hTYH/ubyjlxOhHn4yTw7yXtC+N4lv8wcpIEl9x?=
 =?us-ascii?Q?e79SZ/43Aal4ZITFZIng/Ppoz8g1o8TVfw8YZRipYWN7M84bd4JaQiCo1S3Z?=
 =?us-ascii?Q?hPcXiNIYLZV12CH+q3pf9zFZbt3RUILrhUmbv9IevZQgli5Tw0VZUh0Iod9U?=
 =?us-ascii?Q?sQcYg+10hocGcFvJRw1l5vQQ9LkIytsLIYVt2dVKSV8x/BErHzfrJqv8jPk7?=
 =?us-ascii?Q?vmT7GDeTp9cMiBO8IjcBKHWirIwLBCk8oU8k5htXHL7JqEKzpyDZfdLSdqVI?=
 =?us-ascii?Q?/T5Myl8jjA4Fi8GULKpo8Qen4Rl94uX2g25W7PXzRT6mm5ucSsZJTeD2U/BN?=
 =?us-ascii?Q?ghi2HCdQe6HxY+utyAWvnSnY6ytAdS69cFJEaQ/QLnkBKvaJrM/Q+AkCD+SN?=
 =?us-ascii?Q?ZOfsHyoiAHF/TshbcWZytwpu1mFvy6Q6fihP4hYF8bng5E24b5A7wIO/qHku?=
 =?us-ascii?Q?zAYjVfN+76c1jUlBeaa9OmeSSmQkOupKuWAHIncRZVudm//H4tYEMsvx79cU?=
 =?us-ascii?Q?gVIaSC8HOIk8dz5mHfiC4kxVoHt0ItWA7IlupFD1aiHklogDJsbMZty2l9Hp?=
 =?us-ascii?Q?waPLVQdzL3dYb/bigVKzntnQbrkgp9rdJbrpx0xyvWq4e5azZFT4k8evguq3?=
 =?us-ascii?Q?0qPoMjlip1hRMgs1DhVDQd4b7Mm9SiejjU3oTxl0V65WBNUt2pzVQQaU4sX6?=
 =?us-ascii?Q?lJfD8U54VlZH+zCUotQG+8eaksHXrDU4LStUhjDnHSImJxzdiY2SbW5fOfgR?=
 =?us-ascii?Q?0GdF+BUr9JC1/uXEKY7B5Cnd16EJ8PiWdmBcDJZfjv1Id9EYJReKeh4K/qjC?=
 =?us-ascii?Q?hEqfvxrtJDBfD8A7/a+545DXo+8heWw5wv6VgX2IyV6hcrIRs7hvOZbXaic8?=
 =?us-ascii?Q?9MkeX5dVfT7G3AeCRFnFALkyMjo0LCkrIMAZHK2Fe3oTUVbiom7a?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47258314-edf6-4b2a-16a1-08df5982551c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:01.9234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r4uxS3KhGzKXeiHppJ+zFDGInPTaMPH8FVQlEDrtFEATmh/8zF9Mj7JpnwR1g5VBtn3VprmYMjzSCsnCP2y65YD6DGQYgcisuzVkwnkcYsRpn2dw6MhvPR+/uNrhQwh/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_get_codec_dai() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 13 +------------
 sound/soc/soc-card.c     | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index b9233e5dd37b5..f5db570bd349f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -70,19 +70,8 @@ static inline int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
 }
 #endif /* CONFIG_PCI */
 
-static inline
 struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
-					       const char *dai_name)
-{
-	struct snd_soc_pcm_runtime *rtd;
-
-	for_each_card_rtds(card, rtd) {
-		if (!strcmp(snd_soc_rtd_to_codec(rtd, 0)->name, dai_name))
-			return snd_soc_rtd_to_codec(rtd, 0);
-	}
-
-	return NULL;
-}
+					       const char *dai_name);
 
 void snd_soc_card_dapm_mutex_lock_root(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e79e8e61a60ab..bbed19f96778b 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1235,3 +1235,17 @@ int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_get_pci_ssid);
 #endif /* CONFIG_PCI */
+
+struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
+					       const char *dai_name)
+{
+	struct snd_soc_pcm_runtime *rtd;
+
+	for_each_card_rtds(card, rtd) {
+		if (!strcmp(snd_soc_rtd_to_codec(rtd, 0)->name, dai_name))
+			return snd_soc_rtd_to_codec(rtd, 0);
+	}
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_get_codec_dai);
-- 
2.53.0

