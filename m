Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798290729;
	b=lpvJjD1OgFnsCDiah2zlTGsq3o7e96YsHsAanpCni1PY129WGjjjYXGJ23VKU2jmhf/V
	 I44FtIT1ucFwxZ3NTXjLCOc5na685uc8Kjzg+ZKzKXerjtyn+i9r0hPPrILK0q/QZJkky
	 8ungMSkoQBq/ZvMMM+M5loVF4tUOVm0ywJftoYJ0oDOEoqgwHLTgN0s+bL7mPbJA1VLPp
	 eaRxJjDSrSj1cwg6e36Z3bpthMRgUUzuCO4j6/7WuarVIjhEFgs2kauIQMqHXrnlH6Phe
	 fKnNJWLUQommUm2Z9BbSX9IAGNClHIFze4w3LI0jKE9mhqdpyVgYG7IJZu2Ul5V04UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=3CMrNSvikD4jhP1pJ0NAWAYQ31vQ9Oa0/ZKdIPSEJ5I=;
	b=Vpv2a2vmWFkSGai9NJGtCjuRRDNvUPFljLYtoh5uzh450KGHLPIXRbNZaC7PI8KRSoy6
	 UVvmIAaXI9AhBahUkW5nEel/+bmTAaBHMKO/94K1dtYCnRhO8OvO+muqiAjinYfoa5w6j
	 jJJvx/dFjkhle5ObvgOdE9ZnQB54brt9wUELxoCB2oGV6VyPTmjrVfY2Bod7ruJzshD4l
	 kBj7ZIOXBaj5j6jHsBwUhRxq9iG/fqZCaPtxoLJFz2D2VlAFARGdXIGwv+MybKv2AjnK3
	 hO2KJ2yRr9lUBn+trUPPA4HiAMPrxMHj7cwNb1Db2zaaUl8IkeDhD6wfeTc+HvaqZ8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="vGjCSb/c";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.10
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazolkn19010010.outbound.protection.outlook.com [52.103.73.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59BF606A321
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=vGjCSb/c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xkwwvoKnHDKXoRVzzwa3D4yZJhiP/samEkWH7b+c2v193KWqD2hdAXLAr9NdSIjws6S3cev02EivZfChrLGM56Jb2d8WqRjJiNCVvlV9O3hwrTDpAzeAVroD8IGMjRH9+BPKr8ceTbW0DNQKjJlr7GHducaGHMybvBtm8sH/YsXUXdQo7mI86wiGVH493ad2yyetqnrdAh6obkUOfM3J6hY3uusyA/L/Mv6i6GJv4QOjdTDLwLxXW6qNBCcXssqYggwkbwa2oDU9DX7PyXo7Bur+8xE3T2tmMOgDOzL5U+5Ws74BI3eNdepnovOz8H5TvkwaAB1dmgKoxnDM1iej2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3CMrNSvikD4jhP1pJ0NAWAYQ31vQ9Oa0/ZKdIPSEJ5I=;
 b=qvW4IPeaFn535yU0/iiAbuuvBJSfjHlk77lOUGcTDi3i/GqRqE9Vm2VdNszkCh9r4VsLID2zLzoW3Tp0h7wyXb5aimlfvqoj6zgoVwZZW+D+puvjIPavkjbHK6k9PHQs8ftAsJvHUygmB05rpQ+0mHjJBe2qOi3YFOk+G2rA1hjwsWZKrVFO0fUBP2oRsGPTV9U/PfTk80wp282hKKr7m9H//WCdSABv38NePe6bP1JMZlT2TFIcJ8HdS1U4zCTD8ILQMuPsJkiv7OJHMR46L+1JnNNxpbELuRaBtRkCDSMV5KSvm0pt6aQuVG0XzO8UJSHNMdWNlNpwgQGMmka0og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3CMrNSvikD4jhP1pJ0NAWAYQ31vQ9Oa0/ZKdIPSEJ5I=;
 b=vGjCSb/ca2f+SJZ275ju0bRWOM6muwkjIOzmN8HQWYsrWxz0eulJXIvVn7cZbNiu2tg7KjaI0aXoEwYgfqNXp6gpRd6+SSllJoqTamFHqz5Yas24ptAh1kcnLuToU4SpAGeiRfFAd0K84AXAlKbD9HfHfGj9eZ4ptLei4V/tP35BarnBomTLT0wVp1nhW8QW3oBPjhNjwbyXutaXb4rgWE6OFKYdtwrKEjqECRYUe3gsIAmLy82IzUoM2DerBeWc9oNk6kximQIA7GUiRvacbCxHQpxPJikOEzfu63fgWpnBYoItMGaCdO9A1reqBVdrc5d4j8EI6b2LGMt+v1aaxA==
Received: from SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:79::15) by
 SY8P282MB5214.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:2b8::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sat, 26 Dec 2026 13:12:02 +0000
