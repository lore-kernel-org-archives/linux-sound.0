Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607499;
	b=mGakHMz1PHaEr62FNC84lEh5Tal3n6qgjWMwosO0ucmICVfHTdx8F6FqtfUZTUAZPTHs
	 +wi5eT2hblDUwqCstEYHQ+FIsrKU5evX5k8jQ944PDNErB7tMsaX7chDcGO9buazEZzDl
	 8f5tMxdUj5ZZh2Sd04GszFq0+ji6i/HkzEFdGIvAdZrwxzK2XgpoWsXtddLzdg8hTEC6m
	 wiY/Qw5EYpMmyDmisX+D+1/NZ6x+rchIp3IZxaHPmu2ANuvyMNcmTaWk0N+q2IQ8WTTCB
	 hJFma4qMMFxrH8yFv5IBLchPcJl7DFPnzN2jUDZcK1tAB8QAZgUEyMLinm4L0ZpfX0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607499;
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
	bh=JkZSURzG3G150iQkYistNdHK2R1f4FyD0vP7DUCaAkI=;
	b=bcCD0Ln82sCRLMRfUAPiKyM9L0RA/q+tnV7gzFCwHSCbKK4CVlznVt0aDuFc3cwTFdJq
	 KgoMTA9LlXLO48/d7QPOIVkUrjbDZEVO3Wp2Na4IBEW8QlO+DTZSKEz+Id1595NUo87Ff
	 TGdFrx/FtI1tQ+YC6izYhprI3WcfiwHW7UR/QQivSmwWj2GRjyWl0ey0ChP0mTuwSTmeq
	 SP9yRjfN4DDva5EVO4gO+H29uS5Wkj3jTunAcmK7GdpMz0304jLFuOyve0poTz1aq8HfM
	 WIUs7LaA049ANvjrjm1jV3kgrAc9tYbEDN84dSSHV4XzZ1p6wGDA/1Wj1/+TQQSDbpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o6WlF7mE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010043.outbound.protection.outlook.com [52.101.61.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E9A606A697
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 15:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E9A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o6WlF7mE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Py/ENVkCEFPUCxHe5tMBYJMfEDmg63jNwOo+JNvWX4KHGdEFMlaC6ub01WhWpl+sJb9MlzVhR/kqqR3j3SuoacX5d/Eo4iz7KejZkmslzfcBqh/+t7Q0efZ2bscj4DODnKnUq3w0PmF0CQjGACmhppucI7uCZl9Hcy87XTdz7yehPLSpBw2UZ/t8rf0USms3/qAbz5g8zVCcE6jWzy/fwOeYdmgjXRkUPeDlQBt5hE+YTr/hj9kJVp/JQzDbXheYL8T2G/HxlrIh6gV5sUtA1dUJ6aTtYsSX4zlyIDLlun+HFK8mf7BiJjwK2Cu3xNRG1fYOmEy/nKxq4AzYfikYOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JkZSURzG3G150iQkYistNdHK2R1f4FyD0vP7DUCaAkI=;
 b=RKBs+cYzBScWiX3DqklgSyxplGagNzSYZNwZezTimGNLOYr9PaOlt881FP0C/GikMrGMVaE6fm7MqPC3RLhUcehy7i1xP6uYQqGLuG33LEMfg7CfFWmyL3+3jaUKSNRjS+Gv/07ON/zNDnkkoSgxlqNNz7Ga8qBv4MXoLdzC7E+IwC0ZUpVxdvzgUDV7S8ipB0pTKH3xMCPFFfNtDTbR21N8oOxJwQqhbW9y9mqoR+TmRn16FD37YRXEw3THqZTB0VVIdZFEsgnDvjomVGj3zSMJ6+1pA2Ms3K4fdZMKBYIrfEa88dhRAIZMKOrJfBYdLe+3LnmPn4GJMdJLIRn2Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JkZSURzG3G150iQkYistNdHK2R1f4FyD0vP7DUCaAkI=;
 b=o6WlF7mEkf464bEK1zpo1hu+v+OzaXPwh5AyUa0BzCV8odx4T3ESW6C5idOWSUl5Mu8CVegOrs8s7c1CvZjfqsMjaqlw4kFlV7U8EY61ovxv1XxBdjFhD/T7HieeomLgdDcVF9tL5THYMvPYDgDacp8kpw3HZD0hoeNO32d3Z5Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA1PR12MB6993.namprd12.prod.outlook.com (2603:10b6:806:24c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 18 Dec
 2026 15:24:51 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 15:24:51 +0000
Message-ID: <985155a9-1d55-49e2-a4ab-d5f68d51268f@amd.com>
Date: Fri, 18 Dec 2026 20:53:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 20/23] soundwire: amd: fix interrupt gate and work
 drain ordering in PM ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-21-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275139@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275139@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0044.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::17) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA1PR12MB6993:EE_
