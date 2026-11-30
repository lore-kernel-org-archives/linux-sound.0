Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079645;
	b=wJDz1cEMBouLrk+0gA8YedY3cK39U09UZ6jDKsYGlkH90278ypng8jGkEJH2JkvAm36L
	 YF8ChMuPYtvepmuS2NyoBtXrrZSQxrlmOpdGXy16clkIxmPvNk8Kfl2LHd5o7+qDXQLWh
	 zbDxE79uIPr0YiMmrRulMmnHWNOhywUX4zYV6kHj2wkyJ7WkLRBIZbzYaNZxiterUND1a
	 D88jBygxuz3+PJw9qCVRU2TNg/foXeArhF4wm97OXUwmazWR1SLTMMS5eWJ1Hg/P8QL3Q
	 EfgqNOBth+HRzZGO6MujExm73j6nz47frAHew3TgrMTc8C2+X4CNZ8Iv+L4KZyG9E8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079645;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ln8i20GIMY12pkh9oLn6lsvBjxK9hgDF0a4Yghqs28g=;
	b=bSRUQDv/QHwBtUdPOsXgbGn5wsh51x9N/qi7uCIeXqWz1FYWFP6HqyEVdT8dutyMS6Rv
	 oxeK1VxYeFwSuY/4T6V3Hfuh/ypPfMz4+kjMxXoqt32Kzh36M//q1F0x3YGlN1k+QuPKE
	 LPT+QCIMKF2bXA/HXNAdfGbUZ5KSUl/X++2cJSDtq5KeFMyeW6EUlHAcY44XUQnrPeH02
	 YyJva/WjVu9XQhGmwrg8/HRJwsPeH6XNepxAA7rDOCviBtOWwhW2xKtitirZ45tSQesNx
	 zXC4XK4QW+mK7B06G3F21GGf1z4BdQHMa+6DWiLJxCTIskPVt/WLSMCQcT2/UY0eDzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Y4OwCRPI;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="SwOcC/Kp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568FE606A31A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 23:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Y4OwCRPI;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SwOcC/Kp
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHnBQg3975463;
	Mon, 30 Nov 2026 18:00:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ln8i20GIMY12pkh9oLn6lsvBjxK9hgDF0a4Yghqs28g=; b=Y4OwCRP
	Il7sa13cLZIc000KQ+3bhgjhi133x7l/9RoVpbP1QECvtwoFGmgWNbkWYMe9M7Sa
	O3xBlftQ4CqEUhvab1GelrXHScy+TeOHU3cQgeUheeSzRPGpxctLrDC9VhisSgm1
	0bJ+UK/EOJhCyt7S7iNh8cLIa/k2rEq5KEoRr1TuB04bh0oilUn2Ao434/Qe49iI
	oBAdtdQkBVFskzqDvhqMfG0jYORXv71RI7CaFmh3YsUkfeoYdB91Em2cAMVKm4CE
	WjGP3BONiR49v44DuhBQ/RkOtMz5lkW5PRyNfsz8HMWBIb2wRtu7q+SSUu48c5s1
	djmAk8EgRPT/WQQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ln8i2
	0GIMY12pkh9oLn6lsvBjxK9hgDF0a4Yghqs28g=; b=SwOcC/KphX08032kGRkh6
	lbaZzF/Eaik6E8R71y7rpOYkgt/Dg6PwxS00cWrDR95DtrXKM/AGIZI2g2tFJVTS
	CzepCe5GzvA5lrqRJdJ8nBZ1zryVAtQpSTpf0l8VGbxLhDkW2pkuhuWcZe6Kuv8c
	d7YAsFvP6L3vNi2+MwE+0dIUhce23+8BdNF0kG/lfNs1zbLPFfrTMcTZsmRV3p8Z
	WF+q3z+T62EZTyoO5TOgGCSmKN1oCFN5IGLtEchAeX1XuwkwmaOvC4MTgFspZrxi
	N0OJucJbyQatV1YvJfMOgoXGxqAyjI0Uo/q1+4rfxh7FVITrEFX6VxHFpAjzABGL
	Q==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010007.outbound.protection.outlook.com [40.93.198.7])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j7skdtxtr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 18:00:36 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MNlUDJCRisFo+hD7Yn3tUMtOgsqZLsQja/CHT3ygvdOtzB+jkiXEwG7wMZHPxM26Rt5QS/+RftJ9t2hyLIYPi25Q7MAb8b5CXze/A5bNGqJiTL4nY6ltInPbAKbQM1xKBzav2Z0Zb99yS5ApNih6vi/nRWxNEefOpmx6NVh9ddAdZSZ40zcwNnF4zbhuZxJWrCvOFxYhw+PzaQKxttKlTVCpktYHsWjxOESQh7iuwll6l4vTlyenMyGUImnMvGFJE1j7OD7YAiTJ5zGty7FUpU6AX5OZT4HzLiig8yAu7bC5PwRB2D9KslTzcSy2mGYXtq0+YP5aDWOozPjlgRo+Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ln8i20GIMY12pkh9oLn6lsvBjxK9hgDF0a4Yghqs28g=;
 b=LG9LutlxIGuDjC2l2eH8CTqARUn/bKhRHC8UU/HkW7iOVAqr1KxE/bHeZ9jNWKlT5ofzH+1Ffzc7/tyFAwvCF9ZWJ4/7BUsvg3goS86VuJ0Mk7m6THKm9Jb6YWo0AzS+91q9U6ZR5KoSKsY0OD8dfi76NkWehcF6tY3hVz5fJBRUNOQlAgwBDmLSV0ZutD1IW+bmSh69xnhtp+6W+k9+NqRvYrCUpL4E6uwH+jV3gBhIjdl1Z/emTT8Ww1KjuPQ2+GvmF3hGH1CjoqHtWdHrYaVyp1Yc5/y0DctgDe4RKIDMOrWMcRtF9CSmu5IIfpBaFe60lG8M/2jcAcz55mZPXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by CH1PR03MB8143.namprd03.prod.outlook.com (2603:10b6:610:2b1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:59:25 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:59:25 +0000
Date: Mon, 30 Nov 2026 23:59:22 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 00/11] ASoC: rename DAI/Component list name
Message-ID: <aw3_tUflB3tVBcfF@analog.com>
References: <87v75jqh7j.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87v75jqh7j.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: FR3P281CA0104.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a1::20) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|CH1PR03MB8143:EE_
X-MS-Office365-Filtering-Correlation-Id: fdb7a353-03bd-4684-73c2-08df4f3594b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	5o9esZyhfvFadgbn71Ar1/54YjY/+kpQEhwR0be6oT3uvvVTKqKKJ9QBjbCQqzAsJZRFrwcnFVuxIkv8UbcqWFlexxhIKyXEwGPDrmcv1nqMLL5uZXL4tqzDag+DmbhuqEoD5Ytnvt3CO7vuiKby7rMH2kWD/dtZzRQeJEzT8Dwi5nZ7efD0u4TI9VoNA1fqN1p1aIPyZghgtQ5db73GKCX5Uw47BfEt9/l4mSsmId8X6c4uwp0k49/Xk7fVmbN5M90Xm4YGWnigB6cgyUqbGZXCBpoHXZggvveZZ4K3c/ZBPQHWn/0xkENCCnYwlKKMcANGIpObTVQVriBCUm0L2vayvCW6KyjfZpdnsh3//66Lt4Mk7qrZ8d64HpQSjKpcUB+rPeQPfHljV25xIQIm6HLW+sU0AGrCcvinFjngWt5wMUSSH25n6MMnVTMd646QGhPToOW9fWZ6/Sh6iEmDjESRWLJLRKUY57EKejoRvluFv8LJIbCrhB3bHfyWiAoNxaJpq2tLgevQKkLQatgm4VarKxHwZ476w/cE9CONtPsB2zmYh4X+IOmMBYfOBbC0NoroPYMMKoK3fZ94Gjv+mIixgtfqUn8hGtICpo8vBYVU1qdZVXXGpCXoUECx4xNS0unpGBrpoWsXnUIB4vRHSl9G62RLhgLL6pjbTthFEgg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFg5K3JSZTFkNlEyYnMzWkZYZlYxQUFVQm1lU0lXRXl0QjUzeGFac2R3Tllv?=
 =?utf-8?B?M0svVzdtaUYwTVg2ZlI4VThXMENnUUxXdklqOWEyVytZZVcxQUdSNWNmTFpV?=
 =?utf-8?B?aU1QUW80QXlva242Tnh0R291Z01ia1BQaDdINURoVlhHRyt2YTVlYUhmNWxn?=
 =?utf-8?B?Tkx2N1VOc3BBS0didSs0UFRtcEU2VkVaUDNhMndDWjg0WklKbEY3SjR2clFD?=
 =?utf-8?B?cUE0aWF4dVkrdko1a0RrV0VXeCtkOEtSMHc4ZjRzUXA0SzkwVmV4cnBVMStJ?=
 =?utf-8?B?cUpFVmppTXlWY0FVZzZMUFpiYVkvNVlSdXBpMmZmS2hzMjh1L29LRDdTS2Ex?=
 =?utf-8?B?ejg3VTB1WU9pRmtTbW5FV0M0RHZCSnN3dCtLa0Q0SjhOcHVKZGJkUWM0d1Zs?=
 =?utf-8?B?N3liUlpRQloraGUwWnlLYTBXdFlRTjk5eVRseGo4SENybzMzTlhlRUMzRXNT?=
 =?utf-8?B?dERqMW9NK2hzbzd6WEsrakcxeHlvT0pMTGhtcytvcno3TkxZOTBSNitKWnkx?=
 =?utf-8?B?VTdvR0hraGhpTzNpNWdBang5bXd4UkQxOTZQKzZOamo5eUxWZEhTRTNNbTlQ?=
 =?utf-8?B?cHB3VDBuVTFOdVcwbkZ4cUlESU5HK1RKc2FuSExxcWFDcWs1T1ZXaXBSdWVR?=
 =?utf-8?B?cThBS3JhODN2dnJoTTk5ZjBtTkF6WXEwbFdranNiVTFOakYxSUVXZWRreXpQ?=
 =?utf-8?B?NFZmYUNOTGJDbzVWaWVqYVdFaDZtbEttZWllWnBaZ3dhSGI5NFJZeHpTdDU1?=
 =?utf-8?B?Ym5xOERZb1ROQVdRSmdzekEyaUdmWFZ3R3FCd3pnZ0ZHM2VIWDZ6ZXdmUVJw?=
 =?utf-8?B?NkhWTlZ6NE1jY1k4ejFZbUYxQko3c0VyS0oveFJESVp6US9vYVpuamQ3WWxy?=
 =?utf-8?B?cGQrOWVVY0J1c2tYZ1pGRmNEZ25hWE4wUFlTbkZvZDJCYUlIdzkzRVY2T1ZD?=
 =?utf-8?B?UXhjb0pvTUkxeTJ5SnBSVVF1WXN6TTdwSFRTZDFiQ0RGU2ZKQ0VsdlAzRTJE?=
 =?utf-8?B?MG41YStWZW1iemhwTVNOTUYzb0o4U0JoZzNlTGZyZVZlQ0JmajY4LzhtRWdM?=
 =?utf-8?B?WVJJSTlabmN0MTJkdDVzSzJVZnZEb1ZGZVRYMDAzS1RIM3g4RTBDVkFYNHVI?=
 =?utf-8?B?VjlXeGpLVUVJNEVYL2dJWHdnMWQxazllRk9Ca0d1dkJsSnZpck1rNHMvWWNi?=
 =?utf-8?B?QXMvTnRuYm5uaDVBamdhNk1hRmk4V1dEQ3JTeUl1K05rdTYzdGtaSUZnd2RX?=
 =?utf-8?B?S1JQOXdMd0VkNFFtMmgvVXRGb004K0xabVhMZ1YxVGFrN2NvckEvVzRzUlBU?=
 =?utf-8?B?Rzl4b1UyWm5iSFR1TFM4d0pDc2ExakhCNitxR3JRZWYvOWI0MjF0cUJycmRy?=
 =?utf-8?B?cmVwVmJXLzBXbGptMUVNNDBSbXYvRThkUnlFNmhpWCtwOXo2OUFoRi9BWk9Z?=
 =?utf-8?B?b2puZGZUc1pJMnUyR2IwY3dmbDVNTEc2VkcyMjY5YVdCYmlmdzBIRXlzcWw3?=
 =?utf-8?B?L2xlNElxUEY4dm5nSTA2SmlBVnJaNEFZZGJ5cDZzM1Z3dlpYUWF3dTRSNWpj?=
 =?utf-8?B?WStsK0Y5L3N3L0NOdmU4NlZkVXBzUnlSMWZGTkZDNGhzWDVKRWpYL3RoUlJF?=
 =?utf-8?B?RDAraDAzYWc3Y1dhVXIrdTYweTJpdzN3dWlvZkhuWksrdmY3Y1UyYUhrRUhW?=
 =?utf-8?B?VVo1UEVjQzNFNnRNWWU4MW14bm02SS9xa1dXSGFSUW5rSzVpM0NFaXo3d2ht?=
 =?utf-8?B?YzNNRnAzUW1QTGVtMG9EcjUvRTBKSTNmTG90ZVptLzZCRGVMQlZ1Q2xKRTNj?=
 =?utf-8?B?aEg2L041Q2lQZzFra000TjZYc3dXblVsQnhHdytqZlJOUHNYSDUxaTZOMTZr?=
 =?utf-8?B?UW5HNjNlS21hQlp6VGdncExJWXk5SzZVeEs4Y1Y2RGJQdXh2aTZtaFJYNVdt?=
 =?utf-8?B?OGFQN3Yrb1R2dTRxeU90a1V5WVNPbjU4MWZGQVRsU3JsUVVuQ3NzUVI1L0Fm?=
 =?utf-8?B?TjJhb2dxRkMxdld0M2I2OE51QXBpclArMXQza3NjOFZYdmlzbVlId0ZZY3R0?=
 =?utf-8?B?RzAxRTZSYVhxLytnZW5Yd3gyM2lpOUtQSzR4QU9ZY29xeXNDaXZnVWVuT29M?=
 =?utf-8?B?dXJyVkVseDNlS1BsMXY5WEEvUktoWWFzVVpEMWdtUDBIME1hVU8yTU5tc3Nt?=
 =?utf-8?B?UjBiZXV3MkZFVnlsNTIzd1JrMkFiUEwrcVFDU1crWTZtM3VnZS9ObGZ6TjBN?=
 =?utf-8?B?dUY2S25rNEZFdWRFdTNiZFU1dFR0cFRuNVNNdFozbEhySUVjSU51QlVNdEww?=
 =?utf-8?B?d1dWcEZEUC9ZOEFsbVI3R0VrSGZmNlFEQ0s5UzBQVFFVTHJkd3l6UT09?=
