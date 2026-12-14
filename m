Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211995;
	b=j+vHQFoE2pmqRWLHA+AfaD5J2kfWgUeumjiPYcTJvWRsKn/QPdZWbAOlDnD3s/VbiDi4
	 ESffywv9XLXovsPtCY49LTioFPu60cJb2zjNUrdd5Ub5912QyGPlgU7zHQpW3SxcYNcvm
	 CSz7kAxwvakexnUnl+GC5zIe+ysljwi8YAVKDOP0zUBsrD/KIabv3E4dHO2Vetumv9swO
	 f3zP10htlZPpt+xOyLqhnyNP503krVZj4whyZf8ngp97DARexE9EMMvSutxaT/pNM0Qje
	 fKp/NM/t274V8D/+FI484nu2KyLt9c+F/gl7S6YFy45hid516po1rmCwzeWW93xnK8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211995;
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
	bh=8g/fFD0Z3NATpqsmFXgiZrk6nUqhxXkVxLRZDOd+AwM=;
	b=bq2dH/ITuB5CbJyRaIzQ1Y9fjQx0Mhgz6fxUk0e3AAD7jNKz4aVqqFnAjuoSBAH6w/Gu
	 xOTlTmGmVruW3Zu4qutWQy5kmuRCnGVm2tUePDbsWeXKvREdIg/tlMUOkIcIgKS96hV/i
	 0c8Y9sxW8BfYdPME7B7v7EvFLxzrWmyv0G05fxBYoJn6l1/E6/pnC2ftjGL1koUorya0V
	 X8gk0i9joepciRrvZ10b13XHaupyELdYnUv4v5Nr9iDbx7V3JvTPqmiyu2apUku4op5D3
	 trdgpxOGeMvYdc0kUuMHQQOsw5euj1xBMO02eR6EsSrAEp1OSBThc4cIiQ1DpfFMWUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mFNQDfxC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.54
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010054.outbound.protection.outlook.com [52.101.228.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F0D606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mFNQDfxC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I3A+8BjmXpfsKsQnYiJvhjV9tE4oPRVzW25Lz2/8ln/bwC2d+KdOChdFC2KL/WcM53ZzTAxOzkmPDG4SpxbVuqM8DgR7GoXnL98icv53GbbVKZ68qHaMriTFLuxySd/h9KJV2TmnaWNhOQjTgguShOadFlmvAX2JMwWXkn4yuYwvKAeToS2kWsJUjMlQKWRyHFtXUuTPN4DO23PoDZ2OWyHfs3n7M5sx4BB6FKdE+HM9E2FM/ML61bBpd/admz7xe/k8uGClEYhQ5mL2uVj6V9ee9K6yDv/34Hku9DFAx0Q6f4dx9zXPUu+iheXjJmJiQ/nsO8JjDdP26IF/+nz7PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8g/fFD0Z3NATpqsmFXgiZrk6nUqhxXkVxLRZDOd+AwM=;
 b=hovwEtnhNnKLZEmkn3nXp4pQHPFWNuGaiu2Bjt9ZhYtIuEFj65qUsQlbuG7J/LYL4reIOk27fDk931BsYRXE23l+vjxn6wY0BoE3SCig30XBTs8TwS6gm8Zcqhm1cU/FHobPzUEEhuWkoWDgaDElsPr4DJZFfFj63b4ZphhqxzERNVUGcq8b3UyxqBtN6IoTki9TGk4YrDP2wBTz1SOd4g1PzShGB/pcGfyCysBajnIrG3bgLFpv94g1tmXCmSTDqKA8advHICSeSWmsP+KwxbYTar4K62o7HjwZ9wpLJCvW1qqu/aRWKCr9db4J54djJg3qU+1rzQAo5Un/aazMIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8g/fFD0Z3NATpqsmFXgiZrk6nUqhxXkVxLRZDOd+AwM=;
 b=mFNQDfxC/6X/EUtXep9O9aYQUILUCYqn29mvbi1UpeAtmi36aEs25MgLOId4JoAiSlskKkzIArdNef1eV4aDJ++phm0yJD+MUxqA6pTmz8sRcfFTBihEH18sZ8PHviGVhihJ/ZnO2NJyS2tVABtAp6ZHd3fjU4Ui0MGj3Kwbi4g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:33:13 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:33:12 +0000
Message-ID: <87qzfkbq98.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 06/23] ASoC: soc-card: move snd_soc_card_dpcm_mutex_xxx() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:33:11 +0000
X-ClientProxiedBy: MW4PR04CA0281.namprd04.prod.outlook.com
 (2603:10b6:303:89::16) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB402449:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ff93936-6e79-4214-7e2a-08df598237e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	Tst6kA1b2KCff6kla4M1lfZf+yIkaoNOmxkW/Llfm40uydDIu+rUNzro+xSMGZtBk7QupDduKwHO2jV0Z8VzfDKiW81CJ+mL9VsX/dcRE5UpN71nhbSgl7caJdJULo+bFg+tQ2reE6U+OJV97xQVIGG1WCL74AJQ8LsiPeK93OCc6LGFU/xqhArdMXlp+mSq+uppKXuYUnduGsRJzTlJknlbfANX5hMsnCB/zP4WpwketvjPCEok4SfDKqgsW2OQJqoztsZ258vMnetwy4hH9GYsGdzFPrmOkqiQWxoW9eqoXmhWXz3TgncWHenokTyYfbMtLdoEQyissBRyOo5SqQadyxSE4cRjjmEym5qS1OQ26S+IMdWVCUY1z2Z7u6fpJFwzD1F6rpRwCv3lOCstGgcYTZHf53ebwzuk+yUg+QKFPPWmM3sl0v2XwJW0swxP0onnbBDKTPlpFhsiC6+1Ot2q9+u6y/4R7myh1X6r1a/Oj6CTxJA2qzeFUjVgprYD4CT2HRDiRpdwUNo5OLISN+19IghMI/a2MsrxHVVbDTdKqNOXvb+1jLYMtN3Lwl5/dlXABSEUpV78TD+xl3/f65uGYCYINiC7FLj4QsgKA0fDyzYvbQ0CWEFMQ/hSX8i0GdoZ7+r3riISosRe7uDY8AfPsozmYxvZSThRvt8Ky5ojUGJOO5dyKRJz4EZagkKG22c5dKdLoqFLaXZSxN4RXp6eAbN1aoEUOiAqL/ADvTw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NcnL3sWpSmIRRqR/f4xV62Dsy0NIN9iK18KgQZRMpj4td7d8ntqqRgTRoZON?=
 =?us-ascii?Q?WIj+lbWFyIPSAg0/kWLrXs3R3x7jCacUwAUiUt+YZnrdZfkgCFjrh/pCHlla?=
 =?us-ascii?Q?N/xac/Z4sE1hwHfl9eV6djsjhPB0TG95Z6CTFNfcHKmQXh3gRUZSVYKm/GZY?=
 =?us-ascii?Q?HoJHrttluFjX4/Mzsp8T0pLbYw4w3XSeku7yLPdCvV9WjgWg1uTjSo5Gv6bS?=
 =?us-ascii?Q?k/qhR48uKvxkK9RX+qJlG5peIloTOi+XSRCxOzQzNem09dFQel+A2ja5ekUH?=
 =?us-ascii?Q?ecUy2An+dh8VLMRES9/CgKTKTmwNOY3GWN87YKwW7OStNm7OeEe7YPFzy6K0?=
 =?us-ascii?Q?LBYOdFOnNfAhr3e7PZr0Gtpkbcu7nGRUEP8ANqhkV+Hfn42DH21nP4bNmHN0?=
 =?us-ascii?Q?4/BrKqMYGb/Y/sMuhv/HvtojhwI6oJJdZUAzRDeQVRcY8xiueG8JQmQbG54J?=
 =?us-ascii?Q?cHGame82755wis/hZheet+zzLfCW3v9U5MC9CbMlw7uEWxH+da1D/1zEadJW?=
 =?us-ascii?Q?xOCxzMq9QEP/5QuWapZjEKQv0pzfIFzooVsUxRYMrdAbjgMYt0NLjsZC0I+0?=
 =?us-ascii?Q?vcffuoxEqVOXZx/jpvyFLwIrV1aMf6Z2CqJpAs3bkdqnkYZMjkNSYBgrYF+0?=
 =?us-ascii?Q?/q6pjxoLqVyIowQZ94lLJ3ihum1JR1b5TN6TUelDcPJ+hh/VVWWXXwOf8aY8?=
 =?us-ascii?Q?Z49J6d2lvHkl14GJ8GDB0coaJQ25iZ/1LBPAIBTPCeJ+vRZrtSirKdmyCUDv?=
 =?us-ascii?Q?lrWYX0A2Y3bM0sr0YAb8XWMA+yFgbNldtJ1Iy3hTwwiWaJ2xG6emUDrKAGwk?=
 =?us-ascii?Q?/SGgP6B4Vkc/1mDD19b7JI2XVx+I3NRKCKXUmEWDwAJDJgVqDDx3RtQZh6g7?=
 =?us-ascii?Q?Ee1dRpcgaMiDU/HTTUo1ZrCxnfn6PTAkDk2xZMX0wxmGjQ7fRRm4BwqvzUSK?=
 =?us-ascii?Q?eoNBvgsx5ki0YzmmnCcSJB56YhQdZXRg9v+R+MOB6byiQhwy4b7We/tXCdnn?=
 =?us-ascii?Q?YlqGy/qaI7sn7RzWc+XFV5P4dXDw4Auz7MT8ucbBH0bk/ooJTAnuS1etjNod?=
 =?us-ascii?Q?QLWAnvnZyeqDcsERPJx+gsmDaDlASnVmszWAYo9sOoeV0GHeFzHGz7Kcdc3c?=
 =?us-ascii?Q?1k1nQdtXSK6RzvvmA/xovhCADRg091wbh9d8YVuvRqvrStXz3YXkIOR8Zqeq?=
 =?us-ascii?Q?xJUkrYf7UYj5dygRNdVyB9k8u7c7StYL2leWwC/JEe8phD4a6u8MFibU42UG?=
 =?us-ascii?Q?E4o3dBkMgs+vrOCZ/tf5LqrgZuKPRfUFvH/rP5FujipwAHvXfMnTXhB9Il76?=
 =?us-ascii?Q?HKla4luhHXBC4jePsqmn4URI4iSCNq9oyqiHRRoNUCwYu7CxIgfhnyLvaTlc?=
 =?us-ascii?Q?XQh9W3Aqz8JabGReqqq4ltjWGyxT7X4eLjoKjA20NHBpkuBqWv0RTZ2MJNLE?=
 =?us-ascii?Q?dB/2YfmJgrrflphUgdDijH6XPXE5Ofo6sqy4MYigdBOoc3oMm+TnPPFkOf5L?=
 =?us-ascii?Q?gcAYWD+masvSrdJl03cXu9ijiUCPY8nUeBqp5u+MQquyxUdtYc/LakrnMnxp?=
 =?us-ascii?Q?kZWeKW+RYfU5nvvA3T1FTQwWCastLkuwctG2YoVRWnagXCMzuMVo5met0Tc6?=
 =?us-ascii?Q?DvAUj094d+Xe2k/YYuD3HggpF4BLiRQ47OmdCwxd7xLLGgnHybOEDKSXYQ5M?=
 =?us-ascii?Q?O38cEiSjFTcFaLfTRdbR9wg4cOwoTqx3Tjsmj9GvYeGKSkMQ5PufWr7FITx/?=
 =?us-ascii?Q?O0zw4ifzraL2ozUCNeDp1unizl5L1dM=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ff93936-6e79-4214-7e2a-08df598237e2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:33:12.9655
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6DZcLZoP0Iq4iLv6F+TZqeHuVCKGWzBc9e0WG8DM27w89XWnDkMDlTPycd7DbVbz2egA89qerTSNpyGH78jgewxNKdrZXEq6gYcJxNiLv3rmfgsNiBWbyQPb0xdvYAfX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_dpcm_mutex_xxx() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc.h      | 45 ----------------------------------------
 sound/soc/soc-card.c     | 15 ++++++++++++++
 sound/soc/soc-internal.h | 33 +++++++++++++++++++++++++++++
 3 files changed, 48 insertions(+), 45 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index d33c19bc404c5..d30f7ac61b7d5 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1421,51 +1421,6 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 	struct snd_soc_card * :		snd_soc_card_dapm_mutex_assert_held, \
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_assert_held_d)(x)
 
