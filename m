Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587292;
	b=Xt5B1RmrwcBWrm0wbsT+Q3iol6zY32j08wXTf0fq5WdodKq/7hhyfwnIFqNeAGSyP2en
	 tyyjsF4OccrJ78J45BvKgxzTXUJkePc4eMhIVHRIHEAAxgTd/iKWO+U10I2tIdT8ahQLK
	 83JU8Y0mDRoFVyUqiPbNSzNWtIrbwC0MHPnDWVbmLGpB/eVbR9mhb7mBDKSHIA4Oqh0wL
	 KupzlbYQe9yVz1+UfxyJq4X6r1FBdC0TW9RCNHd5WPwbQ2Ibjk3g4Krv8qH9edGR99Mtd
	 QBJFV/oY8vujx+A60RhM+/W2KuDgQM6SkEtmS1tCkn5QyBmyu9yuiKCQmrZbCBwePSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587292;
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
	bh=B7Ynq9ZnM7dFUSks4i6aBfYOkF9EAwktiPiTQJAzMAo=;
	b=RXvOxhVcdiAaERciHYuDNczWz/oAzM2H9aog2Ly5zq1sPuIKikosCvdaYzqa7ZegiqyB
	 KgqUe3GfMH0WdtiF4Tq/RavDyLaHaPn33e3+xSs6FcEh+x2G9flyxYPOr0+mjVbf65A/f
	 l2XTo07RKqzYmxYCwFZZJaThnPG5tQL685+p+Ms/4Qzj3gmtf/AwEv/pL6r2XwTNBQQN7
	 dpUFAcqZureOSD49BCZlBKeOK3ODRxYOi6Qenf5RTXaYNCz8zE0C5CO2HKGWg5WBlBoDh
	 IIjv3yERuwOYrEeTZHUiAft1TVMg+4CoGt+BxSONAqCwIObsZvNhxUkgSbYo9mUkSEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S+wwzNRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.9
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012009.outbound.protection.outlook.com [52.101.43.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A6E606A689;
	Fri, 18 Dec 2026 09:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A6E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S+wwzNRA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=neq591tF2EOR/Laj+9G4IqD7V9wsDcAOPuqPMqBoLaoWP3K7W6eilxBJnejSbDgbwhVKsVoeoW47JkPmesJejXzJpOiYxRJ7k5oCyHP8MHT8x9v0/BPuYQ9bK3vEJPKgt+/VxNabZkNIImJpDt9amdG8pgvwgX2Ivxzg2dVTlgpQkNQHFEfEWnWPon/UO5jm7nVr+SErvl6mFprfHplZFBUmBvMbjb7h21S7aS8+YoA5IEWZLOVb4XvXYsO5gSiJx9BP3bAYmr5WEyt5GmgCB76jfG6VNPmXsTuwLALRT2Hd9JDRuE58n2ldF1+fsTBGOCVvKv06yAi+DMYS7JZ9bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B7Ynq9ZnM7dFUSks4i6aBfYOkF9EAwktiPiTQJAzMAo=;
 b=eVlTHV30pUSMqFZX4F/XXc065NvMWATor5QyvsUhTB6dz8te5yZ0fNsWEwVZ3w/VudWtC9Tud5drUHYfRFDu+glkpmIESEHUVgZwtgG1FXlZyL8n4Q1ahoN4oN8y/crWe7i4Is/jdZuGP/08/Syw2R1ONow7be2WuJWP/picEnkJhlrbiYgVMQtC1af+5/zJFMLCO8aZY80StcCTEKLD8rdVXMV33MKMc1iSBFa52TCKsCTsraputDBirB5LxrLRIorqoBCplMWFRXhgitG3nmpfZ5+u0MirwO9fvqPLhzzZgiE5H7YHk4nyFwft74856ZMaidpaRbSE0iCwPFo/gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B7Ynq9ZnM7dFUSks4i6aBfYOkF9EAwktiPiTQJAzMAo=;
 b=S+wwzNRA3jkxVT0yRO0N+eaqsfx+VyHGjg2HTrVeobgEG/pRDCg5HdDs2lj2aWYMImK/Lu//ORYyGCYV4DnG97XbTjGs0SeWP2eyEuLE/GK2crF008i16CNfQaTLqBqLNi2H4/0IaiCIxeur1UGm6Vm8G5ObgEeKlaUEeOSKeaY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by LY0PR12MB257519.namprd12.prod.outlook.com (2603:10b6:404:22b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 09:48:09 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 09:48:09 +0000
Message-ID: <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
Date: Fri, 18 Dec 2026 15:16:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "Liao, Bard" <bard.liao@intel.com>, "vkoul@kernel.org" <vkoul@kernel.org>,
 "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>
Cc: "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 "Harsora, Deep" <deep.harsora@dell.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
 <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0170.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::7) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|LY0PR12MB257519:EE_
