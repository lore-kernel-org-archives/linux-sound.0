Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878064;
	b=eHS8ZEnKPGD1DuurqFZWXn6KfjYUb+5hYPMOUhUkYz+5SAK89r2G1v9+bend+OG+6Kbo
	 JrXSZMuLnZu/LWX7IxLKCwmINefGBndn3kuTIc1/htARtzHmLgChs+UAELCPIZi+BeQEF
	 JXy9xVX0a9U8w3AkwbBRvx+c/W+JS62KlKuDJ3RX85xpWHs7Pv7mJeYz8mIrhUozBE71Z
	 1pqV29exvxaRAPFXqFQQrV7r8TQ9h9AQ1CdCbH0JzEiM6j5ySU0LYjCse75zXRV1rU2rO
	 2HM2a2cZ/FhYBLgkcuzJ56SMq++MQQQu6dcx/zFUtdUg9eJWvl+0iT3nFf1yE5JuZgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=VyEHfZCm6A8xYM0aC6cM7BjrI6ZfGhzvWBct+HLtyvg=;
	b=B3aye2ytZUayWjs0RcrBGw4BqL0sj1RtcbjDCjRET4E9FPkdQj9OBMt2kernmEHjw9B/
	 9N2Vc+DOmKJRIhbjTPV8+1B6pZewzuGZq3hzX8ebPS7uI0m1M5oSXtejxbzNbl8T0upiR
	 L4dwVHYrtZ7Un/sj2p2rZw0eufz+cdRrQIF+sri+WP9whczqSVqfSOn7PtE2hXmQ5bAEW
	 SVJOGLHTqwX5TaWVTKtTL2/FM8+2Rgx9cCTFmvNnM3+K2AnEqKPqDwcXvMRJVx2nGoedc
	 mWMO4WcnOFbsGAcpNTt5YCkfzDB1vhMyjcxUysT7J36B8wiGryfFIfdenfSkXCE8MGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DD8nLtr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97935606A32E;
	Thu, 10 Dec 2026 04:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97935606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DD8nLtr7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jX2+GUiPrPi62tsyOO4K76KA/j9oj9fpMSrzc9aLwry2TZSWdJoBHadRbJ4anATGK+m8/iTAuK1hsCYYv1HCrlS7+wa2rdbsDFTLNe8XynwrDGwonm/HErI45TWXBU0O3BM2jm+W0+QrxROTAyRnlRQ4IMfxEnIAgGBic1KibB6cQFRNhsNW6wLEVMEImN3gO38NB5r8zVN75H+ElP8fjZTfeddYQJtVLxtcnjVKTdyOhrHShWNnVYMoXirK7WsSZ37IvnR6ajAUiAC6gRIU0+Q+AV/GRNOoLPQpkW53akOiqHqV6BRie0qgKCnMlJosXuZB2mcux9q4l7SRu/V0IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VyEHfZCm6A8xYM0aC6cM7BjrI6ZfGhzvWBct+HLtyvg=;
 b=D4cMdh2GannKNBs9Jjhv+PVUFN9jVTg4l57svGtTplCJvhDxTCCc6WwEwrD838c901FgXH+kaA9Bt5lWAI78nJ2MNsINPxnEEqfM7ooguVt7KiLdLJs50Is0JLIgn70d+LhrtwdQbRfc0A9ZxUOZ4jSm4zhXBFUxEkcJ1FFyBE7Z56cq3uerTkN5H5+zLqOn9qGto6AQShdToHlppMva6wLFhzFhaydjAsY8mCX4LfNvXROyE4XGIwp+gFlMfwM/mCfBCWTta5Hzewa/oXUDFHCuFCxJ7CXyCn4Rao+DgY/MdMb20wMwkJpQsuDLC8T3NgYf3gvYjdvA06vT4ZKMLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VyEHfZCm6A8xYM0aC6cM7BjrI6ZfGhzvWBct+HLtyvg=;
 b=DD8nLtr7/N/Ovlr29l18niG+DrHgNc5lyCTUDPalj3bLkdVN0lYhftL0R7rT9bJRyQKoWX1U5b/1Ut+DRLN09p/zN+hiZ5VSFp4TjiO+/b4uFMXLwl1aVwCCPc2evMe74V0h2VljB7iidlMRyS/pTvrhI8ZJgwbsDPKcgW6AR6Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CH8PR12MB042578.namprd12.prod.outlook.com (2603:10b6:610:707::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 04:47:41 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:47:40 +0000
Message-ID: <affdf41a-6d96-45a9-92ae-1269930a8cd0@amd.com>
Date: Thu, 10 Dec 2026 10:16:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/10] ASoC: amd: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 wangdicheng <wangdicheng@kylinos.cn>,
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0096.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::8) To CY5PR12MB6252.namprd12.prod.outlook.com
 (2603:10b6:930:20::17)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CH8PR12MB042578:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bd4892c-6d30-4b03-2c0c-08df5678b8bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|56012099006|11063799006|18002099003|6133799003|4133799003|22082099003|10067099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	aioAfu/CTcN33IMhz+B8buNhr6oHJG65RcV2BfjpH68owicdw1SbroF9URxH7z8iG89pLVjJHi7MwlHsKb/duczK1p4o4wIr8Iph1vf1CM7Izn16pCYbLK1ACUJXJIAMWxrUqi2+yD3dOvHhy3Q5S91kxYkrC7KiDxWt6Xm993V/Ghpqe9MKjLtEcXaqrEr4tub1JdGMHnk9QN+elVkvsDyeP7Nj5aSX1ZgE4KBG2YJrBKWB2lpM4/5surqLoH5cPYgKj1dcq0Ds+F2H9dQONoLKZ2JhXchHgQkEyKg9VxHzZkSHGM09iY8hKyhnK06q/5SNjT7XyuxlCwjDy3ZUeycnUGNImzOAurgknmPiRZjIyjc4KdC6hpe4eW0yEyH6OQJP1arWq2ZxqXHzSYUcEx8yyQG7j5hog1hlBTdWqwXjSAyjuzidGjlPAziMnPyT+yyF6obWxdkWw4zZa2QTTgQFzIU8W4NufSasWBl+mQf2wzN3++/d4uR0V7+TayrxnqTy5dkPSsMtzPsQaBxZj2Io3WTxCFaLDQxukIEclwSBBQpOF+r8zvtv57ZTZaBH8Vby4ArZukYl8CEYD/UwNzIxaIgQ4iJSmzXmx+nfqUCK80qgw299/qJqTqPJPLOx
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(18002099003)(6133799003)(4133799003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGRqM3Uzb1NmTVB1TnRDQ0FEZk9Hb0cvVWMra0V4UzFQRUttalI0bkVnUU1o?=
 =?utf-8?B?dG1uaVdENzNldU1hOWo2V3IxMk1UTVdoeStUeXo1OHFTUStMV2ljbVU3QW5R?=
 =?utf-8?B?NE9RWFdWSVpOREZiT1NQeVpxcktPUnlkSmN5ay9Zd25WTnNsR0JqQ1VlMXgw?=
 =?utf-8?B?ZUJBMjZMK20ydFBiMWZWdTdDQTBVNGRGSWpFWGNzWmRIbitWZFF6bldCbXhT?=
 =?utf-8?B?MXBsZkFZZ1pWYTd0cWErSE1EMDFRbFB1YVpTSUVWZ0h1ZEkzQlcrS2lQY3Ux?=
 =?utf-8?B?Nis2Mm5qSU5SaW5EdnRPeTVqSUhBWXV6MW50OXlFMnZIVkllL3huU3RVTUU2?=
 =?utf-8?B?eUg0Vm9senNDT3VmdXZ6L0pSdlhDaVJiejl0M1JuYWlScEVUdXVzOUlaUjZx?=
 =?utf-8?B?bEgxNHlZMHBmYmhGWmg0RFhaU0xJTjhVUWtUSUNXT0Y0MUJNNzVvblJORmIx?=
 =?utf-8?B?bnpoUVJGR2tuMkdjcjNWNFkwUFRBUFE5Q1lOTitJSjE4cGFueitqU2NmSTB6?=
 =?utf-8?B?RzEzM0ZLVkRudzY1V3VNRm9aendHVEg4UE4xbGVDcklYOWUzZW9RWWhWaHFQ?=
 =?utf-8?B?UkJJYWNqK20yQmgzWGlHM1lVSlFOVkYwUVcwQ0p2K2VuUzROaUt6LzBZTzdP?=
 =?utf-8?B?SDYvYTVxSjRnUWFBb3NSVzNzL0s1WlVlcnJYd01TOHZzdzhtRmJPai9FZ3Zk?=
 =?utf-8?B?eE5rSEhuNWtRa21GcDgyT3FzL21kRXMrQ1k1bU1TVDU1V0JnajIvRFlNSUhU?=
 =?utf-8?B?bVd2MnZJSGRaSHY2M2JjQ3hiMkxXMzV3UDI4amViZGRVOTlWYzlTazM2RzNl?=
 =?utf-8?B?c0Q5YzFHTDFCWHI5NFZXT2lYcWtHUFRTdWtHUjhjZmFPWDBxS1A1TnZDbUt6?=
 =?utf-8?B?cmI1cEcweXdITmdqbllqeHpyelUzUEJrdUdzcXFjN1ZjQjdDcW95RGI3L0Jv?=
 =?utf-8?B?Q050YjUrR0dVZE1VR3RkSnJsZXdVNGRHZUM4RVpJYVZhWUU0SGVxdnZWYzQ5?=
 =?utf-8?B?TVRCV2xEYWpWUXZZSjNmeVhvM0tTYUdkVml2QUtJUXBQNFVPQmFaWWw0SE1t?=
 =?utf-8?B?OURXS2thZGxtdlQ0Sm1SK2M0UlZyb2hSSmJoU1orSHY0R296cXVaVVdFYVpw?=
 =?utf-8?B?eC9MZjRRdXh2dmZUM25tdHlmUC9xYTE4YWhwYTA5SGFVMFNQM1I3WHF0QVVE?=
 =?utf-8?B?M1dxTysvQ0ErOFlLUlRvMHlYaVVlWjFtNW4zdkVja0JWVUtsVWZvRk1HaVV1?=
 =?utf-8?B?bldCMHpVeWJ6bFI4cWJSVFoybjNDSnh1TjZRWjdialBySEpCZTlCK0xqWkxO?=
 =?utf-8?B?K0VPMWsrNDE3UTgyNjhGQUdoK25SNmZIREVPN3NkUVZML214eVVZaVhlbHFE?=
 =?utf-8?B?ZlV5amM1eS9qY0lDbUhkcXVoQmFPMitwdGxMVHNMYjl4RG41cWllTGpyM25a?=
 =?utf-8?B?bDV0SGNMSVIwSmYwRjlmVGdveG9pclhjcTNnYUdWWjlBRnNyREdISVA4dXF1?=
 =?utf-8?B?VDBqMFhhM3REOFpURlgveXNER2VDckRkSllTT0N4b1ExZzhnT2V3KzlhTGNo?=
 =?utf-8?B?YkdLeWxhdS9GU01GREp0WDd3RnVIUkw1ME0wUCtoSXpUTm51Q0Y3blZubXNr?=
 =?utf-8?B?ZUgwUlo2ZVlHVGNxUUlQbTdQZmdjOGMrTmZxTkpGWGZ4UVB5UGljZ0ZmSnRF?=
 =?utf-8?B?MUltSWx5bVJiUnlGY2lab0xEY05vK1g4aXhsaXpuTHFHSk9TY2htQU9tSUlj?=
 =?utf-8?B?U3dwSHV6ZzhMLzBkRkxxbDZ6cU5Jdmd2aTR1WjJHdFFTd210VnRxazc2Mzha?=
 =?utf-8?B?cVJWOWZpdytpU1NCQ2RUanNURnFjWGo1ejNFWmZ1dXdhM01jTE5oRTNsenJt?=
 =?utf-8?B?bzB4SE9salRSUWhyRThwYjBvQWYvOEMydVZSZFdWaHN0SFZMQlN3YytKTEhD?=
 =?utf-8?B?SmUySEtoOWVxdVBJenU0Z2l3Rng4akNrSDZrSnVHeFZpSjY2MzlXOFkwd3hG?=
 =?utf-8?B?VjBmK3U3RERQeDh1UlZEM1oyejE3TWdNK2ZIQ3E0bHhMVG1oUFlmdXROUWZK?=
 =?utf-8?B?Umw3dWZvYTU1M091aGhoeEpGL1hPNXRlWXY0Ujd0MXZPaWJvOWlqNTVhV3Vh?=
 =?utf-8?B?cTRud1ppU1p5aXVjNkNJZUUvMnhna0dCV1NDZzNGdVFPSU9VR2hyNmZ3UFlT?=
 =?utf-8?B?bnVzSUtBdzNIS3NqRGdUOWxCVGZnTTlFNG0wODVTeGw5b3FwWkozcHZZV012?=
 =?utf-8?B?REtlYklySStzMGk3S3JoeTB0b3BPbzU4em5vZFBRaHNXWlpHdUlFaGlpZzBC?=
 =?utf-8?B?MjZSODlhaVlpY1RFWlh3cTIzV0sxVG40TUFmV01ZUGRHdlpTTWRjQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bd4892c-6d30-4b03-2c0c-08df5678b8bc
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:47:40.8743
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lafu+hBj67tU5e9MJ8ikm0aXj5tJN315gk0JsUK+QnCd/wfoJ6hjlap9pV0D5i6qNPf8pPh0oJ4greBE1n9IOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB042578



On 12/9/26 19:06, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Hi all,
>
> Use devm_pm_runtime_enable() in AMD DMA drivers to
> automatically disable runtime PM when the devices are removed.
>
> This allows removing their remove callbacks.
>
> Link v3:
> https://lore.kernel.org/all/20261208111409.59054-1-phucduc.bui@gmail.com/
> Changes since v3:
>   - Move the ACP_EXTERNAL_INTR_ENB restore before
>     pm_runtime_set_active().
>
> Link v2:
> https://lore.kernel.org/all/20261204111644.63432-1-phucduc.bui@gmail.com/
> Changes since v2:
>   - Move devm_request_irq() back after component registration.
>   - Add a patch to remove redundant error messages.
>
> Link v1:
> https://lore.kernel.org/all/CAABR9nEtxzKfPEfD_ayUf5m8yMY67SEyH4fytz06UE4W1AZD2w@mail.gmail.com/
> Changes since v1:
>   - Enable runtime PM before registering IRQs and components.
>   - Restore ACP_EXTERNAL_INTR_ENB in Raven and Vangogh probe functions.
>   - Preserve original error codes instead of converting them to -ENODEV.
>   - Remove redundant error messages.
>
> Compile-tested only.
Minor nit: The redundant register writes in patches 03/10 and 07/10
can be dropped. Otherwise, the series looks good to me.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Best regards,
> Phuc
>
> bui duc phuc (10):
>    ASoC: amd: ps: Use devm_pm_runtime_enable()
>    ASoC: amd: ps: Simplify component registration
>    ASoC: amd: raven: Use devm_pm_runtime_enable()
>    ASoC: amd: raven: Preserve probe error codes
>    ASoC: amd: renoir: Use devm_pm_runtime_enable()
>    ASoC: amd: renoir: Preserve probe error codes
>    ASoC: amd: vangogh: Use devm_pm_runtime_enable()
>    ASoC: amd: vangogh: Remove redundant error messages
>    ASoC: amd: yc: Use devm_pm_runtime_enable()
>    ASoC: amd: yc: Simplify component registration
>
>   sound/soc/amd/ps/ps-pdm-dma.c         | 20 +++++----------
>   sound/soc/amd/ps/ps-sdw-dma.c         | 21 ++++++----------
>   sound/soc/amd/raven/acp3x-pcm-dma.c   | 35 ++++++++++++---------------
>   sound/soc/amd/renoir/acp3x-pdm-dma.c  | 31 +++++++++---------------
>   sound/soc/amd/vangogh/acp5x-pcm-dma.c | 32 ++++++++++++------------
>   sound/soc/amd/yc/acp6x-pdm-dma.c      | 20 +++++----------
>   6 files changed, 61 insertions(+), 98 deletions(-)
>