X-Exchange-RoutingPolicyChecked:
	O6b6nN4p0Qo/j+/i3gkADJJ9d5iv6qFjXTpbR+zxM4gIgYsbviZjZejGCyCag/Xr+bPp4ivZmenf0b3Fog+7zigSg6bm6BVqZp0KBDlOLehPgvaN+t6jlvl5Nv+0ViEVhhEcZJ7mR6e32v37o7rqtz0t1ZmOc2GrEsxWPl4nUqUwfEqmKH8eErYW3lgky7hVqe+3dK+HBxB7xqyW7grNjeZU3+DblvNm7x2e8BTWoKwlUIaqEcjBXTY83ArDh80vh5iHbUVPRcZF5ckJlQ/zzv0jLhiioOaInRN5nYt2lYs0KuWiE40DYVc2YYShHJyRSUFmfzh3XHulhpFh/6BIrg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fdb7a353-03bd-4684-73c2-08df4f3594b5
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:59:25.7896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hFRl3VSaZsS1c34FdiYfy6q2eXL39SMYZzZWcvjjJHu26+C8X4CQBIRlxKsW0/bF2MMXz5En3nKYsWJ+Ve1V1xiH4rGrpQfWdAYn46sj+RA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR03MB8143
X-Proofpoint-GUID: xra22hpSfjnxUArwuj7xprRRRSPjmqsZ
X-Authority-Analysis: v=2.4 cv=c9U+0h9l c=1 sm=1 tr=0 ts=6b0e0014 cx=c_pps
 a=r+591f3cnXeovruRxJw0Jg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=BFR5PLqRJAW0LXmNgnIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MiBTYWx0ZWRfX8SV6Bhml2c9N
 6XoghZ5e28bjAn7ygED35PRpzG1btaMPTEb/E4uBGeAzvnUw3RWel9gpAvuUAzMCSLPLQMTZLRq
 wuXBqB47r3C5cJNQsFt3LtNQsFjTWBQuYFA9laWth+L0fUCYxxHY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MiBTYWx0ZWRfX+PeJ5nSF9ISf
 F+VGR5ZtR0lKo14zJ5uTLumw6fWIC4sY1Hm7vwLPDb9b2TKsIfxLMxf7EPy7VGjkaRpSL5lJaSp
 yRDe2MRe4LENvDrA18mFG+QMWJLjB9zq2zcxSOchKYlyqvaqvPMZaoNTh4KDg7qAYZncGvKvBIi
 fkFprKBJepxHRxRHvax7LzlB4XI0lavHgnWeC7T3E6kPVu+PeP3kMQ/6Sl9HiegvCKu8XEBCjKs
 mKiqDsPT57WcUsXrEHNM8KY7gvfsdXPd2LGru4KkR9Cse5uxDa86pBMlDoxccaceC7SQ7wwVBRx
 9AaMZb6IyshnbCZYjo4BTyBxxEFFOT0MGyA/BL3wvdwKzO2b+noyZ+F0gKzN3fbIGZQNehAEOfq
 UGw/PluiG075QbP70yzqGc127p56mJGjov1tCAl62TVEcupFOC2Yeb9s0RwuURpP0cvsSNCxVta
 bD0INnYg/v2m6K20LVQ==