-/*
- *	PCM helper functions
- */
-static inline void _snd_soc_dpcm_mutex_lock_c(struct snd_soc_card *card)
-{
-	mutex_lock(&card->pcm_mutex);
-}
-
-static inline void _snd_soc_dpcm_mutex_unlock_c(struct snd_soc_card *card)
-{
-	mutex_unlock(&card->pcm_mutex);
-}
-
-static inline void _snd_soc_dpcm_mutex_assert_held_c(struct snd_soc_card *card)
-{
-	lockdep_assert_held(&card->pcm_mutex);
-}
-
-static inline void _snd_soc_dpcm_mutex_lock_r(struct snd_soc_pcm_runtime *rtd)
-{
-	_snd_soc_dpcm_mutex_lock_c(rtd->card);
-}
-
-static inline void _snd_soc_dpcm_mutex_unlock_r(struct snd_soc_pcm_runtime *rtd)
-{
-	_snd_soc_dpcm_mutex_unlock_c(rtd->card);
-}
-
-static inline void _snd_soc_dpcm_mutex_assert_held_r(struct snd_soc_pcm_runtime *rtd)
-{
-	_snd_soc_dpcm_mutex_assert_held_c(rtd->card);
-}
-
-#define snd_soc_dpcm_mutex_lock(x) _Generic((x),			\
-	 struct snd_soc_card * :	_snd_soc_dpcm_mutex_lock_c,	\
-	 struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_lock_r)(x)
-
-#define snd_soc_dpcm_mutex_unlock(x) _Generic((x),			\
-	 struct snd_soc_card * :	_snd_soc_dpcm_mutex_unlock_c,	\
-	 struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_unlock_r)(x)
-
-#define snd_soc_dpcm_mutex_assert_held(x) _Generic((x),		\
-	struct snd_soc_card * :		_snd_soc_dpcm_mutex_assert_held_c, \
-	struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_assert_held_r)(x)
-
 #include <sound/soc-component.h>
 #include <sound/soc-jack.h>
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 3c9b9e652e62d..99eef2187c949 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1170,3 +1170,18 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card)
 	lockdep_assert_held(&card->dapm_mutex);
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_assert_held);
+
+void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card)
+{
+	mutex_lock(&card->pcm_mutex);
+}
+
+void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card)
+{
+	mutex_unlock(&card->pcm_mutex);
+}
+
+void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
+{
+	lockdep_assert_held(&card->pcm_mutex);
+}
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index bc2908c3b5d9f..86a107c1af4f5 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -40,6 +40,9 @@ int snd_soc_card_bind_call(struct snd_soc_card *card);
 void snd_soc_card_mutex_lock_root(struct snd_soc_card *card);
 void snd_soc_card_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_mutex_unlock(struct snd_soc_card *card);