Received: from SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 ([fe80::e599:b4b5:aad4:b5df]) by SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 ([fe80::e599:b4b5:aad4:b5df%6]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 13:12:02 +0000
From: Jasper Firth <jasper.m.f@hotmail.com>
To: Cezary Rojewski <cezary.rojewski@intel.com>,
	Liam Girdwood <liam.r.girdwood@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Jasper Firth <jasper.m.f@hotmail.com>
Subject: [PATCH 1/2] ASoC: Intel: atom: Do not allow periods shorter than 5ms
Date: Sun, 27 Dec 2026 00:11:38 +1100
Message-ID:
 <SYYP282MB17433267DC487E9DE1050207DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
References: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MEWP282CA0104.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1cf::14) To SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:79::15)
X-Microsoft-Original-Message-ID:
 <20261226131139.869150-2-jasper.m.f@hotmail.com>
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
X-MS-TrafficTypeDiagnostic: SYYP282MB1743:EE_|SY8P282MB5214:EE_
X-MS-Office365-Filtering-Correlation-Id: 5353ea38-de7f-45c1-98c3-08df6351d4c4
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|23021999003|25010399006|4140399003|5072599009|24021099003|6090799003|55001999006|260925184616899003|15080799012|261223233016899003|39105399006|22141099003|8060799015|19110799012|3412199025|440099028|40105399003|30101999006|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WmkrYkZkUlZSdkVPbWxwc0ZBWHlBMHMrbkhWcUtsbitIRnJRbzRPNTJpMHA3?=
 =?utf-8?B?bjNLS1E4TkxMMWdpSnMrc3phTlB6eG50VUNtWGJYdmxzL25iQ3QxaXpoQUxx?=
 =?utf-8?B?Nkl5OHJDL2J0cURRRFRscGhZNzZGblVIU29rNU9rNU5sZTFtTG1zOThObzRh?=
 =?utf-8?B?R0lLOUlTOWVxWlVNRnZSZ0k1Uk0yM1JSQXdsVTAvdkE5V082d0pWK3c0WURt?=
 =?utf-8?B?eUtEdW15a2JSSTJOUkh6b085NERnaXpZRnJuVmwvbjV5MXpQUEtiQUcxOGJx?=
 =?utf-8?B?LzFObi96VWlLZlpnWWFieFd5LytiSmNjUzNxOGFOYnp5NWFnQXNrMFJvaTlI?=
 =?utf-8?B?ZnA2ajErN01LWFBsOE1tcVFRRHZCUVo5Z1cvWjRzekxEbkhhSW51S0tyZkdJ?=
 =?utf-8?B?YnNPTk5kRmxrOUhiS1kvY0I0QUhSL3U5SDJsZWNyRTdxV0E3dGg4TlpwbGs0?=
 =?utf-8?B?UWowOHFPQTR1aHV3WDQzWmF2Y0F4RnlSQ2g0ZW9qTitOZ3lpY3JBNGpjNjdN?=
 =?utf-8?B?dUNMMzgvbGlXTlF0WnpKMC92ZEpwZDMzNEt1OFVsekV3SHIyOGpNa3VZNm5q?=
 =?utf-8?B?eStFMlowZUY5NGNEZkY4OWpKaFVCc1Z3Zk94bVFpYmdrOWtELzlVcThISHZE?=
 =?utf-8?B?b1NPOWZKRFBUUkprbTBoT2xGb0dLZTVIZzlaNXhKUEFsK1RWWDduMVZaeW82?=
 =?utf-8?B?OXdHUWwxVEhxaTkwMXRGREtjaEJ6WGk5dVlydzNQcWhuUUtjRHFDSytZRDZP?=
 =?utf-8?B?VWVKQ3B3aHIwV1B0RldzY0tqbHNaYjRnbDQ2MXovaHBTTVBWQjB0dk9aUkNr?=
 =?utf-8?B?cUk1STJoSks0YTFyZmZYZDhxTTU4QjFzUzRONEpNK1BubkNldlh3bnZBSjR3?=
 =?utf-8?B?MUV0cVNRRFlmMlIyV3d5SVlUSVZGOXhKZUd4b0tMc1ovN1pXN3BIVW96OWlx?=
 =?utf-8?B?VmNDaG1nNEJOTWVjSFNUTTU5eFAyY2FtcFkrMFd0ekE0RnhKQ0tTZWlXeUNu?=
 =?utf-8?B?Q3FBdzFBWlR4emtkcFA1MVA0eG1obUZEaHpkb2haaDh2NVhYTzRqRnBBbkhs?=
 =?utf-8?B?bmlTVWhWZmxkbFlVQzFiTkEvb1Q4bWpxc21HdzdmSUdkL04wQUVuR1Fibkg1?=
 =?utf-8?B?SkkyeUxORGxTRWtpNEc1ZENqQ3ppakhxQmVNc0NWQzloa0pRbGs1R0xrWEU4?=
 =?utf-8?B?ekxTRTU0SjYzUEl1YlFNbDI4NFd3bGMrdllteEJwSXRRUDh1UXVPRm1mb0ht?=
 =?utf-8?B?ZHhCalV3c3dJNDM3SkFhZi9DSDUvREV1RmtSQjV5SmxTRURXNnpyYURkZWUy?=
 =?utf-8?B?R2lHZ2dSSWIrcElqUGlEUlhBVWpxSTJUekJVbm5HaXRyTUZLWWRFVFlza0No?=
 =?utf-8?B?cytuNVorUHB3RkIzbkxzL1RRaWhNVFR1U1NUUld3Vlc0S1ovazNlNHl0RTJy?=
 =?utf-8?B?bU5HclZoYTNuK1VYR0ZlQVBDNFBjcUJyN1A5ZU9RcEpsditieHdHam1hcUVa?=
 =?utf-8?Q?JBlplKZ0DYr0WImFTtcHPKiRP2N?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OEpwU0wvYVpMOTB5enFuaU12ZURyK3ZIZTBJM1lIQzNYb0lTTVgxdmd6NzRJ?=
 =?utf-8?B?Y1UvYXJrTS8zKzkrSFBkQWJJMXYxZDFJRmdBMEJnaTd2aHhpNFllaDNtTFE2?=
 =?utf-8?B?RHJNM1dPSEZHZ3B2T2RRVTdkS25sT3NNOVF5TzFtM3I5UjRsUThYSVc0a1RJ?=
 =?utf-8?B?TS9mMkExSjhTeTJ4RWo1dVI0WVJGS21PdGtqNE5GQnFQay8zY2d3VXJoSkpn?=
 =?utf-8?B?WEFXcUV3emViTWpmRkNjbUM5K0ZIR0Q2a0NFbDJTK01OTWt2VU9ITXZVUFlH?=
 =?utf-8?B?L3JFTk5EemVlQm5ab2dEQkxYcFhZSFdaeTUremNVNFBqZXdZS3VvbjFiWHly?=
 =?utf-8?B?aW9ja2Z6aHpBclhHS2FBdG9PbTF4cys3SXBUNjlTZFZMUHZHTTk3eFFmRWMw?=
 =?utf-8?B?dGpxdVdSeTJmM2FwMzZaM0czMmt5cUFLNktQRDM0a0FSaFNuZVJ5OVlsODBt?=
 =?utf-8?B?RzJTdGRMUjd3ZjQ0bHlpWEtGM0c3eGZEdTExVWRoM3NHWW5zclFUZ1UzYTVO?=
 =?utf-8?B?eDh4S3dUZFEwZHhGbFRqTEVoSnBsSW5DRmlNUENGamZReTlRQjNzMTlFM2hx?=
 =?utf-8?B?MFZyQnYrWmg4VVN2ak9aUENkQ2U5dDJsb2E5SFQ0Tk1FWGlGcE9qY3lmZm5r?=
 =?utf-8?B?d0xyeFNOTGhjalJIWHpzOEJBOHZXTGpVUFlIN2JvcHNIODV4ZjhlaUVnbXZv?=
 =?utf-8?B?RHJBdFJGYm9Md0JJemhlTjQrQXZlbWFZVnpGOWkydnhPQUdiellzSXJ4aC9k?=
 =?utf-8?B?VHFKMzBac1ZvVmZQditKODlLMkRwYUNEQ1llYTU5WTQ2cm1CSlRTZmNiZlhl?=
 =?utf-8?B?d0t2SUxiYmZobnduUkVXZjFWTjBlemJDZVpBWFh1S1RicjcvakJSNzZ3SCty?=
 =?utf-8?B?a1VSNTduNmFjZW1aTmwyMTN2clF1c3E2ZkpQSHhpbHdCclJ1MlJ0bEFTR2lU?=
 =?utf-8?B?SFJxVHJSQmZ6RTdCTTV4TnpLNGIwalByQzVCS01BVkpMQWpKNGJLMncrWHds?=
 =?utf-8?B?K1U5NnV4RVB1M0lhRkRmcE9ObHpENDVpN0l0UzRBdWhFc2RMeG5ZS0ZyamQv?=
 =?utf-8?B?Rzc3dFppVDZiWVc3Tzg5N0J5TlRhTE5nU0dJbkJRa2c5a1d4NW16eEVTQmVG?=
 =?utf-8?B?cmhLZFF1NTRzWDV1SFkxOER6UFpqOWpici9WMlFkNXJMdThBd2JxR1FoNktI?=
 =?utf-8?B?aEM0UXl1MjFSZXFKNHdwZWVJbFJGMVZhMzcrQXJRSW9yLyt4c3NmQklWQjh1?=
 =?utf-8?B?YmkxeGs3a0UyNjdiNU13WGpjc2tkTk5vQ25kbXlLcGFqaGRzYmVEdUVEaldC?=
 =?utf-8?B?SWpTZi9IaEdld1JLMThhWHFGSHpOT05BODdpMEpuUFAwc2drWFp5U0RpbVJO?=
 =?utf-8?B?UWdjOUcvK2YzaGhpT3JGeXpiYy9xa1YveDlzVExEV0l5Zi85WFV2MkVVS1p1?=
 =?utf-8?B?RmFhWngzZVdoQUpWNHFNaTJlVWE1MGtwRTgzRTVBQnlNbGRTeXRRSW1SVlI4?=
 =?utf-8?B?S2s1Yk9abm1rZzltY1lWMzRCa25Id1FLNHVRRzRwQjZXdmRmTyt4NU1jaFpt?=
 =?utf-8?B?NWRCVHVMMlRVbllIM3lkQkNtMkpxYnoyMFl3SlpXOTZTKzQyN0pISTQvTzBE?=
 =?utf-8?B?ak92dXdSNGJHY2dCSjBzN0dPeENSeDI0WVMzUklKcHY4UlBJY09GTlZlNkdN?=
 =?utf-8?B?TXlnOG8wcHRUcHJTNXJIaytoNHFkVmFGV0dWNDBsRmwyMzZyank3c3BrOVRy?=
 =?utf-8?B?QnZxRVUwYlVvT2lkSG13SCt6V2ZyUVNFRnAyaElRNGREQ0NOMDY4ZnFFTC9n?=
 =?utf-8?B?VkF4Vzg0OFJTKzFpclNHbkIySEdaZVQxSVBIM1A0TkdBQ0VPN3pkUDN5M0NZ?=
 =?utf-8?Q?I1mTkQAi97zTN?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e00fd.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 5353ea38-de7f-45c1-98c3-08df6351d4c4
