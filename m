Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813296;
	b=dcVpbu9Pe7HHNRtAiNeGyzbauA4P+sQxJ2LlSibqqE8f7NQ8DteXmT1mF2cLpHqON885
	 LTCpL0dGEVf6ytt4Gw6eicM5mgm0fxc34E9urBEnSkEGWUe9Pqqi39UrcM+S+HfBNj3NC
	 6Z3NjZG9/LcfWbKTfXhhQhpIUKx7luvOyW200JCdwgZ0MIk4cNoCU3dumE1UJ/texjQBM
	 gKqvG56fnAYSvYMHJMGf0MnAqnu5rh1M8d+lzQ5RCSAHvwHZ75MuBL0OE8ft8juBZsRE/
	 rcafJiWEz63UGSslDbRjnkk29OAoVbEVQ5stfkOe6HSkwWYd6axvOV/CJNCLXjdxXqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813296;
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
	bh=giBvfiF/KSWnv9F6ZTgPNwNsfnlsAdW1Cj6lSPBEIdc=;
	b=YpsoQtmxSHvzR3otO+KepdRlQC6JWGzMqF3Pv7Lvg0L9H8iBhhfrKDOA2mvQgqYE+eaE
	 7pXiFzWFs9+CQ3tGpMTEYhHIcKbMExowdJT1hq6T6c92O3KWAMMvpIdADIr1Lyp3JcRMu
	 i6ccGRCpmL8SVj6d2eswRfzLhw8LWC7cVQs3wjZiN0W/qGdrt9hIwPDDOFMkb873Nsnun
	 cipcajp3viPELkhhLSVciBTiuQIlRFBapyqwvHQsZfxEkmPTHxUXX9FUMAWnenDDOtgp0
	 7HOHDuNHJ4iSidm6j4G/sxyYKDeXDFH6G8Wp/R9ZJmNt5qeW7L+8ZmMzTMuBUZmTCYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AtlHerZF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.65
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010065.outbound.protection.outlook.com [52.101.229.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9BC606A332
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9BC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AtlHerZF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yIC//ZWL2HgG5wTdZJTuiMKOwfZlvKneLl/gA5sJeDno7Ref3hpPzk02jjGx7z7XCh1oY2z7kEZ+yr4XIOgYzcNDDKtuWuHRCr0WeWH5ucrq01op5ILM4+wPUONAaZvaqQXQG/qw8R/HtpkF8CSqBxRa47BRtRrKyhGtF4pn1/b7E6+8onJzob1nKUrtcGXckAWUEsDbDjh2v62aQ66VqSqLLGTgCWLq1YL1TnhHxGrDT6Algf1gu0EqTrQSXojgOv0cZMVsG1HmPtnXhOPBhVb/qqGnvoidI1R6PI+e+S0nbwjrrsefIJD6AJIOVZSOQa9BdkdJ+RH6porrj2qHjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=giBvfiF/KSWnv9F6ZTgPNwNsfnlsAdW1Cj6lSPBEIdc=;
 b=bYv1lCs9oMsEemAB9iEUBQIyNRTenhR8vTdgcyqazvJSYiflaxf3uRtil6B9fo8qDHMqiFvKIUCzw7mDFixowYtP09PmJuFQk74Ka/HAOZHd33jb6YF1fFpbW7Mo4A1JU3Nh62sPNW24efhyaR7iVHzjz9n2m3vhKTi5IZcRlNB43JTHC4QTSCTzAPn7HvWBWKhu3gnTeATb4nA091LSvjdT5p0jhS+Vq8VAIS/LI8gbht6v9V1hqHOvpRGQJDlqueo7dbBZHmi7foYVIaBnxegeibIq4h8p60jGz4gdqezvN4xGzs9Jyhu5vUzNdbMmDYabdGHRGkHITukWvFgphw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=giBvfiF/KSWnv9F6ZTgPNwNsfnlsAdW1Cj6lSPBEIdc=;
 b=AtlHerZFw/7iAkLZep2rrP8kKM1N//vZeiyR4tf+xvm77bYZq/RWgGENXibr7tkfw7MprIKo/WLkmPGCGuc6iWR/Y43d8GwaS1JMFE2pSKdnZX1Qht9Vk5nUzOarA3kSjhTBkwS+0i3LHMLiF4DxK9Y0NUwrI2TAK8vEYvCcWW4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:34:54 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:54 +0000
Message-ID: <87ecbbbhea.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 15/26] ASoC: soc-card: add soc_card_to_driver()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:34:53 +0000
X-ClientProxiedBy: TYCPR01CA0197.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB311074:EE_
X-MS-Office365-Filtering-Correlation-Id: cd3d52df-7b49-4647-32e5-08df5efa3b47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261102130727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	ZnYAOu7nJ+kuuPtxwp5o/xW/f1/L2e68C2D7BLyFWYsjSMLdUQb0OUjraVdpHs3Yww9yd4uHBAdyN8ofzK8XnfpVFcolsvk3LXVHPJNMeOTqnwftBFUNzqvakrTxXEWDvcthfqjDocdGchqzJ+fO2xbV+1BW48TvLJdQfg6AWFkRQvVZ8BnZMvNElINORK4dyTMXpizWzhB64W76pYW2mXKN41GPYM7atGoXcEFM7UOOBfZejYHmE61iXKORmoQP2R3ttShZweKFJ65mteISJ8USeuW9rwc3B9v2WL6hSDz/Lo6/1ALK3us4xI57p53jhd3kVY2nYpoMst5pzsqmw4zMsToB2S4sYlEdpDH2Yw6LSFK/Z65heN/l+mqSNoPbOzdHCU3EKrr8DwywixkL5FoAzcNggneH9So39zGm4ElqCMN233WmlvT1G/XCLkyD62vzCJzHR3lVjgeda+Bcwf6aylBQXgUdF3ZeYR6DX5bI9Q2uk+WWtGlPj8lcNA5/LjinBrZD6o+nLmD6ZrOKto4jwWY7W/lJ/mcu7CNpHvd04gRvsA3PmxJMzl1j5yBFDcP20FM56WPhyKxGC9CXpxbbhwqJszrSGUwJu+lO9ou7vKTlLjQ8cJdE/bhg1ey3dSEBQWG5/0Qg1XNDMLk1/Ro6K+3SPJsICiuTMcORflvSyTSiCVbNYqDCHkJT2veygAEw9gQOVqaNuFl2/AhOx4moWSLUo9N9Hj/gNZON5GE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261102130727099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MX/8UWGDDmnNQROy0ZMKzHf3QJnFyAH7xSNe6JB5FiuUx8AsEuS7toCqvhoe?=
 =?us-ascii?Q?L7Q6VoSDP//n85Aricy+9/gF8/RhsiHghBAva6BWGF+cTZk/IvWpD5UPpe25?=
 =?us-ascii?Q?iAHMr7NVO1mpgTspYuD7ByNcJWASVfKY1xa8HeNlvGytJWyIIbXZfXHhiVch?=
 =?us-ascii?Q?nwKfuwVlqIMnf70rZSuE+WYK5tf104BL7Im47aBrGanKNrk/oC4j8bZhbjno?=
 =?us-ascii?Q?kF0nGOvuZ+BDJ+PcxNXiQenavFUxyEJOGBipwihQI1syhbEWGqkmiZgDRC+L?=
 =?us-ascii?Q?mmKXI1Iq9J5RTDir/HrYG+2GIEUNFgDuGa4sVYqCeOtwbuyxrvwMISWziyE5?=
 =?us-ascii?Q?USij2vqiZeIJV59FM4Fd3aWCxVTutrE7MUR4gZIyxIfDEm7IEf1WftNCQzkE?=
 =?us-ascii?Q?8nBpMYGFY1UmD75i53BTWyl13KVTVc/ZfdQ6mYv1q9bh/MI1tolxpltoVUSc?=
 =?us-ascii?Q?otQUSiIByu2CqJQqKquu6dXb74ki/Sk1DIplXhOsQm488U6MNx02e403Zcfv?=
 =?us-ascii?Q?HHLd5VU2x/I2Q0H9q8xU1T16SqZLLchdiBHdRJlLF9Ti9txFTUT/Wl3+PUI7?=
 =?us-ascii?Q?dtRadEH+5Gujwvjs/uxkz2yAuzUAJkfuJ/Koui6eALB3lUVfwu2a7Hq7CfeD?=
 =?us-ascii?Q?dwqjMGeUuxyqLy/Q4A2iPFPmCEwMBTk7S05kQV/BeqFVqkXwz9F2QM7slgd7?=
 =?us-ascii?Q?lZXBSdON+3Q6KY5O2NYWcBtTgqApk4P4upa+dPugwowzHrGGE88RJQCrIeCh?=
 =?us-ascii?Q?YAq2/iS1sx1cCMex3es52x3W0xNmD4GvyqiH/p6Yka83+5yaq6KPiAlD4pJW?=
 =?us-ascii?Q?HaER/2xNOTsrpgMgIa8EVG//+HvPSzLRaNmJB6Z0MIMJppkRlbs86R3/mOxC?=
 =?us-ascii?Q?2oGn2gIFv78p74ddCyRiYZfpqpdG40AzjNW2rRIQ9CIXiZ8kjmBfSXhd6Isp?=
 =?us-ascii?Q?ka/22Efu9yUt9H3Z60ffgD3ge40HhYfZTOLIvTbaZ7BjBrDGCg10gBdNXW7f?=
 =?us-ascii?Q?piRasji7WY33vISvZ9ertU2idMz2ykbLpO9lMMVhDw0ZD4aWASA8TbAO66I7?=
 =?us-ascii?Q?hnFBC3KtzwviWGP+SceTreO10KZjeiRObx48YHhNjuWsQ+CMeq13uNZe0NXO?=
 =?us-ascii?Q?SdpuBNCiCdgFHV3ZZi4/Lc60zvBzwxjxFtXz/b2Gj5uJSPdYsS6/Ws2pNZ2z?=
 =?us-ascii?Q?u3JEhvp4WmD+4rc5lM6fKbdzGxI/ekteVxEXMmldWFrYL7CVc/CRcTBFQxn2?=
 =?us-ascii?Q?q+vhGT+YQXCshuRduqutmGwFzyenMzJpVRjFLJOenKP+yAEPwftbe+OCxuAq?=
 =?us-ascii?Q?+ixLYJOGUu2IBmJZdS3syRx1wZPACmILuJFX7mnyqHn7w9U5hWQifV2Ytybf?=
 =?us-ascii?Q?z7rA21vFRWPKaks58hEQX6qwdVj45TEGKdKi8J60VtAw3MdgsTrQIk+vTkVM?=
 =?us-ascii?Q?JvTh/4tc7kqOuZWtq1FtTvkLcVI2hHDSx4Pb9CNS15YlT2KdjWkwvT1h3ehs?=
 =?us-ascii?Q?i+gSGBVVybUvIQWeJP0HmpRw6h+Id2mQXsEzWIZk23XMjihyiPNatZjwHNrO?=
 =?us-ascii?Q?bD44KDGVx8US13wQJxbJ3pJvOfFSdx5bL++wWZp0oGphiWoZWBxKQzmkp+u+?=
 =?us-ascii?Q?XZ6NRO6CR15igEmY3jQWD2j++Ky2uqbHk0Zv76QxMenOINFI07Zo7Dvl94X3?=
 =?us-ascii?Q?bjjCLoLAJ1RkCSVrReJkpOq0Xi6f0bHI0TlBFPl73ppCNgdDiC9I09G0kqSZ?=
 =?us-ascii?Q?oAr5w03WFlwQBWHYFhbFhI9bCVsO+4+9BPs9diWjRnO1aJrdu7rm?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd3d52df-7b49-4647-32e5-08df5efa3b47
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:54.0295
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MMmqFiiU6w3l+vXc58jV7wx/ajjGMtgBn8gpo5lq53vPNnV4eohYZaixTvpLXeUtQIcm3PqKm2pQ9agyu+QS3vXjvIIWghsdJZ7BpLbSOYj2LBMXn19DCd8sOZhxbWxu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds soc_card_to_driver()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index f5fed98cd3e45..469f143154dfe 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -183,6 +183,7 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
 struct device *snd_soc_card_to_dev(struct snd_soc_card *card);
 struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card);
+struct snd_soc_card_driver *snd_soc_card_to_driver(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index cd4c640f82476..e3d09c62309d4 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -87,6 +87,12 @@ struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_snd_card);
 
+struct snd_soc_card_driver *snd_soc_card_to_driver(struct snd_soc_card *card)
+{
+	return card->driver;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_driver);
+
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						struct snd_soc_dai_link *dai_link)
 {
-- 
2.53.0