X-MS-Office365-Filtering-Correlation-Id: c092c1dc-4232-46b8-f69b-08df5d1b0ed8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|6133799003|56012099006|4143699003|11063799006|18002099003|22082099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jWt6wAa9V6k61j3Ujwh0c+Yk2wPkNZ6BpeSGl6tm7XvDHN9ywEzkHNeXmrqwGKw/sjKxTkUlwmDolpM86bac79uuYlO9KqSlBI+9Ul+le1oXQNbCuWk5gTXwRur/p0pGarrTBuOqWg78VEZVZZi1z2sPnTp0cUG+A54zGjUFZCZLBgIx5sW0Mdt5dfeZRKUAsu8r7OZ/0DLNiAw6gdhPXiI9nDapHWWVnFHeeiX/f2RH3biB/UrrFen0MkKSBty/VRZZwL4ihTS1GdXknRTAMyOExfSQSMt9BN6Oxl+7q4fLv0y4VQxvhEghWpPZanxInZPuuFbQUkJRVhqInBEGeUEQxqhVOr+9DTvgHqU2lVpnJBh7b9vNDSEFx6vJv+YFsYyQNPh8EtIwHz0kp2XWhkgDPKnLIclWtTr+1kzPPmoEQILmE5QPBxwRM3y8fcMs3flv2fLKi1sbSP6PXv6a6mb1URc/r5kIaHpFQpB/5/a/nHD1eCqMvyzHeANvIKRLzXYZ7wH6Z/RejkugEXh/Ca72HDC3icu00HEf55ptf0RMtJlZqiDRwd9aSEJiT2M/8LeupOl8LcTaWjUK6Gf4R/XJW5i8i5FRnl2qyWx3Q31PlriikHo9HNJGM2lMYASV
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(6133799003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3lKNGhtYmxIM05MeUM2aUJodWc0NG12dFhlNUU4SUIwRWMxYXFKVXVUS3BD?=
 =?utf-8?B?NVZpMS9lejQ0eWFPbjE2N2NjUmhrbWZWODFjclVwWTh3cjdGYUFTY2Z2YVNZ?=
 =?utf-8?B?R0RRY3lZNy9lTHpoZUNGR2MwZ3FKY0EwczhFQzlLS3VsSklUZC9DSmhNTWU1?=
 =?utf-8?B?MllNdEs1aCtCMmI4TzFwSW1QNmJySFZvNEYvZ3lSamIra3hraUxJanJLa3c1?=
 =?utf-8?B?RWpFanZnNDlxem44SDVGZUFiKzhTNkkwcktVekdrL0Q0dUU0UEhIUVFmKzlu?=
 =?utf-8?B?WkxzSG95eG5ncXQ2Y3BjRzRGN1p6d3hHL05mOFdrSnVRN3pjd2E1TXI3VTRX?=
 =?utf-8?B?N1V2Q2dsbWZya3Z6bXBhMGVJMm4rM0MwWHM0bGtWRTlyRHJ3MmdCZitWbExy?=
 =?utf-8?B?WVJGNURWUmp2Qjg5WW9ZK0w3Y3Z1VnhUU3BLbS9TR0xNcml1elFYby9kT3Ur?=
 =?utf-8?B?OG5JRVlvYTFHaGFMcDJjZEw0enF6L2psWTlQd0txeXVZMy96eCtIRXNIOFhR?=
 =?utf-8?B?S2p1MVJ3dkkwNGRMNHk2Zkw5d09oK29LbXZYeG1DeTBEOVlpaXp0R0JQZDU2?=
 =?utf-8?B?VjN2NWs3K3J4bHdCQXYrSDlLb0Q5bkxhNzNSdVdiZ0dBajZKSWQ1cHdnQVRx?=
 =?utf-8?B?SnpPSkliNHlRN3VuSDNxdnVaajRxZjg5azBvbkJJWEsxbDIxbFdHd0p3WWVm?=
 =?utf-8?B?UzRWOE45Uk1SNFVQdDBvMXZZOW8vTDJjMzhMaEFLaVJ5MUpkWXhTMzdDWjE0?=
 =?utf-8?B?OXpBdVVueEp3UXhpQ2lITHhZcTNFWXdNNmh4STNtR0hKa0JTcUg0QTlnejQ0?=
 =?utf-8?B?aHdUcHcrWXVQUVFBZ08ydG1QVmk5UkdWNC9McnhoNXE4SHo4KzY0OUM1Vmph?=
 =?utf-8?B?TlpBUDdjcjRLeDMrMmlxZGd6MEhkd054N2lkOHlTeWZVYURuRS8wRGpReXJo?=
 =?utf-8?B?VEpPYysvV1BwaTlVRHk3UTVzWEFkTWpPOWtYeWlQWFZuRytTVDUrbVpsSzUr?=
 =?utf-8?B?cXUrWHlBdklaUnpQSXBGMU01cDZETXhkWlRSS3N5MlNkb3N4cWtsM1VkekxN?=
 =?utf-8?B?elpQRFV6aEc5aGIxNlVlbkQrbUQvNkRRamZWUldZcjUvYU9nTVI4WUlnZUpy?=
 =?utf-8?B?RVVRNkNFcFhEUnhxa0JYOC9VNW90bHVBMXRwazRyQ3Q3Zlk1eThMR2xtbTVQ?=
 =?utf-8?B?WDlrZWpRNmg3VGJpbWRTRGhpaEJJeTNYQmN6UWlFSVRheHlmU1piWk9oaUdV?=
 =?utf-8?B?Z1c2bzJZYnR3aTBBNjliZnQ1ZCt3LzBRL3RDOE1XMXFCeGkwSitiTmFkck5Y?=
 =?utf-8?B?bzRmQkwxR2lvZXA1eEsxS2QveG45MXJEdUNoUzFWcnFabEtUSHFwbTNLeVVP?=
 =?utf-8?B?bHdsaWd0VVNsMy9DeTJQWFVHV3FHemV4Z3ZqcW5qK0FXYlRUMUJWemdCbjlQ?=
 =?utf-8?B?aDhJK3U4eVFGeHlsc1A3U1ZiV1BJa0MxekxCbkhOVlMxdjBhRDQ4V1ZlbC9u?=
 =?utf-8?B?MTBWcEoxL1A4ak1YUEhLWDZsZXNvZDdGNEtWblpuNGYyWVZSUXlpL0dJTXNX?=
 =?utf-8?B?VExKakt4N1FnZE9zVk9BMmxjRWFhdzBFWXRpN0lXSEJaS3hxZi85ZEVuckZK?=
 =?utf-8?B?andkWlpQbkxSZmNjMS80enYxVFc1ZmwvTmZaYURtcXhTd1p5elQxbEZXRExV?=
 =?utf-8?B?K2wyK2cyb1dEci9sWUdRVVlONjlWSWplVmZ6WFVHVlZGSnNCMzQyYzdCRG13?=
 =?utf-8?B?QlZjVS8wSDJIamEyWENvZDN0L1VwRURWYXMwdG8vd2JHS0UrRUgvSTVuRXJ5?=
 =?utf-8?B?cUdVUTEvVTl6VTNTclFuZ0pCc1VQNGJINFlaRlY5MXhEdndJOExPd3djUE0w?=
 =?utf-8?B?Q04rUUZjcDB2Uk1ZS1BNMWVMWFdzY21wR3BESk9zcXlIQ3RqQTBtaElFMWF3?=
 =?utf-8?B?VWtLdXBCL3lQTmViUnVkUUhvVlZFdS9jMDM1dkRIaDBmamJxMXdWenhOY0R1?=
 =?utf-8?B?T2VMR093aDgwTDNBZ0JEdkMvQ1VlWCtLT2F1d25Eajk5aS9SRVlna2RBMmZ6?=
 =?utf-8?B?UFNwbnpwbWdBQUVPUXVZaHU4ZFBuQlQ2U0NkZXBoRlh0SXh5ZWsyRmg3QW9p?=
 =?utf-8?B?VG52WDFiQXdSN1VuT1BsMzEvdm8wbDZrRmJPbUQwTmUxM2EyRk1BNUZ1L2x5?=
 =?utf-8?B?OWpteWtFdldjR211VVNtMnl0Tzk5bTZpWWhrSzNrbi9jOVdvVHpVZWtEajFC?=
 =?utf-8?B?R25xTFFZdWZ2UW4xVmtBUkNDbjRwSmgveE1FcGZLc0JjRUhyN0ZTTCtja2lh?=
 =?utf-8?B?UVoxQ2tUUGluOG9WUnBTbDlyY0FMQ1lMMXpRdnN5V2N6d3pzaUF3UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c092c1dc-4232-46b8-f69b-08df5d1b0ed8
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:24:50.8630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EzD1oXrp+U7QGLwLwaZb1g8toLeyU3b/kln0l6GQ7W75jYna4sPOKLTliR/YLRXaM8LowgkiA9djQWa0rotcvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6993



On 12/17/26 17:01, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] soundwire: amd: runtime PM ABBA deadlock in
>    amd_suspend_runtime()
> - [Medium] soundwire: amd: interrupts re-enabled after failed
>    amd_sdw_clock_stop()
> - [Medium] soundwire: amd: missing IRQ sync before cancel_work_sync() in
>    suspend
> - [Medium] soundwire: amd: amd_suspend_runtime() clears wake status
>    after arming wake
> --
>
> commit 6b6fb3ca58e1541790f84dc8bd812e49c96e5ba1
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: fix interrupt gate and work drain ordering in PM ops
>
> This commit reorders interrupt masking, workqueue draining, and wake
> enablement in amd_suspend() and amd_suspend_runtime() for both
> CLK_STOP_MODE and POWER_OFF_MODE.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 78fbd664f5e3d..89ef2a7ae1766 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1454,17 +1454,20 @@ static int __maybe_unused amd_suspend(struct device *dev)
>>   	}
>>   
>>   	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>> +		amd_disable_sdw_interrupts(amd_manager);
>> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>>   		cancel_work_sync(&amd_manager->amd_sdw_work);
> [Severity: Medium]
> Can an in-flight parent ACP hard IRQ still re-queue amd_sdw_irq_thread
> after cancel_work_sync() returns?
Marked as False Positive.

