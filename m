Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783724;
	b=HjnW2/5L4aIsVh672RA6oV2IuRtQ2Tb5pIhy8/L/j5l1CbNVKg/4tYqL7AMiMlgm+/fx
	 8bt9HCOfe5EjEbHk2Qkx07pKasd5nKM3W/GE5/1oocm3fE1MsEzCSdHaL9q/NVz5RbwDG
	 dwiJOlBqJvUyTBacDdXUirxFhOCd4Ou73nuafrJXPb87YkwFSacWuaIwvZDyCt5LGSJNo
	 xQU6TmRmg0xlZciTuanPp0azsZTzbd3ziDffmUgp1jT+y6tganStkxwu9wqO7J1ecf6vA
	 iVgqsfmxQZ8/yLlv0mgCBAyUFyiDnTScJn4lo/NWeiL9FUtq9nI772iZYGftWjWYE2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783724;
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
	bh=1/hFEWNTNrePqNQG12jTI8gtUp2UUrcfQj608UWMjGg=;
	b=dhN16gMt5EdqAfDP01FAoS66k65hEvrYuNlyG+vlPG9DnqPqseOb1vU5H6lOLMjG3pIz
	 9A/JBPcsg48sm4pBb0UHmipi638r43WqlRHoSWir7EObB6n5yMzMzvhwhM9WCagRJrchP
	 jckqTHNhJza26mJGGIFt4XdQntJIQxXDdkbHoFTKBm9h/H7/JuN0QhADd+Ko7v9UzUWut
	 xqQHjF3fSDm7g53Ek1BMEh4MrVovVZOHK8lKpliEUUzqynzWFND1VNZzshk2LLsKAhxJ/
	 YT9gPyY2BDFQZrKmEEcvspMCUklfdJQr9/hJc3jr1s7fZq6XxxAZCnNlE12HToayq2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DjmZ+ltY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013008.outbound.protection.outlook.com [40.93.196.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40596606A333
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40596606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DjmZ+ltY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MC+GOOMpR/pym7UlOuzxTAvQfF1jyDnUZTPl+h+avlFLMz6GYcR+sL4e8P2WjXfYIbmRIt87XXsARKmPacWXvxS0ku23I8zxx75NGpIdqVoFHCtOTcYeWxd136RQ6reNnddNXAbRoD13ksZ8B4TM2jvhE++wqRjp3/eAeVWA6GsVDnPB2g5xozo8GkjpbGNxgUTUMLfeHwTTUgbEfx8M8Ls0u4D8ihw7l8+Xpu7ySBjsjO5pt1AS/+Fq0NiuVisQOJr3kSMRuJHYLxBH+TE8NVczyKuzl+4wjh1TiJEtzMj1bUl7FyDwPNj7AGQHk5L1iKPzyJF9hUq0QZT7M8XxTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1/hFEWNTNrePqNQG12jTI8gtUp2UUrcfQj608UWMjGg=;
 b=IiFLzH4mV23Cvp7gFjNGEQUCwFG8Kbx4K4TNS1n6xiYpLJeKqdeLR+iiRFGQAUGf6J/hYK96OuYzAK/JwRup9rkwOufUw4FpoIo9uoKP3oNZTVfiq9ZGQI2nUUNcnUX+ofX2TvTZXfMNLItjlCKCZ7Sx3zLBWw6T61Jn9O6R238TP6XE7lEiFRqroLiUU7utsFt8SiXHdpJmouVcCWUCF3HuHsJreohmf8+aGuKOORYMkEzOSmDHRkH1/czc4ZWJBgWuHjDC7le2QDjDd2jClejvhC0A8da+OG66nCiZEv6s7UiKJdkfYFuX4ZpPeKEJnPrVbhhCOMMXGoRdF2c2cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1/hFEWNTNrePqNQG12jTI8gtUp2UUrcfQj608UWMjGg=;
 b=DjmZ+ltYZA1hNzx4E+j6IVSJFWE/bkP+7tGD76scRxcGrhTGbxbMkhYdZ1zU0G897Xix1sFtDyNzbZPz7N4hmSkeuL+dh1AvECjqPvpvtSqSewAcsC++LXAKcd3Q2dyuU045Yfq0W/NtlzgerNVZHvRiuh/CMr0sN6JtRk54K2c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by PH8PR12MB999319.namprd12.prod.outlook.com (2603:10b6:510:40f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sun, 20 Dec
 2026 16:21:59 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 16:21:59 +0000
Message-ID: <62ad25ea-f910-47da-bcf4-a8f7737d3fef@amd.com>
Date: Sun, 20 Dec 2026 21:50:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 13/23] soundwire: amd: defer dev_set_drvdata() until
 after INIT_WORK()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "N, Poojitha" <Poojitha.N@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-14-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275110@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275110@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0079.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::14) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|PH8PR12MB999319:EE_
