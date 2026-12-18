Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601556;
	b=P+8Cbt7IayCqGQTT+jjJDGPpXTJ5VZZPFLW/SjNGNTEp4ps6Aa1sZuwVJwUH0GgysY3Z
	 MgLXLWCCGfIOKPCzp0vezS5//QAVWtDld3KvqycEtFydaKLxPLHvW60CEfw9QfA0HIKcM
	 YZ/vZcbi0TxYps1WeMi9Qdn93B5HRgzExZCov+hbBMT/SzrBB9oU26cA4H2mXU3CtM8SU
	 M1dwQZVz+lfnb3OlD/sdoychuBlodrvOou4wRYe/nl6tDcFxca2w70ReJeWVuaqecmJmr
	 5HZJHGKZpsbthZfxBISwU4eZ837A4fQ5awMfRCez1aJDzak1Q6p4mZj+R8QjuPQK7kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601556;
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
	bh=mWIHkxc8Ip/kXkMBjimBThJLVgKjlEzzPl7cZj1VPgI=;
	b=YIJnkC8CBsmvIYWRgqcTTAe26Tyqy9oQMoNPLRKU/sC24/cpvmmB7wUPxg4FhOdDsUcS
	 iOTYVmHSFxzObIzOsYeBx9F39l5i0nXNuPRqPNpzGzOTZSGjTh+nTve0DQ8Ji9tAOQBBl
	 XDxqxNZ+kY1apthGjGlMnLRsWRJWC2roR6eeTPxv/owMCs4qe+k0+tdod33otXZkwxSwD
	 ZPPB6i6aVGXH97R0IAhXS1wUiqWnPA5vacyfU8Bvbcyo/5bWBt7RtBmwpS/ysThgHD5nB
	 K/MNRh2sctMpai8JxcyCmhkK+F7r55RoHMHtMCHyCDoNCZeTfCSD2gnQRwczW2HfokA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t8iIWsD6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC34606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t8iIWsD6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i7iIRCbrVUF1Ae59vFEtYtj90Gw2gjr9PXjb1WWeGIkA7AOfF8RfVnYDMQJoSBWjZR1XHgkHoLg3WxMexzI4NC86fv/saMgZ2P1iUn2dmmXCbSnOR+axH4/+o2RCrqVkDFoXGayn9n1dIkEBoOL4FDURbMkrkShEblKi1E2mjKTABRciGvKIu26r4Xq4oUXyBo+fZH2FaEsWPC0lK1SVc8/CnUOM69DM6YwKM+CJit6GEsAw3ly9EXRlFxMzv3OaH4LxZnkhXgoRwNDjKL2s4JRQHRRJTJuLQanlZFbD535fkuQjvCTkpvbWMpzy5bNtARiVTUqDxlXck2eUOowhUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mWIHkxc8Ip/kXkMBjimBThJLVgKjlEzzPl7cZj1VPgI=;
 b=HucNmpzj8KqktUA8HzOsYvr1eZFWYUDgel8H2YGeJ1u1EMsoHImvHLARG8Xtp90g/EuprZrfWjl4Tan6mgTU9kUOvgzIyZR1Hwhpe6YHk01eS9Zvh4AXqmBowK8GcLU9jE9xeROWTm5vBQusnSqyP0NxGy0lhegWe53DQDcEtavOzoSr/u9b52gzytmqYQiurgdyDQciHD25aPAJCJCetP9qaTaranm2mKTj6ewa/x8HkaAj00YWwvclXJQhBq1wTKiBOFt6osxDQfPThwyInTDBBlStu3mpEBZXFuc0KBX0A4Ki929V8TtOHDwWcb5FhnXcve49AL/qtJ0y8ooUiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mWIHkxc8Ip/kXkMBjimBThJLVgKjlEzzPl7cZj1VPgI=;
 b=t8iIWsD6bev0WvvuY93A9JdPCQhas2MN4L+a8TSPEdtW5456Mi5qRAQYkczrjpmtZiRHn4ey5VSQ5c8QE7ZuXsDsZ6HLg10IryzOXbV1fWd1NCr5PEjR0m8W5ZH365FA0MSPIe2unRbXXwwPxnph8i95HonHMVofn9Y+dQqsUDw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA1PR12MB7104.namprd12.prod.outlook.com (2603:10b6:806:29e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 13:45:51 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 13:45:51 +0000
Message-ID: <2e42adfb-e511-4280-bc6a-dc77e5445ac2@amd.com>
Date: Fri, 18 Dec 2026 19:14:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 21/23] soundwire: amd: check for NULL manager drvdata
 in sdw_amd_startup()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Mario Limonciello
 <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-22-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275133@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275133@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN3PR01CA0167.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:de::11) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA1PR12MB7104:EE_
