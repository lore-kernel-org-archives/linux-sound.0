Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092278;
	b=LLpcU9KWfnBUi7v6E+EmvlPlSUms5T1TUel3uq9rOdqHguL4sukcGJh8rmnsYgJs/GcX
	 HwYG4+VQeM0bH4fEGPrpG0z92G1yRiKISr+cDffKF2KV7KZdWsRIJ4z78Hcrrb6Jpdwgg
	 2Te7XLf0KFGNf3469yDdAONH9LBOGQecdUSNZbtqNdNd2T1Pr844Oa/QiViO2rmXcUmyK
	 vSrFXpp+cpcK5VYn8ChwkzzEOyVEq7t6dVRFz+K3Gh+V95rGdQTbNFBys3tpN0lA2P6Rv
	 CwASnAfjuFa4C0/pzkEa7W+ojiK3lxkUr+FKF/SfD7njeeNtXSvHd6fqB7syp11BbNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092278;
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
	bh=GeGpBe87fhvrwZNOuS+mvLqrDQBJ/1tVhulP7/d9FDg=;
	b=GOYCY/Bur0e/xOqszrmDI+NFubpVkpt8JIrSP7IOZA5jEUD/1iWXeIxilsB3JmcYdFbD
	 LD3MI7Fl6S2+sQWQskPvYgVSy8GW8MqwyLg4Xom7kkpXU0jbjh8DGoNEQFz+ib52l4CY2
	 dW2uVxzlZLGcbAWeeRiTHRclYHjNM8uVdr9HIbi2nbpVRVbmWw/CV4cjl4hvi3Pr7d/jb
	 Jp5v07+8/973NBmBEwHuN67tbPLO/Xj7fCsXADocIFIK/nWys8Ley9ZVkNMUpuVzVNqjT
	 l47ZR/gRku1IjLUyp7HlZ3z81y9isZ+JxgEtREqakHpx2Hx09NdKJWlm5fCdxXIqsQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="R7/JuRu0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.34
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010034.outbound.protection.outlook.com [52.101.229.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3F2606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=R7/JuRu0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R9/+isZJ4h7NttJBdwXW8kdQoxE3SjPjvJ5DWMXVX0AfySqGTmt30/KV3ckcGNQ/hzL0F8c+MrxuC3ra+S6t4Re+URVzSTBF4AxuAwYv492sTgZC/wJU0ud9NEkLyXbTOUeTnRdGPS5PCBQwc44Ok2YEgDfi6Iaqkd3K83ecEEDR5jPKN8E1FHsZNo5lfcM1vEE6TbBAuCVsBdjxrJMQavVuwYmFq3mWyAYgsbD7NC1Te5CJMhn4DgdUnCdB9IPitZf965oG6IC3Fu2wpZOkP7kRKnMBNRyrM7JxlbC1gsKmWAWuFGMq7O7b/q6fkMROpKoRv9SvqhO0b8Z0tDCO1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GeGpBe87fhvrwZNOuS+mvLqrDQBJ/1tVhulP7/d9FDg=;
 b=PEuPON425DoU3UDkYGMZWABuB2fTvEH9zFowYS+TJxe9AK9fnpMlc4JkHtZ75nm0LHl+/+vEUSp5YPKU5n9ISbz7sxOi25fmvJ9VeBsoHmRS2V680ANjjpR4YycbjMqKEDdn4eEHhfDtMHBLXv34kzIi2lXUNi5Mnw5olWr2M8mfqpA+Su4DCbZ0y8tHaJzv0isQZV+7kn5J9GOhINBmc4emF9N7BYZ8bFd3KxAtvnh5IcgmvW6BZQn7TKyWWzfjLiLpA9iu5WHrz15EsOnkawlwS6aXmUrNO9l3kTopvwb1BWB3LATALovqzRXgNCFUyH7SjsHZ6byh+QhcLnex4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GeGpBe87fhvrwZNOuS+mvLqrDQBJ/1tVhulP7/d9FDg=;
 b=R7/JuRu0RUrVOEyBdByJsIAquBPRW8y0xyxf4J38a5jm2rRq1vPRJkH7pMFv/5mcjsZtSxrqA6WoA4dNWO2sB5FwgOFDLNF/0tnGOc9+OX88ATEUw7YAGk4BS6SrK1uu8NWSsK6cxDajSbhFsbldUrT0biZDGhGNtzOQu2xa2wo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9618.jpnprd01.prod.outlook.com
 (2603:1096:400:193::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:31:15 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:31:15 +0000
Message-ID: <87bj75pw98.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 11/11] ASoC: soc-dapm: rename dirty to dapm_dirty_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:31:15 +0000
X-ClientProxiedBy: TY4PR01CA0069.jpnprd01.prod.outlook.com
 (2603:1096:405:370::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ca7636dd-f357-4fd1-4445-08df4f532c62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|376014|38350700014|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	HshVPlXDnGni+p6QDoHuSZx+SNR5pyP5EFQtaqC64uocwJ0LsSPBudSh8RC7zzImuR+EpbvFUAAonVCB2HkawYO6dxWEP/mvRulzi69g6vRFcjhYPlMlNM27WLdRwSz3FwDC0/ucUdxO+2nKj7Pn53skTbvgplMlHFCxijQVcyN4PBc+iWNyyalJG7z7AoYpvnJ5AGd7UgN7XvX3+8ibu7E3PHKAGLLBVOM0gsCYgORtxcGOP4G5nReAvu7MFd+8O0XWyb9T4JaUdCHUxI2knFJgESAZ+wY00SLBr4nMk/+kX2PYsdh037egBR+eAqC72RRz42u2+EHspvfUl+pM6HsOR/0KgE6M3Sq0V7Mp32v1WQ3jwuk7T1BGphgwbHO3qbznA1D9bBs+qn1XcgDmvvc43MhIetQhaq6Ij3VgbP44BFvn1cfK7rktAgQO8F9qjqg7CauKBkKEamLUZjf1m6tTbLhZMp4PYYUBnWas/K+2JpQ9/cJ/Pkkaet5svAehxar+gvhqKglMONM2iOtZBM5RSAzvvi+oFbyOVU0W0L6Bo2/r4XV4927wZNqpWH+o/1/xiNNfhablI/xCq44/cCIC4zw0UAcEVj5zw5wLb4PeGFwMEgyEUmD/Dc94FEZ6A4Srd6LA1+oZY4h/tIETt6iJVgTPdV2OSIl3ehgx7UtDmUjAWtlIWKhx3y2+KDOqq5PW8QDDj+bSVbyu0F6tBCsl9u5nVrrUSoDgfTnHFMo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?8PLzwtxON2/trj6uW/QAxzTZ6Tl9JKpWwCW1hgc3Zzouxd+BOh79wcypQQ?=
 =?iso-8859-2?Q?DPrHLr6VirNAjnMWmVnJsBM4XyY/G84LT+VyoE4P0Jdm07bu8u++UkOohh?=
 =?iso-8859-2?Q?oXB91mVnJRGJNSVL9iZjrABQM9BPTkadCg0Q5+xSj2KFyDptq3iPcwDkCQ?=
 =?iso-8859-2?Q?IfnjjkcwBrnexNTMjf0OfOuM9fVr7mXFPmCp6rZ7JvnXG8uJ3CdIecQbbE?=
 =?iso-8859-2?Q?WX74HOK5BYhaRFLOnmVrqOjPpV4T4coBo21NLPxElgk+KDd+v/TOMcoPSv?=
 =?iso-8859-2?Q?rBPbxfyK5NadTkqgiQQwCIaUXIeg2s0GPvchKl4J9gFdUD9h/susKzIfLk?=
 =?iso-8859-2?Q?cOqzlGST5TDpVzOyHgcC4Xq+ttR0nVh62zfZOr9ZZSqNnD8yH3L8WsijBL?=
 =?iso-8859-2?Q?g0IKJ2IAFKyvplZnL4jX3+f8gOeX9/+9P4+hna5GBuc2eF4kF67j73HAn0?=
 =?iso-8859-2?Q?R9rZgGo+14Xi9Mh3IxetXEC6hSoVPClj1CVTtKX5bpRZp9A0nwWCBcJEeJ?=
 =?iso-8859-2?Q?xN/jHr90kSXfkRFZM25lxMhfXHcg7wXLXj6JdeSIcv8tC5x98ULd/qRKpf?=
 =?iso-8859-2?Q?gcOYTHzhnhUvsE0YcKN9jcPMhvaADexnGWs5zyKaA6+IyG0EsQcfcxNMeU?=
 =?iso-8859-2?Q?5FHEM8GDdBYAQOihn4dS7OmkKh8Xm7QnphxVhqIm+Mm91xDy6dNGkroGGc?=
 =?iso-8859-2?Q?xxQdKCKw7Gxz3yN6P0vZFe+8a5QlmdJf9lSQ5B8h9TCZPEmJfs+7xkqASs?=
 =?iso-8859-2?Q?QUESAkC7lWiYU12t/kiH9gIoNwJyTgg0I461XDeFranGmEQfFvkrqAyHT4?=
 =?iso-8859-2?Q?xvFBqmcLJ1t0n7V4gIfinzehIA6zL3mkdVDUsk9+0wLTAGPXZlSQkaJVok?=
 =?iso-8859-2?Q?YLSPJsMvH7k1pyHkoFScqRgSGsOW7AM/1KKv2qZPdRP0ecKt/kmGkecFdz?=
 =?iso-8859-2?Q?eEiXg7hKFDWgQXkHYpYx2EJ83DX2jOti3vvbgAYx7QeJ0AjNuINOQeIqOv?=
 =?iso-8859-2?Q?9Bqr7OEoj2YiqaibDTnEdiq9SO3mui+vCJdZpYYsR8blXNypXmRvSyLNE+?=
 =?iso-8859-2?Q?EkeTEV1USoYumSnkJxfCodHfHkvOJDB7ABLXoagW3SskMxuzWf2x2Fsfhi?=
 =?iso-8859-2?Q?th0KrYcekrGEj0hezZzkeoqminaqW/uzosbNwrAqXx5zm7K5y7I1u8E7zK?=
 =?iso-8859-2?Q?xxGlOW4+mP3DPXs7dctpfpVfkHzbIY+dtOXt2QJFyqG0I5Z1TAEkdUWWSr?=
 =?iso-8859-2?Q?f+AOaxqnl+xqTGHTLHbKXmheKSQwhTOJakyN9GS1T9uRF+MiY/hdAnrMWD?=
 =?iso-8859-2?Q?ncFSpw2OYWOSuOxsUn93nGKt/4WAY5znxHnz0S0TVqFh9WQuSHjyP86MY1?=
 =?iso-8859-2?Q?7g5Huc0tXgR2SrOpXQI4u4JV7T73kMT6APqUaX2ZG9UIY2GNDh2FzZXiAd?=
 =?iso-8859-2?Q?6YgKqj1uF9FJ48+0MCoUCcAEhY9RDZPimm8h7GrWkqv1g1/IX4S0vb4acX?=
 =?iso-8859-2?Q?K+SMSIRMDqC4Cyf9XAN4Q95gVCfYRf8tAG894a58TOGylUCtnLCfWC9hMt?=
 =?iso-8859-2?Q?LfXoJsX5vJg48MC4JkSbLLU/LvfR9qq8nUITRG2JdSwlC+JZcBmin/zQTj?=
 =?iso-8859-2?Q?nPMhvFhh5kOCDFQ+OhpcHQMm9JUBJLQMDvDX76SDKpnuttNZpyIWPiUpaV?=
 =?iso-8859-2?Q?i3+zqIThQHu3kf0n19uaiDJdwpUqLGtzztIc6PnsWcJFc1ShCGaeDSY+E9?=
 =?iso-8859-2?Q?F3uL8FxGKsNXbnRTorL3Mx5wl4kR2Nbyp/lkNEDjbdNgeWgHcyr/OFNL92?=
 =?iso-8859-2?Q?OpvaaPYg0+TtjJAXDfOhmABVxzayNxAVrbUcDA7S3vAmfNV1wYkq?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca7636dd-f357-4fd1-4445-08df4f532c62
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:31:15.6185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jxmBDPg8Jy1Yha7PTQHPBqwPnVzJSbDwiuXcLpUeMyj0llz7dpXpsagOPm5aci2v8EWZLvXHJ/JfNkqHL0S1C23AYg6s4X5G6TordbfKlHzTafN5a/YtYOSxrvrjh/zQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9618

Current DAPM widget is using "dapm" to connecting to "dapm_dirty".

It is unclear and confusable naming. Let's rename it as
"dapm_dirty_list" and "dapm_dirty_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-dapm.h |  2 +-
 include/sound/soc.h      |  2 +-
 sound/soc/soc-core.c     |  2 +-
 sound/soc/soc-dapm.c     | 12 ++++++------
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/include/sound/soc-dapm.h b/include/sound/soc-dapm.h
index 1f5bb3a92fe08..9d7bf37798169 100644
--- a/include/sound/soc-dapm.h
+++ b/include/sound/soc-dapm.h
@@ -562,7 +562,7 @@ struct snd_soc_dapm_widget {
 	/* used during DAPM updates */
 	struct list_head work_list;
 	struct list_head power_list;
-	struct list_head dirty;
+	struct list_head dapm_dirty_list;
 	int endpoints[2];
=20
 	struct clk *clk;
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 134505a165676..a0652c9db03ac 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1042,9 +1042,9 @@ struct snd_soc_card {
 	struct list_head widget_list_head;
 	struct list_head path_list_head;
 	struct list_head dapm_list_head;
+	struct list_head dapm_dirty_list_head;
=20
 	struct list_head unbound_list;
-	struct list_head dapm_dirty;
=20
 	/* Generic DAPM context for the card */
 	struct snd_soc_dapm_context *dapm;
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index eaece8f79f1ad..ccfdda7579f41 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1279,11 +1279,11 @@ int snd_soc_register_card(struct snd_soc_card *card=
)
 	INIT_LIST_HEAD(&card->widget_list_head);
 	INIT_LIST_HEAD(&card->path_list_head);
 	INIT_LIST_HEAD(&card->dapm_list_head);
+	INIT_LIST_HEAD(&card->dapm_dirty_list_head);
 	INIT_LIST_HEAD(&card->aux_list_head);
 	INIT_LIST_HEAD(&card->component_list_head);
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
-	INIT_LIST_HEAD(&card->dapm_dirty);
=20
 	card->instantiated =3D 0;
 	mutex_init(&card->mutex);
diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index 5d6b095030560..2f8cd4355e1db 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -219,7 +219,7 @@ EXPORT_SYMBOL_GPL(snd_soc_dapm_to_component);
=20
 static bool dapm_dirty_widget(struct snd_soc_dapm_widget *w)
 {
-	return !list_empty(&w->dirty);
+	return !list_empty(&w->dapm_dirty_list);
 }
=20
 static void dapm_mark_dirty(struct snd_soc_dapm_widget *w, const char *rea=
son)
@@ -231,7 +231,7 @@ static void dapm_mark_dirty(struct snd_soc_dapm_widget =
*w, const char *reason)
 	if (!dapm_dirty_widget(w)) {
 		dev_vdbg(dev, "Marking %s dirty due to %s\n",
 			 w->name, reason);
-		list_add_tail(&w->dirty, &w->dapm->card->dapm_dirty);
+		list_add_tail(&w->dapm_dirty_list, &w->dapm->card->dapm_dirty_list_head)=
;
 	}
 }
=20
@@ -2292,7 +2292,7 @@ static int dapm_power_widgets(struct snd_soc_card *ca=
rd, int event,
 	 * that new widgets may be added to the dirty list while we
 	 * iterate.
 	 */
-	list_for_each_entry(w, &card->dapm_dirty, dirty) {
+	list_for_each_entry(w, &card->dapm_dirty_list_head, dapm_dirty_list) {
 		dapm_power_one_widget(w, &up_list, &down_list);
 	}
=20
@@ -2303,7 +2303,7 @@ static int dapm_power_widgets(struct snd_soc_card *ca=
rd, int event,
 			/* These widgets always need to be powered */
 			break;
 		default:
-			list_del_init(&w->dirty);
+			list_del_init(&w->dapm_dirty_list);
 			break;
 		}
=20
@@ -2877,7 +2877,7 @@ void snd_soc_dapm_free_widget(struct snd_soc_dapm_wid=
get *w)
 		return;
=20
 	list_del(&w->widget_list);
-	list_del(&w->dirty);
+	list_del(&w->dapm_dirty_list);
 	/*
 	 * remove source and sink paths associated to this widget.
 	 * While removing the path, remove reference to it from both
@@ -3907,7 +3907,7 @@ snd_soc_dapm_new_control_unlocked(struct snd_soc_dapm=
_context *dapm,
=20
 	w->dapm =3D dapm;
 	INIT_LIST_HEAD(&w->widget_list);
-	INIT_LIST_HEAD(&w->dirty);
+	INIT_LIST_HEAD(&w->dapm_dirty_list);
 	/* see for_each_card_widgets */
 	list_add_tail(&w->widget_list, &dapm->card->widget_list_head);
=20
--=20
2.53.0

