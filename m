Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797830140;
	b=WBoI+UElt2D7DaXg7UuAaNEHRcPfDjPHvoYYq9lBz4KKgLBabt/4gmvnK3OXnPObZmo2
	 kbM+5lNA5dDY3FsLKrNGsw5uNiAFzypIs+e51jV842bOf92+kRwLEC63WukBJ+ANuY62J
	 4LgZ/uHoB6XMxRsAywog5Ly1Qv2soncG78cfeaz6HYLQjI4YwQTvBK/azx444cyakoaqT
	 Fg+OVVfsZevslVa7l6cKR3iAW+xWGOTEh7fmlC9yclLiTq7tkq8+2Chb4gSt5Ola+olhl
	 JBhyfonyKfFIJfJhw8mH1aDxt9qdLv64fTsREiOnwv6H6C+pA/A446bi6bR8JwBImNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830140;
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
	bh=doIeGsIrgSouNMiMoZXtdjq+rD/9Eb+P78rR86pzoEM=;
	b=slXU82/6aLX9NQ88qGjH4eQqOUfWY5tUk28CqqxUQOGxJlPLs9qPoaTVVWa6dMOkux6J
	 iy9LEIGmVe86CEJmTdJ13fLA8tgmYl7/T1usDeoYTBjYl58ilQOSlXDDNiCY93ZxbGLzv
	 sif3WzU41h4FJzfgxp3p4/bTUbYZEsmFoi5uKR78wFgY3Sj95YzyMUWMRjj8pTCEB8g/0
	 wzURUL0CbO8BYIqb46GyXGQ/Z0A2+vgI7l+ZRwWpsnh+nyeO4amEXNCTGlQcKPcBkoxcU
	 Xl7YQHQfVPbTDGiHstYIhaOdmnONdYwrVmVyTo1oaFxxFtuBEks3iHbirvIIy510LEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lte5kR3v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.65
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010065.outbound.protection.outlook.com [52.101.201.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C3606A338
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 05:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461C3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lte5kR3v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GS1I4RYJsS4QlbX2osOxkObZF52ROKpszmtodqrm8bo6aCRiUi7c1pRgcvo+vjBK1BckZiAnu+bwAX6Rm6VpxgPRbAOzGS5CGODPe9QhLW8ecCaMUflolpsC3gD1X4brcNIhI7aCG/oV6PAyb7jOIoGSdyIxJF9Mq6Cqw9rxw3f2e/5pXWMIEoiKwjEpxWvvlL/gyF/cou1aFUORjDVBaRQBgQJzgSmy04jghB/1dUeJHtDYM2QEOXi58Y4wSHoc/Z9j1lJ00RZ1k5QMymSFAaeP8tGYNm61amN5bz1a928NgkJzeFw6uagvb4EyE9RYCYJBRWGjYYdZh0a/KNcq+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=doIeGsIrgSouNMiMoZXtdjq+rD/9Eb+P78rR86pzoEM=;
 b=doN4+pLoAz7AtIe4IETm4Dn2j/hRkMKJvRkHfn6PyJq8ePJmot/4gdbFotDNlb1ib3i4JWnSNN+/NNaXvJvc2ZTONK/2SYBuhMhNwuOrStsIvi2uGgGD1/07LAnfYKILSkagv3BlsCYWfkDi8MFUZjjLh/Ao6IjyrY2EuH2lqtDDnXu0LflNzXUPkwAxAW/XGG8YkIRVNCSCV8fba0MsB1+Ndauk/HefF00IRWkWgVbiXNmC7bfY9FZJl1Jy/oa3yyz/997MHjymCyEBe6uK7hSbL6KQPtOi9dskrZQCCELgwcgSyISsXmwgpjat0xSzblnJKtx4kMAnZ8ftsl8Otw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=doIeGsIrgSouNMiMoZXtdjq+rD/9Eb+P78rR86pzoEM=;
 b=lte5kR3vdKQ+vxgRb9VPmsWGZV9yhoXxXuoCN0ixsYHAUNReyPPGQQXKwxAb8edV5D647tD1peilcHoUIF9qMk+TqlJ3xD4qM9c+kIym3R8KRAXCYkcgvTLMup1eg1cNdg9b5gNnnpaFd584q3XzunS4kv4mQ0mcGQQUgUhN46A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by MW4PR12MB6950.namprd12.prod.outlook.com (2603:10b6:303:207::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 05:15:37 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 05:15:37 +0000
Message-ID: <b921c281-ae99-4472-8284-f982e6be0896@amd.com>
Date: Mon, 21 Dec 2026 10:44:20 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 15/23] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-16-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275134@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275134@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN3PR01CA0098.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9b::11) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|MW4PR12MB6950:EE_
X-MS-Office365-Filtering-Correlation-Id: 11704052-68e6-4eaf-ab38-08df5f217291
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|6133799003|18002099003|22082099003|10067099003|3023799007|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|11063799006|5023799004|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	jgwIrie02Ykq9bpvaKka1MgKDg78JS9eRCjt6gZ2/FBh6476/19Sz/FtJvYkxZM9/eDzcBbRmyw+tk6sAfMvTq6oMwlNBdOkCbss99NTb3cOOVNhq2591XgI/5E3kfEqggn5eGqIWDXBOYVAJpK1JgIABjxymQ5lGaugETeh8nnNkoX4ieSBc1jaw2Av9xtDteNujG91eFl0xM8+HCU5KAdAgzc5rMWeqWA3/TI5hSSOiXWhoy3ws2RsX3JQkZRbn9/jT9y/Wv6UDsja7jpYBNqmutlBxgxKnk6/r+y2BUtD/freMGNXvcDsJHzVoCbkjfpTny+Cf1AcAzVQfyaa+UrSe3tjNIEWPh7FFdFBQvgrn0TPZe2g9dW4ZfRyX/FsF/YSXm7V3P/avavJPZNO/e6iJ30Umtg/mV/CCbK8qOVILni9n3B+nhZGoC4OYI92pmkIe9PNpahgahhctwk0JAco9EuJop/aDgd1CXxEYLj6uR9V9pFg3tez4Zfx89zeP5AlemDGM365ZYAhAUV3kXnmpmh+ukOdmwRBpq1YWmOd6o8p5U1ueJ8TnmaAui/ydkKYMbbccv7cdq6HtApDcZSVCyuLzPzwCNb0e4nLFQGgx+iP1VdAz6tuseQxJoJVqf80cNGfJmvzeVAdq8vrWuqaCzIoBO7e4rQ04phn8lk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(6133799003)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(11063799006)(5023799004)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VVFiRGZTTlp6UUF4dUpGNGZ6N2xNaDJXWHdINGIvamh5Nys5MjFLNFY2MGE5?=
 =?utf-8?B?WGpnUlFqOTBnYSswUXNqdUhBS205a1BrYUorY0ZseDQzQ0RtUGNmRHhTYmUy?=
 =?utf-8?B?QkZCSVFacXdvWUFIVHNPVW5wRWQ5cEl1S0RMeGQ1Sk90NFI0SUhDeHhESUY0?=
 =?utf-8?B?NlRSRVZNejZCZThyZytjb0FudHhqdlBUMVdFLzVzTWFxWUw0MWFOeWlQS1Bz?=
 =?utf-8?B?cFJhd21wTk9GTXZtTnJNa3pMTk15VG9qSTJ1MmNZdVk0TkUxYk9xWXhIbWlQ?=
 =?utf-8?B?Vm90TWNNbW84Ull0WDZ5cW1vZU54ZGZiRkFITXJDWHRZT01wTlBWM1JLSzhi?=
 =?utf-8?B?L3J6cE1TZFQveHdMbWR5NHlrMVdHdmc5OU9nTWg3cllSdURlaUVuaEZRb3Ju?=
 =?utf-8?B?cU9tZ09RNkZXZjJFbURJVTdiVDhGVUJ4eHUyb0JUMDNWWVZ1NkZHeElEUDlP?=
 =?utf-8?B?VXIva1V0eUFOUG80OS9oSmxMbGNEUEkrYUhVN1lUbTZIWUNpT2piQS9BQkVF?=
 =?utf-8?B?SjIzc0l1Sm1JL0xHVy9PY0gzWTFhNkR0cTI3TE1Nb2pQaEZDMFgxaDdGNXEv?=
 =?utf-8?B?SFhBSStKZ0FYNnh2NW9rREdLeVE1TG1vTDNWSW9nVEdvN2tQcGZGL2lvU3NX?=
 =?utf-8?B?T0kvOXlCVVJ3d3l0OGdEWUpJTlZRVUp3bzVkeHdCZ1JmNVBjWVF5NVYrUXdp?=
 =?utf-8?B?alNhNDRoNjBsa0gvbzZtUmdkZTgxL3d3aDYrME0rSWdpYmkrU1I1NE9xU2Fw?=
 =?utf-8?B?bXlKMHE0SFlCMHg2d0xVblM5WTAyTDdiUmtNRGtnY3hJbE5VRFU0MmdLSUxz?=
 =?utf-8?B?SnZOKzFkL3NHMmRVTEdERnBsbzFDeSt6UWZybHVLbEFKYmlOU2liNUMwaVFp?=
 =?utf-8?B?WW9MWUtpWXhDWjl6bEZvbUdTWlp1K3o5anVjQ21GNzJKUTVPeE1ldVFxQ1FP?=
 =?utf-8?B?TXFQMnRZM3FndXVpMGtQYlROSVAxOFFZQk9BK3QwcVFjOTZ1Z3QzTTFzRUhN?=
 =?utf-8?B?a3JydW5ZUm9CVzZ0cjlDTksyQnJ2SXplWXlGV09TRFhUU3Q0bnhKOTRXaUJl?=
 =?utf-8?B?YUNuMnd5djBFQW9xbHFaUnlGZklUQ09tNHRHaHpzOEc0RlZBV0k3ZGp5TzhE?=
 =?utf-8?B?NExqTWZjUE9NUlpSWHFhS1VEZTRKdFVrdFM3UVNqRU5VM3BNdnZ0UmRTV2hC?=
 =?utf-8?B?TUtLT29ibTBrMkpKWk9sbnZVeTByalE0d3NpVkxoQ3o0Ykx2R1V1MUhyVW9o?=
 =?utf-8?B?TGU3c25ScytjQUY3am1vM1JxSE5qK3FXelB5cjNYeFh4Mk5RZTY0OWhkVGZG?=
 =?utf-8?B?NllPUFlic1dJME50a1c4YlRHT3EyMTRXQWZiR3BpNlRsOTh4UDhpcGp1OXYx?=
 =?utf-8?B?N3R3S1N1MUtTT0ZEWDI5UitHTkRhVzdZbkR5T2dYcGhZdmFtbkRkakZjclNI?=
 =?utf-8?B?a281clplTjlRckladXNXKzgyMk4rdTFBVVZvQWIyUmV4akVpUGdUd2RZc0NX?=
 =?utf-8?B?YnhJeXBEUzdnT0JqSGJ0TUwyS25KUFFOYy9FZGYzQVlmUXhxUUFaTmlJaVB6?=
 =?utf-8?B?elU4OFhDUjZmUkgwcUJhVUNNaThTZTNNcmordXNhK002em5SVFg2S092ZXE4?=
 =?utf-8?B?QTdsQVo0bnQ3cEpMVnJvemVteTdFbXBERjhEMGova1lsbVh1ZDZUQmQvMUQz?=
 =?utf-8?B?LzRNOUhrRHNZYUs3RGRONUxaM1B1ZWdXb1RIQ1lwQ0VWUjlkWHNNZnZDcU1O?=
 =?utf-8?B?Y2ZqOTE2TGxJY0hlNlRkaSt5QXQ4bmszQzRFSHZUdm1QR01EcmJkMjNGcW5K?=
 =?utf-8?B?ZkhpSklQTmJMbDlrR1RiWVZsekp1R0VQbjJHSnA4M0NQQXhZY05COHoyeXBK?=
 =?utf-8?B?OC9EanVKWkJnbVJzdXZyN2tWQUVYR1JCTEJWYUZPNU1wdG5zTXZFM3dMUm0y?=
 =?utf-8?B?K3hWcFNNa3lvNUU3L1o3T21GRFBQSW1SdnozbHV0UU1VRTRvYlpYR3VCK0ww?=
 =?utf-8?B?ZzRGUVNYNWtLZnd2TzZSNXkxL2ozclQzZFN1dGNmbVlnWEhMMlg0bkY4bXBn?=
 =?utf-8?B?d2Y5UVhIT2FtT0JPOVRCSm05M0ZlR2JMYW5IeERpajdWVmYrTTROUjRNRGdy?=
 =?utf-8?B?R0tZWWxYbG5Kckp4aFBkdzdZdFZRZDF6UWpxSlhzR3F4dEVCV21QQWRFcldn?=
 =?utf-8?B?c25xQ3kwS3hDcWZjSnhSR2pOT2IxaFp3YlkrWXNnL01BdlVFQ0JneUJhWWFo?=
 =?utf-8?B?eFZtdjdHMndURlR6T1ZWeVp6Ykc3L1lqenpaMnh1SytsenpBNnZub0h0UXdj?=
 =?utf-8?B?RFpPMWFWQXBYbExhREVtclpqTWI4aldXUTEyWjlQVE14Zk42ZE4xdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11704052-68e6-4eaf-ab38-08df5f217291
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 05:15:37.4075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 52f+7GGFFXV7PZbxMtQDB/Lh6OrR+gXE7uCdR/97bHQKeXnwnbMgRe1TFqB16dIaXuLeqcHdsPu2AzjI9mHyUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6950