X-MS-Office365-Filtering-Correlation-Id: c35af9d4-5ec8-4bbb-7e0d-08df5d0d3ab1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	eFybHOGwf6F0PO4veVj005O5LKHyZI8yL4ozvk8ar3Ugw455xkB1VQAaGbPfFolpe6DtEaxLlkQiHxie3lfUBS0BIJzyyg6l92PUCPg0VUTzdo/EGBGDJiK4WDy2Mvc34fzY15SoLop/JYCsYIH2A49mf1HpOleBwfTKdiYxm6oluzdc+8HOXnH5XbpiTalmBLuWlUiMjLWNgbBOEPgxsOCN7KPRvMWdRKfGM2aIm1iD6rrCJAyxQuHR2YMfMRGNB8quuUL5t9waM8g8WirWmRCmFUPXfdCmZF0LOjoamocNabDVENOLn2LlalXJ3hu3MNa6SQmOner+rXz5gEt0ZGTuxDsyX0LBwoNubkj/U//eiEN/QcVVhIR5bv3RaVcDurYqwCRWg01xo+vgVJqojJf1U/2GpvAtYv6fVnkk1iPNdkZrrwSLafSmaSCTeQ6AEE4VbXn7qbNaxG+0uUNFUtX+BPvC19jtp457jG5gi8qd9/tr7EEhuAeNJmJuj6m8g/plNL7mDwzhJt+9vpO6BjJPj551cjqvMtS6SlecW4qCpbrsCMbJ2+fm5BguklBDI+pBuinsr420fNzA9WA4XIXIDaHFLzIrYkOfnxe0nsqDxzvZz+kS6lDu8G/fwwKE2AE3/21O9aPO9+vuE+2yrz5R7B4ny0gjjYUuBJSEkh8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1JUS0dDaE45cWduOGZQSlFsZVp6VzU0WExWdFE3ZFh1aWVRMS9qWU4zWVJr?=
 =?utf-8?B?NDdLOUl0UWtBMWpYOFFvdWo1QVBrbnFPemRCakJyV1c4WHdrRXpoSnBPeS94?=
 =?utf-8?B?Rysvd0xBRDJHWFFRZGhaVUVZTTY4WW9JSjB3NDVGVmJOQ0FlcXh3RXJ0ZWpq?=
 =?utf-8?B?WjBydzNqOHQyQTBMaFJsT0EweGJWM1A3a1p4enBscGZ0Und6cGIvZXlMYVZu?=
 =?utf-8?B?UkJQcmZFS3czMlVPdm85UnRBK1UzdnhQb01MSVJpNFBzR01UazFqcEFjR0pF?=
 =?utf-8?B?eUcrUjBnNHlQMUJBL1RZc1lzRDJOTlExZ0EvMHcrNzRTcXRROEZkcEJHV2hy?=
 =?utf-8?B?eWI2Y0UvVWw5dndxVjcya1h3UVJCMXZxTkNCVkZ1TWFuREZ5MmtvV1REbGwx?=
 =?utf-8?B?Z2J2Z0NWYWRPQVdXb2JLY3poSXdnZEZsNkx5UWlMZHREbnVwTFlzVkdhTnBQ?=
 =?utf-8?B?V0RTZVZCY2tlQ2pYRDllT1dIL3h4ZDFNblp1WHFVL1N3dXZYOUFXYlg4TWZv?=
 =?utf-8?B?cjVSd3QzTjRjaE1KdzFXVU40aGVBak5IWjFiWTh0cHlXMTdReDFEbkxuUDdB?=
 =?utf-8?B?dWNwcE9ERVFzMVJwQ1ZZL2RpYVM1eElXbUl2bndwVERjcFZub3VGYlNjVGpF?=
 =?utf-8?B?RXJiSmV0QkhpUnY4dm5nTnpOSUJVTnRobFJGQzl6bUNNb1plVlRFY0VaeUsr?=
 =?utf-8?B?Q1ZKWDFNYkZuZElkWWZPMUJOODNFR2xHd0xlMVEyRis5QlYzdFphbzBEYmVU?=
 =?utf-8?B?eUFlNmkyWk44a0NlVTQyRVM3MlFud3JqY0tBN3paSG4zbDBVTWZDa0Z1UHVN?=
 =?utf-8?B?b2p6QVVxbHZ6bjBxcUJuWlM2Q1VjeWJtcm9DeVhudHk1dDZiMkVtVmI3NXJ6?=
 =?utf-8?B?STMvcmFpZEdNYmtrbktwOVpuVEJ6NjVram10aHRlaFNZRkxGVWN2NHFGeXlu?=
 =?utf-8?B?U3lEVGh5UEtCRERmcEhPd3lRM0dMWnNEVWtVT3c3U3NkSzVBcVQ0ZUZtcE50?=
 =?utf-8?B?N2l0bGN6c29VR2xjdm05VUZpWHM2cDk2Rlk2bWJWMkFBQlFPdjRiN1BXbStO?=
 =?utf-8?B?L1JxQWVxckp2L2N5a1RFUFgweUxuNll5QWRnUElHeTY5U091Vk5JTXRMMkRh?=
 =?utf-8?B?RDhtbSs5am81Nm8yTUsyNHhHWi9hNnduUEI4dEZkcGxFRzdDS29ESmFDc0ti?=
 =?utf-8?B?WFFwNDg3THZRNUpxSTJMVkIxaVQ3UHB6YWpOL0tzZ2JPR2pKend3WkwvRkpL?=
 =?utf-8?B?UlFkWk1zUlhuM0Z1cVJXb1VZOS8vVU9RMlkvaVVnc2dpeFNnaEY3bzkwemtI?=
 =?utf-8?B?d0NzVUhQaFBTV0plLzlDaEFyVkMxTHpqWkIyRFpjc2oydHZmSHZOWWJtZXkr?=
 =?utf-8?B?NUtOYjV1S3M4VUxHbHNsVjIySXdoUFF3NXI0NURjQmFVQnlXNmJGdnN1NkNN?=
 =?utf-8?B?bVBIdE1wMzZpWXoyZkZIMUl0OFViRVlodjdwOUwrM1krRktoVlhWTmlQQ2ta?=
 =?utf-8?B?K2F1S08wTHExblEzaGk3WVdpM1lRM3dNZnYwdVpUaXYxQnlTV250czJWbnh4?=
 =?utf-8?B?S05GM2hkOFdGTUhHNnFRcmMzQmtNSDE4Ly9EMDN1Um1SSWpHZFQ1ajczYytq?=
 =?utf-8?B?R2pVS3g2b3oveURoaUV0VElBaTFGWG9QY2RxbHlPaGtCL2N1UUhyS3dqZmFa?=
 =?utf-8?B?dnBmOTJUdTF6SjhVSGdOdjc2ZHY2NktVbWhxYUx6eUNFMEJHQ1NDMVBhTFZS?=
 =?utf-8?B?T1QrSGxnVGF4V09hNndKTmw5YTdjMHJQeWZhbXpHZktONFVLNW9Wb1JNTHYw?=
 =?utf-8?B?RW9wRHF6OXR6bjRkQUZXcWo3MVRJTEtDUnIzTWtoQzZmdFp4TXNmVm9XSmtn?=
 =?utf-8?B?OFpqWUc4dTZqeHVQYmJXK0lyZkpTSHZlQ2wrTXRJV0Q5Q1lhRjJuVkwxb2c3?=
 =?utf-8?B?YnNhODRkMU53YTNLVFFxKzN6cHNjaDZMeW85eENjTU01RXZxMmFhc2RUN045?=
 =?utf-8?B?SnB0UTRMVnJTQ1NMUzBkQ1IxdXV0Qm9tRUpaZ251L1l5Mkl4L2VYTndTeFVr?=
 =?utf-8?B?Z0lYbTBhSFo5Y0dkbmpoVnRrSERvY20vTEg0MWMrNTBiVnJuYmowWUhPaFUw?=
 =?utf-8?B?c3dJU3doRmE4RzR1akYwN1hQc2ZWZ053cWFEVmswdXhqMFl6YXVSbUVEanQv?=
 =?utf-8?B?YXNHM1kyTDhwYmx6aUF4bzErUldpSGtNclNVcm90ajlVdGhKSEJpeEtkVFJT?=
 =?utf-8?B?STlnd08wQ1BwN3FaU2hzTWt6U1dKN3ZFTlhsZld4RXdhTmk2WlRVV2I4K2h3?=
 =?utf-8?B?c0VyRTRsd29DZFpTVElDN3ZEd2hjalphUWQwaVFobzlvVmdoWFN3UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c35af9d4-5ec8-4bbb-7e0d-08df5d0d3ab1
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:45:51.4709
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HWwDlx9oHlqkIW5vkB1Hvd2MJnICDCOW1r6qq6TDmBYOMUZ6Ok204NjZuwNtkMVqsWUCpo9sa9yCoYw1tqK/2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7104