X-MS-Office365-Filtering-Correlation-Id: 0941fadd-50a9-461c-d28e-08df5cec05ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pEid9lzCZGkvICAs5BHrbQapAcvwR+dSM0KvDGh5mcQjkLNrOfLNNBCRpEpwjOT9MAiCrXWxojltop3Dimgw5EwDBsjSWZ4/0p2Gj3lqTRTKJlyF2Xrd6beGOhNgbbXVYdWgw1j9BcwvEipJejrHjbWlfHZNLuofLAizrYf6Q4gaOwNpYexit6iVDNJcodL2C/YFfvlYTWxuxElnQqdtk++G6aReM1VtcZESq1192VdW6wRQmiIiN3FiOI7xgCZoMS+wD8ipQtHIwNN7qeUI5we9f7sUmJVsCtIr7RCrLSZOHYYCIxMQrcq4Ss5WlNdFFaSqUgomODpmPojPGTNokRzX8p4gWi4xwTz72W5DJRGOSM7b7zQVv27ViJ+zsDRkVSPzEZkABNSJReZ5WZuEfOIn9iHKZQZPxUo/tQHG8merayChxwQWNkCi0D1QRQ0zbSwVE2pC2GaksDzJQUai5EdmBNarn19Qb5J+Dk2k1LzMprMWbCbIxJkkFv9/PbW6FFWmVbqadPt7Hmni6X+OrUmstdqlSmPz3Iq+K8UWpLwFt64Ftp8l38DmcBPMNQvjZ/GGEYj1S7knPO+Shb1/wQRod+e0r7pdtOYw8j3p6uXgNWqXCLWrCxIXjTGevY17z4TlEEg+acnhJHM49Cd62ieUnxtDguPs+6p/uRmynQY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eVU0Wkx2aG5wZGwxSzluVUFVaTlBbDdxc3JNMENCc3h6MzdDVDFFanRiS1BY?=
 =?utf-8?B?UkdETWFMUVhjR1BrbExaSlhYV1RZKzZhRVNRelFnemdhUXpDQ0ZhdFkxbnJN?=
 =?utf-8?B?YmIyUEpab01FRUNWMzZKbG0xOTN2NThSMG4zN25WdG82L2tHL3QrUmlRL1kw?=
 =?utf-8?B?SENRZXdRemhILzN2RC9sNkpEUXF5UU9IMElwVjJxYWRkMDAyTEwreWMrU1FV?=
 =?utf-8?B?MG4yZ3dTTXFnNUhhUFUzYk9KTWpUSC9tcnJIRFJyN2MrZXFteVVoZEYvRW55?=
 =?utf-8?B?ckFVSGVKZWhLaUlQUURZZVlnT1diMDM4dnU1cjAzQWVIM2pFMytMcW1XMElm?=
 =?utf-8?B?ODVTMFR6Y3lsbTJpMG9TZnI1V3FzaHdjaDdTRng4RmRrcnlrR1ZrTUlEWEhI?=
 =?utf-8?B?ZW5xNFdsRGJ1cWs5RHdzMGt6aFJYU09LbjBiTThGZjd0NUNqcmJva1JhRWtt?=
 =?utf-8?B?MFY4SDBVYWJtUE5QMWNmQU41dldZSmxXMWI3UXBvbGdxa1Z1UkZ1VXZTMUZj?=
 =?utf-8?B?YzgxamJKckRCNjJaS0tSZ3hxTGZDTkhjOG0rdldsdEpISGQxU3FzM1o3b1Ro?=
 =?utf-8?B?SHB4TmNMWTlRemw4UVJpMnVBT1h4ekFsa251S2dUZ0o2RkpXWmR0VllaRjlV?=
 =?utf-8?B?bzBpa2E4VFZIK0RKWUV2dUpmVzZvVFg4N1gwNURlSmZZcjM3aUJ1QjQ2a1FD?=
 =?utf-8?B?OWRneTFJQ0MwM3puVnZUQkl2YU5Uakl2SU51VWNvWW1GYXc3dmJuZmQ5U1VW?=
 =?utf-8?B?K2h0SU9NaEw5WGFBNDlvNXRQcGlaMWx6dmsxUTlESWpkY1VLRVJUUllEb3Jh?=
 =?utf-8?B?K0NUUEFKb3NmMDlmSUhuT0JaYUxUZ085dloyWW9HMjQ2aEhDSDR1dzlMb3dW?=
 =?utf-8?B?RjBkbkpxRTNLc2VIOWFEZVIrZ2kyUDdGa1VYdDNWOS9JQzFYVUg4Q1hjVDBz?=
 =?utf-8?B?QllpNlBHUC9mcmxlSTAwSkFiN3g0Q3JZc1gwc0JhMjk5ck1JNDQwVEtZU0sy?=
 =?utf-8?B?VzhUaDVweVE0L3A4WWt4bWVENlhQYWk4cE94QzVMTlZUM3FNOGJCTHlCM1Qy?=
 =?utf-8?B?S3IrSEp5WUgyVDMyQk9zOUdRclBuMGJyZFBRcVAvSFdtdVZnMWdlUUVlVS9Z?=
 =?utf-8?B?NHlFd3BnOEFLd2JhMW5DbEc1bDV6VGRIcWMrUzU2RXdYYzlLTlBQT3RlN1Jv?=
 =?utf-8?B?OE44TVNNbGtpRGN4SUFCbGh2bDIrRjJFY21LVmI2QS9KY2hjSnNqMzA2bXdE?=
 =?utf-8?B?Ri9jWEM2blc4REs2dUZiNGRUZ0JQankxQTJ5YWdQR2JnQlhhRnczRS9lRDRt?=
 =?utf-8?B?ZkVyNnFOdnF1bWdYYUo5ZFJoNFZTUXhqSEVpOEhRM2lRSmZYaFQ2N1M3dDZU?=
 =?utf-8?B?S04vcFlpcC9uUmFINUNyZmx2SUtYVHF2SlZHdG12OTJPbEVUWWs5ZHRqUlNK?=
 =?utf-8?B?aGtpcDBmVWtiWnNCNW9sSEp0Ny9KQm1BTkdoL3diWnhrd2JMNktzbnFxTmR0?=
 =?utf-8?B?anNYRUVLNkp0YUgwU3RKTEE0VGJ6SmJBaC9Md010b05JYlE4MHhWRENOVHZS?=
 =?utf-8?B?Nkg3ZHF1b29JL1VXc0QyaW5JQzVrVHR5c3BrVnRsbWs4NkNocmpZUTNjeGNP?=
 =?utf-8?B?QTJ4eGJFeGNkOVZ3QmNUN2JFbWd1Mzd5RjV1UG1oZWpsRHYveklLNlZTRnp2?=
 =?utf-8?B?alNqTVIrUnNNK282bFRHdnRaaWtEQ2Ftd2trZnhLbm9qdldpTFg5czQ0RU50?=
 =?utf-8?B?UW9oTmFTUi9QQmx3UDY4REFKa0syNWxNbE1ZMTNMZUdnenR0VlBCKy94SGcr?=
 =?utf-8?B?ckN0cEpPaC9NWldNOFAvaUx2KzJaZmthSElnQWZ4UUFSZXFsRjBrM3pBK3pI?=
 =?utf-8?B?NlkzaDhOTEM3Q1RPTXNCYVBDY0UrRWQ4K1BORE1oWTNkejJBbDk0azZER0M5?=
 =?utf-8?B?ZzRUam9EUnRBakRWeE9xb0ErVEVpRTJVcnFNNGw0cEw3TllwdXpJR09aSGN5?=
 =?utf-8?B?SVE3STVCYUFqWTREa2FXTzRPeisvQUsrOEVmTllOMUs4ZHBPa3Z2ZkdwOCth?=
 =?utf-8?B?V3VmN1lmenZZdEFlMWp1bnNzaVg1citORWE3ZklPd1F5V3V3RGl4cjlLVmxF?=
 =?utf-8?B?UEJ5MFRXREFiemY1WUxoajFXNnpCVTdkbU5iSWZ3b0xKQ0h2NXp0d2pzcDln?=
 =?utf-8?B?WkgxckxqRFU3emE4ckFaVW9uc0EwOVVzVXBYUUxuQnVrVjU0ZEJBcGEzTXUz?=
 =?utf-8?B?c0FmaDhBekdOMXlzdFdEV0FpMG5NQnBlVHdmRVlBYXpiYWpsQ2F2ZFJDL3JN?=
 =?utf-8?B?R3M4QmVWaVpJcVF4Vkg4TllSV2RzWFQzMkdlYlpmOUl4ZTUxSEVyZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0941fadd-50a9-461c-d28e-08df5cec05ec
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:48:09.4582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E42UJ5jHWvjYK6AzLAyd84XInAGQi9lXe6vXRIKkKK7lUrJqavWzzUCxd+eg/LTgQijjb7rweflC9ycxeEPjmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB257519



