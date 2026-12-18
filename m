Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592341;
	b=h+39Uz7dcKxeNd4dQ1tXc9MXVlAu4wJSklRIOOZ+xU5iGUxDQzLYSrW2AvWxXokVzVpM
	 gQZ1AnAlga+lft2H2yyaWk9s7eenPb0xkFXSahguHUC4djtlv9cKzJGzk8AYLX37f5KFx
	 6CZKYyQG+yWzY29VZ3muXXVbP6aUIdex1VD6bEZfnyjrxnbErGqnRxqSxGMoG7aYxMkdE
	 wVcfGvy9B6IfokHlj8Y1Iwfj5tlsApN++EfYj4oG9MOuYzgIs7pJpjYNz6Li5AiGkIoyn
	 GRzDLq6MGOJIgWdPaEL6ps3OAiKefXmO/O8c253f9HND1+7sMJXCIJlANc8esZeFbiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592341;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PJShELDFQ2Gd+OIQYsn0mAKp1YfcHMD8syEaz+Sv53Y=;
	b=e6o4Bx49XlL9a3L+uQ40A1m267SKx/y/XUZ/dIoPp5KqxzhkCxO3yq0ae0fYHAxRl/fs
	 p1fGrYaWhrID/+tRnszH/AFDCYUexWJu2KUgzxQ/YBEpCQ2Q4LBnu98B+LJ2qMJE2JobS
	 jmaaQHZVOMcErodJCa4tL/+MFLoneu6MwZ25/M9ikMkU73XgKeKrQbtWS89Kxh8hBYWEL
	 OTpQAGflWaTI1oxtHUPMRl+RNQHM3J4MDffK3szbzj4vCs90qirF5Ss9URZeZC2WjJHDv
	 HJ7fQrA+mVSbIpJ/0XiaRd75f8HiPa6W0DhNeEkBcvk+zqo6P4zhNaGAZpWUH3Hwsiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=kFMjJmdD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011012.outbound.protection.outlook.com [52.103.1.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96193606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 11:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96193606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=kFMjJmdD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yD+eeJJYPXE3L61cS/1CY9SPL3mongrYRy7+CSntgUX+ICjP3tonHYXc1V++xIyoBa/IKws/VQgVwxCEPUHR5UREUrqXr1+lDAeRB3Yl0tBd+tm/UUTf4l3yXivGVN5Mc9MI5MFKnBvgRElzDP9g/cy0E5+iOzVtmhgkdrzSkwEU2gJ1ukN2AhMy5Z5Yov37u1+LWfzoqWelR0EiPXjU6g+ouqwZRBs+6eJlOi44Gmkr0epeFoviq0Ep86TIe9A1U5wVmHuZhQcp6LYgqLBjff+z+GztAKhhUioAd4v6oay6sX6MILANn7gZSbzQjQ6zt5tZjsJgpPJJ877fUgT/gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PJShELDFQ2Gd+OIQYsn0mAKp1YfcHMD8syEaz+Sv53Y=;
 b=KePfVQKBzTZ3TYTPUUrMajLjfEI3mFdfRQV/l3iFSRVkk+wp03t/rASE2SlvyKGaFom06G6jOBK9DrTWgrd7HQQkBT1ToW7lUnDN3NQD+Be8KV184Z69YA6pnVH1BwlbizcHWJ8SG271Psivqg6fpfqvLvUfXGh57JBWUCnl0qYHfv+D+90kTddaOPNCjsPae9oSwd62OsW5KlPkW4HjkoXtCCnjljTrOVmV2Neu103QAKSuOxebs2SJ9U8WerPhjnFpo0PRWS5nKz8vPzvfghdqrSmh3UcxM75sQzl/LfWYXzVmaCLsHaBmMGHPL2qYMfsKBw/Dbj44eu9KAmidPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJShELDFQ2Gd+OIQYsn0mAKp1YfcHMD8syEaz+Sv53Y=;
 b=kFMjJmdDaqSlVczohWxHypASRQ2c5q9e254eC6AggzSmn/QayLLDoXMuNRHcveyLzalNF91Uyh4PXJ2H26ufXQmO5g/JUHlDcHOzENU1nnzXF2KNuxtTCyCdk1zsZkLrUJ8vEsZw++X7IpSD/ByR1Jmat9MjAIu95CYO6cGxV9IibgmH06yE9TUxw9z778OvrjOAN3a0uclhjFb1bz2IPJtEiRWH1TfWEzbm31kEQRP3eAcUWaI03dRbpRfXtzybPOykdo3ZbNz+3xAm3U5PNu6MZyiryOeZjQJ1amAWgL/ivIptcZC6PZpvECwSme7YI9SnNOhQAFpB3TKAq1InaQ==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by CY8PR19MB7081.namprd19.prod.outlook.com (2603:10b6:930:57::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:12:18 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:12:18 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: guanlan@awinic.com
Cc: linux-sound@vger.kernel.org,
	marco_giunta@outlook.it,
	perex@perex.cz,
	tiwai@suse.com
Subject: Re: [PATCH v2] ALSA: hda/realtek: enable AW88399 on Lenovo Hudson
Date: Fri, 18 Dec 2026 12:12:08 +0100
Message-ID:
 <SN6PR19MB2303EE3A5B75724735DEFF05FC5C2@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218104736.725011-1-guanlan@awinic.com>
References: <20261218104736.725011-1-guanlan@awinic.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0078.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::20) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261218111208.8847-1-marco_giunta@outlook.it>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|CY8PR19MB7081:EE_
X-MS-Office365-Filtering-Correlation-Id: cdeb26ee-83fc-4971-1fe0-08df5cf7c6fd
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|55001999006|8060799015|19110799012|260925184616899003|25010399006|24021099003|15080799012|5072599009|23021999003|40105399003|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?sWkd3xlo5iVvd3rSdEVjDH4tJn+VMxdaNq8mUicyO0HYtlqKhKi19pu0Zmd7?=
 =?us-ascii?Q?7GzQ3wSZly8y2yGXfm5pLLoz7SvrSN6S3xB+mhYnqusNFq5OWcjhFHF/3ues?=
 =?us-ascii?Q?MM+RTcKvjkbBRtp/8w/vtgapFSubGaiYBtyPbSEgPODaRn9HgEvukMlHAcNk?=
 =?us-ascii?Q?CF+6BwnvBS2enA6McuhfY+1wCy4NpAUyU2mJJPPBGEFUPt7dRb4KfZXvmQ9F?=
 =?us-ascii?Q?UvWgbl59XJWKs/doJsTq+YexcLw6Q/4XIb95y6+gqXU48SWusqpm5UBjUik0?=
 =?us-ascii?Q?HYrLPZ3sxfe0R2yKMsyy2i+qbKhKPWBfTD01UkHUh+m1VSbnEplo4P6fqF12?=
 =?us-ascii?Q?lNLpSQPdjZE7vcai/w9+U9J2pjlvGBLoh61K78zV2EJv5Oee67ZR75hf4fke?=
 =?us-ascii?Q?7srBbYUc5v0MfzWXs/8lymK2A+9yLLlvYHWcV3ShIfT1/AWWb0l869NiJIaF?=
 =?us-ascii?Q?v4fbuGHzRc5GKbnMpU2QCXasCOqT6b72y6PXmmrOe6Z7eKl7amn/WbBljQDU?=
 =?us-ascii?Q?YamxY4rAng0OlUptH7c/64rvkrZSaKfQJqNAa74yw6MSyKpg08ps4Lsc8zy0?=
 =?us-ascii?Q?pxaO3au+hQbPU9jZoMEKY2lzAASHd4lq+bAejP82szlIW6KmuEhKlkcVxNTl?=
 =?us-ascii?Q?ZUGMJOAjYssLj6k4/e0n14iu3GHuAPFshN1hH8O9QijKRawG6cinPf2ajrqY?=
 =?us-ascii?Q?CJ958ypXqqaraCzQQkDgj+cd6VfsdcmSR1ZAgq8vu6K5xgbP6fSYZFROXQgu?=
 =?us-ascii?Q?MncZqojp4iPkEP6n6wF2BnT421MbpmtiGQ/9wGARoP/HEvYCdxRCvl6YrLlg?=
 =?us-ascii?Q?luZ/DZvR4GhX0P+xqGlKpqNVb8/V3huPFhma5Bnqc7a+I7qDTQ7FcVv4b5Oi?=
 =?us-ascii?Q?troCE9Dip7Rd9drJz2DJbAMx6P+JSYFcrexR2N3zXrZDHANu1avjdYNya57W?=
 =?us-ascii?Q?liyc2QDKp1qC00CdE5256yl7H/lHuuDOlVRWwIorn7+5BwAa2Mamshckab53?=
 =?us-ascii?Q?aTkL?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bkV+lAJctTmHBKBYup4JOmCn0nLIxYQm/vjD2sVM2Y55oyZbWIx3WOBiTCF0?=
 =?us-ascii?Q?OC017yoPkxKOMkAHMQOow97CoZ23lMlUeu30Hy/rISknJFUMzBdEzFRZqvpS?=
 =?us-ascii?Q?AnHyQ+eo8tE5RBjREIOa/TnJ4YLY0LQI5Ltpn1A79pe301/N+VTP93zFKNsB?=
 =?us-ascii?Q?5aJaOmaob/Vne4Fym0QX4Ig72483y310mjZ/P54u0xkCnFTMiqkQxTtUT1UD?=
 =?us-ascii?Q?IfRyihy9E0dF1l42Pzc1/TWlNl8mIURgHHZqKEujj+3M+pY/x2RruWNzfIH2?=
 =?us-ascii?Q?ANYX1T60aGh5DVjP5N2G3pGa4bufr9ro0PTSge8FTfmTOA82jbJL/GamP3ks?=
 =?us-ascii?Q?mRelRh1jjKOv3G1LRzH4kr89Uc9XpdQcy2LbgfgwLgiBu+pAdq+qtcC39duX?=
 =?us-ascii?Q?lTcBWq54aEU0jnXrMu0E/6hdWLUSVApDFLmrpaStzZYR0FhrnjJOOkialfhj?=
 =?us-ascii?Q?pNGuHr83ccRlsugegJY0azRjctM1T9kBoJa7iTnBvHxtFptlrIjQ+tGypKPW?=
 =?us-ascii?Q?7TxsjGLgq79DmRXoVrZJySTIp04XVXL1Flw76c3mLTausgtKaOgoXENBMKVY?=
 =?us-ascii?Q?FvoGy8K2zwjlqackihRtvrJZqEIcXfKSf3LNnEpLFfSawTQATovoFWLlz0hF?=
 =?us-ascii?Q?Q8ftN5YZPmzoyP2dNoT+9bTcHQvvKzhu2PuS5fc2KqEmV4EtaMOQ7U2P10AS?=
 =?us-ascii?Q?HMDjoAIoCIXNIpUt9dtF2hs5YTCOK0CIYj8tGgSb1VDi1iT4/bSSR2bE6ofP?=
 =?us-ascii?Q?JVvSyYyIvzcytZ/CCbd3nYtie0WzqV9qi67NG/6TlX/jTonvvNr/4xsYRyY3?=
 =?us-ascii?Q?BWDR2Og5UzSuVvxB5RRguIiDZK8/4XhL8NB8XMn6TvUANW6PNfN+0ZirYDul?=
 =?us-ascii?Q?0kcaUkmAYmuJE8ze8m2au1fl2e6vCszM/GUbUmIqgb6ubeakFg9FCAwSMcbu?=
 =?us-ascii?Q?VX7Dvlv2EscotlryGl0osnkuq63LuMXmR82sdRY9k5k1aygIUrupTkPmxjDC?=
 =?us-ascii?Q?laqwTQGZ9itj6uImV8QBqhOzf9kUnN8JclhqlCBteRY+48t+O+Lbb2Z8RTCT?=
 =?us-ascii?Q?xhO5ZM9MwMaeQ1zlwInwkSb/HKc3NaYfryfBw1kjRsTnYTIXPZPf+Q+jxJa8?=
 =?us-ascii?Q?Zhw83jwajYvXQiwmZXPioV8Dp++QvFbOB8c5eLtYdboQJtkLJrbBfq+QOClF?=
 =?us-ascii?Q?tKxT4AxpuwXtySLXeSf7g5UBe3SIzemRn41M6be5DDvZbqQ1S7XRYxgHcrp2?=
 =?us-ascii?Q?myaKsKMabZMr7aR5JpbaopEaLzqMY46bw9kZUo5eeTfeb89/Ow4WBf+uUHnL?=
 =?us-ascii?Q?+QUBojaT0ROi93256TQyA74B57LfMBuqvjDpCz03LlqEI7gyvJZkj+cCwyHm?=
 =?us-ascii?Q?gDn8z+yQa/ljaQ6nG/tRMMJymr65?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: cdeb26ee-83fc-4971-1fe0-08df5cf7c6fd
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:12:17.9777
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR19MB7081

Hi Tao, thanks for the v2.

> Lenovo Hudson uses two AW88399 smart amplifiers in HDA side-codec
> mode. Add a quirk for codec subsystem ID 0x17aa:0x380a so that the
> ALC287_FIXUP_LENOVO_LEGION_AW88399 fixup is applied and the speaker
> amplifiers are instantiated, and add the matching "17AA380A" entry
> to aw88399_prop_model_table so the channels are swapped to match
> the board wiring.
>

v1 added 17AA3814 to the quirk table instead. Which one is the ACPI SSID
on this machine exactly?

> Match on the codec subsystem ID only. It uniquely identifies this
> machine, so a separate SND_PCI_QUIRK() entry for the PCI SSID is
> not needed.

This paragraph should be dropped from the commit message.

>
> Tested on the machine: both amplifiers are instantiated and
> speaker playback works.

This could be moved under the scissor line, but it's not a problem per se.

>
> Signed-off-by: Tao Xiao <guanlan@awinic.com>
> ---
> Changes in v2:
> - Match on the codec subsystem ID 0x380a instead of the PCI SSID
>   0x3814 and drop the redundant SND_PCI_QUIRK() entry (Marco Giunta).
> - Place the quirk at its sorted position in alc269_fixup_tbl.
> - Retitle to 'ALSA: hda/realtek: enable AW88399 on Lenovo Hudson'.
>
>  sound/hda/codecs/realtek/alc269.c          | 1 +
>  sound/hda/codecs/side-codecs/aw88399_hda.c | 1 +
>  2 files changed, 2 insertions(+)
>
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
> index 2cc76b251dea..b734bc7dfb98 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -8585,6 +8585,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
>  	SND_PCI_QUIRK(0x17aa, 0x3801, "Lenovo Yoga9 14IAP7", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
>  	HDA_CODEC_QUIRK(0x17aa, 0x3802, "DuetITL 2021", ALC287_FIXUP_YOGA7_14ITL_SPEAKERS),
>  	SND_PCI_QUIRK(0x17aa, 0x3802, "Lenovo Yoga Pro 9 14IRP8", ALC287_FIXUP_TAS2781_I2C),
> +	HDA_CODEC_QUIRK(0x17aa, 0x380a, "Lenovo Hudson", ALC287_FIXUP_LENOVO_LEGION_AW88399),
>  	SND_PCI_QUIRK(0x17aa, 0x380b, "Lenovo Yoga Slim 9 14ILL10", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
>  	/* Yoga Pro 9 16IMH9 and Legion 7 16ITHG6 share PCI SSID 17aa:3811
>  	 * with Legion S7 15IMH05; use codec SSID to distinguish them
> diff --git a/sound/hda/codecs/side-codecs/aw88399_hda.c b/sound/hda/codecs/side-codecs/aw88399_hda.c
> index 81ee8a3987fd..d5d4f727b5bf 100644
> --- a/sound/hda/codecs/side-codecs/aw88399_hda.c
> +++ b/sound/hda/codecs/side-codecs/aw88399_hda.c
> @@ -178,6 +178,7 @@ static const struct aw88399_prop_model aw88399_prop_model_table[] = {
>  	{ "17AA3937", aw88399_swap_channels },
>  	{ "17AA3938", aw88399_swap_channels },
>  	{ "17AA3939", aw88399_swap_channels },
> +	{ "17AA380A", aw88399_swap_channels },
>  	{ }
>  };

Please put the new entry in its correctly sorted place in the quirk table.

Best regards,
Marco