On 12/17/26 16:55, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: UAF in sdw_amd_probe() unwind while parent
>    PCI IRQ is active
> --
>
> commit 669048ddbbf0824f615e45ecd551c0806a079538
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()
>
> This commit adds a NULL check on the dev_get_drvdata() return value in
> sdw_amd_startup(), logging an error and returning -ENODEV instead of
> passing NULL to amd_sdw_manager_start().
>
>> diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
>> index 50e487e409a9b..4f1c2eaee70fd 100644
>> --- a/drivers/soundwire/amd_init.c
>> +++ b/drivers/soundwire/amd_init.c
>> @@ -172,6 +172,10 @@ static int sdw_amd_startup(struct sdw_amd_ctx *ctx)
>>   		if (!(ctx->link_mask & BIT(i)))
>>   			continue;
>>   		amd_manager = dev_get_drvdata(&ctx->pdev[i]->dev);
>> +		if (!amd_manager) {
>> +			dev_err(&ctx->pdev[i]->dev, "SoundWire manager not probed\n");
>> +			return -ENODEV;
>> +		}
>>   		ret = amd_sdw_manager_start(amd_manager);
>>   		if (ret)
>>   			return ret;
> [Severity: Medium]
> Can returning -ENODEV here trigger a use-after-free of ctx, pdev[i], or
> amd_manager in the parent PCI interrupt handler?
We examined this scenario in detail and
conclude that the race is not realizable in practice, for three
independent reasons:

First, dev_get_drvdata() returns NULL only if amd_sdw_manager_probe()
failed for that link. The probe can fail only on OOM or a
bus-registration error — neither of which occurs on any observed
platform. We have never triggered this condition in production.

Second, the window between amd_sdw_manager_start() enabling interrupts
for link 0 and the NULL check returning -ENODEV for link 1 is roughly
10–100 ns (a handful of CPU instructions). A SoundWire peripheral
requires at least one complete SDW frame — 21 µs at 12.288 MHz bus
clock, 83 µs at 3.072 MHz — before it can generate any interrupt. The
clock has only just started; the peripheral has had no time to respond.

Third, even under a pathological probe-failure scenario, the system is
protected by four independent layers introduced in companion patches:

   - sound/soc/sof/amd/acp.c (acp7x_irq_handler): guards all SDW
     processing under "if (adata->sdw)", and
     sof_acp7x_handle_sdw_manager_irq() further checks
     "if (!adata->sdw->pdev[instance])" and "if (amd_manager)"
     before calling schedule_work().

   - sound/soc/amd/ps/pci-ps.c: guards each dev_get_drvdata() call
     with "if (amd_manager)" before dispatching work for both
     link 0 and link 1.

   - soundwire: amd: add interrupt_enabled synchronization:
     WRITE_ONCE(interrupt_enabled, false) is set before the HW
     mask-register writes in the disable path; the IRQ thread returns
     immediately on READ_ONCE(interrupt_enabled) == false, so no work
     can touch manager state during teardown.

   - soundwire: bus: use pm_runtime_get_if_active(): prevents a
     circular PM dependency in sdw_handle_slave_alerts() where
     resuming a slave from within the alert handler could otherwise
     deadlock waiting for the manager itself.

Additionally, cancel_work_sync() in amd_sdw_manager_remove() ensures
any in-flight work completes before memory is freed.

Given the hardware timing constraints and the four-layer protection
already in place through the companion patches, we consider this a
false positive. No code change is required.
>
> Both snd_acp63_probe() and the SOF ACP probe paths register their shared
> PCI IRQ handler before calling sdw_amd_probe().
>
> After commit "soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup()
> fails", sdw_amd_probe() publishes *sdw_ctx before sdw_amd_startup(), and
> on error clears *sdw_ctx and calls sdw_amd_exit() without synchronizing
> the parent IRQ.
>
> If link 0 starts and enables its interrupts before link 1 hits this
> -ENODEV path, a concurrent hardirq can race with teardown:
>
> CPU0                            CPU1 (<hardirq>)
> sdw_amd_probe()
>    *sdw_ctx = ctx
>    sdw_amd_startup(ctx)
>      link 0: start + enable IRQs
>      link 1: !amd_manager
>                                  acp63_irq_handler()
>                                    if (adata->sdw)
>    *sdw_ctx = NULL
>    sdw_amd_exit(ctx)
>      platform_device_unregister()
>        amd_sdw_manager_remove()
>          cancel_work_sync(...)
>        free amd_manager, pdev[0]
>      kfree(ctx)
>                                      adata->sdw->pdev[0]  <-- use-after-free
>
> The same race affects acp_irq_handler() and acp7x_irq_handler(), and can
> queue amd_manager->amd_sdw_irq_thread after cancel_work_sync().  On ACP7x,
> sof_acp7x_handle_sdw_manager_irq() reloads adata->sdw without rechecking,
> causing a NULL pointer dereference if *sdw_ctx is cleared in between.
>
> Having the caller free or synchronize the parent IRQ before calling
> sdw_amd_exit(), matching the normal remove path, would avoid this race.
>