synchronize_irq() is not applicable: ACP uses level-sensitive
interrupts and the SoundWire manager is a child platform device
with no access to the parent PCI IRQ number.

The interrupt_enabled flag is the designed protection.
amd_disable_sdw_interrupts() sets the flag false as its first
operation, before writing any hardware register. Any work item
queued after cancel_work_sync() returns from an acp63_irq_handler
invocation executing concurrently will bail out at the READ_ONCE()
check in amd_sdw_irq_thread() and return immediately without
reading any MMIO.
>
> amd_disable_sdw_interrupts() clears ACP_EXTERNAL_INTR_CNTL and the mask
> registers with posted writel() calls without a readback flush or
> synchronize_irq() on the parent ACP IRQ before cancel_work_sync() (in
> both amd_suspend() and amd_suspend_runtime()).  The parent hard IRQ
> handler, such as acp63_irq_handler(), schedules amd_sdw_irq_thread
> without checking interrupt_enabled:
>
> CPU0                                CPU1 (<hardirq>)
> amd_suspend()                       acp63_irq_handler()
>    amd_disable_sdw_interrupts()        readl(ACP_EXTERNAL_INTR_STAT)
>    cancel_work_sync(&irq_thread)
>                                        schedule_work(&irq_thread)
>    amd_enable_sdw_interrupts()
>    ... parent PCI enters D3hot
>                                      amd_sdw_irq_thread()
>                                        readl(STATUS_8TO11) <-- 0xffffffff
>
> On paths that set interrupt_enabled back to true before suspend finishes
> (CLK_STOP_MODE in both suspend callbacks, and ACP6.3 POWER_OFF_MODE in
> amd_suspend_runtime()), the late worker passes the interrupt_enabled
> check and reads 0xffffffff from MMIO after D3hot entry, triggering
> spurious wake handling and queuing amd_sdw_work against a suspended
> device.  Flushing the MMIO write and calling synchronize_irq() on the
> parent IRQ before cancel_work_sync() would close this race.
>
>> -		amd_sdw_wake_enable(amd_manager, false);
>>   		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>>   		if (ret)
>>   			return ret;
>>   		ret = amd_sdw_clock_stop(amd_manager);
>>   		if (ret)
>>   			return ret;
>> +		amd_enable_sdw_interrupts(amd_manager);
> [Severity: Medium]
> Does this unconditionally re-enable all SoundWire interrupts even when
> amd_sdw_clock_stop() fails and leaves the bus clock running?
Marked as False Positive.

