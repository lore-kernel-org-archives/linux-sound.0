Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327917;
	b=A1yJKIztpXnI+gZNhfPUWfmMWtQde25/plNzMVfTIf8gnwPcHUNq66eDmV9AhNC2HT6P
	 ew56JRMb+PvDlNAEuDItHlGqQa1HCdR6yEFnh1XRf8g25sHPujSQVRup67kZbXzE+i57b
	 Y3QdxDpD51AE31s0xzUc+zefcvbMKQwL3J+gPhe2kFQi4SUaQ7Kzd9/wZlbd6DXR9AaZI
	 xXquPVeqqc+AFzfw6zzQapJZqI0OVQtRgXqTK6Oowqf6p3SZ2KnLTDScTw89cn+S4Ieb0
	 DiRkAzXTSNDfVAiPXHtyj7ii3HBE6YBdZHz+XyFbmEueRRbLZk99Ykph0jeOtUi67kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327917;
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
	bh=85HqA4W6O365G1Bf43h++FRADyjp1Blheju3tTvKixU=;
	b=jit+wC+ceAaauvyMhLVolM3Hbokp6O/+SeYAiSaO2I/bvJkb5GWLqL9JRF5wIN1CRBVz
	 KPsdj2eqi42fUElzb5XAztiMntlqyHp++8Hq0U3y9xCU2BuzTfIe1kXFgfZ8sNTEvKNwB
	 oUS0YIKyHw0krVnymBnfA5Jh5bjgw/824v8jUAhMq8qKAQntPmFdScZuSywADBnf983fl
	 GaRpKgt4QWeioUM/uwO4HUOiZloRCyQ+QhFgnOVKAtKoxc/dIq92OqZ34N9OzkNAEBduT
	 diU8u8xjZIfdMSmPjfnEbNOE45PpkkdGU5wPBrzDFU4dX+6Zro3VbsS2tylA+T7xyVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lhuc0tZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.57
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012057.outbound.protection.outlook.com [52.101.48.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C320C606A326
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C320C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lhuc0tZZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DpxDxNm2YaOnbQO3zK0UbhjQ5JQtimFoMf6yz1EXjmJzRhnXl+hKYyKURZS1CIkQotU0HHNG9gFgJ4FOmmgW25G+BLIm3sR3n9dcu/OXtxD3XyX25lSCb48U+tEF3+WU0isFX4YAZDA9zVrRxHqTeqBg5jmEErTkTCEwPndi3vkx7vms4zMPBMiotW0/xk33wzGJe5O3IXb+Qa/9cnVYXca/gfvh1qIksb3cra+xXOHaYa0vlMUKzzegnBnm5/cXNSU+QREWac0UohVw1aK6g7W4rCIUEpMlRJpbpzCeafiK8DHfYjOUXCz+1ZuQflSqPG/2p+WtqFFX3bKOA517hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=85HqA4W6O365G1Bf43h++FRADyjp1Blheju3tTvKixU=;
 b=uBbGzecTO63+igLLfMlpftetHw2CaWyO9mioWXnrbez73xy9DZKouC7EPs2hBRPKdhO5u4cOYmtYDitHID4fRtmaWiAGiDsEKCHAKLrTw9hI5yq/9UHoynHbagVk0ukVEbN4qr1zuJ5MDKrNc0rTfv8We+p6ldY7UkoT69GRCzDyeL4JXiA0lCSvuenkYul/ZI6vcBYgbTusrTUGWLpfW5/qRns8+qvGDHEiZ/EWl9PKob2+O/Xo5kvDypJi969vv+oqVc1LnS2b/leguSoKeXtl6zKrDfqZBBKY055sf4An/0yno5fJXOhr3hlnH8WgPnQzwk66CG+BhvCoZTJDIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=85HqA4W6O365G1Bf43h++FRADyjp1Blheju3tTvKixU=;
 b=Lhuc0tZZ7e3QL4wAhOCQwxoGyXSn7nwYNiqlO2EUnK83xYfyiwLpftvf8leupY5bKedlGU9Kk58/QcfroCxx7aMg7YpjR5bjI6KZ4X03e45c81YOB6oCrbY814hfcVV4cFRhHXkz5dga5Se+8hYCiQFu8OaninAg7VYKvSN9Co4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8450.namprd12.prod.outlook.com (2603:10b6:8:188::16)
 by CH3PR12MB7763.namprd12.prod.outlook.com (2603:10b6:610:145::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:45:13 +0000
Received: from DM4PR12MB8450.namprd12.prod.outlook.com
 ([fe80::74ed:8531:324c:bb3a]) by DM4PR12MB8450.namprd12.prod.outlook.com
 ([fe80::74ed:8531:324c:bb3a%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:45:12 +0000
Message-ID: <13193758-3849-46f7-ba7d-9a4f6d4382c9@amd.com>
Date: Tue, 15 Dec 2026 15:15:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: amd: acp63: add RT721 SoundWire machine
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261215070644.2292841-1-sravisar@amd.com>
 <sashiko-outbox-270116@kernel.org>
Content-Language: en-US
From: "Ravi Saravanan, Siva Subramanian" <sravisar@amd.com>
In-Reply-To: <sashiko-outbox-270116@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0011.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::17) To DM4PR12MB8450.namprd12.prod.outlook.com
 (2603:10b6:8:188::16)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB8450:EE_|CH3PR12MB7763:EE_
X-MS-Office365-Filtering-Correlation-Id: 522eda26-fe57-4f0a-8dfe-08df5a901d75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	gvFJbEYYk5N5JDbV+sfoL45F/RhywyU7Q0KxpIobkpyPxD6bMsZuY0kK18sOUnAo8tD1Q75Gshf5TRLeAz7f7RCxmJ6qyohl/QNeWeATV4t8ss7dJ3E+f57T+Fi1kje5NiT3NR/eVQduOww6hT0emmApXkQvceqcDOXg11ZitwS37HrQ9KtcrJrT1A7vx8oLqbH+RU+XUazEd+27oFsYiKR3brJo+qYaP0iXKxpv/x4xECzAY75LmwZV+JiXgpVo93u1y48l/RHY++eoqJR0Vp4yGPXmT8quhskNSe8kCIOQiOMthcdwjM2ikMsM8o7okW6bIYqg2er6QRLFMo0+cfk/vHQZToJvZKhfChh8LUoPiW3aKRqvvdKV7Q81rknqU3xrsiRyT5NkjH59GjNoaoLVNT5JJFrtUa0M5SkR5Aofbo20DZQ0WDf92rMmMcAZQ9h871fYfdcyzeaZ5qujZEGwdDA20ohFFaNOAIxSZpTfHLjz2JHgXq2Ib2/gapc8hLsomMCEiuDFFLtFjM5ZI5xe1ZSE+cC3wXzNtZcL3FMShbazs/mJt04Et9413u8WTlohikTMOysKvUJ76PvH59ihyJkWqlxO/YK+dEQMTTQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB8450.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUsxTXF3b2Q0NEp1U1ltbkw1RmtWSDg4QW5SY0hpSmh6L01za0traWliMm45?=
 =?utf-8?B?WGMrcUs2WUtodFpxaVQveTZ0Y2V4L0ZVM0tlNlRuUHlhOXJTUzJMRnRPYWxQ?=
 =?utf-8?B?QzNmSUpsN0Y3azZZODQ1ditNdHl3M29INGJYZ01pekZuMGx2V0dhZnZ4QW9n?=
 =?utf-8?B?NzJ0c2Q1bWJSYmNIZnNrSFRtMy9mMFJtcmdGS2cwdTkwK21URDUxVlljUnlT?=
 =?utf-8?B?RCtIdlRocUJ0N01KNi9xSXd6Q1M2cmdjcHJXcDBoRW1yN0pRWFhuNkVGbE9u?=
 =?utf-8?B?ZVM5TENDazloT21XU3FsVUIwYjdXc083Tm5TVE9FZlViSHdvUjZFTlFZSlhI?=
 =?utf-8?B?WTFHUm9TdjNjR1g0N21hajdoOWovejVQaWd3SUl2alZhRG1aU1Y2aE9ncjBV?=
 =?utf-8?B?SFdnT0RXVTh3SHluOWZ4OWFhKzZEOTlKRWg1NWc3NkJkZ0daOUs1MEJvaFdF?=
 =?utf-8?B?c3Rab1hqMWw1UGRZUkg2ZGJhTDczSjlhTXg1Mmh4c3UvakJwNUd6M05vdXN5?=
 =?utf-8?B?dWZOMkRLVnNJOTdHUDhiakJXdWlEc2VjK3J3cHRLL09xdDNxNTg2OVF1VVhN?=
 =?utf-8?B?Z0paNDNydWc0ZUVsM0xvR2ZBY2VTSGJVdFpzcXU3cXg2SlFKdEVSN3JEYlhw?=
 =?utf-8?B?bXJUVVJpYWp4ZlBTRDdSRjlaWk0rSS9tRFBISkNZVGtoZUZQODhUZll0dGJo?=
 =?utf-8?B?aE5ETUQ3MWNpOEduU2o0TStrSDY5K1V5L3pnT1A2cXJQaEtCdmtnakVxOGhZ?=
 =?utf-8?B?S2l2NGVhcW5LWi9oQzIrMVVpdkN1UWUwUEdjQXlKZnpjQzBFbWpTYStZZ281?=
 =?utf-8?B?aG9YMWsvZVlNUC9lRUhNYVFEM29OTzdBRlJCR3RicUNsOHlHekM2OXFxdVFN?=
 =?utf-8?B?ZjBDTVJUeVZSQ201UzZySjFGTDlGSGFhYk04d3hWaTlONHBKUTJobnBpYzBP?=
 =?utf-8?B?UE1JU2NyUkFZeFJUanNQOTdRZ002cDdrSlNEbTBUTHY5K2p5ZWEvU0JSVFE1?=
 =?utf-8?B?d2pab0JzOTlremFMWGJQN1lGNVVpNkl4NGpUd3plakc2dzIzRG5SSGZiNzg5?=
 =?utf-8?B?YWswUjRPU0dMUFZlK3JpeHlPS1dnNTcxblFvNUFwQ2N1ZFdwakU1ejRhMU9M?=
 =?utf-8?B?TDBVc1VnNnZ1d0JIQUxVUkRuQnRGT2ZkaHZnY2k5TzFmU1B5RlFreTcrdUtJ?=
 =?utf-8?B?aC9KelBlaUFRdTNBcjc0T0pzSTByNmtoVm54NWE3SUI0cEh0VGxDLzQzR0di?=
 =?utf-8?B?SExTaWdrWlU5cUU2UTRCM1RIVHJCYTlxeUtpSDBLRDI2b0dlV2sxbVhWWW5r?=
 =?utf-8?B?U0R0c2FIS2toSVhielRUZHRyNWtkSHdjM2tjKy85cW5OeHRVandEdzVzSmt4?=
 =?utf-8?B?WC8yUU9DbDd4QmtUOVI1MTUxWWw1aTlONFNFOVVBT1R2MW1Fb0tjc2FCWG1s?=
 =?utf-8?B?WHZ1cnhJSEhzai9SOVdmZWVoMzJMYjZZN2RyTjRNa2N5SHdqSktNTkdUNlJI?=
 =?utf-8?B?UWpkZVdOSFlTeURrcS94aUFGKzdndHgrWmJXNnRMaExyUVJaTjBidzRMd2ZG?=
 =?utf-8?B?Qm9sK0FxT1pXN1YvSUNmaDI3ajNsZ1dkUStvckRKNHNEb2hXelpRN3FUSCts?=
 =?utf-8?B?MDFYMlJWZVFWaUxpQ1N4eFJlU2ticGVrcGxyNFBxeTFNeEJDSFJkOFJ0ZVdI?=
 =?utf-8?B?VTIwTTBkTjNtdktmNzdpRmExV0RzYTg1NkhRdDdCZ2FETVVIWW1FSU9WS2dX?=
 =?utf-8?B?Tk5VS3lySmE3QmtqZmVaWVBOQzNYWU5Td0NoeHB3ZEhJSVB1K21qZjYyVk50?=
 =?utf-8?B?OXRWVDdmM2JNWjBjTVdZd25jaS9Qa1RKcEE1eDN0NUt3UFozOUMwZVRLMnhN?=
 =?utf-8?B?L1B6WTRBMitkVm9kZTRMMUxnSTZvekw2NkNYWEZUQ1lWeFlpNGxsbUFvVDJT?=
 =?utf-8?B?M0RzSjJ4eHpvblVWUjl5RGxTck45ZDdmaThFaHNZbmlXdnREMG9Md3BwY0Jq?=
 =?utf-8?B?c1RxRHZyWTNHS1N5cWtmMnc1NWM5NGdRcjF0NWxuOG0zNFhBREpOejBYeE5D?=
 =?utf-8?B?K0dVLzRPeXRVOUhlTlNnM1ZJQXNET0pmU21IWXFRcHRwOTk4V0JXc1UyVEM2?=
 =?utf-8?B?VkNCNldYRDczVy91SEQyVnNUY2F3OWYwRmlvK1VPUGNPNkZvU3JrTWZDNDU1?=
 =?utf-8?B?em81bTRWemhOU25wQnlaWEJGNTBibjJMdnl3aCtheUtoSWJHdnk5UkNrZXlO?=
 =?utf-8?B?U2pSdDM1S2xFVGY3YzYwdFJtb2xUSDFDbE4zaEV2VWJmL291UE1oNDNuNFov?=
 =?utf-8?B?ZkpmTGMva0ZFN2h1Z1R1WCtWWE1FSS9zRDU5UmVRN09pcVdZSkZadz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 522eda26-fe57-4f0a-8dfe-08df5a901d75
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8450.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:45:12.8006
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Izn9zr6TkxtiBbZngvUw1tlnOCRNiDr1uxhFFu4/YPkPFApPLKgg0XN08d8HD45BH+NPmZIA6bEF6LWZ4MA92A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7763


On 12/15/2026 12:44 PM, sashiko-bot@kernel.org wrote:
> [You don't often get email from sashiko-bot@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: amd: acp: SND_SOC_AMD_LEGACY_SDW_MACH omits
>   SND_SOC_RT721_SDCA_SDW
> --
>
> commit 9641631e7dd36a645d52087cf7ccbfcbf29682af
> Author: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
>
> ASoC: amd: acp63: add RT721 SoundWire machine
>
> This commit adds an ACPI match entry for ACP6.3 platforms with a single
> RT721 SDCA codec on SoundWire link 0, using the amd_sdw machine driver.
>
>> diff --git a/sound/soc/amd/acp/amd-acp63-acpi-match.c b/sound/soc/amd/acp/amd-acp63-acpi-match.c
>> index 4f448c711c2cb..5dd257fbe54d3 100644
>> --- a/sound/soc/amd/acp/amd-acp63-acpi-match.c
>> +++ b/sound/soc/amd/acp/amd-acp63-acpi-match.c
> [ ... ]
>
>> @@ -533,6 +572,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp63_sdw_machines[] = {
>>               .links = acp63_rt722_only,
>>               .drv_name = "amd_sdw",
>>       },
>> +     {
>> +             .link_mask = BIT(0),
>> +             .links = acp63_rt721_only,
>> +             .drv_name = "amd_sdw",
>> +     },
>>       {
>>               .link_mask = BIT(0) | BIT(1),
>>               .links = acp63_4_in_1_sdca,
> [Severity: Low]
> Should SND_SOC_AMD_LEGACY_SDW_MACH in sound/soc/amd/acp/Kconfig also
> select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA?
>
> On AMD-only builds with SND_SOC_AMD_LEGACY_SDW_MACH and SND_SOC_SDCA
> enabled (and without Intel SoundWire or SND_SOC_ALL_CODECS), the RT721
> codec module is not built and amd_sdw defers card registration
> indefinitely with -EPROBE_DEFER.
>
> SND_SOC_AMD_LEGACY_SDW_MACH already selects the other codecs used by
> amd_sdw, including SDCA-dependent ones like SND_SOC_ES9356 if
> SND_SOC_SDCA.
Agreed. We will update the required dependency for |SND_SOC_RT721_SDCA_SDW| in v2.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261215070644.2292841-1-sravisar@amd.com?part=1