X-Proofpoint-ORIG-GUID: xra22hpSfjnxUArwuj7xprRRRSPjmqsZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015 adultscore=0
 spamscore=0 phishscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300092

On Thu, Nov 26, 2026 at 11:57:22PM +0000, Kuninori Morimoto wrote:
> 
> Hi Mark
> 
> I'm now posting ASoC Capsuling patches.
> Current status, and this patch-set postion is below.
> This patch-set renames each list name
> 
> x: done
> o: This patch-set
> 
> [x] move DAI functions
> [x] add new DAI functions
> [x] move Component functions
> [x] move Card functions
> [x] add new Component functions
> [o] rename DAI/Component list name
> [ ] move Card functions v2
> [ ] add new Card functions
> [ ] adjust Test
> [ ] use new Card register
> [ ] use new functions on all drivers
> [ ] Capsule DAI/Component/Card
> 
> 
> Kuninori Morimoto (11):
>   ASoC: soc-dai: rename list to dai_list
>   ASoC: soc-component: rename card_aux_list to aux_list
>   ASoC: soc-component: rename list to component_total_list
>   ASoC: soc-component: rename card_list to component_list
>   ASoC: soc-core: rename list to rtd_list
>   ASoC: soc-core: rename list to unbind_list
>   ASoC: soc-dapm: rename list to dobj_list
>   ASoC: soc-dapm: rename list to widget_list
>   ASoC: soc-dapm: rename list to path_list
>   ASoC: soc-dapm: rename list to dapm_list
>   ASoC: soc-dapm: rename darty to dapm_darty_list