+void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
+void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
+void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
 
 /*
  * In soc-ops
@@ -83,4 +86,34 @@ int snd_soc_component_device_link_add(struct snd_soc_component *component);
 	     snd_soc_component_to_component_total_list(component) != snd_soc_component_total_list_head();	\
 	     component = snd_soc_component_from_component_total_list(snd_soc_component_to_component_total_list(component)->next))
 
+/*
+ *	PCM helper functions
+ */
+static inline void snd_soc_dpcm_mutex_lock_r(struct snd_soc_pcm_runtime *rtd)
+{
+	snd_soc_card_dpcm_mutex_lock(rtd->card);
+}
+
+static inline void snd_soc_dpcm_mutex_unlock_r(struct snd_soc_pcm_runtime *rtd)
+{
+	snd_soc_card_dpcm_mutex_unlock(rtd->card);
+}
+
+static inline void snd_soc_dpcm_mutex_assert_held_r(struct snd_soc_pcm_runtime *rtd)
+{
+	snd_soc_card_dpcm_mutex_assert_held(rtd->card);
+}
+
+#define snd_soc_dpcm_mutex_lock(x) _Generic((x),		\
+struct snd_soc_card * :		snd_soc_card_dpcm_mutex_lock,	\
+struct snd_soc_pcm_runtime * :	snd_soc_dpcm_mutex_lock_r)(x)
+
+#define snd_soc_dpcm_mutex_unlock(x) _Generic((x),		\
+struct snd_soc_card * :		snd_soc_card_dpcm_mutex_unlock,	\
+struct snd_soc_pcm_runtime * :	snd_soc_dpcm_mutex_unlock_r)(x)
+
+#define snd_soc_dpcm_mutex_assert_held(x) _Generic((x),		\
+struct snd_soc_card * :		snd_soc_card_dpcm_mutex_assert_held, \
+struct snd_soc_pcm_runtime * :	snd_soc_dpcm_mutex_assert_held_r)(x)
+
 #endif /* __SOC_INTERNAL_H */
-- 
2.53.0

