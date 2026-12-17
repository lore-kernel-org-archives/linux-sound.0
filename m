Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518403;
	b=TDoJUc7g9VNZYcOmF520Jj7PrlVIWfG8oDxaDRqCWf641QqelMn9rI504xg4SaRtsLJC
	 /nabHlW7EfzTai0x1ttq0nF1cXAEWUkHcQDeVOuhHV+hcr2v3HdC5De/A9XZYYWi1ekwe
	 GkiW4XCDxMxiOfq9laeP4DLs1fSTyaJ7E8ABIbz8q3DidbB6uAn4CeQ5EobuPMz9TdWW1
	 gQcXzOPW/wRgL1iIAu0GqNAZ2p+mWuHajqGmgW0fi3Z0K9Q5rMtolVeqQtt7tHOyeTOTi
	 0moZwW12+S5xooEwUI51e4RvxdPXLFHEVZTr3UPgW2O2eNPeStCYfCHC9hcsSbPkG5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518403;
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
	bh=fxcAH6OBLyXs3dwhQCndfHHUIWsKHGfyWlOx8iegPkM=;
	b=TznJ2LTFTNJ/Dc41njJYHIvZmP/TJQaqLTEeufspLHkIXM9G42V4jQ/4q1h9vOKL8XUz
	 G7uHnmX4Zu+bcR0Z+RV5Qa3oF9QzmaYtjgFd6n4Wo5tqHKbWF/H6e20Cb8zEH35P2SYKa
	 U7M9kVwA/P74TeNV4jwmeZ1meOall1UXrUyJpz030ddVcaKz/Jo7pGo97iamv7LB/a038
	 UYm1bPwhJGYO+d+ySwpFEspBT5i0huCL0CZ5+Gz9vAPDNAT3vTKa8pNATuxj4J3AeUVtp
	 JauD9mbgCHMnJgzjjlvaOikzRTtttqI+ZJHOzQMCEPCkLo4lr7bBUJfJ3fhEzArCv/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="ue/p1+f6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.21
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012021.outbound.protection.outlook.com [52.101.48.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDC3606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ue/p1+f6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TDODfFr2rL/T6kS7sSQREADWUC4oQMYKYJ5bFcbiTdCBm3ia3c2a37jy/gK/BAdBmDA8E+DxjQN1SR2jUz4i54nWzGNDB2WsXJ3WLBCMwXufjJAUsbq03yij5kmoYpkaOw09a9fLWk1U5Bzsvzaebtq6s7OMJEPkAe8IrGPatoUkxHHkdwPfgrJELOsy4+MD3dZYkbLJG85FrmCuJuAAQFc2H1CZmSeiIIhMhqXlBcBaweOTAvSLqoIcudlU7WueZFFiWIpr94FfB3g1oPiNEhgLVpW5Y4ByO6eYz7hXw/vlxb0TSwswSwTxKCw68ZyYQec/hHkqCjtgp8oZKiYUvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fxcAH6OBLyXs3dwhQCndfHHUIWsKHGfyWlOx8iegPkM=;
 b=hSawhyW05MG+10Puex5+E4t31c6C+wZNK4ufXWoPIGqx692AYgUYa9/O575VhgEDd+41i6BKXqEn3X56mpTM9pwA9MdtMOD3iq5+ee9Lsen38evDy4usSLegJRgRhmmBey4eUmFstPF5DWTSxocmNjUHYGB+rx8CVYI4POH3GroXrJ5cpuTa6OgYAgGVWMx+dyablTLkSGGmTVdS+XmHVE++T4DtwDt5NBGSLhMVsJnSSAVfEl0NGdJtnaCt/ROqfEN6cCp6oxvRFIdXbloldTKFtmDcxo4KPVAlpgxvphyiOamvcPUvpvQw//bSbIhQhUiQ4c/iPvbRL6Mq5BhtNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxcAH6OBLyXs3dwhQCndfHHUIWsKHGfyWlOx8iegPkM=;
 b=ue/p1+f6wc/x+Q/QwW37jfLJJuJK2x7ICkGoF8qMhE800NlSsQQZqmHa2byIyw32pEbaMeOIbDye6+/ioOyihO2/gyAWlXHc4fgPWoTtwSSWkBX3JBxh0mHHxCqjnJVt565F3LqgMR9kDkquokLw1GeBFUJNDmqPfdxON4k1aBQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DM4PR12MB6375.namprd12.prod.outlook.com (2603:10b6:8:a2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 14:39:58 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 14:39:58 +0000
Message-ID: <ae1d8725-63de-424d-9f58-a26a8536bb40@amd.com>
Date: Thu, 17 Dec 2026 20:08:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 06/23] soundwire: amd: fix IRQ thread dropping
 STATUS_0TO7 on simultaneous wake
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-7-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275128@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275128@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0048.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:271::17) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DM4PR12MB6375:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fbdbf4d-1739-4e6e-e3f0-08df5c4b9f45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|4143699003|11063799006|56012099006|22082099003|18002099003|6133799003|10067099003|261009223027099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	8weufXuptf6Cn/Sa9vEl+M4CGsp8/TH9zL1G+i6n4hU9UUOe4aTHQd2SzrL+iNgBMmoBuRp8IIQDmmRx0VegPNpgjfvFh9RQqyg0MRVdrHUCYsBR9yx4MyQgZp5SBOiEkBnpxgVz/q21OF+igjM+ZaDKWYe/N+/y0R3IZyvkoi0nGmLD13ZbVgNmSsw3HHjdaOH8JV6Lhpm+XDIf1ixBT0sSoXvjnDJPqVfhhxaWZg5ay3ur6kla0Yq/NlJ04ooOGJfPhrfxHw1psNOMLQYrCX/cEY0XzyeItpMn4zff5OOcPWG65AsiUYMh/c7R7jBxa4Sq6UFv0ZvXlnpv22g1vI/27Zvd1Rv0WwgT4ADMj5C6UzWx4ky1qY5W7MlbWsvCXtYOFUS01OCRbLn5FHBN54wEIeSnFXZqaCLqAPVkQxPFNKCcXabsCb41w8kpCepoQwwPk/TTAjxCg8+nia82T+W3SLNwCwHrpqqhsrgg0xQjGQ0tP2nVn3HPYlZBk4VIz7IoGL4qP3E4SK4zP7voSWxbjcKR18UAGSG66Nwz6u2KBX3i0QY3I+7s2o2Y9fmLn8xmuhbluWSKSXXyt0Ng+GsOn3cyMRGh5BHoyNSS+WU3L8gTrheBvDB/+RwtB4EfrYI2e6RzTX3UPIeFHGXHH+z8JfvppeZ5WnpkQc/+3FA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261009223027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L2piU002Q2Y2d3BWL09vWU12YVYzZkhoc2l3cUNjSHZINnNHNFZFallyQUJR?=
 =?utf-8?B?Z2t4d0hCSXZBTGhrOXZnZnE3M2pDaGVFTC9CNlBUVTVvQ2IwWTJhOUVUZjEw?=
 =?utf-8?B?YmxpRzJRbEJxZ0dBVjFmVmllWU5kUHZtYkQzMVc1ZS85Z080S200ZGJiek9Z?=
 =?utf-8?B?SUdKN2VxOTRGWnV1eDd0UDExZHNFV3BnT2IvTUd1VDNtb1ZjdUNiZ2N5SjRo?=
 =?utf-8?B?WStjeW1STzBXbW9WbUI2d1llOHBqYUFQRFBkb2RHZHIxVCttZ1NyOEFONDk4?=
 =?utf-8?B?Y3pRNHltSkpWdDkzZmdSMG5hVVFadnpjRG1kdmtPbTdmY3p0ZE4rc2E2Q2ZH?=
 =?utf-8?B?YlUyaUluYTg0Y0ROVlZDN1ltaTVvTjJYTHlmNW0zWkxDWUZNbDVQSmtvSjdv?=
 =?utf-8?B?U0EwbFl2R0FkcUZvNUdCUDYwSWI0MWRNb2NDWTllNkptMzlRQmlCdmo3ZlFH?=
 =?utf-8?B?V2dNVW9jNlNsQzVXczZZVXNuVXIrNFRGQlVDbXgwSjVvcVF1by9ZRE1RREp2?=
 =?utf-8?B?NVJOQk8xamMvR3hBNjNabys0U0pnNGh2L1ZvQWlYaGZxWjRCSW02TGZJNVZw?=
 =?utf-8?B?b1B1QjN0R3EvcEwzNkZKbXJqNmo4TjlRME1rbGIraXJWY0lubjhIV3VUZDNp?=
 =?utf-8?B?YUd2amhsQ3dyb1VzL0Fud3N0bURmQ2JyWUREcy9VeDRoRlVJRUxrSm5PWHl4?=
 =?utf-8?B?Ukhoa2VoTkp1NFV2T1MvWEpDK3BoZHJYQkJHMWVwUkozZjh5bURWZDZQbzEw?=
 =?utf-8?B?R2dNcjdPMXBlbjF6OWUwR3pvbkdKdnRsVkRTK2N4RGJhaGd5R0FMZWx6d1NM?=
 =?utf-8?B?ZjZCbWx6SDljZ0xwVXhiWEhVeXFKVlZlUGgvRWVXeVN1V3NMck0zTzMxcjdO?=
 =?utf-8?B?T2MxNlEyS2JoWHdyMmMzdHlJdFdBcXdwWklhdjdhWGVoL0k0YTltNENQNCs1?=
 =?utf-8?B?UXc0c1Jod0xqM0hrVnNSMTJjQlR2NU9RNTVZcHY1aWlaT0FtbVlDanlTazRz?=
 =?utf-8?B?N2tNS0NEWFhKRVBzZXBUYWZHTWcrWHFtK0RsMFhKVHNQaVhqbm0rQzZraXBt?=
 =?utf-8?B?ak1yY3Vwb28wYVByUHJBb1E2Mk5yQVlXNjljem02UXY1WFlmWEhMbE1DTXJp?=
 =?utf-8?B?enVLMXhmOEFzbGQzc3RjcmdhckQ3ai9BaEt5RStTMnhkbENJOXVQUzZGejMw?=
 =?utf-8?B?YUJTM3ZGKzZTNS96ekFudXlPa0FiWnFTM0ZwZDRZaEhQSEdrK2tnN3NyQzhy?=
 =?utf-8?B?d2I3NFk5aEJZZkF2aTRZNXBUNDhraHF3RHNOelB6dkxpS285eTIyVmJIazlE?=
 =?utf-8?B?RHpmVHdLYXd4bjdiTnpuRDJkR1BaOGJiaG82NlVJTkh2RnBrUTNueW1oVm1q?=
 =?utf-8?B?Wkx1aDFVVHlBaDBuWCtHSVJBcUFvdG85bFNONkpYS0trNXoxZjd6VnZqaUty?=
 =?utf-8?B?c1Y1MW10cGR2Q3BvSGlyRzdDYWZQK2NjQ3JDU1FkbW5qUnJqQ0xaQkdWOFVU?=
 =?utf-8?B?eUVqemhSNGhYSGJkUVVHZ0dQQXBsVFhaU05yUWtZMHBROUpQaHFCV01VcVVk?=
 =?utf-8?B?Z1Bld3BZTFh2T2xDWlNYZEtDL1ZpT3lXYjZtdmk5dFBrL1B0cUROc1dDMS9D?=
 =?utf-8?B?Q3F1NlBEOVpsSEJ3TFdjZDZhNGlYRkhiWWxpeWUwMHQ0Ym5lcldObFNjOUND?=
 =?utf-8?B?eENiTHV4dzlOaHlZM1JrQS9IWUNNUnZHT1pXM3IvaWUxeFlCM0ZWcE1mblor?=
 =?utf-8?B?NGxraWFZcXBIc3JKWWpmK244NFdNZzJ2M2hML2JpVlFuWGllRytJamVqTnIw?=
 =?utf-8?B?a0tlczB0UXhMSUVVZHZ4UHdVanMxUGlScGlUalZUSEJxKzVLanZVTEpudUxu?=
 =?utf-8?B?RjNGUGsxeWhtNWxmZ1pNbWxDWW05Z1kraUIxdGpBcStuUTFuZldialJmZnBa?=
 =?utf-8?B?cmZiOGhwTm1qOHFoanlZR3lyczVIdDhsM2NDNlVDbWFvSGtqRXhpaFFWaWNQ?=
 =?utf-8?B?d0tLdlVCTmNvaDgxNzdPQXRMNWlwWFcxbFRLc1BUY0xiNVNhZGwzNytmZGF6?=
 =?utf-8?B?aCtwN0FNVTBIR2hZdjBLRDdxK3pST29mMGVWRmV0a1hWdDNBU3BhUkZUVmRO?=
 =?utf-8?B?MzYwbUxScDBXNDd5RFVjOGRZd2ErZm5uQ2JLWCs3Tk9xcEtjSXd1dXNTT296?=
 =?utf-8?B?OHJHUFNZejZ1OTlOREk0RzZFZDdmaFR2cXlBTHNkZ0ZydlBxWXdKZFJwOS84?=
 =?utf-8?B?dXVwaThpYmRkMGlPVVhFdzhiNnI4Mi9GcE9SWVRXVEp0Q2treFpiZldQaWxL?=
 =?utf-8?B?UTRBTUhrY0hzZndrWkJ5cU5YeG1RRjhQL3FraFFSaWtpalh5b05Zdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fbdbf4d-1739-4e6e-e3f0-08df5c4b9f45
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:39:57.8713
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FQWeVaS+AWcFLT6CfUuP9pVk9BqHKgIdw7LVAM7gJCbwncmkXDihJnVXR8tQACEDzkEIgCbGjJBseTf0iuG+Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6375