For the series:

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> 
>  drivers/staging/greybus/audio_helper.c   | 10 +++---
>  include/sound/soc-component.h            | 34 +++++++++----------
>  include/sound/soc-dai.h                  |  6 ++--
>  include/sound/soc-dapm.h                 |  6 ++--
>  include/sound/soc-topology.h             |  2 +-
>  include/sound/soc.h                      | 34 +++++++++----------
>  sound/soc/codecs/wm8960.c                |  2 +-
>  sound/soc/fsl/fsl-asoc-card.c            |  4 +--
>  sound/soc/fsl/imx-rpmsg.c                |  4 +--
>  sound/soc/intel/atom/sst-atom-controls.c |  4 +--
>  sound/soc/soc-card.c                     | 16 ++++-----
>  sound/soc/soc-component.c                | 28 ++++++++--------
>  sound/soc/soc-core.c                     | 22 ++++++-------
>  sound/soc/soc-dai.c                      | 14 ++++----
>  sound/soc/soc-dapm.c                     | 38 ++++++++++-----------
>  sound/soc/soc-internal.h                 |  4 +--
>  sound/soc/soc-topology.c                 | 42 ++++++++++++------------
>  17 files changed, 134 insertions(+), 136 deletions(-)
> 
> -- 
> 2.53.0
> 