X-MS-Office365-Filtering-Correlation-Id: ec234de2-f6aa-4501-6868-08df5eb55f17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|6133799003|5023799004|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	1LnxzEKThdX5Df7CIF3xnfvvptHHazCiFFCPiTHZIUUymudtzCSmlzpf1hwVBmRcyfTq/g0fEIeKdvJMArk3Kd/9nhMXGonRR2mOlf8firkmX7uq6jYcberx8e2P1ACxc5KLo8PPV9YqWh5b5ddAlkNYM0aEGU2CWyP1Q0WkDC+A3yz0eeuow7XE+qBo2isG+7ryJzUq63nATxMyhjHt33n5OoRNftIIxq7xF5ap2bRMISv9Imff07tdUq037rTTDW/+Bn10OtfvgHqbtvRIPrHDIksVscGp3+/yyjzNZWbA46QrDjVq6g9msJQ3AmT6BC+/QbnN1ulRRj2UIVQrM7sZB2lJPqXMNtW9TEXHebbDvK3BLgRIOoagUrVS1++cQBbrc27kqGo0WKg8iidHeVMc7w/UYjpJSQNn7osoTI0KVq3ZCFkxKF3FJ6mG/yEnOgfO3wfBuAmlMrFT6vmVICMtcs1XJrY/4WPWFeXlPZOlmwP0YamaH8wmoPkFSl5b1XqYq/MLybeH0QpV/M6x3oeBxO/73xRQSEBXMe2dE12U5LruJsI3u5B8DtB92hPyHhw8v7q5prT+BrNsNTpfb/nAd2i8AOnJrh1HPoO8Iaquock4MqFodPROQ37LxjrwKKtxW92ONxl/CxW6iMRlBgejly2AKLW+5od6MKMflVI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(6133799003)(5023799004)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bm4zaXpiR1R1MkhhS09xS29sWllwVWNKbEhtNXJIYWdoSUFNQ2xPMVZzTGJh?=
 =?utf-8?B?eDBNbzYvVlJtRlNGMHpGeGxNNitzRGZtRm9lVUNHRWZmUkNwb0t1blNYeU5U?=
 =?utf-8?B?NkZYaVFRQjF6QndpWjBkM1c3UCtmSjVrZ1Y4aVRaTE53bGhVcDI2ek91ZXJs?=
 =?utf-8?B?ampJWUxRQnI3S0FDVlRGUUI3akhMTnpndHdwTmMxQmdtKzBRYVdXR0xXRDNm?=
 =?utf-8?B?VHI1WDNuUElVejJML2NUOWFOMGplZ1NmelVWekRxQVk2MGRHSXJRRVlTUmxh?=
 =?utf-8?B?cXgrY2E5K01Tc0FLUllIV2g2WjhIeWpKdXYxcUJiZTFVSmFRL3ZvQUxlLzl5?=
 =?utf-8?B?bXVIb0w2TmZNTDBIVm81OEhHRm5ZUmhEVGJJcWxMMm1oRUUzWDVQVVpvUEli?=
 =?utf-8?B?eWh6cVV5SkFSRUZEWEVNN3RZcjVBTjZkeDFRZmc4bXR2ODdBTCs0MTljQm9u?=
 =?utf-8?B?SkJtcStabzhCU0pwRzVjNFFZTlUwSkM2UUJyUFJnM3MwWTRZRGxvV1pUVWJJ?=
 =?utf-8?B?RWRsb0NWOUwzckxhWGZtQkJaVk5ZejF3RnAyVEhpT1dDUVA2SGl0Z3cvc0lP?=
 =?utf-8?B?cXFOMWJVcTRHenNIaW5kY2lLaWE4Z3duQnFrb3pEeUsrVDRqTVFWNlFwMy9X?=
 =?utf-8?B?REdNYk9jS2RJRk5KOEthTytIdjZTNXBwVU5VSFRUeE9oQk1oQkFXWXM3N3Bs?=
 =?utf-8?B?Znh4N1JZb3VqT2RMeUF3aWl4RFV5eit5eGovZnJPbEdHU0JPZUo5N1plYkxh?=
 =?utf-8?B?Z1RSRTI4TDlpWE9jUkh0OWtYbTFTMkpFUndpTGE3TGhNdmVxc2xUaUxJM0tO?=
 =?utf-8?B?bS9LVTFjd291d1E1b1dsemxmS1hudVZ5MzNLV0owa1BOL1RiSlhsM1Z2dEZP?=
 =?utf-8?B?WUNwVUdmSEhPRzFVVjFqL0YrWlIzMzdNZjIreldsWWRoa0FlOEhjM1hmQ2F4?=
 =?utf-8?B?dFlvenJRWFh4cXA0aVdDMVI1aGx0aDVKYW1VcnVjVzFOVmt5T1ZXNmJDSnBx?=
 =?utf-8?B?STIvbGpBbUNBa0F5OVI3SGNYbmV6b1ZEcEJ5TWllYmxsK1R3TE9SSU5XY3h4?=
 =?utf-8?B?bWQ0aUxiY25NWmV2ZWdCbHYyR1k5ZUx4Nk1hUGp4anNnWHIza1JZaFp3SXM5?=
 =?utf-8?B?SHRDcWlsY1N0TkJHYkFrUVQrWW1DMmRlMTdGdnZlN1ZVNFh0LzB0c0ZHR3N4?=
 =?utf-8?B?R1lJQXEzWlg3ZHI2clVBTzhoYkFCNDZIR3dxZXUvS3FWcENHSDkrSnZiNTAy?=
 =?utf-8?B?Ynp1QWcyQ2JXZmRGdlpHclAwUTZhaWl2NjF5Z0E1ODlLeXVhZGxpbkZWbUoy?=
 =?utf-8?B?UlcxZitic2hDc1p4WTZXWjhLdEY5YzZyYlQ0QkRkSGxWTWxqZ0RaRStFZGFE?=
 =?utf-8?B?UFpNMGZ1cUhlKzJBeFRneTBhZS96WlJITktReHNkR0FZRHFBMDBlek83a3FO?=
 =?utf-8?B?MDB2ZU1yMUhubU1MaGxPcSszcFZLN3ZvVHVySENPbmVRY3JKODNPUm9pcHdB?=
 =?utf-8?B?YmxvS3V2QkRjeC92V3ZjNXB3ZTlhaTVlVEFtY0E5RDJ1RnpReXJJZnhLWGZr?=
 =?utf-8?B?VjdhM0ViWmxqa0l4V1JPcEV3a2dHY2VrU1JLNnIxR1VtMU83aWlEcTJpMW5l?=
 =?utf-8?B?UXlCRmZ1anlydExwMTFPOUdpNjZMREkzcEFRK1dlZWRFN08rZ0pNMUI1OUQy?=
 =?utf-8?B?UHp4eS9maWV3cWhjVS9nMXA1eEZYWHpZNXhJS3lIVHpRS2RBTFAzclBhTmVP?=
 =?utf-8?B?M3l3TFcyRXZ0Nnp4cXEyYUNIMXVDMGVzZ3BmNzN5SXIwRGQrTUxaai9QaktF?=
 =?utf-8?B?cFFNNkxxWi9LanpROE4zTGVjeXNKeTNqTjV5VnRiMmZnc0ovUFlpeXhzOHBQ?=
 =?utf-8?B?eGZGUnZmekxZS1puVTBmUmtvWklnRHVxaSt4dGFJdTFCQ05WTk91TlpXNWp5?=
 =?utf-8?B?L0ZheVNiRVoyVkdrbnd1U2dQMEFNaW1kd0lCdWFtMXNRM1h4MWwvT1BqVGFq?=
 =?utf-8?B?UUZjOEZIQ0k0YzgwdzVuL29vTitneFlLbWZ4N2hiVk1NMXd6alY2RFJLYys2?=
 =?utf-8?B?aExTWFEzSjBwWG5yZlhFdHZvWkZSLzlua1VORnplSWlCeDY3bjNVWmpUOWIw?=
 =?utf-8?B?U0tYSmJFT2V0Z3JIVWVJT3VDUVhuVUEzYjY3Nkx4RzdWenJDZkwrSWVYK3Vv?=
 =?utf-8?B?U1JRdEFHNHRxblZ3eERRS1VzV3FPZFgrOFhJREttOXJNcWpRL2gvMExWK1hr?=
 =?utf-8?B?ajY5VTBxc3RkeXgyOFc4ZXRoM0U1akk2bnp6aHlocE9obTBpZVVoSTAvK3hH?=
 =?utf-8?B?cDc2MXE1S2l5SFNiODV2bWhEMUhFL3NpdkpLemdHR2tlbnZNem9pZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec234de2-f6aa-4501-6868-08df5eb55f17
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 16:21:59.0820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bmabewwlPKwS0INkcDD4nE74KtXskz7NJyeEVZVvMvUYtdqdETeNxowyTj1Bk3yJWZifIlyiORog+RETOXp9Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999319