amd_enable_sdw_interrupts() is called only in CLK_STOP_MODE
(both amd_suspend() and amd_suspend_runtime()); it is not called
in POWER_OFF_MODE in either function.

In both CLK_STOP_MODE paths the call is structurally guarded:

     ret = amd_sdw_clock_stop(amd_manager);
     if (ret)
         return ret;
     amd_enable_sdw_interrupts(amd_manager);

If amd_sdw_clock_stop() returns a non-zero value the function
exits at the if (ret) check and amd_enable_sdw_interrupts() is
never reached, leaving interrupts disabled.
>
> amd_sdw_clock_stop() logs an error and returns 0 on all three failure
> paths (sdw_bus_prep_clk_stop(), sdw_bus_clk_stop(), and the
> AMD_SDW_CLK_STOP_DONE timeout), leaving clk_stopped false.  As a result,
> the ret check never triggers, and amd_enable_sdw_interrupts() (here and
> in amd_suspend_runtime() CLK_STOP_MODE) re-opens ACP_EXTERNAL_INTR_CNTL
> and unmasks state-change and error interrupts on a live bus right before
> suspending.
>
> Because ACP_SW_EN stays enabled in CLK_STOP_MODE, parent ACP suspend
> (snd_acp63_suspend() and snd_acp70_suspend()) skips acp_hw_deinit(),
> leaving external interrupts active so live SoundWire interrupts can fire
> and queue work during suspend.  In amd_suspend() CLK_STOP_MODE, wake is
> also disabled and interrupts only need to be restored on resume in
> amd_resume_runtime(), which currently omits amd_enable_sdw_interrupts().
>
> [ ... ]
>
>> @@ -1515,18 +1517,24 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
>>   		return 0;
>>   	}
>>   	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>> -		amd_sdw_wake_enable(amd_manager, true);
>> +		amd_disable_sdw_interrupts(amd_manager);
>> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +		cancel_work_sync(&amd_manager->amd_sdw_work);
> [Severity: High]
> As reported by Liao, Bard on v9 [1], can
> cancel_work_sync(&amd_manager->amd_sdw_work) in amd_suspend_runtime()
> (in both CLK_STOP_MODE and POWER_OFF_MODE) ABBA deadlock with
> amd_sdw_update_slave_status_work()?
Marked as False Positive.

