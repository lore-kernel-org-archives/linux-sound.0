Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610875;
	b=5dJ7fHGXhecPKnEtuY3r9zUlAS05odNlt+fTUeK1vJpVPyfGZvqC1CqOtMMtNYNkgHmR
	 tNjdMrGHHNAmAnl6Nj2+pfIFI1ZMpwTaGL/DfRE8f940YRBmdSWfp8iEVUYOGXIyO6VA4
	 zfsCO+Fsb+C8RvjdMfiNliHqanxIoI1429aJIsHlsQ/sSj1BP4ULPxmuYmhl6S9xqUzsD
	 Ayd/Fd//GTBwRxVZmVF924/MWyHuzWzUIL41XIPWssVt5NzvY7So+WyfVeDNrmrbaYxDi
	 aOEgM2ivbNenDkaSD0m4JRlyddzn4K8jgNo40BmPsZYYkcN+F5yGkEGu8WUbH9uXe0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610875;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=Gl04LP7VNA0InvrvWLyNIYUUUW3ofhgeIpSh3Xquh6I=;
	b=VNNiKvc0DJFs4V9qS3J7zEzWeLxx4p/fO1HKKYCVxNdGxlvv/fFxCOTpnaCygReNl7QL
	 wLcoYga3/R3z99BhIfkm6yfp4S5v5IDGnhXZby1cJlJ6ALofdK8Xy3wSuYRB4ZZE7uXvG
	 LQSoOGzvizmW9CvOY3nw58IABvg6Y+/a3OoPU6dLP8NiQIrzlGvHEcc03/70j8ZkbZPDa
	 kXAvG74r11dc2v6K4gIMtH/klG9mSJocmFZqFq0n8iDHk8PVQx3Hf/3azQ0bJLdcbu2c+
	 Rs3IAXLAYsWXLlrzP9Fv7Oa9mERqvXXCLuo0NCnmRO6YJYkA9DH7tmEnRzJliZq3ROg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TzPEQs0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.59
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013059.outbound.protection.outlook.com [40.93.201.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2427606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 16:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2427606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TzPEQs0D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5SVc/ogmtgmsmChKZZvlAEz+5w8lXGYmX5rHyNpHqSAFWlqWMmZSd8ncLrsyKaCrj1uVcsug0cqCEIhI1MOGQ7yT0vWNSUTnE0HnBvs/GSNY0olnD/VPbP3lTmmbSwWr7P92G5eGWelkjbmEul2WsyExoUth61fGCI+mQEzjR24ON3DZ2fZIT6NnK/hbNPzwXjpFXxvrZdAdy4RHqQz9JkW2GLDEBS8360uKk57Gp320C1eaZkIONzF45wr2pJzXW7qKpV8rxF6V9F4fyhx4/65TUPmKbrVWePYAwBbLX18KQi+Q7Huy8ZPvNLY/D9UcCc5I8+CEO15SuqTZA8XSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gl04LP7VNA0InvrvWLyNIYUUUW3ofhgeIpSh3Xquh6I=;
 b=KiVLuTP2wZf4Wr9UhlpdT0w1qmE/GtB6/N0TE4YvzRxsLf++4ipU/A5+4DxX0trvgjrthV1wK/75V/866j3v/2LbtOVwPEL1J2FBoKGPJhUbc9glAOfisA/Y7LD1Mm6Ep8orYBptVklbjLMRm3fRJZSCoJl82Kt8f55PZAo72azczLogWon0rC/6Zd5wIKMhlwk+FX8A9tmi91Ij8NOrT/NhC7GifjcRt+Rb/RnZUViAw+w75L1h6RH1QnW2aD2bw42td6ZE7z8NFH6vnP4d+iKnXCzUI3CxEmpTulndrcpGBW2B14dXbSCZd3k+p92la828dGVUyClCmi8IFwvptA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gl04LP7VNA0InvrvWLyNIYUUUW3ofhgeIpSh3Xquh6I=;
 b=TzPEQs0D7h5YNITY9fN8YgLaoLpeC9nw3vFzYgXFri+uMicE5yCkzrwThdZsMxLXBCHdoUZJGJ45EIJOEGc/RyW1Ju32NZzS7I76n9Cn/ucAOKm7AcGeNw6L8p48vrgHUCNzmSPV1fkYBmfxteZKnFY3l52azyM8KBA8f05J1iA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CH0PR12MB8529.namprd12.prod.outlook.com (2603:10b6:610:18d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 16:21:03 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 16:21:02 +0000
Message-ID: <815c0626-4af0-4141-a1a0-b9d93f1b69b6@amd.com>
Date: Fri, 18 Dec 2026 21:49:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 16/23] soundwire: amd: fix *sdw_ctx leak when
 sdw_amd_startup() fails
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-17-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275118@kernel.org>
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275118@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0240.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::12) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CH0PR12MB8529:EE_
X-MS-Office365-Filtering-Correlation-Id: f2f6b694-ceb5-4b90-c13e-08df5d22e8b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pOSWizH9q2qv9cTqLAtr/YBaKDon84kejQ1DMmvE5kroF2hAFBCTQ02UbbKZnq6J4JzIForLWG5zR5UBspySzzXd7viKcsATJG7+l70Owva0F7GQ4HNmlI1L6fIPFz0Grrxl7NcckBsUSW0Am71Qgu0O7220qznyJY5tzNEVy/Uj1NWrX/srgUFwp9NZ5GHl6EPEGJfvTEAv7Ab7Kge/O9nkcMvDanfqIrXAzaqo2Xdjr/MvrZljH8VhJscMl/o7XBod98f/OgzUasxNSyV/GZ1FT43uHXbb9Y1sA7NUDSybkLMIvn5+TYvWSZbqQ59dxA1LcZj982cZzUhgiawmGMzvZ49P79ciD2d1iPHJpo3WFEI/YFj7tM/tQyN3A3Wa/nv/gUJGhzNy/w3I7rAHuIdTbXSBMMn8EzjWpeKDsD4Tnnd8lCnofJaGRQwT05tGYVlNrzjo7Qroff0f+6yJBBbhZA4ZcnorjXNdB2pQvWdvP9jzJutiYQ4EBmFfShEbq8nRFSJ+qjhhBmo9CEdEKU+xbHxnbWLOhJEMpfXWwUqGw5x1TmM3Ko0cDaAVkpbiEIfsRnVbN9lQ33JDjHTbCWGcVrsS5EACj9o8UD9tOi2Ih/h8qlwmQQ0mfKD+Kde9yGpSbpVhMrx5MvvD293vnmnvq60WMIwG159XmBtzWLM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajRySXpkZGo2ZmhRUmx2MjBjc2RFRjBXOWlnd3lQNCs4TW9TTGdMbjNITnQ2?=
 =?utf-8?B?bGxVRGxibm5oZmVmUG5aMXFzQUR0ZVVaUXJEdUhBTTJab2IxaDdRbzkrS0l0?=
 =?utf-8?B?eVR2L0sxaS8rVGZGUFIxa3dzTFVYSFpQSW8yZ0oyanlTQXpqWFZaWU9vNDls?=
 =?utf-8?B?eWh2c2pTYjJseUFaQU8ybGR1ZXhGNkpuTjNLbHo0VjhDditSZjhMdkd0RnVz?=
 =?utf-8?B?LzgxTWFnV3ZjNUJ1cDF2QStZRENXWkZtalFvS3p4aTQxWVNXNENYL2dCaFpO?=
 =?utf-8?B?OGpCYlZoZzFrMjlRRFl1eGNGUEl5T1A1dnErSlRXaWZnamxzWFRONnp2cWoy?=
 =?utf-8?B?Zm1KNWFta1puSU9xYzJKN1ZXQUpzUUp4UW5Ecm1RTkVVOTBqN3dnWnlOK1FN?=
 =?utf-8?B?SkFVNXo0OXM5Y3NzbTRKK0tnbTdxRUJ3Z01Cc2ZTZzdpc00xNmlvNDBjN0hY?=
 =?utf-8?B?ZHZ1QTk0cGJJek51RFR0RVdVQ2J5dUZMZ0dGUzlHc3djRjJLVy96U1h0eHlT?=
 =?utf-8?B?YjVkblBrZU5ESS9rYmNvbmZ0OXdaZkJUclVHcUxCbmFpSkJKUnNBeXFFSmgx?=
 =?utf-8?B?RjFkUDVFbDBmQ0JqdDFkNi8wcXJET1dveklDQWN1U01hbTRhMCsyMDcyenli?=
 =?utf-8?B?WVFuT2hCK0tqc00zcDcwemQvNXcyWE1yc01JU3VJamR4dDZGSkVmOGJSWXdX?=
 =?utf-8?B?L1BlZnZxY2JiaGUzMkNSQnlTZFUrVVNnb3RtWHdtakZEeVpaMmhmL3g0K3lv?=
 =?utf-8?B?ZzFZSUsxWWVpaHBBZmpiTW5GbzNqQWg4andrSXMxNkh3clF4dExtQmdjenk3?=
 =?utf-8?B?T2V0QlI4ZGJ5UkU3WTRzL2dxQ3JKN2kxY2duK1FJUzRDd25xa0gvdU1IcnZ0?=
 =?utf-8?B?OEhuK1VOQTB6TmNiOHppL1AyMHRZNFptMmtEUFVLT2JjNVlMUk5QMTF5SSt5?=
 =?utf-8?B?T2JEN0dPS1NDUFNZY1ZhYWlvbWkxdmVUQzd6VWtraU5aUWNhS2xxZitvYWtW?=
 =?utf-8?B?Tng5ZWhTL2NUL0xCYnB3LzlkNkxNRFlGS3NsUDl1czNOb0I1MjMzN1ozeHRT?=
 =?utf-8?B?RUUwV0xIdTk4QjljdVI0R3lkV3FxU05tM05tanlWaXVDeGRjQndOTlRYemMw?=
 =?utf-8?B?dE9jaklaTWtrS3dwUHlrVG5NWnlVTGJKT1hhMzZTU1hWSWwrNXhUeXUxUExC?=
 =?utf-8?B?d0hiNE1vZzFFdEF3bHovNEc3U1R0bGhYU1A5M0tDY1JEVW0reUNMR3MyNlRP?=
 =?utf-8?B?b2IrY0o5WnNTZ0dacnRqOThTeTc2RFdHSkdxK0FjTHBWZGk4SEYvVTlnd0dM?=
 =?utf-8?B?MkZrK2RNNzZIaVlsVkdscmtlOFpUUlRnWDVXcER6K3ZsT2orRFlnc3VCL0FE?=
 =?utf-8?B?SDkvWTRycWZOZGNmWGNwdGxpbzdIMHVKR0lFOEMyOE8yTzl5MWh2V2xsTXZw?=
 =?utf-8?B?RGpZM0RCYkFyczU1QldSQ1RYWTRXYWNTZzRXUk9LZVhXRDZVZEx4UG5tOGV3?=
 =?utf-8?B?c0pPOGRWMUJ1eG14QXNQT00vaHJ5WC85RXpORlVJdG9OTWVSUnVQZWFNZXNM?=
 =?utf-8?B?MkFSQnEyYXBTbm5UVkQxamc5QlorMXVxRnBZdnBHcDZFNm5SVFpkL2MydTZ6?=
 =?utf-8?B?RlVSTGx6WEROcDl2T1creXhWemNjVnduNmw3RjNQY0hJQkRIRmRnSFllT2JZ?=
 =?utf-8?B?SEJQeVdUWFZTNkNNWFczNGVaSlBUaEJlVVdqZVAwNm1RVUJIck5EWDBMcEUy?=
 =?utf-8?B?V0tpWW0wdVZzNU4xN202S3dEaWRnMkJoeDV5Y3Z0ZmpmaWlmOUFGOXpJMFZw?=
 =?utf-8?B?VUEwNGhHc1ZPNSs1N1hWYUpzTW5ETlRvcWxTWUZpeklERGlickt2RC9LV0hL?=
 =?utf-8?B?SmZLY3h4elBDRkxwMzkvL3lhUm5GNnlrY3FvK2RHY1lPYXQvRm9ERjdQK0ly?=
 =?utf-8?B?QlhvWVlRTGFKREw4YmZuN0lzd0poLzl6S0poVkxFY1ArSTh1RHQ5b0hidUpH?=
 =?utf-8?B?bWRPOHZxL2dBa3BQN3Zya0lyKzJEK0d0VnFtVlozZkFOUktiSnFvRFVoaXNG?=
 =?utf-8?B?emwrOWJUM29vd0ZDNEdBem1kdElDZFM5c1QxWHlHZitlZTB0YTN1bUxpTk0y?=
 =?utf-8?B?VmowVVdaUTBLNjdoYytQbzhmNDBuVHNUWEZzUEJrcTdXalFHNWpKQ251UVJp?=
 =?utf-8?B?UHlmWU04SXRQZ2pmNitsbFZOZDRtUGxLa3luUmZFUXFTdXRKZFpNNDJMZ285?=
 =?utf-8?B?Y21wSktUTzVqeGpWdVBmQWZINy9ScFdRVis4L3ZLckppellYZk9oaTFVZzJh?=
 =?utf-8?B?WWNnNUNDaDBCajREcjg3RjhCNjh1Q1dha1lJYVFYc3NOcGJ6U3pQUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2f6b694-ceb5-4b90-c13e-08df5d22e8b9
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:21:02.8169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O5YqalmzS38LbWE3lApcbsIAabUfLrwH/Ezlkhdtizs3R1Xp/bR+lxJ3yuQOIdRf6m+yoN5CqJZhSKhJ24tEBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8529



