Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510236;
	b=gwz9b6d5kH2Ks5iTTTpJmJi4fEzMHOluTd0sJ5ULjDx2H/VLqt1iW6dG2f3MmWLJfUnU
	 WpSs+hXhCp0ALYe089yDSSp7RG2QvPttyUllnck41ATtVz843+68gHpiL6O4pkcjvL8P4
	 CKcAleV8qIWaXGYwXpTh4v8vfWCvpvo6qya+aXIXhnChdbEx5JodQYvrBBZRvJI814v2d
	 QGVRqKcIr929qCnRofs8W3nryJfELQOq4DElqH4qJ49YxVSpjWje51hvIiehHjF2LxRTV
	 rt+glwOD2IE+3mSFtlbchzzxLVxO8SKLTDiQo/zm48w6pYdbT6EUab9gP7lJYvmB89w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510236;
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
	bh=QxceBn0ZXgcdNu61MKo9d7QHMBHHACqkzNqzDDdkU0A=;
	b=2IhAVjrwIPSWktLWvoEzALL0gdJj1Di5ySKSMrDZS25J1/F2PC3d+6RHXPwoNMo3BQX6
	 nmENbuPNkWEHmU9SLLEmod+oSSuRvQF+8r4VuXoLi4fPUlaUm6ZK3bdtrncqFB17dZm6y
	 CFjHF8bPgJt6tyLXTSttPzuRMBLrV87Xxz8NNmKCmHAHTzDlZwKHO0ZsIPtQuscxhqWoJ
	 Fw+7MWpQ1d5yPKk1rAkXfCNg/U8MXImcyHndfF7dD61l8nhZ7QEL2NSUYMeHfqOnuKsMY
	 4fmehXolhZQx9zV0g/gPnMyCEDk+VHaqTT/lEgplgFkiRwirVF3Snrog7hJqoqOcG+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d+QnYLAD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.47
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011047.outbound.protection.outlook.com [52.101.52.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11601606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11601606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d+QnYLAD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U5ZHVTCZZUAyXGopEe9dVENNwfTYvEnngiiBX6YAMB9sAGmUpANMFAs6tBXI8dLn8S805CN79zQYA6YrGA+n1Horn4IBJ6qoCBcnpVx0GZFrF8d1GkmT6CQBVCXeVYWsx7BIGPRmTSfM5SVzOPzwa/wQeYH2UqDD0A8/bg10f/IHyxBcRrpU1Qwl4mb7POPkSc6byj65HUIRpl5b10VFyG2ZKPfxx2QIeUxHLEsxwaQV03lz3T7Pqebs8OM3svQD3++T3OZUqT6Gbl0GmEJAqFuR8VxAJ1T9yKGw0myAiGLBUUYz3s/CnzPIdnPw466KiarmVWRGiUx7f7/AXAmC2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QxceBn0ZXgcdNu61MKo9d7QHMBHHACqkzNqzDDdkU0A=;
 b=tMjeOpgVJg/QLEJf2+8CSy2Yn2O33c5PQIYmQ5cPnbPmR4/Di82xpIGSRbJPMYeaL5DL/0LtlV4vmtqXtGN29lGaGs/QrsEy4yQlqILwVAyvSYVcMM6zeZqPd+Nl43Fr0dOTEHUV2Zw1f7vI/bnkPAai53hR/nozpQos/B+BAnPB2edIKF5Rzd7Lg9gWZJEQyjDv2kr+UIXHdKWyvB/Bxqv25cmwAfoIEKviApZjIpt9cSVCdEMSIzCPSWULrXn2DK9/NxAvB2FXAjgxwCn1PY+oNbO8OZgDXbEJz3BcTC76pA350xq8wKZOHoOIzC/tBBobdLsuE/EXjMXI4wYcwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QxceBn0ZXgcdNu61MKo9d7QHMBHHACqkzNqzDDdkU0A=;
 b=d+QnYLADxzDBfD0CJyHjY3wI/UdmWLeIxHRFzG1EO5vCjRjpcMK2l7jSoVlXXiXwOKnUIsYY6ve5DR+WbQAKD9Yp0MliW73/taKc3VJWG2Z3wj6tW3kP+CvpKKXBPFxDbKFk080BIyRbjacAdODze2YNdSStAORDlz/HCASc6B0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DM4PR12MB6472.namprd12.prod.outlook.com (2603:10b6:8:bc::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Thu, 17 Dec 2026 12:23:51 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 12:23:51 +0000
Message-ID: <9b22f91c-7e07-4a95-8390-f0956e16e141@amd.com>
Date: Thu, 17 Dec 2026 17:52:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 05/23] soundwire: amd: fix missing wake interrupt and
 group wake-arming calls in runtime suspend
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-6-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275120@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275120@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0018.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:177::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DM4PR12MB6472:EE_
X-MS-Office365-Filtering-Correlation-Id: eeaf90e3-28ea-4d5a-0065-08df5c389bbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261009223027099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	tvZPDtefutN6OymWxrp1SMHQOIq1Gpj65aCOJYxLQKjyv7xhhzO7eQbhoOd8y4C4bTEgYc67vddsabVRCO8bMu8j2tdJYFPixCe5G70AbmpUTHex5HN/Mhsj0BZgyW2kaoZo4X1AVLWep4ys4UgpTpq/Q6R8D1ZAUV4oEDUr6Q7OJKI/ltb/RkVjbbdwZpsPhcpzmZ6PWP6OiDoo1dFEPe4htVrEKKdccjExAzJm9WGkRpc3uQFDNc+JRJvfVD1ogQ9xz8jGIHnB9TztlSEbRYXQ/0hq4BHI69/rTIkkcpuVQA1N3wgZjFgV9Y4Jhqwx0FVpaKdka48KusjRLKBx7ZfLBgBnWuTkG6qT/mTWDxGCCps86JkhiB0DrNlYpx1ZHBneb6lzT0+C56lAbOrbz2giElgPqCkYtouw3/9Y3Cx5mNaKA/VJh7owgIJMnag5i3mRYbfEMpK10OdU59+MAm0wJLZVQtmZMhDo34R0HMt8qADdMtoRLTN/r0Ldx6IeJpdZPhLkJ6UIVaIBw7YT7Kh1xe+QemwBY5sYs8bsm/Z4GJXYoh8BZYRKFFXi5fZix5FPKWgBZI9k+6Uiq1OoS4Ww0Kd2QDaomppZQtD3Fu/p7zU3nvAPMddcIZOpnQXUfDYFulr8nba03X29Buj9GqPO+XWc+ruHlMFdC30qrO0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmVyT1BJYlBEVW5reWF2SjZKKzBUZTd0RThDc1Q4Q0RXVC90TzJ2a0R1UlJU?=
 =?utf-8?B?d3RTcjF2ZG5TWXJJdjM0SXMrL3Naa1NkY2VqS2FZQU5YQnZtSitKUWg3VDdv?=
 =?utf-8?B?RXNSMmtzbFU5U2FFQWo0SkhpaEpTdXZXdkR2WHZuZllzZ2l2aUxzdGJCNWhz?=
 =?utf-8?B?d1BzTUNhN3crZTkxb3Bybzd1VTVOZm43S0hFVUt3SERRNWhFOEpKWnFwQzVS?=
 =?utf-8?B?MjQrNkM1bWpoMlFEZHZ4YnozV29Ua1RHVUpoWlR6RTViMGl0MlBPTmVtRFpU?=
 =?utf-8?B?MFhUMEVMUGNRY1BNUWZ4UkJ2M1lrRmpSbG5CUEF0NXoreE9NR3dvK09pdER6?=
 =?utf-8?B?Z1dodEdVOWpCM3FMd1pTTi9DYmQrUDdZcEMyaURRSEEvdUROSEpzZUM5NFR3?=
 =?utf-8?B?QWJpaUg5K3NYZlNIcFhkVmtkODZhWU82WWlobVcyQWVaaGgzYUhQaUE3WldZ?=
 =?utf-8?B?Y1lqczVwYUpJeVdmN29OVnZxcnU1eWlEL3hvTDRPU3l5em5NNmR1SVBOR01i?=
 =?utf-8?B?TXRya3dVZm1XOFBKRmVpZTk0TXk2eVpoWm1UTVNFTlhDbEc2b1l6U0Nia1Vu?=
 =?utf-8?B?Tm5MY1hKT05rUjBVUGpqSHFFemtJYTZvZnNKODFWNllYWWoxWkhLNFRiVTVr?=
 =?utf-8?B?NlFjNGpzekliWVJMS1YwZWJpQisxUXJQOG9OOURseTEyaFhFRk1ST1pGS2Qx?=
 =?utf-8?B?enhDUE5ISmwxckpkOUo5UEtlV1dTaldKaWU4Z2JMSG4wdHdDSUhuQlF3dngv?=
 =?utf-8?B?SEhzZGdseFJGWlBoMnVCekFpemwvOVBxeWIvY1E5SEFTL2RwNW94bXpjcjJV?=
 =?utf-8?B?MGE0T09MTURMNzNuZXVvdUQxdHpPUW92QUs3QVdWWVVCa0s4YmQybDRCT3NI?=
 =?utf-8?B?ekdXSVU0UkNPYWhZK3FESTFEbSt6aVhMRG1aMVNDNFNLRDBObzhmc0R1M0tN?=
 =?utf-8?B?N2dBZ2lUeGx5RmtNSG1UTlZuMXc4V3NlZ3krUVBEZGs5b294WmxvS2F0eHJ0?=
 =?utf-8?B?K3p0ak9QaVJWamphVmhSc1BiTTR5V2hDWFRvZjZtQTlXS251SHhUZ2M2akZG?=
 =?utf-8?B?Q3dQRHdPQWdOV0J5bXdVRmRVeUp5QjFCM2dhWnRhZ3M2U3hWUzJJdzJZSTc2?=
 =?utf-8?B?Nkk5TGlUa0V3U1QrUTRLUjdDdGV6QjRZRnZUS1NaRG5yNkQ3M0xDcmE1b0hl?=
 =?utf-8?B?SWhPc2tVcWNFK0pvekhRMzMwbkkwUmVTcjNCSldSVFA4aGZmU002Qk51NmNm?=
 =?utf-8?B?ejZoNjdoTysybjY0d0pXalNBZkFVZ0kvbFNqbmlON3lscVlmZG11RDMvWFFS?=
 =?utf-8?B?eXgvQWhnbzF0TkkzSWpuUFFrWGZqUndUdTd2SjR6R2NOYVg1TXRMcFl3MGZs?=
 =?utf-8?B?cG5yYk1yZURodTk5TFJ0MnlUY3ZTemZTT3RCNGxvSnd6aExEeXpwWElrN2ds?=
 =?utf-8?B?K2ZrMkRseUxobjZPQy85Q1NYWG5FY0I1M29sTld0SjJhZlVINzBaeDFLVnNB?=
 =?utf-8?B?M0FaT215RitnRk1HT1ptMmIxV3k1MGdyRnRjRGpTck8vNWl0ME4zcktEMXl5?=
 =?utf-8?B?bG1XaW1zN2ZnbFZrZmFoNTFEWFFsWWFHUUxVN2NnOEtOclhhdUo4c0Vva0JK?=
 =?utf-8?B?WFZjN0NKSmRmc2ZJK3UyS2c1ZWUxNENKMS9yUENRZ1ZMeUYrQnlzUTJPcURS?=
 =?utf-8?B?VVpIa3Y3T3pqVDJ2R1FaeW9SRVIwRkRrT09iZGpwVzBaWE41QXd5RWw1ajlj?=
 =?utf-8?B?b1JWTklsbzFNZ1ZVNnRSb0ZrMzY2WlhKdjF2ZExkTFRtVU1KQ2VYbU5xaEVm?=
 =?utf-8?B?RjZKSCtTeDBiRG9qSlo3MGErVGYvN0cvekhRTHI0b2ViQ1VYdHd5RE1FZVRk?=
 =?utf-8?B?cTlGSTc1bmtVQUc5RDR0ZFZRa2FPdTVJZ0ZNanFNaWdOd3N3SExUOFJYY3lr?=
 =?utf-8?B?bWYwcTdEcVFuRVgxQkUrNEVCS2FCcHdtSVQ5SHN0aDF0RUNxR3JNVmVISlVp?=
 =?utf-8?B?UXlsS1kyWkhXbkxXVmJtTWlGbmJIN3NxZ25QVWpjbERKYzdGaVRmcTVOR1hs?=
 =?utf-8?B?bWtVN0FCNFNkemxzY2JpUTBKR1I1bm5tOWtXWVI1Rmw2MDlZcGhFSXU2cHNS?=
 =?utf-8?B?Ym5zTFJZMlRic1dNOW9YQThGYjY2dWN4YVhHTHVheHV5MGFFbFRna1ovaldK?=
 =?utf-8?B?djVRUTB6dGx4Y0tJdU42My9sOVNWWDF5bWVEaTBZdVRmZHBoTTlTdVM4d0RO?=
 =?utf-8?B?aHJWU1pTRlNxaW9HNS9XZlFPU3dBN1NFdFJSTDRsd25ZaE00NkF5ZXYvTlVa?=
 =?utf-8?B?UHN6T01sT3p4WjF1aGYvU3lYM2NkL0Y5cTBveUIrZzhuV1pWMGx3Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eeaf90e3-28ea-4d5a-0065-08df5c389bbc
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:23:51.3841
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OBT9EYTepzLfMSYf2dcABmTAfq4iJhie7QAU51efFi473OValTN43gJrjNpzHkl8o0zKdzXd8EwqNgduiFYQ/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6472



On 12/17/26 16:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: amd_sdw_wake_enable() ignores wake_en_mask
> --
>
> commit edd63d74b64beacbc9e6106791b98b1c9481a855
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: fix missing wake interrupt and group wake-arming calls in runtime suspend
>
> This commit moves amd_sdw_wake_enable() and amd_sdw_host_wake_enable()
> after amd_deinit_sdw_manager() in the AMD_SDW_POWER_OFF_MODE path of
> amd_suspend_runtime() so the interrupt-disable sequence does not clear
> AMD_SDW_WAKE_INTR_MASK.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 971ddb69dd78e..75ad4b597d608 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1454,18 +1454,18 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
>>   		if (ret)
>>   			return ret;
>>   	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>> -		amd_sdw_wake_enable(amd_manager, true);
>> -		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
>> -			ret = amd_sdw_host_wake_enable(amd_manager, true);
>> -			if (ret)
>> -				return ret;
>> -		}
>>   		ret = amd_sdw_clock_stop(amd_manager);
>>   		if (ret)
>>   			return ret;
>>   		ret = amd_deinit_sdw_manager(amd_manager);
>>   		if (ret)
>>   			return ret;
>> +		amd_sdw_wake_enable(amd_manager, true);
>> +		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
>> +			ret = amd_sdw_host_wake_enable(amd_manager, true);
>> +			if (ret)
>> +				return ret;
>> +		}
> [Severity: Medium]
> Should amd_sdw_wake_enable() check amd_manager->wake_en_mask before setting
> AMD_SDW_WAKE_INTR_MASK?
>
> Unlike amd_sdw_host_wake_enable(), amd_sdw_wake_enable() sets
> AMD_SDW_WAKE_INTR_MASK unconditionally.  Previously, amd_deinit_sdw_manager()
> cleared it afterwards, so moving the call here now leaves it armed in
> AMD_SDW_POWER_OFF_MODE even when wake_en_mask is 0.
>
> On dual-link ACP 7.x systems where only one link has wake enabled,
> acp70_enable_interrupts() in sound/soc/amd/ps/ps-common.c enables host-wake
> masks for both links if either ACP_SWx_WAKE_EN is set.  A wake signal on the
> wake-disabled link can then cause spurious wakes and runtime resumes.
++

Marking as false positive.

For ACP 7.0/7.1/7.2, wake IRQ assertion requires both the wake enable
registers and ACP_PME_EN to be set. ACP_PME_EN is programmed only when
wake_en_mask is non-zero (further down in the same suspend path), so
setting AMD_SDW_WAKE_INTR_MASK unconditionally does not assert a wake
IRQ on a wake-disabled link when the device enters D3.

For ACP 6.3, the interrupt re-enable block is already safeguarded with
an explicit wake_en_mask check, so no spurious IRQ can be armed there
either.
>