On 12/17/26 16:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: missing barrier between INIT_WORK() and
>    dev_set_drvdata()
> --
>
> commit 1c327ec5fbb9813e42ba67252ba78c0dbd893125
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: defer dev_set_drvdata() until after INIT_WORK()
>
> This commit moves dev_set_drvdata() after both INIT_WORK() calls in
> amd_sdw_manager_probe() to avoid exposing the driver data before the
> work structs are initialized.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index b3ac32cfdaa17..08790454a9197 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1254,9 +1254,9 @@ static int amd_sdw_manager_probe(struct platform_device *pdev)
>>   		sdw_bus_master_delete(&amd_manager->bus);
>>   		return ret;
>>   	}
>> -	dev_set_drvdata(dev, amd_manager);
>>   	INIT_WORK(&amd_manager->amd_sdw_irq_thread, amd_sdw_irq_thread);
>>   	INIT_WORK(&amd_manager->amd_sdw_work, amd_sdw_update_slave_status_work);
>> +	dev_set_drvdata(dev, amd_manager);
> [Severity: Medium]
> Can the compiler or CPU still reorder dev_set_drvdata() ahead of
> INIT_WORK() here?
Marked as False Positive.

ACP IP uses level-triggered, line-based interrupts. The SoundWire
manager is a child platform device; its IRQ is registered at the
parent ACP PCI device level.