X-MS-Exchange-CrossTenant-AuthSource: SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 13:12:02.5183
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P282MB5214

The driver accepts any period that is a multiple of 1ms, but the firmware
does not complete more than one every 5ms. With shorter periods the stream
runs too slowly, and nothing reports an xrun. On a Chuwi Hi8 (Cherry Trail,
rt5651), measured at 48kHz, the same for playback and capture:

  period   speed
      48     20%
      96     40%
     144     60%
     192     80%
     240    100%
    1008    100%

Set the minimum to 240 frames. Like the existing 1ms rule this counts
frames at 48kHz.

This also prepares for setting SNDRV_PCM_INFO_BATCH, which makes PipeWire
choose shorter periods: 144 frames on this tablet.

Tested on that tablet with this change built for 6.18.70: a request for 48
or 144 frames now gives 240, and all streams run at 100%, on the media and
the deep buffer device.

Signed-off-by: Jasper Firth <jasper.m.f@hotmail.com>
---
 sound/soc/intel/atom/sst-mfld-platform-pcm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/atom/sst-mfld-platform-pcm.c b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
index bbd43d1b5..bf70159af 100644
--- a/sound/soc/intel/atom/sst-mfld-platform-pcm.c
+++ b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
@@ -328,6 +328,14 @@ static int sst_media_open(struct snd_pcm_substream *substream,
 	snd_pcm_hw_constraint_step(substream->runtime, 0,
 			   SNDRV_PCM_HW_PARAM_BUFFER_SIZE, 48);
 
+	/*
+	 * The firmware handles at most one period every 5ms. With shorter
+	 * ones the stream runs too slowly, without an xrun.
+	 */
+	snd_pcm_hw_constraint_minmax(substream->runtime,
+				     SNDRV_PCM_HW_PARAM_PERIOD_SIZE,
+				     240, UINT_MAX);
+
 	/* Make sure, that the period size is always even */
 	snd_pcm_hw_constraint_step(substream->runtime, 0,
 			   SNDRV_PCM_HW_PARAM_PERIODS, 2);

-- 
2.56.0