On 12/18/26 14:54, Pierre-Louis Bossart wrote:
> On 12/18/26 10:07, Mukunda,Vijendar wrote:
>>
>> On 12/18/26 08:50, Liao, Bard wrote:
>>>> -----Original Message-----
>>>> From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
>>>> Sent: Friday, December 18, 2026 6:53 AM
>>>> To: Mukunda,Vijendar <vijendar.mukunda@amd.com>; vkoul@kernel.org;
>>>> yung-chuan.liao@linux.intel.com
>>>> Cc: Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
>>>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>>>> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
>>>> Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
>>>> kernel@vger.kernel.org
>>>> Subject: Re: [PATCH v3 08/11] soundwire:
>>>> generic_bandwidth_allocation: fix
>>>> hwidth for skipped block offset
>>>>
>>>>
>>>>>>> The hwidth computation in sdw_compute_group_params() used bare
>>>>>>> payload_bw when calculating the horizontal columns required for a
>>>>>>> stream group. The generic transport programming starts payload block
>>>>>>> offsets from block_offset 1, so offset 0 is skipped. Without
>>>>>>> accounting for that skipped offset, some frame configurations can
>>>>>>> program an hstart/hstop payload window that is too narrow.
>>>>>>>
>>>>>>> Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
>>>>>>> the ceiling division to account for the skipped slot. Also skip
>>>>>>> groups with zero payload_bw before calling sdw_compute_hwidth(),
>>>>>>> and skip groups with a resulting hwidth of 0 to avoid emitting
>>>>>>> an invalid hstart/hstop range.
>>>>>>>
>>>>>>> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation
>>>>>>> algorithm")
>>>>>>> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
>>>>>>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>>>>>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>>>> Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
>>>>>> series? This should be pushed first as a separate fix, no?
>>>>>> At the very least Intel folks should test this...
>>>>> The fix was kept in this series to avoid a merge ordering risk.
>>>>> If posted separately it could be delayed pending Intel review
>>>>> while the AMD ACP7B/7E/7F patches land first; since the AMD
>>>>> bandwidth allocation path depends on this fix for correct
>>>>> hstart/hstop programming, that would leave AMD in a broken state.
>>>>> Bard Liao is already Cc'd for Intel visibility and testing.
>>>>>
>>>>> The concern about placement is noted — we can move it to patch 1
>>>>> of the series to make it more prominent for non-AMD reviewers.
>>>>> If the maintainer prefers to take it as a standalone fix and can
>>>>> ensure it lands before the AMD patches, we are happy to split it
>>>>> out instead.
>>>> Bard, can you please take a look?
>>>>
>>>> It'd also help if there was a more detailed description of broken
>>>> configurations. Wondering if this comes from the use of 12 MHz which
>>>> results in odd frame shapes?
>> The root cause is the 64-row frame geometry used by the 49.152 MHz
>> clock family. The boundary condition (sel_col x payload_bw exactly
>> divisible by full_bw) is met at standard sample rates and common
>> channel/bit-depth combinations, making the fix necessary for correct
>> operation on AMD ACP7B/7E/7F hardware.
>>> My guess is that the 64-row frame shapes added in patch 10 could also
>>> hit this. For example, with 24.576 MHz and a 64x8 frame, a 48 kHz
>>> sample interval is 512 bits, so one column gives exactly 64 bits per
>>> sample interval. A 2ch 32-bit stream has payload_bw = 64, so the
>>> current code computes hwidth = 1, but since the payload starts at
>>> block offset 1, it needs offsets 1..64, one bit more than the window.
>> Exactly. The failure is observed on AMD ACP7B/7E/7F with fixed
>> 64-row frame shapes across the 49.152 MHz clock family. For each
>> supported bus clock frequency the dr_freq and frame shape are:
>>
>>    12.288 MHz bus -> dr_freq 24.576 MHz, frame 64x8
>>     6.144 MHz bus -> dr_freq 12.288 MHz, frame 64x4
>>     3.072 MHz bus -> dr_freq  6.144 MHz, frame 64x2
>>
>> For a 2ch 16-bit stream at 96 kHz (payload_bw = 32 bits/sample),
>> all three configurations hit the same boundary:
>>
>>    12.288 MHz bus (dr=24.576 MHz), 64x8:
>>      full_bw = 24,576,000 / 96,000 = 256; bits/col = 256/8 = 32
>>      old: hwidth = ceil(8x32/256) = ceil(1.0) = 1
>>           1 col spans slots 0..31; payload at BO=1..32 overshoots
>>           by one slot -> audio corruption
>>      fix: hwidth = ceil(8x33/256) = ceil(1.03) = 2  OK
>>
>>    6.144 MHz bus (dr=12.288 MHz), 64x4:
>>      full_bw = 12,288,000 / 96,000 = 128; bits/col = 128/4 = 32
>>      old: hwidth = ceil(4x32/128) = ceil(1.0) = 1  -> same failure
>>      fix: hwidth = ceil(4x33/128) = ceil(1.03) = 2  OK
>>
>>    3.072 MHz bus (dr=6.144 MHz), 64x2:
>>      full_bw = 6,144,000 / 96,000 = 64; bits/col = 64/2 = 32
>>      old: hwidth = ceil(2x32/64) = ceil(1.0) = 1  -> same failure
>>      fix: hwidth = ceil(2x33/64) = ceil(1.03) = 2  OK
>>
>> In all three cases bits_per_col = payload_bw = 32 exactly, so the
>> old formula lands on an exact integer boundary: 1 column provides
>> slots 0..31, but the payload at BO=1..32 requires slot 32, which
>> falls outside the window.
> Humm, I don't quite get why the offset would be set to 1 by default. In
> all my simulations I only used a non-zero offset to deal with specific
> channel mappings or corner cases with streams having different
> bandwidths. An offset of one was only used for PDM, never for PCM.
>
> For 50 rows 24 bit data the assumption was that we'd use one column and
> have two unused row48 and row49. If we use an offset of 1, then we'd
> have an empty row0 and an empty row49, that doesn't sound right. Bard,
> can you check what the hstart/hstop/offset are for typical uses?
>
> Wondering if it's an off-by-one error we never detected?
On AMD ACP7B/7E/7F there is a hardware constraint: transitioning
block_offset from a non-zero value to zero on an active stream is not
supported. When this transition occurs — for example when multiple
streams are running and one stream is closed, causing block_offset to
be recomputed to zero for a remaining active stream — data loss is
observed on that stream until the next SSP frame is issued.

Using port_bo = 1 as the floor prevents this non-zero-to-zero
transition from ever happening during stream management. This is an
intentional constraint, not an off-by-one error.

Given that BO=0 is excluded, the payload for a stream occupies
BO=1..payload_bw across the allocated columns. The original hwidth
formula ceil(sel_col * payload_bw / full_bw) provides exactly
payload_bw bit-slot positions (0..payload_bw-1) when sel_col *
payload_bw is divisible by full_bw, leaving position payload_bw
unreachable. The fix ceil(sel_col * (payload_bw + 1) / full_bw)
is correct for AMD hardware.