SoundWire interrupts are enabled only in amd_enable_sdw_interrupts(),
called from amd_sdw_manager_start() -> sdw_amd_startup(). This runs
only AFTER amd_sdw_manager_probe() has returned successfully.

During probe(), ACP_EXTERNAL_INTR_CNTL SoundWire mask bits are zero.
Hardware cannot set ACP_SDW0_STAT while these mask bits are cleared.

Even if the shared ACP line fires for another sub-block (PDM/DMA)
during probe(), the IRQ handler checks ext_intr_stat & ACP_SDW0_STAT;
this evaluates to 0, so dev_get_drvdata() for the SoundWire manager
is never called and schedule_work() is never reached.

By the time amd_enable_sdw_interrupts() is called in start(), both
INIT_WORK() and dev_set_drvdata() in probe() have completed and all
stores are visible to all CPUs. The reordering window described above
cannot be observed: the hardware gate prevents any SoundWire interrupt
delivery until well after probe() finishes.
> With CONFIG_LOCKDEP and CONFIG_DEBUG_OBJECTS_WORK disabled, INIT_WORK()
> initializes work->data, work->entry, and work->func with plain stores,
> and dev_set_drvdata() is also a plain store to dev->driver_data.  Since
> dev and amd_manager do not alias, nothing prevents reordering them.
>
> CPU0                              CPU1
> amd_sdw_manager_probe()
>    dev_set_drvdata(dev, ...)
>    (reordered before INIT_WORK)
>                                    acp63_irq_handler()
>                                      mgr = dev_get_drvdata(...)
>                                      schedule_work(&mgr->amd_sdw_irq_thread)
>                                        <-- uninitialized work_struct
>    INIT_WORK(...)
>
> acp63_irq_handler() in sound/soc/amd/ps/pci-ps.c (and the SOF handlers
> in sound/soc/sof/amd/acp.c) reads dev_get_drvdata() locklessly and
> schedules amd_sdw_irq_thread.  If dev->driver_data is seen first,
> schedule_work() can corrupt workqueue state or hit a NULL func pointer.
>
> The concurrent plain store and load on dev->driver_data is also a data
> race.  Closing this window requires release/acquire ordering (such as
> smp_store_release() paired with smp_load_acquire() or READ_ONCE()) or
> explicit synchronization with the parent IRQ handler.
>