On 12/17/26 16:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: live IRQ UAF in sdw_amd_probe() error cleanup
> --
>
> commit 54b177d49daa38043a4316b726c246ab70359565
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails
>
> This commit updates sdw_amd_probe() to clear *sdw_ctx and call sdw_amd_exit()
> when sdw_amd_startup() returns an error.
>
>> diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
>> index 8019a4faeae5b..50e487e409a9b 100644
>> --- a/drivers/soundwire/amd_init.c
>> +++ b/drivers/soundwire/amd_init.c
>> @@ -182,11 +182,21 @@ static int sdw_amd_startup(struct sdw_amd_ctx *ctx)
>>   
>>   int sdw_amd_probe(struct sdw_amd_res *res, struct sdw_amd_ctx **sdw_ctx)
>>   {
>> -	*sdw_ctx = sdw_amd_probe_controller(res);
>> -	if (!*sdw_ctx)
>> +	struct sdw_amd_ctx *ctx;
>> +	int ret;
>> +
>> +	ctx = sdw_amd_probe_controller(res);
>> +	if (!ctx)
>>   		return -ENODEV;
>>   
>> -	return sdw_amd_startup(*sdw_ctx);
>> +	*sdw_ctx = ctx;
>> +	ret = sdw_amd_startup(ctx);
>> +	if (ret) {
>> +		*sdw_ctx = NULL;
>> +		sdw_amd_exit(ctx);
>> +		return ret;
>> +	}
> [Severity: Medium]
> Can calling sdw_amd_exit() here cause a use-after-free on ctx and amd_manager
> while the parent PCI IRQ handler is still active?
Marked as False Positive.

amd_disable_sdw_interrupts() issues WRITE_ONCE(interrupt_enabled,
false) before clearing any hardware mask and before any memory is
freed. amd_sdw_irq_thread() checks READ_ONCE(interrupt_enabled) at
entry and returns immediately if false, without accessing any
amd_manager member. Any work dispatched by an in-flight handler is
a no-op; interrupt_enabled handles the synchronization.

ACP uses level-triggered interrupts. Once ACP_EXTERNAL_INTR_CNTL is
cleared no new SoundWire status bits can be asserted, so no new
schedule_work() calls originate from SoundWire events after that
point.
>
> Both amd_sof_acp_probe() and snd_acp63_probe() register their IRQF_SHARED
> hardirq handlers before calling sdw_amd_probe().  In sdw_amd_startup(),
> amd_sdw_manager_start() unmasks SoundWire interrupts before
> amd_enable_sdw_manager() or a later link can fail:
>
> CPU0                                 CPU1
> sdw_amd_probe()
>    *sdw_ctx = ctx
>    sdw_amd_startup()
>      amd_enable_sdw_interrupts()
>                                       acp_irq_handler()
>                                         if (adata->sdw) /* true */
>    *sdw_ctx = NULL
>    sdw_amd_exit(ctx)
>      amd_sdw_manager_remove()
>        cancel_work_sync(...)
>      devres frees amd_manager
>      kfree(ctx)
>                                         dev_get_drvdata(&adata->sdw->...)
>                                         schedule_work(&amd_manager->...)
>                                           <-- use-after-free
>
> amd_disable_sdw_interrupts() only masks future interrupts and does not wait
> for an in-flight hardirq handler.  An already-entered handler can access
> freed ctx or amd_manager and queue amd_sdw_irq_thread after
> cancel_work_sync() returns, corrupting slab or workqueue state.
>
> Because adata->sdw is read without READ_ONCE(), a compiler reload between the
> NULL check and dereference can also cause a NULL pointer dereference in
> hardirq context.
Marked as False Positive.
Companion ASoC patches landed in the ASoC tree add an explicit NULL
check for adata->sdw in the IRQ handler before it is dereferenced.
> This regresses sound/soc/sof/amd/acp.c, where amd_sof_acp_probe() freed the
> IRQ before calling amd_sof_sdw_exit(), matching snd_acp63_probe().  Leaving
> sdw_amd_exit() to the callers after they free the IRQ avoids the race.
>
> The commit message is also inaccurate in claiming that callers leak the
> context on startup failure (SOF already cleaned it up) and that callers only
> observe *sdw_ctx as NULL or fully started, since it is still published before
> sdw_amd_startup() runs.
The normal remove path in both pci-ps.c and acp.c calls
devm_free_irq() at the ACP PCI parent level before sdw_amd_exit();
that ordering is correct and unchanged. The fix consolidates
*sdw_ctx assignment and rollback inside sdw_amd_probe() so that
*sdw_ctx is always zeroed before ctx is freed, making the invariant
consistent across both PCI and SOF callers.
>