On 12/17/26 16:55, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: clearing STATUS_8TO11 in
>    amd_suspend_runtime() drops wake events
> --
>
> commit e9834005d0464e6f77242c2a7ff74ef411378171
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
>
> This commit adds an interrupt_enabled flag to struct amd_sdw_manager to make
> amd_sdw_irq_thread() return early while interrupts are being disabled, and
> clears the state-change status registers before enabling or re-enabling
> interrupt delivery.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 40257a8d5884f..f2f5eb440c0d0 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
> [ ... ]
>
>> @@ -1482,6 +1521,9 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
>>   				return ret;
>>   		} else if ((amd_manager->acp_rev == ACP63_PCI_REV_ID) &&
>>   			   amd_manager->wake_en_mask) {
>> +			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
>> +			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
>> +			WRITE_ONCE(amd_manager->interrupt_enabled, true);
>>   			mutex_lock(amd_manager->acp_sdw_lock);
>>   			val = sdw_manager_reg_mask_array[amd_manager->instance];
>>   			amd_updatel(amd_manager->acp_mmio,
> [Severity: Medium]
> Can zeroing ACP_SW_STATE_CHANGE_STATUS_8TO11 here silently drop a pending
> peripheral wake event?
Marked as False Positive.

Wake events can only be asserted by peripherals after the SoundWire
manager has fully entered D3 state. There is no pending wake IRQ while
the manager is transitioning to D3. The status registers are cleared
during the D3 transition, before D3 entry completes, so no peripheral
can have latched AMD_SDW_WAKE_STAT_MASK at that point. The window the
reviewer describes does not exist at the hardware level.

Additionally, this is the POWER_OFF_MODE path. In POWER_OFF_MODE the
bus is fully torn down and all peripherals are re-enumerated when the
resume sequence is invoked. No alerts or status events are lost because
the entire bus is re-initialised from scratch on resume regardless of
what the status registers contained at suspend time.

Clearing the status registers here is therefore safe and intentional:
it removes stale bits from the previous active session before interrupt
delivery is re-enabled for wake detection.
>
> Earlier on the AMD_SDW_POWER_OFF_MODE path, amd_sdw_clock_stop() enables
> hardware wake detection as soon as the clock stops:
>
> drivers/soundwire/amd_manager.c:amd_sdw_clock_stop() {
> 	...
> 	amd_manager->clk_stopped = true;
> 	if (amd_manager->wake_en_mask)
> 		writel(0x01, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
> 	...
> }
>
> Any in-band wake arriving between that write and this block latches
> AMD_SDW_WAKE_STAT_MASK (BIT(16)) in ACP_SW_STATE_CHANGE_STATUS_8TO11 while
> amd_deinit_sdw_manager() has ACP_EXTERNAL_INTR_CNTL masked (or while
> amd_sdw_irq_thread() returns early because interrupt_enabled is false).
>
> Writing 0x00 to ACP_SW_STATE_CHANGE_STATUS_8TO11 clears
> AMD_SDW_WAKE_STAT_MASK before reopening ACP_EXTERNAL_INTR_CNTL, leaving
> the manager runtime-suspended until another wake or host stream resumes it.
>
> This also contradicts the commit message statement that hardware cannot
> assert new status bits after amd_sdw_clock_stop() completes.
>
> Checking AMD_SDW_WAKE_STAT_MASK before clearing
> ACP_SW_STATE_CHANGE_STATUS_8TO11 (or clearing the status registers before
> arming ACP_SW_WAKE_EN) would avoid losing the wake event.
>

