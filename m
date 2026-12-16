Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394861;
	b=mf/eX/f6Rn0qv4E7p+QqXQryoDG0o7Y1S9Vep5HCcjWqVoIfXj6KwfpDDv1bLsjs27p2
	 cBbj/3pxJPtzyLLi4kasIjwwcSQkQ4H9n/G00DGfudZBd7kVxED75hAdAWwRG4vwLz3vW
	 LfqT9a78YD8f9xagzX08iWQtxSaF0RHmf5AViI1TRKS10D7UL4duUNqf65wxWJu2Qk7uI
	 fqtREibMJuDwV5J506m9hsKc4FGUbzmFgkxOG6RaqyuUMLHsBAyjn9LtXP1tJYwmWOfVM
	 sgVQL6Ll+Jfzla0WDhaqjtx0XNNZFLCZj6VvKgzXHQca1GyeksUHGkUMLeznQfYQkkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394861;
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
	bh=TfYfNfSMDaRvgH81bQVGvxbe7wpSmFnaX9p9p0NFJlc=;
	b=VkOxd70kK2ga9noabrX+XADZ4PTaPhsHTDPzZsY6rPF42IOozfXXm+sFS3znS9nhUdpn
	 oGfIsOOvldIPMUjh9slp1LhaRJ8MMnS9JUkmLzh2oqPB5OqxvqDGArt3REb9TWD1fwsb2
	 4MujCJicHD01TE1TZB0W8iOY2/Gbdbq4HzRqbegdBHKz0iMkYe+3OdGPZjoxLOsjZsN2S
	 ZKXvDgnddsoYYwqCK0wO/R2L7I5xbYN+s/38QlC7n/JWTk5/Sv3QeyzWpLF90nym/RLrq
	 JDObe1OAU6VhKw64sVkoCd5r4XQ8XZOLVh5glGdqA348/jTPAjHJXjOjx7nsrMmKdRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Y6CdX7gs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.2
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011002.outbound.protection.outlook.com [40.107.74.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58852606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58852606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Y6CdX7gs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hTR+opoJDmVTnIgaKzB2DocBKtyCE1elkFzYLj56B+9yB1qbuB9H5YX1qvv34TroY4PT0WoniXZosgoVeypyjC7GT/5qGZXXOG9swTIPgObvDM6vjSJDekKOufdcNQ+tlIdXSkkQiI08CY8U5HdFS/VpyEYHjtvm3IRaHXJEF74Kf3vurrRYqjvAPxLjLGGdS7cZY4bRfpxI9MH0IBBMtWIii0FkKxUquTlEDwT0t8aV4PDarW+nussAlJfMvzEU+DqpG9b9MkQzmCirJnW5qB5L1vainih4vaufTslg2ABTAth+7rz/Y7am+wgFNE4elWsTBZ2w9UkghDLNe72Byg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TfYfNfSMDaRvgH81bQVGvxbe7wpSmFnaX9p9p0NFJlc=;
 b=SlqnQfLguVB01qbtrBcbsqwhYYj5/cidirvT8Rh5ewzTVV/T0KL7E5gWzMSItjYWyykNuJQQeaq2+pKfP7kjPxeWDzYSpokajuGtX3GdxS3HAsutOviLG0Qf/k9Zt6+Vlu6oU3TeblImq3QojXZOyitQ6cyg53G6cQdAooIsjqAxDQWcWlWWQoYUj27MJOG2CLG5uKAbuCniYCUxT+m1cfZZqlZCxXSk7iPKV0QKRSMXznvkPXvxdl2SUTKo1k7qusBKcKOEVFzYDX0ikeaRv1kTkpS629rIHdz1KkT1LL1UF18zul6QuKKafZfqD4YBYKUp7bRDwJJOnEaRxpitWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TfYfNfSMDaRvgH81bQVGvxbe7wpSmFnaX9p9p0NFJlc=;
 b=Y6CdX7gs+8V8+WRA8tDPwvaeNA3iExDBqPFTxDB8CijTfB8s+Dl2bzZd5gTeqWR8T8By59nbShf9XXLyWevtcM94Nwd78dHmV6QiBEekp5GvdsQ5nYSASLwG1T6NCmpdUwDMJ/9LsSENOLZ1oLDpHSdGCxhPPIrQN0aMJcx2Db0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:59 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:59 +0000
Message-ID: <87jyl9zwic.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 08/26] ASoC: soc-card: add snd_soc_card_to_debugfs_root()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:59 +0000
X-ClientProxiedBy: TY6P286CA0002.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::16) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB16862:EE_
X-MS-Office365-Filtering-Correlation-Id: 129bcc31-ce16-464f-358f-08df5b2bfcfd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	p+vNo5Z25/h3Vd40Dzfmn5bnDMH8wkvq3jDZGBcV1+UduKXHqlLKT79VsIT9GC3gPbeGjK7A/xx3Fr70S7/YeXKj1QaANPbZpD3t+A8qsmsX84KNZ27sbvbUdwsuOyJvqba5W6Jp17YCe/ty0HU3Pnm7LT3TJ2j7qbP5BfR2VRogCzCjVBLdH/9seG5y+ubqozdOFaeJU1idagfi/cRlaPR6Fg/QEy1hp89j9LIQnEvDPQjmpBhmiT8BGElsKfZRToZXTy7Wq4KrUt0al+t7XyiefZEFW+nYwS7TH3kYQQ2XSSIUHVMiZr5/4KXOMMQ/+ph02OX8+QQRcqmM10byxqhMI0wH+sg+VFXaS4No+/A2vu/RdePI8L+/OKHb2HD/C1myal4aWEg+VOE+e6aFPIXudlJSriQSaEW8d1Bpm54OJVJsSphYWb3s5b5SdbQIt47fHUt00t0zg7QZwT667jscDjnfAwo9t/t35rCXUKyUqCu1TwnlAyj4qtaDy2YXcD/PUD2ktmwUGlFFPod0t18pTKrB5HSHJpC6qRVOM9I3EANTwiai25IQikgNJS48zDvSrqbF06Zq++lErtyBxgx4XKSziETU2dC/6NQr/qrw07nlZ+Q6PcsYqlAbYzpB5eHJdWYX/vB7jh3u0EHU6amwpl5R2vXPrI6R6O7/1ovWPmfef5o0cc2YsU+k4p8xMU0bkZ8y2f3B6nbIlsftTQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MnguLjs1rz59PhY9uufur602DjNi45vGKR2NXRtf1bkpu41oKsNFSVSORVru?=
 =?us-ascii?Q?UL7qObtVo76EaYTzVS0oUdwvS7BDlBdHqeQcvoX/mzWCKsRFp8B5F5FMunCP?=
 =?us-ascii?Q?gB5AuizlpLmf+43QVqqi9ByDyMfoGJmNqSPCm1QEOntGbH8WkYujEPWy0FZA?=
 =?us-ascii?Q?9JFKgIHQrejFGUMczgpvgh0k9cjmq6J87MQ8lH314GeTmfmZTCbRWWSnb6Io?=
 =?us-ascii?Q?vJeo3imkknDttC53kfauWlai1YRfOBA7U6XuUXvzd3s/Gg853zMr3npBAWrn?=
 =?us-ascii?Q?JKw/r8ce6XbLKyZO7tkqIAXktQyPVYm6uI380XFOZwETnG2F3LIKptoKl5Oq?=
 =?us-ascii?Q?LrdlaNTiHjslj5cqy3P7V1YWPOyelZj1iqyj99T/so24Mccl4qS83JsdT4xT?=
 =?us-ascii?Q?mMeMxO0Q54/4Va9JMgY71U9dT7Lp9kZGu+wFnF7vTn47FSpV7IYdYv2O7Esy?=
 =?us-ascii?Q?11uOZ/4kLi297VyjgQdI+uXfpBJ2lBkM+8wiwSK/kMtoUvDMxlkVZtak5yuW?=
 =?us-ascii?Q?zTAdydolBL73fMHDZ686EhWOB3sGfnHg4CA/cyiBDXmtl+IuHbgIayJi2zZO?=
 =?us-ascii?Q?akY4HgUzs2JSokSryx9WpvPx6zxRgO3cs8KyHNrbRHseYEWDVKcWviyznXh8?=
 =?us-ascii?Q?AqV3GY3Z0nPmxnb/zOEwzhcW4Z73NLoB1dw0ks2kxrLBR16oNd4BbaWH2gIF?=
 =?us-ascii?Q?7aqa9SC0c+y+v6wfADWuy8XNn/qSBDGzXi27YWJ1QhgDVXgibKn8cbo08Z9T?=
 =?us-ascii?Q?p6n6rAaRTXU8vSs5JLev4U6LlYHwHIWH6x3vGcf3W0q/EwPL6/IBXTtf0rw3?=
 =?us-ascii?Q?zGCxGFfnegeHoYteJeOUo9YuRUzBh0zm7l/cwwvdsM88Jq4ATiqbLFlNU+zX?=
 =?us-ascii?Q?8s5+UPBncAju9VnYzYcI7JHZsRA+1q65IIuZZM5xpqvBPyaUPNkcxntOK3Dj?=
 =?us-ascii?Q?3wbmxV4EtoQ2zTgCip+JhWuNCkSkcToqgSbqQkpJX5JzGWKm1/yAHRZQXxAs?=
 =?us-ascii?Q?9AhkkZpFe5Ht41TFdQ23dR1RkFLWDEpqe6iqtMD+uq1kW23htGtVeOLEDni5?=
 =?us-ascii?Q?JCvvyE0U+aBRewkW23TV1F0wl+AAsm1vo1PaKv5UGp1ahIKPajY9MkKlWq+y?=
 =?us-ascii?Q?T0BgizV0pAnmA35dwF8OKpzd+uOXKEZZk/SYqriXBxHHEgDyp0t8VGY5uJaI?=
 =?us-ascii?Q?sfx10ffydsKz8Q5+ToaBuinEPYEFvSNvwN3ObryiN5zF/7stCTITtgp0rD7H?=
 =?us-ascii?Q?oC81Opv68br2pARWKTO89oMQUlwzwHuArSPNrF9xd/RqzsRO+upeCukGewa5?=
 =?us-ascii?Q?XhQdea5JmuUBNWHUorO3pkEktuCvnrYDvzMYSxX0R3E6/c5iokQzK30BbQYs?=
 =?us-ascii?Q?oQRKqjkbXoeoG5y9i+m1PXI2fpqHzNlmmBNL4VbiZ8hLIP2MOPX/VT0DzvKS?=
 =?us-ascii?Q?fqSNgdjezJ9Rr3PbJjgHGQxNHAiEU+rZ+HYmfvr+VWAjkSUCyKmQjjpjyQD8?=
 =?us-ascii?Q?unVr+zT0XLruERalZSlbU5MnafFSk3mXGlrXGgABQqawImtvf04CSF8NV/Ga?=
 =?us-ascii?Q?YMwWVM/c807wopzRdalObuccvgDkDnd4iqeqKIXJX/bSYZJQ6bCQrEtDxwrK?=
 =?us-ascii?Q?Dr8vL7GHmUKXkbGLaAhOWmkGSurKyUSvBe+bFO+DB7yN7xXVLfi7144ejCuB?=
 =?us-ascii?Q?NwG2nOak2ZEJi7miCXdEQAc/rZs/bl9amhSO3bsga/qJPvd3BCnEt5coDyKW?=
 =?us-ascii?Q?aE2Psbrp+9JyXVVkGvjgKoWagI6Op8zHC/Bbfw+Mro0CVF2g58l6?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 129bcc31-ce16-464f-358f-08df5b2bfcfd
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:59.6796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 15i5h82gijemtlE6KInKbFyzJltlHUeXBCXn62oMUWzEbUTYepnksFukFnERYnPzTS8AmoogAYGuiXKzunyaEQW1bMkQoFdeEag8F/rtlaOLOHDlb4aWFhlS7A6fSrYE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds snd_soc_card_to_debugfs_root()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c     | 5 +++++
 sound/soc/soc-internal.h | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 0153545d4165a..a3ee297e2927d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -86,6 +86,11 @@ int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runti
 }
 
 #ifdef CONFIG_DEBUG_FS
+struct dentry *snd_soc_card_to_debugfs_root(struct snd_soc_card *card)
+{
+	return card->debugfs_card_root;
+}
+
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
 	card->debugfs_card_root = debugfs_create_dir(card->name,
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 0e1785d8d3eb8..8a0428c5fe1d5 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -46,6 +46,9 @@ int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runti
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_card_deferred_resume(struct snd_soc_card *card);
 #endif
+#ifdef CONFIG_DEBUG_FS
+struct dentry *snd_soc_card_to_debugfs_root(struct snd_soc_card *card);
+#endif
 
 /*
  * In soc-ops
-- 
2.53.0

