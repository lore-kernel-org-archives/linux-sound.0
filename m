Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394977;
	b=M005nEtoWg/adXNNVH6rpy+bzZn/w41QGR+NE29TB0G0wri4p9qiddhfIPYxTiMFAFxz
	 c9Rmp5akMO4Z1it99xeMnyhvTno+2vJgG3B06QbkGnWvzFkA2Na9ViQWWdSN2Rhm0A/ga
	 tKvxGSiGKKv2fv8q6pJ1gdNlRxhXyX5YjC3v80wBUhgBW/m/BTEtOEVcnlV36PbRi1l/V
	 f+plCIemEKTuyE8Km5xx/fBAJ2WUKen4xPekXmznmXCfQ+iSs0AXYO6ZWk24UMOmvLtfE
	 EOjPVwKZKw9FpEDBdCJ67bez85QehC7v135ggz4/I7eiKsalvFUBWDgjPqQdOH3h9eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394977;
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
	bh=+hNj3WJ2Gl/a3S3jFXszqByBoseYnOvUQhoAQuzfBxM=;
	b=Y/rsdB1M0gzGuOdtvzTv2HwO40YhETRnBfxdvoC4BR/PE0Mce76+HOQw3Cg2MqSMYXbS
	 ei4q9ninx+evIVrUqiNssQEkBX43n/VLKCBjMbb9LDz5QdJg7UnVS1gbyyYohNc+4vpQy
	 hpB9c3whZXcmrfbDDSow8ea1ovCkYPqM5UWqAgSa1KzDSrrf1xE0sqpqrlxLXEd/AgBBv
	 AwBuw1FakeKAQmHX6RT3fPvMa0+x9zJnAJuvJB/D6/Pxve7WO1ROEE73a6ExRz4NxMNk8
	 9yx7Wa2/2+Ehn0edG5RxfXFgIpXIfttHBLwT0pXlUbAlelCWYUfEE327M/wFziAAKbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nSilAhw0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.28
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011028.outbound.protection.outlook.com [40.107.74.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731F6606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nSilAhw0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pOIKj/NOhwJEopPVvfiTJBBV01OF8du9xALskbpaCE7UnnFzSXsGUByzM+9gHk/sq1ILrAxE1P5zwoh7+7WdPRTesmSJpbMu6o36sxXmp58+CLix9NxB335+Rrz+W6buY/ttnKv1Dc7WYUqWu+YK4olnQaGmCRkzUaT4DUfBbYcuE4s36kRkBaevKLrJaX31SBoh6/FruZH/W8fI3Rpr7dw9Lz67uAyktok2S5kRQaiOmHnCWg4etelznOpFCA96S6yrn7ydUI4mhdT0yCMzpP1ueuNyzFgVz2lBdreCCyEaL9bCfPfj2pGY0+8MCZG/5iNjrob2N9kPAdb8nGW5ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+hNj3WJ2Gl/a3S3jFXszqByBoseYnOvUQhoAQuzfBxM=;
 b=WxQ5mrOCUkX0dOgAWKygpw2rmQEXLZb/Od/KoDCEq1KAq7ilpgabBKc1oa4m2B801ovJ+sA4fFHuL1i/P8uTpX5j8lz1/yrs7R3h/nsTURIFRmxlJEXJ2KX0gNnLZym1K1e+x4HhUbTMDNokgZ2krMkuabYfCzRdgbT+vm4ZNc4KVMEDbLTZNiBxwbVmn+cWww0CRtIG0YWcKTN8pj599wPF8EIkCiAZV/fzGNtLmpc82A7xD5TWcLNudO0kAoaJWIP76QnoTrpUAoTlbFZ8xOLjGe28yHBGyQ9CdSzBIMomFBILDQiywA9Qu+umrEXa2jmCCqDjehZiSXoP2a/etg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+hNj3WJ2Gl/a3S3jFXszqByBoseYnOvUQhoAQuzfBxM=;
 b=nSilAhw0kUFPuh9WNZN13VW3epM6SPUtjnYzJyGwUZTDycJqquJbZ/y0cB5T9OhSAIdfF5bP+oHYNo9reKWTGlEJuSjejoBftPiFCsERtec0T22R7PQ6J4eymDLzmuGw6Ys7x/JKqD01oV8a7WF83i7aHhlne26ovBPs7R4EWbA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:55 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:55 +0000
Message-ID: <87zeu5yhuo.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 22/26] ASoC: soc-card: tidyup for_each_card_rtds()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:55 +0000
X-ClientProxiedBy: OS0P286CA0004.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:9c::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 490a8f2b-32fa-42b8-3868-08df5b2c4202
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	TaSI+h0kBM2B5162OOANpPHBHrpkQCLJLYxhSXUKOFE7isPHxA9PkcsOVWpVhWZEYnIfP5eAxDEUytBXsprYKrt/uwzL5A1rHw1UBbOpE+Nv/d8t6VU89uK9QSVYgJQi2pdqie9JGB3drosZrxFsrdRxlCL3J84hgY5OiQa57GZxxAoLwVrPAs4+pvvHFi8ky+IhddnZBypBEUmAUxJrdDJwU5eDB3zx4UIypb81WT81TQ02ZoHSRPIyMmXwNR5b1NMvTowv24Ru8Vh01LTP8WT0eHfcRyOGJd9BBq2aB0biASi30m9gNFTAzTBB/NwD9F5WgrVTw9w86tpA1qIpAhOjOJYZ2nFIqvccYtofhILxuy8aB+W9ygaLrdr8N2R4epddwJXC2L9Nj4NwmDyPx+dmP0sBSn7fskDwXEQQhmfsgR6OFiiSbGOCfvNsht/ivMZKUHWMwJiGJjxf4jLn6uIjAX94WNYRbq64GfjDQ+zPYLx112ld4v9XkUg9l3UZOqPViyOHAro8oLyGCFWrAuGDhTTYdo/nkpd2wSVdwdfXra83mJuUQeDLEqfP+sKMuY+BMbOGPdszNCi6kbi28PtiWcjO7/CSjrXO4tNhPuxQfJPFM8+5xWtCkGUV6IxN3270y/Cst1ktW3tiXGWOELKdijQ1fhSeOxWic8INmzm5gsfJzJq0yrCxPf3ITJW9go4ue8h4hj8hUIamvWMybrPkPdwRvkY6rs76lGgbDa0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eN/88VGc9n54nTpn25jG9bzfIXHJXX09cZT6cf/OIi88uSA3wtaDXP02yfVo?=
 =?us-ascii?Q?YzHGDN3NmvXsSxxgBC+JhQhcDDD7wLHj5lI+haGMUlpMEGaSIKekPwEM2QcZ?=
 =?us-ascii?Q?N+SKDT2Ne7sX5fxtIjmJ3e/8Wn0j/dEdGlHaY9hI3WMGi2TNWpIo0aohyoNg?=
 =?us-ascii?Q?tVRKn5L9VFRJ1S5g4k2F98NGnPOzgmg8I4CkBHncf+CMlXaKRabuMwBv58cI?=
 =?us-ascii?Q?ESrzZMoSOoefztuNtL2qY0WM+7o0AgnJD3PmR9qaHTgAOzYCji1by9l36JV7?=
 =?us-ascii?Q?3ENCarAzbNP6PAtGmg/Wf0G42aUS+iEvqSBCB4f+L955pnBn/sEUlus6FbrY?=
 =?us-ascii?Q?vag8azFmNDzClS+KvIs9M4SVPwqOKg+6gMsBNVg3bcbpKpQ78VMmfWFYOLQq?=
 =?us-ascii?Q?+NJMFjgFD8HT0EE5oK5Pa+7DIo5DWTkE8H+nuefNOQ5b95aE8zlPZ0v8kpw/?=
 =?us-ascii?Q?MZivdpnfUyn+vGU2U496DWJLL0m5rJYJGSPyxuoVhJWZNWR/k6CmeYiBq1hb?=
 =?us-ascii?Q?6eYkHiPTG78KSbdPpVr/Dyi+i+XKaJf07PBlXeIC5JsJIZ/huMdqLJKKyYTg?=
 =?us-ascii?Q?EGNVIbYAKttqD3neqoREHf51N1/BJwfeVI6VwaaB6HGP+mFNlb/Ok3rxgwcV?=
 =?us-ascii?Q?5+AdNjsJHJoRs8lPc2vQIIeGe59dtBKUFZ3rJQyz9/8mZPMKXN5u5T0rl8e4?=
 =?us-ascii?Q?iKYR92ACnjP+4G2KCpd2QXcQURwZuXaBXz2GE8a1TrlJ9aGe99GM9RwD9980?=
 =?us-ascii?Q?x3eh/SdGERKnbErPVuxEX49gSlPZOPS7vfdo8tBYRs3u2HfY79GmQ7BqQ4OK?=
 =?us-ascii?Q?Cq7R7+/WPQa7IedwhP0J3NYAcFtJEJAfz3hwAsoUztZgM33WnYlVnDHYEemX?=
 =?us-ascii?Q?dApaIynhaHNhPsalXuBoW04JhZRGNDkfpRiL72O4rJhYYTjRIZtqRp3NFSit?=
 =?us-ascii?Q?4UoogWDzYsn4tkJsGpRtHSzMktj8fPecB1Es1KoB4JraH/yzUNU1/xrLuyF4?=
 =?us-ascii?Q?mAt48Zz6vLmDNF17JCt4H9qTUYpj8Tzg20RnKs41Q2yVmg/eWTbcEapbVSGH?=
 =?us-ascii?Q?g+CJs+iVqcYvC7hdb3H3JUcOiDTLCwUjmDjnYZQM0LTDtmPHYpJT/9cbuBUs?=
 =?us-ascii?Q?udjyK+J7zM9jxqfaxBWcucM9PeR/HDzIfsdaOSaAOeGrWeoMtbYtaSe7L7hp?=
 =?us-ascii?Q?FbcIzxL0O48MtQ0EYFUBYEM8R5mfPUMuH5en2Nmhw6738J7K8FsdkgXLqxZW?=
 =?us-ascii?Q?4NtuPx4xX3b8uu0fm51kGre8rQ8XRAeNLDMAy8/HxsuB9tBXSGrp/EsHlhfw?=
 =?us-ascii?Q?+RScLbg70FP7TOxX9drhY8EN+vjV0MYaC6qE+NUbkZPjtQnHhfe4nh3Xkh/r?=
 =?us-ascii?Q?Sv/LZQ/OWZpYG1LD4e2VJwf/in3vAJ77/a6+yAC1I2Uv1SoUPIDGnUHQ33cT?=
 =?us-ascii?Q?s5rXSgHZBu3upj/Yswy1pRXIPc6tFum+Rr4/ov5ZQWWoiqioiJmHA+XAB2tP?=
 =?us-ascii?Q?o54NeZBMVVmVNXPfxExqo9R4uF6e/9fh8nAMr/Rzv+0D2g3e/Y9TK+RmSQ0i?=
 =?us-ascii?Q?K3Ge4B2E++bsjBASmKD4qCqia3EevSj3Ajulx7M726b2/ZXQu1mSDdjKtsBz?=
 =?us-ascii?Q?/TTFf+t8/eCRnS7BIwxoMeDiD7bp250GB3dtQs0hthUWxFGP5h1X8FXwqApQ?=
 =?us-ascii?Q?ZIBIQxRjZ32pz5qMVMkSJeMPCQdY46nx6s0DT1BQvNrtGjOUPKfqnSVuxjTM?=
 =?us-ascii?Q?W1BiLuw5SyftBr54nARztdyePrLvTBNKRKMFosKeeBUQTgyyzAPg?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 490a8f2b-32fa-42b8-3868-08df5b2c4202
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:55.7698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZTJu3vsxGggjOwj8svRJ36d7QaGstsEOnv8RMfqvcGgHwn08VA/8cXZfr8LPQ9EWFQzWNANASPNM/PhwS9YBnOjrhOp2lvlGbw7s38PguULcF1JX9xi6m+Ozy2HRgWrZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 9618db3c7349e..e3033e9b333a8 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -241,9 +241,9 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	     (i)++)
 
 #define for_each_card_rtds(card, rtd)					\
-	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
+	list_for_each_entry(rtd, snd_soc_card_to_rtd_list_head(card), rtd_list)
 #define for_each_card_rtds_safe(card, rtd, _rtd)			\
-	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
+	list_for_each_entry_safe(rtd, _rtd, snd_soc_card_to_rtd_list_head(card), rtd_list)
 
 #define for_each_card_auxs(card, component)				\
 	list_for_each_entry(component, &card->aux_list_head, aux_list)
-- 
2.53.0

