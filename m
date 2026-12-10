Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880745;
	b=5VqXQumeSkHMNV8FbnN4QR/7AejDWZUmSGJgXhvWhhtkw5Nwi2ozGz0p+lDcleOeniJQ
	 2YaqUlULNg0fIL1bg+nRoFxellByBHErG0MH7ZdQR3QNFtBGKPEX8eiSrQbtlzXn0PHD+
	 dkkIBhn8PRQ2zM2oScl72mn80JkzNyahlJEMfT3eEA9RW7rjHBlwjhfB2r/nJwHtg4izN
	 kWAUw8fhqM2eLYmXp6zv8z11HUMEoAbtZhpGLKud81P4yflScEUm91DvqmVtUb4CnJK8R
	 efsZ5VyZuCOJBfy7qB1qH7BzDcSgDYSK0W7qveq4qeYKc/qEqxwkI05ey4/Khrukqxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880745;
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
	b=MF6RaRvYhAurDwqkEJVHMSQ2jElomtjYphPpSotyFnb4qQbGWcgSXs4LbYPhhdaMG0T0
	 SoNMA6Tlru2SXGoACDWLZnTFocyZajnfdsVvFHyUNHAtbFknAcIe+Mrm2/zC/teV3a1Hf
	 fKxa6TDRaJrLCVN09uWYPEfjG/PXW5jrhJIgZ9WqYHHfLk9dJeWVBXzbgg7ylgLSMyyGk
	 f+PAwmjwFk446fRwKXUqET9OSlmpMQxp3YcLvrrRQvu+Ep7VPGL+6KcDGuvUKWvexHRB0
	 RMWSUVMmSwLj5jGqVkCpURZ2i0VCytB47Kx7eNn3YMrnS+xppCp0WA0nlnU02opaE2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=l9GAX4bF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.34
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010034.outbound.protection.outlook.com [52.101.229.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C430606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C430606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=l9GAX4bF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UV/ib1euLMZChyjhFN3tbtZfEuu3jYCETtUEo0/1YRdz05G1/aTSS3TVRRgr5yoGTwi5o0SLWnY23wf7KE5POoEQwMscUY+V8ZCsCqcSWyL2AsGuprCp6GTdXVr+bOCcACY5tQIChOZtOW5d2PlOzrgjXAau2n/UWriVybA51J+uZSSlH8m7EVT17e2w6SIQqqdUOK5UWYkGOoKrgrHpGi+4sWjnLoeMKcyD9YhK4PrwlHPi6KFL2lUKDFGPQYSjuTByWcPrzCwtQO0p1YPqia4U3HQWnDrQz6WTfzEaUdHALD3562Su+hsR1VCMicyAF7oYtCQGYaJmeg6qocIp3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sVFOr5XfTxBAF3CQFOr+6tcQS3+Af95/LatLRIwyLPI=;
 b=Z5FmoP+8IVkZ9kzXFrYDnhS7ENw8hpYfYNxQdIBm1MOmgW2xzlKC3ZNnIc0HzM82jtgmCGK1iC39uLWfMhoUd2gqRapTas8EVZwQNryJ7x0ZDdGrZpSuk1bKAxmmt2yTK+Wqqnn0m6vAThTaukAxxVMbsD4PgPboj6R+mDRp8wZfi60+jF5/eyPpshFGpiP0OYhBxPqZvz9sj1OpwsGLEp8Zjiw3MCGq442qpfCjEyTmIzxtX1xfwEC+Yt+oh1NW3VEPsrnahy2BRpi+ijPTC/tOxgWYstn1SlnQIbc4jDhzC8RFEgvVLSrIS/EVW5jjii6dkvN0X99uDbi0op8Hdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sVFOr5XfTxBAF3CQFOr+6tcQS3+Af95/LatLRIwyLPI=;
 b=l9GAX4bFX35A9o53WsrmZ0EUl3AHeMFAq8Knkr4/n0o0NZtym52OV7OsuinZwct+/rY5hHrrKhykOppPAzpPRlSHHyh6dSxIO8g8SlgBxEyZ0ob6w2kUPavmHC3kORnww4MEYJTpZTeWfdRC7KMH0zfwKVYmBcKqo9/AlnnsxlM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB11743.jpnprd01.prod.outlook.com
 (2603:1096:604:23d::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 05:32:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:23 +0000
Message-ID: <87se054s60.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 03/23] ASoC: soc-card: move snd_soc_card_mutex_xxx() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:23 +0000
X-ClientProxiedBy: TYCP286CA0196.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::7) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB11743:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d1c5d9c-3038-42c3-57b7-08df567ef7ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|261021121427099003|261021123027099003|261009223027099003|38350700014|56012099006|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	5vPyyg2x6ULcZjhziJfkwsaUJipqTzeSJRMVnWL6pXnB/c2olYXxy0Y1UCiqHa3d1GYG0LAcHXvDpk5SWjF5hmdkSg/ffawIlp+w7YZ/r6OFU8e2cN3YOWAYzNx6IC7M10OIhVIoKFoQ0IidgkwNLc00l0ACi5XKCBj0XJFxMWA2cL5XtOYKZo/IvNK+s3Pg6/7qmiENvJcj8gsWOqpt/pMkQrzBtSTSEjPGMV1Z9GtvrVt+NlLgn6uAxuLvDz3gOm5fV8PjJI7yaORMwribOYKD2ghKoeGrZ4nEQbggUsTGZmAnMo9Bw6Q+RYHmElvy1CsnuROu35jOqbwQNhiqObnt+UqLwBiotnrX2qXvoeiGpeZcYQHLIySo7c8ubBvonmmbldtItMIzHFkS2jfauhkeId3FDBNdVrMcDWa9OBWXpKvWuKscMmFRDGeEkJy3ZF2+lBe6TCh1k8ndogYx0j2W6OCgIW7pylPfCekau+RJMU0/I+tGEwDGvlFxx19euZNgBI3lDAmt4xr0Y2GKaGcPYe6oXvJcrUI35SpYkG4R1cLfMPLBZtEJov63+i0aUeH/mFIDYVR8Kz1xLfm2IslvzCxTO3T0wTItg+xFdTW1dIWdX/8qGbuGk+/A9gBoMg1CtsQLLLxlVCzgXbs0fHeWMB1UC4itRnty9BmOxTA2F9+pRJ0M/9+RGuNB+TAtqc47/zzxYKzxMBhrq1h0cMpsNLTA1m4MXAZzwLLHTOg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(261021121427099003)(261021123027099003)(261009223027099003)(38350700014)(56012099006)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VcI+4RXYSQfc3yEshB7I1YXOumorQbrkB864DGd4uDJKJW0/fbsGpJ10quw5?=
 =?us-ascii?Q?XROB8ZTd+cGOi3F210rVSsSAUYZhckQKUJAMS3uiczABkTlLT2jwVssewvqd?=
 =?us-ascii?Q?QMVPtx5YxMfhEVkaS0DqAKk9BgOwVB2ch3hRy+4nM2drFo4OTNo+wPqlVkhM?=
 =?us-ascii?Q?uCC8nU2QSE9ZQ2Rdn11lKAW9vmtdC9q7eCZv9ucQGQ7sdY97QXoAyvZrQfmY?=
 =?us-ascii?Q?WVlnDMOyTztHuF07Jt/sVPENcg9tIAg6+WGUOHPEivo5HrUdeoY5IK+br6gw?=
 =?us-ascii?Q?iD3acHXFWJp+WcnlRcL5SCAcvlk7lffaj3Y/PDZ5Ln5r8lRI1c3xcHrtmyGN?=
 =?us-ascii?Q?iHl6ySFzsOCASODsxqOtQn6xls/kYwvyBdB0nKf3bPRv4EUWwPCqi3apg5yu?=
 =?us-ascii?Q?k8Wwy1LgB3HhtmT+IIW2AE5lrxljjhCA8TRWqYeuc1LW6ep3zuKHNNiYtzCX?=
 =?us-ascii?Q?NTNNBH+6gMsCac/o7CACmAiRWQ4Q3ctlN1RG/VV+vaDgTGuQNSE3HhLghKqD?=
 =?us-ascii?Q?g0J+OtScmxYAq6C0a0/GutBkCXtNN2EPo5fX9TEL2BCdsaBhjfZz9WbSKFnO?=
 =?us-ascii?Q?FpTbHLYJqZUTmtJDI+yroY0KwKev27ffPX55ZTSGgbeiBKu3VllS4kdszob6?=
 =?us-ascii?Q?tXRIpawVsbRfEwhip88rFTm38rH8MNmpiKYtsj0R6h90cl7ZrZsA1elFR1Z7?=
 =?us-ascii?Q?s8Iyw03iSLKAV8cyEOvTbBWIbCW9OI5i6INrS+5TS1Jl1Bi9qIWfIAzOu26v?=
 =?us-ascii?Q?qhC1Mwv4tAN7DdG20hYxcLAFYBYBZCoj23P9SC5Qrs98vGd/tDBratXH6Siq?=
 =?us-ascii?Q?nl3HIr6QcMZ0w2UZVgf/wMrgE32qmuDdJGC82pfUX7MqMspp6JVyaoo1dwmq?=
 =?us-ascii?Q?FsnMO082cZ40YLVPjXlyWKBDFb+A3poKkyav/KfrD41B6NWL5/cFmCCKLFwL?=
 =?us-ascii?Q?kB+tk7sU4yBziQbrHL0aOvO1pZK9kK137g/jTAD0ffEsTGfYMOcNmbq6Audd?=
 =?us-ascii?Q?6bd2Kqm/u8z2yqThzFMclvnkq5OLVZIUeJKVtJ8tIWzjIvQl3HrISnCSAoCz?=
 =?us-ascii?Q?yx+pE2h+ChB60zb8LMsZfVEN+wC+ntcy8CzoxE9iLeImGOlw+u6sj+yuAY/O?=
 =?us-ascii?Q?7VV0uMbFzNIopLiIKj0XtJvblKZI+CyVUZZ7tD/4h47YdJJlJjSqUvNbnliC?=
 =?us-ascii?Q?qWMnsUXUuLAfwStLjAj8filqVPM+KvKHXGPFEyDtOfNZOSMFMlOr+XxqzQQg?=
 =?us-ascii?Q?CgBGMupzjnvpx2ZPpLqCMqqHdkwRi6BdmTFQgkx5OMxZ1OpiWAKVdcXhBsjx?=
 =?us-ascii?Q?QjLqWxZagCpHI8J95JxkmgpU5EMWJeXq4ejDtpwD9Wda0H8mj73cp7HayY+X?=
 =?us-ascii?Q?GYLcI/6maOPCMXVwhJtsqQ8jgQG6bzWEkg8ehRTgu3/5LO18LAAajR+odP+F?=
 =?us-ascii?Q?JdlcjcJ6na8afJn0pCcY4fDK3CV3Iq0nGtzT0TLjszNFaMTzpIxef+RaYN2G?=
 =?us-ascii?Q?fpE/SN3OxeaZBjEkFshmLLiVPuPw8vrpEeSqBBmW0To+Qoicel9zKIAFd+dn?=
 =?us-ascii?Q?4qpkqa3yoRf8JDNiVfkgJCX7VirIdTv3U3OCvSVeH83wzPNOt98EpCN5W/Jl?=
 =?us-ascii?Q?f9MVBqDXL6Bvihb1eVnyE+LhexcxTyAVEkMu5ZU5WW1Te2WvRAZbsDj7UEek?=
 =?us-ascii?Q?YxY+SYNSAaRR4U7ZBdJPrEyzEqPnXcXYCVn6593BgNqJuZ18Bm+tPsd4HQdb?=
 =?us-ascii?Q?revaPOQ04+WeFm5PZlOL+YW4qXRU1RXxd8dfLtnkK7iKNGe9u1wW?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d1c5d9c-3038-42c3-57b7-08df567ef7ee
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:23.5990
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zLgz9d0jJUkuQMI18NYzWjQqPFpEBUFo+Q8Ft5xJae6NWautP6HWQ0x/XrurdjFcQU6l1TPgHkfIMFWOkxsAMXG5wSpmHfYG2hkaG4FM+J5S0T2O19hRyEU+De+cknYd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11743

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