On 12/17/26 16:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] soundwire: amd: amd_sdw_irq_thread() wipes post-wake
>    STATUS_0TO7/8TO11 bits
> - [Medium] soundwire: amd: wake fallthrough wipes STATUS_0TO7 after
>    pm_request_resume()
> --
>
> commit 449e8df54980e3d006090208f36c3a1884bdfcc4
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous wake
>
> This commit removes the early return after amd_sdw_process_wake_event()
> in amd_sdw_irq_thread() and clears AMD_SDW_WAKE_STAT_MASK from the local
> status_change_8to11 variable so any simultaneous slave status bits are
> still processed.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 75ad4b597d608..2a4520b851809 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1110,8 +1110,11 @@ static void amd_sdw_irq_thread(struct work_struct *work)
>>   
>>   	dev_dbg(amd_manager->dev, "[SDW%d] SDW INT: 0to7=0x%x, 8to11=0x%x\n",
>>   		amd_manager->instance, status_change_0to7, status_change_8to11);
>> -	if (status_change_8to11 & AMD_SDW_WAKE_STAT_MASK)
>> -		return amd_sdw_process_wake_event(amd_manager);
>> +
>> +	if (status_change_8to11 & AMD_SDW_WAKE_STAT_MASK) {
>> +		amd_sdw_process_wake_event(amd_manager);
>> +		status_change_8to11 &= ~AMD_SDW_WAKE_STAT_MASK;
>> +	}
>>   
>>   	if (status_change_8to11 & AMD_SDW_PREQ_INTR_STAT) {
>>   		amd_sdw_read_and_process_ping_status(amd_manager);
> [Severity: Medium]
> Can falling through after amd_sdw_process_wake_event() wipe newly latched
> post-resume bits in ACP_SW_STATE_CHANGE_STATUS_0TO7 and
> ACP_SW_STATE_CHANGE_STATUS_8TO11?
++

False positive. Analysis per power mode:

CLK_STOP_MODE:
In CLK_STOP_MODE the SoundWire bus clock is stopped. A peripheral can
only report new status through a PING response, which requires the bus
clock to be running. The bus clock does not run until
amd_sdw_clock_stop_exit() completes on pm_wq. amd_sdw_irq_thread()
including its tail writes executes entirely within the clock-stopped
window, so no new STATUS bits can be latched between
amd_sdw_process_wake_event() and the tail writes. After clock stop
exit, new events go through a fresh PCI IRQ -> schedule_work dispatch
with clean STATUS registers.

POWER_OFF_MODE:
amd_enable_sdw_interrupts() explicitly clears STATUS_8TO11 and
STATUS_0TO7 before setting interrupt_enabled and unmasking hardware.
sdw_clear_slave_status() with SDW_UNATTACH_REQUEST_MASTER_RESET marks
all peripherals unattached and triggers fresh re-enumeration; no
STATUS register continuity is required across the POWER_OFF boundary.

In both modes no STATUS interrupt is lost.
>
> amd_sdw_process_wake_event() queues amd_resume_runtime() asynchronously
> on pm_wq via pm_request_resume(), while amd_sdw_irq_thread() continues on
> system_wq and unconditionally zeroes both status registers at its tail:
>
> drivers/soundwire/amd_manager.c:amd_sdw_irq_thread() {
>      ...
> 	if (status_change_8to11 || status_change_0to7)
> 		schedule_work(&amd_manager->amd_sdw_work);
> 	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
> 	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
> }
>
> Because system_wq and pm_wq are not serialized, amd_resume_runtime() can
> restart the bus and hardware can latch peripheral attach or alert bits
> before amd_sdw_irq_thread() reaches those trailing writes (especially if
> amd_sdw_read_and_process_ping_status() blocks on bus.msg_lock).  Those
> writes then discard the new events before the re-queued work item reads
> them, causing missed jack-detection alerts or Device 0 re-enumeration.
>
> Note that commit "soundwire: amd: remove STATUS_8TO11 clear from
> amd_sdw_process_wake_event()" removes the duplicate clear inside
> amd_sdw_process_wake_event(), but the trailing clears in
> amd_sdw_irq_thread() remain.  Clearing the status registers right after
> reading them, before queuing pm_request_resume(), and skipping registers
> whose snapshot was zero would avoid losing post-wake events.
>
> [Severity: Medium]
> On a wake-only interrupt from runtime suspend, does removing the early
> return introduce a race that clears ACP_SW_STATE_CHANGE_STATUS_0TO7 after
> the bus clock has already resumed?
>
> Previously, amd_sdw_irq_thread() returned immediately on wake and never
> wrote ACP_SW_STATE_CHANGE_STATUS_0TO7.  Now it falls through and writes
> 0x00 to ACP_SW_STATE_CHANGE_STATUS_0TO7 even when status_change_0to7 was
> zero:
>
> CPU0 (system_wq)                    CPU1 (pm_wq)
> amd_sdw_irq_thread()
>    read STATUS_8TO11 (wake)
>    read STATUS_0TO7 (0)
>    amd_sdw_process_wake_event()
>      pm_request_resume()
>                                      amd_resume_runtime()
>                                        amd_sdw_clock_stop_exit()
>                                          write AMD_SDW_CLK_RESUME_REQ
>                                          <peripheral latches STATUS_0TO7>
>                                          <IRQ queues amd_sdw_irq_thread>
>    writel(0x00, STATUS_0TO7)         <-- wipes post-resume status
>
> Because writing 0x00 clears the whole register rather than write-1-to-
> clear, a waking peripheral's alert or re-attachment (such as headset jack
> detection) is silently lost before the next run of amd_sdw_irq_thread()
> can read it.  Deferring pm_request_resume() until after the status
> registers are cleared would prevent this race.
False positive, same reasoning as above applies.

For a JD event the peripheral asserts wake and STATUS_0TO7 or PREQ
simultaneously, so STATUS_0TO7 is already non-zero at read time and
processed correctly via the fall-through — this is the scenario the
fix addresses.

For a pure wake-only interrupt where STATUS_0TO7 is zero at read
time: writing 0x00 to a register that is already zero is a no-op.
In CLK_STOP_MODE the bus clock is stopped; no new STATUS bits can be
latched until amd_sdw_clock_stop_exit() completes on pm_wq, which
is well after amd_sdw_irq_thread() including its tail writes has
finished. For POWER_OFF_MODE amd_enable_sdw_interrupts() clears both
STATUS registers before interrupt delivery is re-enabled and
sdw_clear_slave_status() triggers fresh re-enumeration, so no STATUS
continuity is required.

In both modes no STATUS interrupt is lost.

