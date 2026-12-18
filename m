Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584943;
	b=CvLzQ+7T4qEz8mBmFRhhVaLRo/kM6tI9MhGpPYXj6lC/3Bbv182WG6hiWciHBp23Q3CS
	 31s8KAqgPf3zsKkT9ef+s8B7u37tu7uska65VBd9FyUIER4nrd1Lk4qSFBT0r1tZ2OTon
	 XTcTenIxFy9XQDdyRNAARUEIHXNh3KYMn4MHTpbdAxEj22oLSzyYxsW8wrtKRphkebRCk
	 iWAuXl9/2+ynlgeBCpQfr0MQ7sltzh6vl9QV401RHWorsfTjjVUxi8KJnRGuUWblUPP6C
	 v/eWNQBdqZxC4SLLFs5Vu9XZFREsC1agoix90b+X4K0uAuPJMs2TdvOlnU/iHSuq2lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584943;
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
	bh=836hFg5qJOmxYULRwWQlMT8R1WP9kEcOnb+5I9GHN+M=;
	b=CWIlQSIKt3M1BRg3sRbiVxykpPQR6DLbJAQEUNMcLjJOfmd4Rjq2KFBMNktAkwOfhP6s
	 gVBFlT+Ydj7r13KA3Uk3DYsstCmx1nBGAfuCH1It9iAJZfYZhFApMKqwlT2FJIUxr/AG5
	 Y9SR52mb79vVxzlYEAo/hL/8ybEhpDYOv37g4EFOfSQkU7H1gksrDCybUwFtYv/3CQTOk
	 oE6K7vkviatHUm6cyRO6jrm721FjIlHjlHMRaYU82OppELztCtMKNxaAOteUqrQm2E76+
	 q+o2ly3U+ztmyXr98gVI/fsJjMeKD+qiaW2Fm4u0d+4yekfY5mGvQA8Bcm6oSMg9erw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O51eQeTd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.45
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012045.outbound.protection.outlook.com [40.107.200.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39D0606A33E;
	Fri, 18 Dec 2026 09:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39D0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O51eQeTd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ufkUW/iS4zpmYOMtLXIC9dhySl2Iee3d5pUDNveOjc3f7piDmF9zWXGfj5dLM20Gd8cd/ZZlh0mv8HcL3BS9ocLBbXJj9xglsjn0fu7MqwYK8gGOqaJUOQEbTwiUhiNBwK46ETi3kirf4SMtQ/Y83M49dPBnsg1iNDxNuXnpJlYIo3OgmumWKa5uUjokUxUubPFucZNaoUBVjvNH9DAb7kMWydG91y2Hux65dnIE4IYkHP/talIa1AIMc4exxt3GbDaxd9vdzdUushOdRg6xog2kVOqlDg+UgKCqlIHh3XfYwd6jT+DzZGIy9+axqG0pxez4Z6pnmeOdhmjBzz3b9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=836hFg5qJOmxYULRwWQlMT8R1WP9kEcOnb+5I9GHN+M=;
 b=S89g2hpKw1+AYs4Jg0IIMiDO7EmF6J06YE1KjKBlHvroc43VsbfCo/7VQpAEgfiyzB1YhsX7xl594Vj+JYY8VMUcql3AxZ8p0E8znIs35aLaobxuUXYR959ZRtzVMvP4HMJAV2GmM7DIYj7xe9v1KzjPspkCj3XvwqO42L0Jq23ZeoHUVKePM8OPfjYgTzlfHmnPHIuBjSdvvrDlCCWm86IxLu8gKJjTOu9dUUwsCwHDSdXLFO8/SeM5UL8mP/zlK3zcxEUPrCHV+hAW3v3fXJlenpMCpXsZUkU4Jgpl+9vTJq3aejutwOwzTrgLwAskTe2QblBDTRfLwe5U0kMw9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=836hFg5qJOmxYULRwWQlMT8R1WP9kEcOnb+5I9GHN+M=;
 b=O51eQeTdhC9AC1MROnD9pCRUodbpCfCzsX0U8oGwyieubAAWETRFjg7zX9J14tLPd2OE0dMLyTg86XKMBxw4yGnRZn3phgtigAsyH26e8CEKv3btuIr9fz0iVZG/8LPlFLrGHMgwloffz/Gzu0ejCF7xXE7th3M67Bp6DcDAnR4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by LV3PR12MB9120.namprd12.prod.outlook.com (2603:10b6:408:1a3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 09:08:59 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 09:08:58 +0000
Message-ID: <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
Date: Fri, 18 Dec 2026 14:37:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
To: "Liao, Bard" <bard.liao@intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "vkoul@kernel.org" <vkoul@kernel.org>,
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
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0283.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::16) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|LV3PR12MB9120:EE_
X-MS-Office365-Filtering-Correlation-Id: 87f367ec-3d20-443d-37e2-08df5ce68cb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|5023799004|4143699003|56012099006|6133799003|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|261021121427099003|261022105027099003|261022113327099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2XSJZofu7xaeyR7+mFI1i8zqtnj0WXR0mDH1Z9BIWfZwFJOj/+/XNTNcjbgXFr4pGYQaL91BVujHesiHB7bdbOZWut7atd1exhmnXoU9KJKwNJPSzij0V2X5fmdHuRxPdcUw9+kibEh9OFIoGj6uhvTMKFvRxUISCFgx+Xw7o+BmxG5C3LDCuSFh3eMbJgufY5L01mbYGgEJBjq9zDpeRFcsBn3H7RKw7qdBTevm8xSm3vZu/Mf9bCmTQdmiMvSm2SUkjiiR/Tqg7Rofvey78HGJNhldRbEOtFKKG4EuHzbwV6X9BcKVlBWHhYo2aBDCHmPJEud9jrzQRx+bxWCbm5f9aD8i+tuSK6HEi25u7g4ohnI90rolxe9v9CDbf8oGNburQ8AGnC1uqR7ifmA/2Ycxf9EhkJKJzM/DVeUX+aP0gfce8OCWaUQ5UxCY1wa5q+fkkHOoKRUZpcKxb/g06Z5dQTKNAdm6yyXEdgaYgAPlLm8ocTdvydKH1EzzGsEjuFJeyDH18GWGKDnujQX9Hpunq96vaUwibrLqGom8v7pGTcQkNo1w7bkoJNDYmcaIlkcxJq56Divg4EqKA4iqierFfSgceQjUKQlxecQciBsstuz6xbyFls/fN8erASytcxLUECZNRLYCynEVJJi7TuLZqcOKJq5+mFGATU6XcyQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(5023799004)(4143699003)(56012099006)(6133799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rml5MlhWRjVKclVra091U2VTM3dkU3JSby91VVhtNVZXczZTc1BLSnpVTnZP?=
 =?utf-8?B?cFlaQjRyV2g5cDBQU3ZXSFA2QlNMeEFYMUZsZ2VFNGFSS0VwRGN2MmVqMG1K?=
 =?utf-8?B?YVJxd0ozZjJ2U1Vsd2Z4MW9wcUhUTWV3NTJKTzFCOXJwVjhOVXloUnNjR1ZZ?=
 =?utf-8?B?ekNDVVpyYW1uOXg1cmJNRjVwSlFzNmRCNHd0b1NOYlFkV3AwZllxRG9salBS?=
 =?utf-8?B?ejdkWkd4U0VvcVJ2cnBPbXg4MTZhZzk5MFlnY01PRnplWWZRdVAxNkVHM3h2?=
 =?utf-8?B?UDZ0RFo0bnd4SysvOC9XOUZoTFRKSEx1d2dzL2pHTWtZc0dMUFdKVDNWWjBh?=
 =?utf-8?B?YlFCRFg1bXNrYzdmREI5aVRoK003TjM5TzlnOFFGN2dYd2t2N3N6SXdNOWNK?=
 =?utf-8?B?OVlXV05KYWI3aElhOWt3dmxWLzI0TWFtWVd1bTg3UEFBZG1pQmxjVlJjY3VB?=
 =?utf-8?B?TmNYWVFJYXFVSFVZcmdhRWJROHdPcktTbVZuZjlCbnJBUEcwa055K0JGU09w?=
 =?utf-8?B?NExOMnZ4d0RXdjF3aWRwZStueTZBaUJOUEpDTEp1dWJ3eFZYMVkwTHhMR3dT?=
 =?utf-8?B?dnJpbUlBaW1RZEIvRTRoYlJVTGJRNUNQVkxFMURHRDkrZUc4QUw5cUlSa0xy?=
 =?utf-8?B?akJ4SExBSkw1VEZiYXpKeC80TGY1R0lReE1DemR4TlVFS3d2K0I3SVplWlFy?=
 =?utf-8?B?cUpZdWhuVzBMeGpmbzZycUpxS1k4ejU4YXBMUzd5MlZnakpzMG5jdDIxaHk2?=
 =?utf-8?B?M0s5OCtaRjAxSlpJSHFnbGRJb2EzaFhJeDByYVUxdDlmSzZsengyR3NKYUhq?=
 =?utf-8?B?ZFJ3YUNqTmFYOUlESXI1Qm5YNzVSVGxnbERlNTlVOEEyWWp2YWZCSXZUMzdp?=
 =?utf-8?B?eWMxdEc5OHR1NEpBS3dhS3lzbFRKSisvZFdaU1JmRm1heHFIa212Y0dSVW1S?=
 =?utf-8?B?K2hGNXBvTkc3R3NOOVVRclNJeG8wdGZjbk41bStpd1NFVTlkS2UxZVZSK051?=
 =?utf-8?B?cExRQUtKUG5YWVN1VlU0TUhHbzNYNktHN2lSNjBzSzJnWkMvQlFzNTZVTXJo?=
 =?utf-8?B?MGVGR0pPbk5BM1c5R2duTFdxVSttNTRpVHFWQWNZYTRPdlN6eFYrQmpKS0tR?=
 =?utf-8?B?RVNXZHdjRmpKeG4zbUwwR3hxNkRHS2FqZGlCSEVCZERLVVc4MExERFYvVU8y?=
 =?utf-8?B?d01UMUx4cnBSVDFPUnB3dFhKb054VnJoVlZlKytKOFVGc1d0QVBIeXU3S0Zk?=
 =?utf-8?B?SWZUV1c0a1htd0R0QnN2Z0YyM051TTAxckV5ZHZRYTNXU0lTUXNlK3NSZXBS?=
 =?utf-8?B?UEcwaElnbmN3NkxPUjBLL04rQUF3djV6RXJpSVlHa0s4ODh6NWRRa01VTWpk?=
 =?utf-8?B?OFBrQk1PalpYd1pTMmgwS0xYcSthVUpHQXJkdGk1TU56Ly9zVmUybnRKN0JD?=
 =?utf-8?B?YUxtdy9Hdi9nOVZWNDhwUEFVQUhZSmNmSFMrajJUeXJIOXRzaE9NL0tPcmFQ?=
 =?utf-8?B?U1RVZ0tIZjJoUy9xdUNNK0N6MXkveFZmb25HWWt2Q050eHFlWUdJYWJ5UitR?=
 =?utf-8?B?Z2NUNEtSd0xrS3ZxTm9OdEp0OCtmR2NsUXgvbHhwcWUxNHBJdWRzelVIbkdk?=
 =?utf-8?B?bFRuYmNZRUl6V0ovcTlpTDg0TUloWGFRR0VuQWxzVGtXd252bWJkOHEzcGt4?=
 =?utf-8?B?ajNRZGU1ZXJ4M2hGT1lxNTdyZE85NHF1OVN3SUlzKyt0YzZoWjdHSjUzVjlX?=
 =?utf-8?B?VjFsNGg3RnFqYkpEZTg5TTJWdVlxc2xVbmplOFBsT3o1MXplaFViZ2d4UUEw?=
 =?utf-8?B?V3pQTTN2SHR0bDdNVyticnVvazg4TG1VZmh1MzlrSlc5L2FManZqbHAxTlB4?=
 =?utf-8?B?V01CYllXeWhzcXJuaEoxakJoM0RLRTUwMzdacVQrejNGVDFjSVJKYTZUTWd1?=
 =?utf-8?B?RkhVN285elRJNDdEcTJ0czhNOEo5eklac1pRSzFTMFU4eE4vMTE0elUzS1F4?=
 =?utf-8?B?d0RIOGU1Z3NlU0NQVzA4WnJrc0xtQUYvck9DRVNTRWxEV1hXMWI4YXFFV01X?=
 =?utf-8?B?b29uc1QwTHFmMEpQU1RsQTRFY2JGNVdYR1B5azdyR0duNGNIcHBNNG14NWsz?=
 =?utf-8?B?cFU4L0g4UThlTFU2cnRuYm53T1NyV1FXZTNBdXlQcUtOMXRwdkF1bFB1bTVN?=
 =?utf-8?B?cUNRSXZIZW02UGxZcU1jUkxrbXo5SkRhTUEvNC9hM3VTNk9MdEhJanJhZjlw?=
 =?utf-8?B?bWNMRW51OXJka09OcHVpZ1lQY3lHcXljTHNUeHhkM3BQZk5NejF5cGt0clZQ?=
 =?utf-8?B?S1ppM0pFZUlVVytHU3I4cXYyMG9hUUlYUkxsT2JHa1hJRUlLMlJmUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87f367ec-3d20-443d-37e2-08df5ce68cb0
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:08:58.7234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JsGvBH0EBr8h++G0OFPTv8lGhi16vOcuQo9vsx6ddbKsZZEWkwrm0Fm3LycirfavLPK5TNGdd8zC9QgEKw8ELA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9120



On 12/18/26 08:50, Liao, Bard wrote:
>
>> -----Original Message-----
>> From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
>> Sent: Friday, December 18, 2026 6:53 AM
>> To: Mukunda,Vijendar <vijendar.mukunda@amd.com>; vkoul@kernel.org;
>> yung-chuan.liao@linux.intel.com
>> Cc: Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
>> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
>> Poojitha.N@amd.com; Harsora, Deep <deep.harsora@dell.com>;
>> Richard.Gong@amd.com; linux-sound@vger.kernel.org; linux-
>> kernel@vger.kernel.org
>> Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
>> hwidth for skipped block offset
>>
>>
>>>>> The hwidth computation in sdw_compute_group_params() used bare
>>>>> payload_bw when calculating the horizontal columns required for a
>>>>> stream group. The generic transport programming starts payload block
>>>>> offsets from block_offset 1, so offset 0 is skipped. Without
>>>>> accounting for that skipped offset, some frame configurations can
>>>>> program an hstart/hstop payload window that is too narrow.
>>>>>
>>>>> Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
>>>>> the ceiling division to account for the skipped slot. Also skip
>>>>> groups with zero payload_bw before calling sdw_compute_hwidth(),
>>>>> and skip groups with a resulting hwidth of 0 to avoid emitting
>>>>> an invalid hstart/hstop range.
>>>>>
>>>>> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation
>>>>> algorithm")
>>>>> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
>>>>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>>>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>> Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
>>>> series? This should be pushed first as a separate fix, no?
>>>> At the very least Intel folks should test this...
>>> The fix was kept in this series to avoid a merge ordering risk.
>>> If posted separately it could be delayed pending Intel review
>>> while the AMD ACP7B/7E/7F patches land first; since the AMD
>>> bandwidth allocation path depends on this fix for correct
>>> hstart/hstop programming, that would leave AMD in a broken state.
>>> Bard Liao is already Cc'd for Intel visibility and testing.
>>>
>>> The concern about placement is noted — we can move it to patch 1
>>> of the series to make it more prominent for non-AMD reviewers.
>>> If the maintainer prefers to take it as a standalone fix and can
>>> ensure it lands before the AMD patches, we are happy to split it
>>> out instead.
>> Bard, can you please take a look?
>>
>> It'd also help if there was a more detailed description of broken
>> configurations. Wondering if this comes from the use of 12 MHz which
>> results in odd frame shapes?
The root cause is the 64-row frame geometry used by the 49.152 MHz
clock family. The boundary condition (sel_col x payload_bw exactly
divisible by full_bw) is met at standard sample rates and common
channel/bit-depth combinations, making the fix necessary for correct
operation on AMD ACP7B/7E/7F hardware.
> My guess is that the 64-row frame shapes added in patch 10 could also
> hit this. For example, with 24.576 MHz and a 64x8 frame, a 48 kHz
> sample interval is 512 bits, so one column gives exactly 64 bits per
> sample interval. A 2ch 32-bit stream has payload_bw = 64, so the
> current code computes hwidth = 1, but since the payload starts at
> block offset 1, it needs offsets 1..64, one bit more than the window.
Exactly. The failure is observed on AMD ACP7B/7E/7F with fixed
64-row frame shapes across the 49.152 MHz clock family. For each
supported bus clock frequency the dr_freq and frame shape are:

   12.288 MHz bus -> dr_freq 24.576 MHz, frame 64x8
    6.144 MHz bus -> dr_freq 12.288 MHz, frame 64x4
    3.072 MHz bus -> dr_freq  6.144 MHz, frame 64x2

For a 2ch 16-bit stream at 96 kHz (payload_bw = 32 bits/sample),
all three configurations hit the same boundary:

   12.288 MHz bus (dr=24.576 MHz), 64x8:
     full_bw = 24,576,000 / 96,000 = 256; bits/col = 256/8 = 32
     old: hwidth = ceil(8x32/256) = ceil(1.0) = 1
          1 col spans slots 0..31; payload at BO=1..32 overshoots
          by one slot -> audio corruption
     fix: hwidth = ceil(8x33/256) = ceil(1.03) = 2  OK

   6.144 MHz bus (dr=12.288 MHz), 64x4:
     full_bw = 12,288,000 / 96,000 = 128; bits/col = 128/4 = 32
     old: hwidth = ceil(4x32/128) = ceil(1.0) = 1  -> same failure
     fix: hwidth = ceil(4x33/128) = ceil(1.03) = 2  OK

   3.072 MHz bus (dr=6.144 MHz), 64x2:
     full_bw = 6,144,000 / 96,000 = 64; bits/col = 64/2 = 32
     old: hwidth = ceil(2x32/64) = ceil(1.0) = 1  -> same failure
     fix: hwidth = ceil(2x33/64) = ceil(1.03) = 2  OK

In all three cases bits_per_col = payload_bw = 32 exactly, so the
old formula lands on an exact integer boundary: 1 column provides
slots 0..31, but the payload at BO=1..32 requires slot 32, which
falls outside the window.
>
> On Intel platforms with 50-row frames (9.6/19.2 MHz), one column gives
> 50 bits per sample interval at 48 kHz, and payload_bw is always a
> multiple of 8, so the result only changes when payload_bw is a multiple
> of 200 bits. That cannot happen with a 4-column frame, and needs
> unusual channel combinations with 8 columns. So I don't expect a
> visible change on Intel, and when it does change, it fixes an overrun.
Agreed. The 64-row geometry exposes this at standard sample rates
and common stereo 16-bit streams.
>
> Vijendar, it would help to put a concrete example like the above in
> the commit message. I also agree with Pierre that this should go first
> as a separate fix, since it fixes the generic algorithm used by all
> managers.
Understood. We will respin as a standalone fix posted ahead of the
series. The revised commit message will include the 2ch/16-bit/96 kHz
examples above along with the failing AMD clock configurations.

We will also replace the comment in sdw_compute_hwidth():

   /*
    * SoundWire transport starts at block_offset 1; offset 0 is
    * reserved. For payload_bw bits per sample, the payload occupies
    * BO=1..payload_bw across the hwidth columns. Adding 1 before
    * the ceiling division accounts for the reserved slot.
    */
>
>>>>> ---
>>>>>    .../soundwire/generic_bandwidth_allocation.c    | 17
>> +++++++++++++++--
>>>>>    1 file changed, 15 insertions(+), 2 deletions(-)
>>>>>
>>>>> diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/
>>>>> drivers/soundwire/generic_bandwidth_allocation.c
>>>>> index 214a1be6c33e..b400f4c6cd5c 100644
>>>>> --- a/drivers/soundwire/generic_bandwidth_allocation.c
>>>>> +++ b/drivers/soundwire/generic_bandwidth_allocation.c
>>>>> @@ -15,6 +15,12 @@
>>>>>      #define SDW_STRM_RATE_GROUPING        1
>>>>>    +static int sdw_compute_hwidth(int col, int payload_bw, int full_bw)
>>>>> +{
>>>>> +    /* Account for the initial skipped payload bit at block offset
>>>>> 0. */
>>>>> +    return (col * (payload_bw + 1) + full_bw - 1) / full_bw;
>>>>> +}
>> that comment doesn't really help understand the fix, or what was broken
>> in the first place...
Agreed. We will replace it with:

   /*
    * SoundWire transport programming starts at block_offset 1;
    * offset 0 is reserved and skipped. For a stream with payload_bw
    * bits per sample interval, the payload occupies positions
    * BO=1..payload_bw across the hwidth columns. Without the +1,
    * the computed hwidth provides exactly payload_bw positions
    * (0..payload_bw-1), leaving position payload_bw unreachable.
    * Adding 1 before the ceiling division ensures one extra position
    * is available to cover the reserved BO=0 slot.
    */

The commit message will also be updated with a concrete failure
example as described earlier in this thread.
>>>>> +
>>>>>    struct sdw_group_params {
>>>>>        unsigned int rate;
>>>>>        unsigned int lane;
>>>>> @@ -204,6 +210,9 @@ static void _sdw_compute_port_params(struct
>>>>> sdw_bus *bus,
>>>>>            for (i = 0; i < count; i++) {
>>>>>                if (params[i].lane != l)
>>>>>                    continue;
>>>>> +            /* Skip inactive groups to avoid an invalid hstart/hstop
>>>>> range. */
>>>>> +            if (!params[i].hwidth)
>>>>> +                continue;
>>>>>                port_bo = 1;
>>>>>                  list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
>>>>> @@ -278,9 +287,13 @@ static int sdw_compute_group_params(struct
>>>>> sdw_bus *bus,
>>>>>            for (i = 0; i < group->count; i++) {
>>>>>                if (params[i].lane != l)
>>>>>                    continue;
>>>>> +            /* Inactive groups must not enter the hwidth
>>>>> calculation. */
>>>>> +            if (!params[i].payload_bw)
>>>>> +                continue;
>>>>>    -            params[i].hwidth = (sel_col * params[i].payload_bw +
>>>>> -                        params[i].full_bw - 1) / params[i].full_bw;
>>>>> +            params[i].hwidth =
>>>>> +                sdw_compute_hwidth(sel_col, params[i].payload_bw,
>>>>> +                           params[i].full_bw);
>>>>>                  column_needed += params[i].hwidth;
>>>>>                /* There is no control column for lane 1 and above */