amd_suspend_runtime() performs the following sequence before
reaching cancel_work_sync(&amd_sdw_work):

   amd_disable_sdw_interrupts(amd_manager);   /* step 1 */
   cancel_work_sync(&amd_sdw_irq_thread);     /* step 2 */
   cancel_work_sync(&amd_sdw_work);           /* step 3 */

At step 1, interrupt_enabled is set to false before any hardware
register is written.  amd_sdw_irq_thread() checks this flag under
READ_ONCE() at entry and returns immediately when false, so no new
amd_sdw_work items can be queued through the interrupt path once
step 1 completes.

At step 2, cancel_work_sync(&amd_sdw_irq_thread) ensures that any
amd_sdw_irq_thread() instance already running has fully finished.
On return from step 2 the interrupt path is completely drained:
interrupt_enabled is false and no irq_thread is in flight, so
the amd_sdw_work queue cannot receive new items.

The deadlock scenario requires amd_sdw_work to have been queued
before step 1 AND to be executing sdw_handle_slave_alerts() at
the exact moment step 3 is entered, while simultaneously the
pm_runtime parent chain propagates rpm_resume() back to the
manager already in RPM_SUSPENDING.  This demands precise
simultaneous timing across two CPUs within an already narrow
window.  This scenario has not been observed on any AMD platform.

