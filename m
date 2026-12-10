Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882863;
	b=vqSy5TaXLVG3laUc/Ljj+ZzkD4Vk9dS6NTikyGID4fo6yP5ugF5kauBL1sQt8uxbuV3V
	 zCVc7gXa+/sri3uycZkMS7pVtk1r+vyV+m0ixiVzuDBpFDmz5osJ8K923X6UDtDvkxgrH
	 ltCHrSeviqYvdnt9szvUSp/MreBsXewOW6O7aqMeTA0bWnpXwIkxf9rdb17Jpq7BKdYJ6
	 ikOLh7rgyC8sJQ3H6ZbnJh+qc4a0kzBZQidIoz89+PFNoXJXMADMCIxe8noCuW62mLWFi
	 BCXE91/PMvyZyQerk7OTLPpY/wjJ/MjryB37T/5cvfznmLF6XYxw722ivpuXBA7S7WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882863;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=GqHqv4n7miYuvIGdEekxbOrbuH/4C3GKey316UsQfOY=;
	b=NOSJ7YyBE+uOTV9wvp9AjIXchkFuFlwThRmXBGS2OfcWAUXZCjSTpBwdEQC1BS2DxxhG
	 SEM7VC8ax9RJWc0zRvmm/3vH9JKokD3pGrO+Fp8YaS2PBK0TZZOG+O+K8zUqg1krW3Mh5
	 mhChKpxk65Wv0u+SyJsi+HpkEonf5cjdGOjhlKOks6SBQ+PkTzrotaleoWgNron4r8L/A
	 /BVc5xl4O4Qb9OWpONnBJfTc86m4FMcPNZkd3Ece0+/gmvpSbJ/EkWYLv5BuO/CWNxiz6
	 v2hDzgclCQilxt4nBp4hvr9mXueJrd5aL8I/1T5hlj0UphZulzDyh66yJ/dsIWTWk0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jqz5SJx9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.26
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012026.outbound.protection.outlook.com [52.101.66.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B4A606A33A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B4A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jqz5SJx9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JvKWQLhY5mlxH+ucXMZm38U9pKiLxng7GTPayuGcypwHFV0WZfTpiSOcrdtgcJ6os6ihlyqmrelInnfvajJJixTyYEW2GHt/92mZfsfEraYx6mmJ+WkE2p9cYuWPtBck0GSSFpdtFGU8u9fMOpbSLXhAg4pU5dbxLcUWUECaHwthE58AXHB4urE/OGK/tj9QB8ZRB9zjr6WMpN0L+HEn7JH1TZgigeEvc4IYduHZsijmQNvTd1QoBvEPVbidRgW+JSLfrGsSQxXKyCZfnS7PO9pBwEsORhXTQ+iMR+ngNDxaVqPgE/onoUgeLYEHsFPfSj5F/lO5ICDK02AhYi7Wug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GqHqv4n7miYuvIGdEekxbOrbuH/4C3GKey316UsQfOY=;
 b=AZuKDjImSMAzSUZtuO4/aGecD3hHMmnf5PIOmsQDxQ/7l7A0qdX+tnv8323T+9GUX78J0Al4XX8FwnHvCZHoxBn4IOQAnvOXcOIS9Tcof5afe0dzO7dCi+KwJgNcsIRyKx9VlslRW56i846OYZNyTvuc60T3TtFpeBSIgJvhF8ThYnWcthEuEGF4SSZn5ReidMq4mXkw7p43qBiUHrCegchxEISoiu/A8qdeoewLBcs4lcdg+vfyTSwIyVlfYguCn8whRvbXAdsKMmqewSjI7gaenKcK2LT9oX20dJuUgu9Zy39eTieKENxlDad90LaPk+xcoWTsq+pX5aKlFbIkuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GqHqv4n7miYuvIGdEekxbOrbuH/4C3GKey316UsQfOY=;
 b=Jqz5SJx9TJTur4JDkdmMn8YyuUJmS2Hn1wniQheTnKXJKM+jvr+CdiU7l+86Dkl223zKab4AZaPkU8Jhfs8vPOlefRnHPm/Z8TZeikY07HkxHn6xCycCORm9BTtcfbMKkcKErNNMJsIRq5v0hXsQZH/NcvD6KiCv7X6jYEMdiljsHv6eANG88dot+FtcZvNmotVpJXJ/4p3bWjyGt8XQTZGYvy3JwTFeIPmPLm3i7XIFAY8TTE9zQFvRxwUYmZ1EO+8v2zdICtXjUSvJeLNq4XW0f9OrP3GLmib7OnT0A9Tvkj3Z2ygAuJZ2GHwjK1h6qhrX7R2IJMQXI/ZFfBXq/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI2PR04MB11001.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 06:07:39 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:07:39 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Thu, 10 Dec 2026 15:07:28 +0900
Subject: [PATCH] ASoC: fsl_rpmsg: Add sample rate constraints
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-next-v1-1-b084a86ce982@nxp.com>
X-B4-Tracking: v=1; b=H4sIAJ9BGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3bT8It281IoS3UQTc+MkkyRz05TENCWg8oKi1LTMCrBR0bG1tQD
 MMRBFWgAAAA==
X-Change-ID: 20261210-for-next-a473b4b75daf
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SE2P216CA0073.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::16) To GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VI2PR04MB11001:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee1b5d23-322a-4bb1-a05b-81b8883854c5
request-id: 8d2a332f-b184-43f7-d423-08df5683e47d
X-MS-Office365-Filtering-Correlation-Id: 8d2a332f-b184-43f7-d423-08df5683e47d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|19092799006|261026140227099003|10067099003|261028144727099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261009223027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|18002099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	vJWfda7rbkRowBhsnuhCHXu0+61RhlTQJWNvXfYOrghVYnbzx/TFNhmM+hWfxhPBQ49IwKbborU4xHGmjT51ZP9o7cbrhaS35Fb3fzpIwlFRetg/Kmc/p3UkmR+rB9sWge12YIdqTDkQ0QKKrd3GRia4z7PxpDpOoJwi4yOSppXw3tgm5iT+JIuDPf6RNfP0BlQWIPj5CHoIRe779jys4Tuqo69lAxA9T85kcnOuyyD/28c0RckLXHrMlaNx1PWKPnd5jPs4rtnuurNxfctLQ77Z65OaUQD+rjhDLev0d8vt4TFI+A9ib9hTO1I7mUDgF84ok3rYE1ZFlBO5rNywhD+mgrHyrPNij9SZBrwBrShTI1YYPHLzNgHb73PbhpYbMuNmU19wm05crXmxZEaCmBD5W5jt3pYd/SaTMijhMqdL47iDUEyQR3nPXUvUAJ3fFri6W5Z0C7iCwt0/5EnBeFWms55J1wBHwxsnaC4FjKZHHnhqOybh1tTpS+m1hhONJWfXa0lVXp7cA9+jIBTSVuYuB7NSLadLpszs1GJUvqbqVO8R/cm9UdHHYCldPSdsts/gSZENxnWyCi53cIeQig2g9gw7yuAyQA28Mk8AfpgasKtWK+B6TNlvcfn2nMYIgVJ2PIUh3B/HQ8aVVG6RIPQq2uWDgzYEohc5IAUUqkc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(19092799006)(261026140227099003)(10067099003)(261028144727099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261009223027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(18002099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U1BoSzZ3QTNxUlp3VGxRZE9relBNdzM4NDF6TlNMckhsT1hZV0NMV1RFVElz?=
 =?utf-8?B?ZUVsUzF1amVqc1Ztd1N3OUYxNHdJSnM3RXM0dzhpeUJwcGFmcitJYkp6bFhK?=
 =?utf-8?B?c1hKdFJrYnpVWEFycTdCR1VuVTJvZUk2MjBicFBnNUNHUUhQVlE0NFgyd2l3?=
 =?utf-8?B?M0hwbEpRTUs0MmV5cGZTMlJHSzhBanpielNxaDhmSjQvbEpPUjMvdnFPQjRC?=
 =?utf-8?B?OWM1Q3RIcU96MUZZWkZlTTVYREQrWW9rUmRjbVQ3cVUxNWJrbFVLUHhONFlp?=
 =?utf-8?B?MTNIbWZMd3ZTekxESE5SMGtCbWVYditwRUg4QzlQYUlONi9GMnJIeWJYOFF2?=
 =?utf-8?B?b05Cak5PZHNyYlgxWTN2a0pGa2xKalRtVUgrVC9KSFIvZFF6eGtLMW5YeG92?=
 =?utf-8?B?Y25SN0d3SytBUmE5Z2k0aWF6VUJ2c25OYzU4K2xXcTFBcUNTOFplUEJaZHhV?=
 =?utf-8?B?a3NUUG5hckJ0WjB5ZGM3WEltajg5ZDlaQlZSdHp2eTE0K3VlejBHMjYwMkVi?=
 =?utf-8?B?YXZaRmk2aGgrOWRaSDVDYmNXeGlOeTltbGFGYlMxVFl4QVhDaEoyK0JBTGJL?=
 =?utf-8?B?dENEMS90aGZVaG9XbmVpWFpUTU9CNWNGQUNFb0JBTnJzYnNtTkhhNTRLdE44?=
 =?utf-8?B?Vk1xbGE4cXpVMk9ZSHdVTVU0MnV6TmRad08vUzk5ZUd2cEY3VVRDVWpleEZ5?=
 =?utf-8?B?ckYvbjRSNFAwOGg0TVFsd2gva2c4bTFYK0dkRTYzcDZPOGZ3NHFmVk5YUTZx?=
 =?utf-8?B?ZWFackM5K0UwQmNTcUpDdUx3V0c4Y2pQR0c4bktnRE9Pcmt3YmZxVUE4YW5G?=
 =?utf-8?B?ajFCWmM0NUFoTUJtMHVXL1FTY0tFeFp3MkVpUlhxeFI1RHRQTG1iWTU4ZFZN?=
 =?utf-8?B?a29FMXVZN3FIcCtGY3c3a21RZkZ5bHl5bEFhdHBMTlJoQW5JUmNDbThXNGx3?=
 =?utf-8?B?dU9DdzcxT1B1WmdyN2NjSCs4MDA5RUx6U0VVUkNWaU9BNGVQVkZmZkk2UzFq?=
 =?utf-8?B?WXBUQ3lGWWtxU3REMEVoYkR1aUtPT1Bhc3VxRzkzdnBXOGxGRTdMVElHNDdL?=
 =?utf-8?B?Yy83ZmkxZkVCQWZDNEloZ1l3cGFQMmhyRi95eDVFM2E0VWdtWHJWNEtrMjVl?=
 =?utf-8?B?KzhJODlWam55bnNPYW5KMG8rT0ZUUk1XdHJ5bHUwRVIyZklydHNXNlM3Z3Bs?=
 =?utf-8?B?MkY3WXB6dXpGSENTUEZjWVNORHJRa3JSSTJUY0N1aUFIQnNDNk9EVVZKZjZk?=
 =?utf-8?B?ZkFOU1Jwb0JqNjFJTHhDTnN0b0NRTEJtR2lSZkNrRi9vQWVGSWlNc3J3L29z?=
 =?utf-8?B?NHJ5L0FYaHZWdUIwM29sb3hRSW9NNHY3VVltS1IxLzZKNE1icUFnMk45Q0o0?=
 =?utf-8?B?Um8rY3grSDRYKzNoWVRRTkdHekIxMENZYlRwRzl4SnlVK2VNK2w1OG11M0lh?=
 =?utf-8?B?Z3NzcVdzdjE2ZEFFUHBRVEJBRmpPcGVVMXo2YmtDUldkVmFFQ1BnTlFGL0dV?=
 =?utf-8?B?eEUwbm45YmhVV0dHOC9PYmZtVzVndXJhTy96Rm1EaHcvcS9YTmtGbjgzRFYz?=
 =?utf-8?B?Z1N0TWlpWjJTc3l0Yy94alpqRDhSQmwvb2VmdHlKUXh0VWxHaERwQy9BN2JT?=
 =?utf-8?B?d1RnZnNCZlZ6blR0R1cxbWVnMTUxNTNHcWNTUHFrVlcvTlFab1h6N0daRkFs?=
 =?utf-8?B?dlNUaGJMN0E5SHRBQkNVTSszcVM0V1plUkdqbjRTbXF4OHpMRS80MEwvOWJl?=
 =?utf-8?B?Z1FHUHUvd2pCOTJjWkJWL2drYUcyOVRWMzMwNzVRUXJXNkhDMG1SZmg1QXRC?=
 =?utf-8?B?RVRpZjh4YVNsWVRoSGt0YmVaalkzNE5iSjBKMFJKT0tlNmVuQzI4SkZnU1Js?=
 =?utf-8?B?L0lHQWdsYkwvcFpGVy9ib2tqVzN2em9RRDN0SExkVDF5bzZtdnpOeGdSTWZm?=
 =?utf-8?B?bXRaL1AweHZEUzN3K0RSdWRMZDM3MTlqaTVCYXZpNEJRdHZzbzR5QklzZUlV?=
 =?utf-8?B?U3ZCVm9KUmlSWVo4UStUSk5BWHhLMnM2cmhEbUtDaXFmeCtaT29vS3dkbitz?=
 =?utf-8?B?MjdmTkVkdkhlSUxQbWpDNXQwNU5RYjZDa3grUElZSzAvaUpxdytKM2RGVDI5?=
 =?utf-8?B?amNmN0lMMGNaeXUvUWtCdVhsUmlxQWJiWStpcFBSQ3pRL3c0d3F1LzlGaDhx?=
 =?utf-8?B?eUdDQzRsSEVlNHNiM1JNcFIwZjBCSlZhdllEZjBmMHk0a0lsRkZ6WmhvVDZr?=
 =?utf-8?B?c2dUSDU5Vk84YTUxZkZqVnNiTHhtV3dlU0xGYjNPSUpIQkRCa2htR29iVk5M?=
 =?utf-8?B?WlJDQ1FmUnVsSmJrUXJUUlgrWG5WZjdWRU1ydThiM1U2Ujd0d3lqcTVuL2F0?=
 =?utf-8?Q?he3KJvjM10BH94jJAtoKwszLNiyosHZL0VtWK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d2a332f-b184-43f7-d423-08df5683e47d
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:07:38.8822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uk4QkhTAE4co4y6lWSxzJbA6z9MaSjGEW3s7iY3I7a0jBxJd8S8MTNndmUyaxrVAeINM2zBFHAHTKBeF537X3lSHYf9OjE7mpxmR1Lrx7QgX1KY5WGROJZIuFJFLabK1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11001

From: Chancel Liu <chancel.liu@nxp.com>

Some platforms support only a subset of audio sample rates depending on
the available audio PLL sources.

Use fsl_asoc_constrain_rates() to build rate constraints from the
available PLL8K and PLL11K clock sources and apply them during PCM
startup.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/Kconfig     |  1 +
 sound/soc/fsl/fsl_rpmsg.c | 10 +++++++++-
 sound/soc/fsl/fsl_rpmsg.h |  4 ++++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/Kconfig b/sound/soc/fsl/Kconfig
index 72feb0ca427a..b6fdb57084d3 100644
--- a/sound/soc/fsl/Kconfig
+++ b/sound/soc/fsl/Kconfig
@@ -133,6 +133,7 @@ config SND_SOC_FSL_RPMSG
 	depends on RPMSG
 	depends on SND_IMX_SOC || SND_IMX_SOC = n
 	select SND_SOC_IMX_RPMSG if SND_IMX_SOC != n
+	select SND_SOC_FSL_UTILS
 	help
 	  Say Y if you want to add rpmsg audio support for the Freescale CPUs.
 	  This option is only useful for out-of-tree drivers since
diff --git a/sound/soc/fsl/fsl_rpmsg.c b/sound/soc/fsl/fsl_rpmsg.c
index 7782c1e5d4e8..f71da1ed9c2f 100644
--- a/sound/soc/fsl/fsl_rpmsg.c
+++ b/sound/soc/fsl/fsl_rpmsg.c
@@ -15,6 +15,7 @@
 #include <sound/pcm_params.h>
 
 #include "fsl_rpmsg.h"
+#include "fsl_utils.h"
 #include "imx-pcm.h"
 
 #define FSL_RPMSG_RATES        (SNDRV_PCM_RATE_8000 | \
@@ -99,9 +100,11 @@ static int fsl_rpmsg_hw_free(struct snd_pcm_substream *substream,
 static int fsl_rpmsg_startup(struct snd_pcm_substream *substream,
 			     struct snd_soc_dai *cpu_dai)
 {
+	struct fsl_rpmsg *rpmsg = snd_soc_dai_get_drvdata(cpu_dai);
+
 	return snd_pcm_hw_constraint_list(substream->runtime, 0,
 					  SNDRV_PCM_HW_PARAM_RATE,
-					  &fsl_rpmsg_rate_constraints);
+					  &rpmsg->constraint_rates);
 }
 
 static const struct snd_soc_dai_ops fsl_rpmsg_dai_ops = {
@@ -271,6 +274,11 @@ static int fsl_rpmsg_probe(struct platform_device *pdev)
 	if (IS_ERR(rpmsg->pll11k))
 		return PTR_ERR(rpmsg->pll11k);
 
+	fsl_asoc_constrain_rates(&rpmsg->constraint_rates,
+				 &fsl_rpmsg_rate_constraints,
+				 rpmsg->pll8k, rpmsg->pll11k, NULL,
+				 rpmsg->constraint_rates_list);
+
 	platform_set_drvdata(pdev, rpmsg);
 	pm_runtime_enable(&pdev->dev);
 
diff --git a/sound/soc/fsl/fsl_rpmsg.h b/sound/soc/fsl/fsl_rpmsg.h
index 1b1683808507..48cd9466a882 100644
--- a/sound/soc/fsl/fsl_rpmsg.h
+++ b/sound/soc/fsl/fsl_rpmsg.h
@@ -6,6 +6,8 @@
 #ifndef __FSL_RPMSG_H
 #define __FSL_RPMSG_H
 
+#define FSL_RPMSG_NUM_RATES 17
+
 /*
  * struct fsl_rpmsg_soc_data
  * @rates: supported rates
@@ -43,5 +45,7 @@ struct fsl_rpmsg {
 	int force_lpa;
 	int enable_lpa;
 	int buffer_size[2];
+	struct snd_pcm_hw_constraint_list constraint_rates;
+	unsigned int constraint_rates_list[FSL_RPMSG_NUM_RATES];
 };
 #endif /* __FSL_RPMSG_H */

---
base-commit: 7cd3ebc8adb0183986725d8ac04dc2694eb2cc57
change-id: 20261210-for-next-a473b4b75daf

Best regards,
-- 
Chancel Liu <chancel.liu@nxp.com>

