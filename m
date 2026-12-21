Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813248;
	b=0CeaP9Lnp+Qe1LGIsKtXA1NtqyLlsHsQ/sZtoBY5Nauq6dkuQxdSoktPUmRx79E+8R42
	 DV7WgGzdT7Fqf1LcYRRF4rV48H31v6ReRQHPZOMci44L7TAnLNIjcu76zwc0nhOrZpDH6
	 cC7r8dUOGTNuHzlUr1weUWAb9C0BAYx3ZZHWJUeiYFKS2rB7vEWTE6m/RmJ0b+YILK5xs
	 pXnn3gjj1sWmAc6t4PqiMdh1rQGguNTvzCV1aWd7TfXVO+f+gtC62/zeFe+Kh/AwGLoPf
	 X2ugqCRoKfeSqqDExmm7AirwcOf//wD6RZRg1X3eNv3HVHdUNB6YDg0Hh1k18D/03QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813248;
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
	bh=jEiBXGhPQCyfOC+ka8v0nLC8urbNksSLqsgxUxmlIlo=;
	b=ios4myUzoq2GUC6HMeGGGnUypMCDg80SW5SfpJ9DT32fhA3WYflBOmkjcuXQvL+C8J+V
	 DZ5trXR83zBIFvrKXxnRvIuNaJ6FpQejEjFd0n0vLDUHlhQpJwb8/qmfXNU6nPGV8glb4
	 Q2DfQcLwLdwCKoAAuXg51QKrZuebk8suH1Sr4KWKISvA7MjeSyuZEGzJvzPbZmjD9hmOF
	 52J+TFhBI3L6l8HhPhVHUq1HEcAPE9rkmYCln4gROiKJa8CXal8oWsPCry/TXiQQ2PQC0
	 tjahHBPkxzjC/Suizku2HnH5TP4oLdN0G3tCwQy91CxB5nrEF6z8PudLOfD/6Y/7Mcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fygns1r8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010044.outbound.protection.outlook.com [52.101.229.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9828A606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9828A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fygns1r8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XiYx18l/+3j1oGGpCIZ+IHt7y7JhrpEddH1oT+tFvYWAhbUmCvNuJml+oyEsirLN2UzrerhSs9O0+FPpNv9ibqwlkWH9yfxcR4WI7tLxd+tEp6BUS/yoNPW1fua/kZDqcNVaIO/se7UlSd22tY/52QU+thjENQ6RDF+1IkeH09buUka/bmpjP5+I8iVHiay51wYlM/W2kxPoFnhA1GEjUJg9wWJFwuwB7mxPMR5i65r+LjY7AjpxURaAB/vDLSc/ESewAy/eHZO08ZAaXhoZ3SbCHA7C6iQ/Y/qh9AHzadof8YbC4fhB6QnVzQR7nqd+4NBOEfxpdKV2H9cCOn1yyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jEiBXGhPQCyfOC+ka8v0nLC8urbNksSLqsgxUxmlIlo=;
 b=R2KgLcl2b8vajqmQF92b7pLZnDgMzZ5o8wZW+pDdhhI0+OjOj58p4t7msSRYGFG09yWMq1tf7tfhPuu7QjcMgoQRVnxxF7bHTHRpD/NzgDWwS6sKxx8cjoGCAhve/Of80vnBzdSwhYWLeIU+/D08jBAlPxUnnG7xUxmq4yTGKTVA/Ooc3cUkr44qUgcaxsuqJYKR+KY61JMjzdjIEBMYVwqIpCe3YloAdsySWMwpaFbPYzSYUWe/YEOhwMbUFF8tPFzGoLDgeXWkkS/6EMINWcGsNykbr8hzR3UaXhFVbwE7fatW/faS0g9/R/Zrj+etadaWVH4TYJyg7TrhZQTktQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jEiBXGhPQCyfOC+ka8v0nLC8urbNksSLqsgxUxmlIlo=;
 b=fygns1r8qlJvbTrcjuWQsTxyro4afqeVaI3xeHTQ2E4T3LdZ2TbYI8L0dzAQHAGR4eFwH7t8uDmWIrBM4+kBeGeY7rTYoNBWIJ3cBV5D617CCPzFZZ77gxyzPVkNGtAhwUqRhiwPEsHxB1o5h4QqIA2aMr6mkyTRz4e+E3tr97c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:05 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:05 +0000
Message-ID: <87v74nbhfm.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 03/26] ASoC: soc-card: add snd_soc_card_deferred_resume()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:34:05 +0000
X-ClientProxiedBy: TYCP301CA0003.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYWPR01MB9678:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d6b3349-c584-4dc8-7f2b-08df5efa1e6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VGPPrGjsPFkJokPrbPFvhKAV6zTqnA4VM2y7hlltvUn2jd4hVEbrci7Aa0VPs5rHMH0xxT9ZBTas/gq+DY9Tkl5sk+EhxbZk8IhIWy8T7UgXhxsvLq1tFuU/ElIrdGfNWSHkW70+mExGWNU1AAjd0zQ3PAgBlmwd+Gotm0IUCFfMkULJa1tMPTNteQ92WsPOPHv3EXCpMSoFq6nWDEYy/MEJPquRCRXVWVF4dHNfv1H+i7t7eehvC0QJyWC2a3sZuJNJpV8ssekDmxgohF07qTb3Ecr5oSRNj7mLJ59dTV7RJtbqZv87JljXA8PDyW+8Lkyux9Yg32dN/c9E4DJSkJ7lcyL+Enk67F6FDy7dq8jd4KdxXIqpuElOzcqr/UOeaXpeeWp6fuIHS2wcTKsB3luH4dG9DcceF8tum0NuRyZV9BwJ4rU4R8yVz8I8KZbDru2fiPuInbOMdPak8e7RO/Ns4EdvvqYgPSnIKLn525FelMEBCktoNColYNlP0Ju5xtM8Ut5zJ1icWOE324InhdjXbjiKr/inFE6wXB8Q26spb0zKYuoH6F/vz3hzXMV0fFa3wZseikrm7qp7q6Vo0F0dmRrhMqZSXaopEbZ0KWt6JdUjsj6rbRScGhqfelmHSkvE0fJ1QdIVSBpylXaK4Vbecdw++GZhkvmAXjoNhavw0nSBB1PnYaaWtA5GvkztesKEUu61K0qmbG3W4e9iaKMHCa8/SXd7/cxRXf11+7o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?KYHERcqgYjO6D62WTCnp8HH7ifLZd6nSdgqa/+NIkms1NcJ/O93/O+i8B/?=
 =?iso-8859-2?Q?jjWtZBshEM7Z/w7Cb1rhoYyqEpcMRXj6A2CVtpR0ejYPLj5ddUa3OZ67+k?=
 =?iso-8859-2?Q?WhL91stL/bcJS5gsJ+s1EVD3r+bT+aCf7unP+KmwpExKFyr50yCFNvgr20?=
 =?iso-8859-2?Q?hzOHOnCa0thzddk3qdmWdEmrSt8wmm0BjPm0A1Kp4BlYGeq8erDzkkdtbn?=
 =?iso-8859-2?Q?7QSsiq9S9vFfb0EAlJhGmKvrsZu7owe62zxw9zHVzI2aJEbRmXP6Ptnt34?=
 =?iso-8859-2?Q?+ldw/VGptcjk34WWlLvW+9Bch4k00WFzftaFJhKecARKftnRudxzsp3uv9?=
 =?iso-8859-2?Q?/wk4tEi5RCeltsiFp7FbQC1J2d0Rf3964BrNj9DNesSvxZkwBLCzvz3O3u?=
 =?iso-8859-2?Q?IcmgHy1yr16hGq/HDaYoXL4zq/2bGrTvJYIZ66Yggv13dO0/muzPUbY7ea?=
 =?iso-8859-2?Q?+jWPOim/zuxhf8IDI4x0xqLFbAl2ijcnxlrNvmcDOdW5X+5cKxXzwHgewS?=
 =?iso-8859-2?Q?vN8AWZMTvT2Fh4hgnXlxHykgCbw26SG82dRQdkoaXxHNAPRkHkJx8Ic+go?=
 =?iso-8859-2?Q?DQyq807PJNIx+S3QkhPDpaSn68p5ifDeoFp55TojqQu4gXBoDA35y9QMqg?=
 =?iso-8859-2?Q?5Jmb5SxrJVjSUoEmtIWRnYnHU/eWcCWTFUbErHC/1kdOEIJcMBFgjR4xd+?=
 =?iso-8859-2?Q?zAU3cP5v2BKrikqcS+b64j9ZrR3SF8HBnta7m1EAq+nq2fBIXib9NhQkHS?=
 =?iso-8859-2?Q?G32RW6vRrSXynpG4UrhAJtGA1wkcIJaJXVza1K2UW9t4hW9cSYjo0G/c+p?=
 =?iso-8859-2?Q?eq1cLtiVf+ARTzLC1JNCZ7lBCBbCoRkHWZXV3jJLueIdlin2ggJdALbHL0?=
 =?iso-8859-2?Q?kCqdi13LzGpisbj4FTaTuLYsKGQLkU4JRUOoVkIAPw3346EbQDeOVTVpwE?=
 =?iso-8859-2?Q?s2/BUdMMCfZLkCf+nIUmTgyEnQsjwv6yosu+wtJ5cCvo+9iER/8DfFdF/r?=
 =?iso-8859-2?Q?Epsp0h631g9oV9L05x1rzAQuArMlXn9XEO1gzJfW+xoiWVzNzHJmt+Pvh+?=
 =?iso-8859-2?Q?/EZ21jtY50gfIt68OFgzhd8xphp4t2WYpyKrPN/t6v6gxEBI6zneIo1HL0?=
 =?iso-8859-2?Q?bRQCIBimAkEO9DL0/xz1DtnjZgkdtG+XmEGvTJtJcpCx5F2ufTwfbnTMPj?=
 =?iso-8859-2?Q?bFyWOYJZtcG4PPWdIDiFvI98I8jGJssgapHVCd5nm0F2WICchnF7bnayHJ?=
 =?iso-8859-2?Q?dnzklx6wDCZZSMVtZD/YWe5zFTBG6PL/m7DCvX+ammjSPVyYj6GJpvmfvQ?=
 =?iso-8859-2?Q?/KdDS3Ek7lh1fcBO/QBdHmpufRMm3dykm/Ep4rmv8THKA5OOZBJEfxFvDe?=
 =?iso-8859-2?Q?F7b8gF+PpWHx59x/nDQdbquc8TAlGZDwzigT2KFqvb0iATf6J41kxEVWgx?=
 =?iso-8859-2?Q?Dc3yG+ZGrfvxmw2pdZEZMwu68JTocLKC5JS5BH1YEzdOE8hvi58/E/yfYO?=
 =?iso-8859-2?Q?stQVejgSgg/IKA0kjrZKMS4XAnP1fNdatvIY3Wqgpf/kTCs8BURtDJK/4n?=
 =?iso-8859-2?Q?8rzsVLvJT15u+06VdxfQunCOyVUIKoRuK3GJwANHkBmJ2Bu8RoMF/ci5kD?=
 =?iso-8859-2?Q?xps/Dfeyh+kaJUHyV9p/8ghxFJ4+kbMqK+uag+HT3LAG1nvNZSJ1OKkPR/?=
 =?iso-8859-2?Q?PfcU4fVU667M0Law4HYRewb2nz8NIkRe7vj/L6NgXBi2dul/QtE7X/alvY?=
 =?iso-8859-2?Q?WXknaWB6NoOmmMYtYwyykYqU+ZYcFYG+j13yzXTKpW1IXJ3U6p/hrHEZAq?=
 =?iso-8859-2?Q?EmgYiGChoPUPKARDaLUYz8ayvahhCTBYhJCn/YocRU2TDTc1j5Di?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d6b3349-c584-4dc8-7f2b-08df5efa1e6d
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:05.5904
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H5/9DSSCnledjdV++oebRrDevN01iBR6VfqtCMpr9YGb4kkPeQ5kmivub+dmeuvXxPAG08cPOd7YCVe+EfreeMyD6FJKMaICp1ML3zR0zXxxwEvdq8lUFOkg46tgFcQC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds snd_soc_card_deferred_resume()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 sound/soc/soc-card.c     | 6 ++++++
 sound/soc/soc-core.c     | 2 +-
 sound/soc/soc-internal.h | 3 +++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index b7dd669151459..c42fe8cc5af95 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -130,6 +130,12 @@ static void snd_soc_card_resume_init(struct snd_soc_ca=
rd *card)
 	/* deferred resume work */
 	INIT_WORK(&card->deferred_resume_work, snd_soc_card_resume_deferred);
 }
+
+int snd_soc_card_deferred_resume(struct snd_soc_card *card)
+{
+	return schedule_work(&card->deferred_resume_work);
+}
+
 #else
 static inline void snd_soc_card_resume_init(struct snd_soc_card *card) { }
 #endif /* CONFIG_PM_SLEEP */
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3f1330e9749ac..45f9585812c40 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -557,7 +557,7 @@ int snd_soc_resume(struct device *dev)
 			pinctrl_pm_select_default_state(component->dev);
=20
 	dev_dbg(dev, "ASoC: Scheduling resume work\n");
-	if (!schedule_work(&card->deferred_resume_work))
+	if (!snd_soc_card_deferred_resume(card))
 		dev_err(dev, "ASoC: resume work item may be lost\n");
=20
 	return 0;
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 57d2e900d008c..4d25a7ea74c2d 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -42,6 +42,9 @@ void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *ca=
rd);
 void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
 void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);
+#ifdef CONFIG_PM_SLEEP
+int snd_soc_card_deferred_resume(struct snd_soc_card *card);
+#endif
=20
 /*
  * In soc-ops
--=20
2.53.0