Nonetheless, as a preventive measure a separate patch has been
posted to address this theoretical scenario at the bus layer:

https://lore.kernel.org/linux-sound/20261217104236.3493427-1-Vijendar.Mukunda@amd.com/

That patch makes sdw_handle_slave_alerts() check the manager
device state atomically via pm_runtime_get_if_active() before
calling pm_runtime_resume_and_get() on the slave.  If the manager
is not RPM_ACTIVE the alert is deferred with -EAGAIN, so the
worker exits without blocking on rpm_resume(amd_manager->dev),
eliminating the dependency entirely.
>
> CPU0                                CPU1
> ----                                ----
> amd_suspend_runtime()               amd_sdw_update_slave_status_work()
>    (amd_manager->dev RPM_SUSPENDING)   sdw_handle_slave_status()
>    cancel_work_sync(&amd_sdw_work)       sdw_handle_slave_alerts()
>                                            pm_runtime_get_sync(&slave->dev)
>                                              rpm_resume(amd_manager->dev)
>                                                wait_event(RPM_SUSPENDING)
>
>   *** DEADLOCK ***
>
> slave->dev has bus->dev as its runtime PM parent, and bus->dev has
> amd_manager->dev as its parent.  If a peripheral alert is being handled
> when amd_suspend_runtime() runs, pm_runtime_get_sync(&slave->dev)
> propagates rpm_resume() to amd_manager->dev and sleeps uninterruptibly
> waiting for RPM_SUSPENDING to finish, while amd_suspend_runtime() waits
> in cancel_work_sync() for the worker to finish, permanently hanging both
> workers and wedging subsequent PM transitions.
>
>>   		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
>>   		if (ret)
>>   			return ret;
>>   		ret = amd_sdw_clock_stop(amd_manager);
>>   		if (ret)
>>   			return ret;
>> +		amd_enable_sdw_interrupts(amd_manager);
>> +		amd_sdw_wake_enable(amd_manager, true);
> [Severity: Medium]
> As reported by Liao, Bard on v9 [1], can amd_enable_sdw_interrupts()
> drop a peripheral wake event that arrives right after
> amd_sdw_clock_stop()?
Marked as False Positive.

The hardware pre-condition for a SoundWire peripheral to assert
a wake event is that the SoundWire manager must have entered D3
state. In amd_suspend_runtime() the manager transitions to D3
via amd_sdw_set_device_state(AMD_SDW_DEVICE_STATE_D3) in the
switch/case block, which is reached only after both
amd_enable_sdw_interrupts() and amd_sdw_wake_enable() have
returned:

   amd_sdw_clock_stop();            /* arms ACP_SW_WAKE_EN     */
   amd_enable_sdw_interrupts();     /* clears status registers */
   amd_sdw_wake_enable(..., true);  /* unmasks wake interrupt  */
   ...
   amd_sdw_set_device_state(D3);    /* manager enters D3 here  */

The manager is still in D0 when the status registers are cleared.
Since a peripheral can assert a wake event only after the manager
enters D3, no real wake event can be present in the status
registers at the point of the clear. The write removes only stale
bits from a prior cycle and cannot discard a live wake event.
>
> amd_sdw_clock_stop() arms hardware wake detection at the end by writing
> 0x01 to ACP_SW_WAKE_EN.  amd_enable_sdw_interrupts() then writes 0x00 to
> ACP_SW_STATE_CHANGE_STATUS_8TO11, clearing AMD_SDW_WAKE_STAT_MASK before
> amd_sdw_wake_enable(amd_manager, true) unmasks AMD_SDW_WAKE_INTR_MASK.
>
> On ACP6.3, amd_suspend_runtime() performs no per-instance D3 transition,
> and when a sibling SoundWire instance stays active the parent ACP PCI
> device remains in D0, so wake detection is live as soon as ACP_SW_WAKE_EN
> is set.  A wake event asserted in that window (and similarly before the
> status clear in ACP6.3 POWER_OFF_MODE) is silently erased, leaving the
> manager runtime-suspended.  Clearing stale status before writing
> ACP_SW_WAKE_EN, or arming ACP_SW_WAKE_EN after enabling interrupts and
> the wake mask, would avoid losing wake events.
>
> [1] https://lore.kernel.org/r/SJ2PR11MB842479076E8A0800902D3494FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com
>

