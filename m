Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403307;
	b=2zajcW7lOpswy/cnlZIC8xceGnEJM6wnv78wSCngH6fNRuIJ1ruU/zzKoDRLiL1A6cd0
	 XbKMbrQwPGRZiE+GPXx72kUpI9q/IlewpKT7X0CC3YnZQmvYU0Tbh5Y9sh6HdbySnLFRV
	 e5dUGDuClvww6kLHhdRhDaYmkdAQe2u7bZvEXVK8dREj9M8Sfskw3pxI3S9VmfGM2z/W8
	 n4Suh60Y/57TjuVRYEBhS+wXkYYjLG/UYpZ7QvOtuk/zxJ7l2tt7cCxVIs9nUCaEHOuwO
	 mqXpiUTU1zHvFSxSdDfsbkMFhfUsyg++KXcyE0yK5Hi89051YIx/2V7Au+hEAUpsaWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403307;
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
	bh=3kAPqEHQoNlofqFA45bK9LBhHdhRouKtsdqzpOFBSys=;
	b=gWix/8TRGMiloq+lLrERPG8YcuL5XzbrrTAT8sVJ328oYqTZDl3KuWUICEj4umuCqcAr
	 MJ5jPhcsCjVohZKyXj87u8gs7/mHD0NE6GCtj5Jy4FuoOypwm5U4OkR5lsgHj0LQ2vMou
	 2mL+LZHwYaCfe3/DUgTffGaDhcLLt3rj83Pm7W4qFGr5ax9ua5dC5fS7+ZsY0Hxdk/fkk
	 F4scwaMnV4fh36JgxiwUUD0qdUoKLvcbzmeCjXn/aXbaFfCMWyzyeJXPEqjN/klSPP2Bi
	 Q7y+33v7afemDvnZAoIy4sKmHD7eBY/g8NXJ8LZruuSUwLD8lbwosdEAOEp3tGGiOcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IHFnXfFH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.29
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012029.outbound.protection.outlook.com [52.101.43.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75987606A32F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75987606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IHFnXfFH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LNMIKg60uz7ZdffNmCSzQP1dyPRZoFUxyXyU6JbizcIBSQnC6WRDASi4isbCu1jh6xZC5w0tW4ZgdQhYZvyNAJuOX/uNfpOf8derRfcAOoRPCwCV3wET0x5U8Emih+uoDvLC20IzsrRuLkDPt1+1rDmvxc9f5aduY3TPE4d7r7oWH3U5NRK1H3qJk3hO5WTxe08ZtbYw1xDxSKje5VvWVkcPWbSoirGxE+6+g0BmYObw2rNENKsySPAj3a+k2S4W76vYIY25H0J97h46eN3AlYVRNVMW/KOvqQb1eBWP2t2jPTWXfWoix3awLOkMvvEsOnftdOC34XwOWX5ZU5GM1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3kAPqEHQoNlofqFA45bK9LBhHdhRouKtsdqzpOFBSys=;
 b=XUM+VH9JQEVZAdt8d35ZsKVFqLUYgpbYaw2zFfHwyEWWJmhUzcKLIjnmRTPNUNlqWvkaqEJJFWf1uRWVcZCanxYgMLOrFiCD5CbVEhZlubm9B9w4aJlmFwGhAd5Ur0HocGhZAiGqLyI/yA0qgRfNEQ6kKRbzd/RxB/cYT3TapVDLCdcGYcrzjJTCqOcyIIiyujwuv55zCOvFeIlwyYEF/Ckji81tCLf8uuT1zevqSoVvq8p3v2dQt4EwG6DaRLL82zkQIJNrmDG9BrF2oTsy04VMW1cIwmX5/0C5L23mT4G9C1TBFHRfGA7vl1cPyu1X21GEk4iGqKGwAJYqJcuiKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3kAPqEHQoNlofqFA45bK9LBhHdhRouKtsdqzpOFBSys=;
 b=IHFnXfFHVcuLraisOrDzN/xOmgy7fRvh71ixIgJ5Wl4IGclDSPZ8NzD5GddRWcYOao5aJl3yDn6+iCzdJa6iuXwhxoJhVbI14PWC/Cd6JZd7wSd2QAYb08kf4NZYrusrQpybtsyVRLahovba63T+tV+2TkLukHKYOWWR+KiU7pw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA5PPFB1A5CE29A.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 06:41:42 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 06:41:42 +0000
Message-ID: <e1bc9711-1f6a-4d5c-8751-f37296830794@amd.com>
Date: Wed, 16 Dec 2026 12:10:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
To: "Liao, Bard" <bard.liao@intel.com>,
 "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Cc: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "vkoul@kernel.org" <vkoul@kernel.org>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mario Limonciello <mario.limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Venkata prasad Potturu <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <Syed.SabaKareem@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 "Harsora, Deep" <deep.harsora@dell.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-16-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-230818@kernel.org>
 <76a41227-d450-49a0-919f-156da89c43d1@amd.com>
 <SJ2PR11MB8424CB448DA14B8864EA4275FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <e839c85b-e8c4-4cd9-b247-8f99fbccac99@amd.com>
 <SJ2PR11MB842439891E2AF0F8C7BBC724FF5E2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB842439891E2AF0F8C7BBC724FF5E2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN3PR01CA0116.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:96::6) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA5PPFB1A5CE29A:EE_
X-MS-Office365-Filtering-Correlation-Id: 08c773ba-8a4e-4e4d-5c20-08df5b3fa4e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261022105027099003|6133799003|5023799004|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	7v+LgXw+t/lZ/E75h4azJNJFW/bqfSSrOXnUbbCqpmBM+8inpUyrerrjlwVGsh8uMl27EkovUp22jMBOEws4gxCVr6TzadNwhfn08bvhtFFb5qhDuuKf6jO4R+SUzyZE3L33jpf8CH1Q1tTciPFKx+5C2kp6HgVbYjLXJLnPsW58amxM38qQ4fYkqfmKT3/lo/PvyyjzA0Ok6TCAxhChnGPmT6EBRMH4uMOFNXTDJy2Ba8ICjAeuwCEfDnt+6b7acQu7UsSlnkWPMU//7dEmc50WlQbHjhODRKktVv//z5v1NgUBUC9U1jdLOgKY757JIRbQmEB0dCNeWdZqK+4fb2f934IzDAlYUy3OdAOW5K2MAH6dkgbGFE7r2nbzH0WucNyR0Afk3Xg3SMJGNIlrKDyWEKetc7EJO2cTR6xM9Uny40evpdhZPZoj4lV+eSttgcVXUpuAMHMYZ4sHanBNyCEEcp0K0fzpC7FFJmsPbDliQrSG2TWpBzZNhJYUhMmnduQPGziAYslJxU2UhYpPlsfqKG3rj//pxpMREYMHNu7BC+r9sej4EMMnncnhAWB2zN2sy+RS/OGnY8ydjWEQM+iRUf3HsamsBW1fCDz0VgY7K5Al4XdQq9Wr0qALmbXM+p1sb9c4cOi7N7uv1RcvP7DGNYBci3yqN1zfgDjCUaQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022105027099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?REJDNjZhem5lU2tUQ0xvSFZPWnVPR0QwUDNDQ3R4TkdjZEM4aU1DYWtsODRY?=
 =?utf-8?B?aCtIV2lEMHIwdGdrQ0JMRlh5N3lkN1UwU2hKVjhrTEN0aVlhNjlJUi9VaDNq?=
 =?utf-8?B?T2pXRVEyM0h6cmJHUFBJMUdnME1EV1QyVTYvakc3S3U1YUp2VU1mbG10cXZu?=
 =?utf-8?B?K2JHUTZWVHVVeklwcXVNVnpsUlM2QlZQamJaMlVOTkpSZUcvYnhGdDZpbytV?=
 =?utf-8?B?d3YwUll0cWZqQ0FwRUd2VDhkMi9nRjkrSC9UcmFTU0dqWDNSWjhZSDBUVG9L?=
 =?utf-8?B?aHFqQjZXcERWa25sTzdERU9NZnRjSHE5V3RVd1dCeHFaNjFXc1BPSzlPdG03?=
 =?utf-8?B?cVpEUS9wbkFrUm03Mng3a0hFcyt1Tm81Q3lodlJsbDJLVWpienEvSndXZ0p0?=
 =?utf-8?B?NWRRSkpjTDBpZnZtSmZLM2hiSVVLYzhVemdPbk96VnhrTGYvNXFtUlVUZjhG?=
 =?utf-8?B?S3RKYnA0SGNsb2FIeC84NEJsYUN4V3JGRmZPaURSOG1XN28rN0cvNUovS1M0?=
 =?utf-8?B?bXFnRUpBdDRxbXBMSER0elprandLZmptaUJLdjVab2RHT2cyKzZiUXFaOU02?=
 =?utf-8?B?ZmN6cXRXYkpCaHpSdkJQY3RSek5KazZJdU1wSzFuSHRVZkV1S0ZSQTVkZENR?=
 =?utf-8?B?N0VLcXZHcFFVeUJKOWo2SCtuSXdvVE9iY3hqMlh3NnNQeE9mUjlEbzkxRUdL?=
 =?utf-8?B?c3BKdW9NVk1GNExRVnVwUXlwSUNMckRralQyQUhTcGFZTEMrVGJkekpoQkFY?=
 =?utf-8?B?RzV1VkpRTjdoTnRrTi9DQk5CT3NVMUlDQTljLzNuYWtGU2VhdEp3eVJ0Q0Nj?=
 =?utf-8?B?ZmYxOTd5a2RUUitUeC94WE4xcmpta1psdWgzcGVjRnpFdGxSaHRjYzRhT0dk?=
 =?utf-8?B?cU5uWkdiZEJXd28zZnNtVGJick9rQ3V5bENUNytBY3dNRXV3WU5LelE1UW1Z?=
 =?utf-8?B?eVN3T1lwZ3RaVlNzSTE4WERBQWFTWlpndWUwbkN2eENaMkJIL3NHOGFYSW5n?=
 =?utf-8?B?RjVOSFNNRit0NkxIc0cwUkJRKytXaUNKSkF0Q2luSnl6alBGMndPcS9vWVd5?=
 =?utf-8?B?YTRTSHdNWUR5WHNaMlFzVTdIQXdZOWoyNG1lQmNjSW1WaWR4TE1odk11MVNk?=
 =?utf-8?B?dlp6eDFZVjFRbVZXMDE1RWZDcWJVSWxTZWpiMkhqaTV5UFdLbDdPNHJXeTdK?=
 =?utf-8?B?R3ozejhsTlg4RTN1aExrNU4zMGMzOS9LVC9leWltc1Rhc2o2dFdkU3B4Wm5P?=
 =?utf-8?B?RVBOQ1kzT29PVGFFdDBBRnMvaDBDYVVsSU5reXBMelluQjZ2YkVlSVIweUdF?=
 =?utf-8?B?MHJNaUZyOGtrMWVYazVVTEpYOWI3eXBkdi9mVG9vZGU5THFZbitXMGlVRmJV?=
 =?utf-8?B?QlkwRnZWaHkrUitCS1NadXprdVI2L3lYTzNaYVBrZVBYR08zZHQrd25reTBs?=
 =?utf-8?B?VHhzNm9oWFduMjAzOEhSZUNJL3lNWHJzQkVRT3R1d0M5SFA3L3ZSNWxoYS9p?=
 =?utf-8?B?RVZSQ25PSDFUSDQxS1drWndTZCs4eDNkQTNGd0hZU3pycDZpQTlNZC83VjB5?=
 =?utf-8?B?aGg0SE50ZmxiTGtKMlZ1S2JSUWJZMENFZTBQZTBONWxVOEQ3OEViUThDTmdt?=
 =?utf-8?B?MVpIVTRpWVRTOUxiQVZodHFDMzJEaVpuZXlsQ21FSzdTYUgydEdNZVlBUEZV?=
 =?utf-8?B?c0tja1ROVjVaeWxNU0RtNW5VNXoyWjdHK1o2dk52ZENJNEI0MkdXKzRwQ1RR?=
 =?utf-8?B?bXBNa09rcTBWWFVqZ01HUXYwUW9xRWNvblllR1ZlY2RYL2l3Y25RelJuQlJS?=
 =?utf-8?B?SSt0OVZ5UnFFbGZDaFVIVHR4cUowR1dhSXh5eHB2ODRKbmRtcEN6S1d3Si9J?=
 =?utf-8?B?ZEVWMTdwa1NUeVhiQlNpZlJrb1MxUWJmY0NDdWNLa01iZ0VNYnFQajdXWmxy?=
 =?utf-8?B?SDdHSWlFbnNGYVA1bUg3VFY3QktEZ0tTaVZzOGdQTnRlM1N1ajVwWkFVZ054?=
 =?utf-8?B?WTgyMHZTeEN5bmxNeWdDeEN5OWVIc3FRSHNCaW4wVWxMQU81M0lWamRLZ21x?=
 =?utf-8?B?YlM5VVFTeHUyOUM4Q3EvaVhoNmJEVTJpZ25PY0RLcU0reE9vRWNQeW1nS0JH?=
 =?utf-8?B?TzVRMnBiTHZJMUQ3R0hXU0VtZEdnbEdtSjluWHkxVUQ3SDdLK3VJUlJ3S2U5?=
 =?utf-8?B?QXdVY2RBbGs1MDRCVWRsN3d5bXNuL1p4N0hQVnJ2dU9RUzh1SjAwWGxTODdV?=
 =?utf-8?B?anJWKzdpUy9hQWIzY1g4Zmo4QkR1Wm93bmZpQmh0akJ3akRKVnB3YkZVWjls?=
 =?utf-8?B?RVRkNkY1WEIyYitoOTlLTXM1bkc4Y2t2YUFmd2Vsd0YzekRlazl0Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08c773ba-8a4e-4e4d-5c20-08df5b3fa4e9
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:41:42.2486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z69wxBAeVufmJhE7jkjWRCK/cdZSU634+fQbP1nxkfS7FeKewiP7P/0A/6PqNo+r5iMmBzkMJZsRIP7ljYpnaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFB1A5CE29A



On 12/16/26 06:36, Liao, Bard wrote:
> [Some people who received this message don't often get email from bard.liao@intel.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
>> -----Original Message-----
>> From: Mukunda,Vijendar <vijendar.mukunda@amd.com>
>> Sent: Tuesday, December 15, 2026 11:30 PM
>> To: Liao, Bard <bard.liao@intel.com>; sashiko-reviews@lists.linux.dev
>> Cc: linux-sound@vger.kernel.org; vkoul@kernel.org; Pierre-Louis Bossart <pierre-
>> louis.bossart@linux.dev>; Mario Limonciello <mario.limonciello@amd.com>;
>> Dommati, Sunil-kumar <Sunil-kumar.Dommati@amd.com>; Venkata prasad
>> Potturu <venkataprasad.potturu@amd.com>; Syed Saba Kareem
>> <Syed.SabaKareem@amd.com>; Poojitha.N@amd.com; Bard Liao <yung-
>> chuan.liao@linux.intel.com>; Harsora, Deep <deep.harsora@dell.com>
>> Subject: Re: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
>> interrupt_enabled and clear STATUS
>>
>>
>>>>    /* ACP6.3 wake reopen: */
>>>>    writel(0x00, STATUS_8TO11);
>>>>    writel(0x00, STATUS_0TO7);
>>>>    WRITE_ONCE(interrupt_enabled, true);
>>>>    ACP_EXTERNAL_INTR_CNTL |= mask;
>>>>
>>>> cancel_work_sync(&amd_sdw_work) at line 1466 waits for any running
>>>> amd_sdw_update_slave_status_work() to complete and cancels any pending
>>>> instance. After it returns, no kworker can overwrite the MASK registers.
>>> That is true, but the problem is what the work does *before*
>>> cancel_work_sync() returns. If amd_sdw_update_slave_status_work() is
>>> already running on the status[0] == SDW_SLAVE_ATTACHED path when
>>> amd_disable_sdw_interrupts() writes 0 to the MASK registers, it can
>>> still write AMD_SDW_IRQ_MASK_0TO7/_8TO11 back afterwards (in the retry
>>> loop at the end of the work), and cancel_work_sync() only waits for
>>> that to finish. The comment this patch adds to
>>> amd_disable_sdw_interrupts() describes exactly this case.
>>>
>>> After that, nothing in the POWER_OFF_MODE path rewrites the MASK
>>> registers. amd_sdw_wake_enable(true) is a read-modify-write that only
>>> sets BIT(16), so the state-change masks written by the work are kept.
>>> On ACP6.3 with wake_en_mask set, the gate in ACP_EXTERNAL_INTR_CNTL is
>>> then reopened and interrupt_enabled is set back to true, so non-wake
>>> state-change and PREQ interrupts are unmasked while the manager is
>>> disabled.
>>>
>>> So it doesn't look like a false positive. Either checking
>>> interrupt_enabled in amd_sdw_update_slave_status_work() before
>>> unmasking, or explicitly writing MASK_0TO7 = 0 and MASK_8TO11 =
>>> AMD_SDW_WAKE_INTR_MASK before reopening the gate in the ACP6.3 block,
>>> would close it.
>> Thank you for the detailed analysis.  You are correct that
>> cancel_work_sync() cannot prevent an already-running
>> amd_sdw_update_slave_status_work() from writing
>> AMD_SDW_IRQ_MASK_0TO7
>> and AMD_SDW_IRQ_MASK_8TO11 after amd_disable_sdw_interrupts() clears
>> them, and that acp_sdw_wake_enable() preserves those bits via RMW.
>>
>> However, ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 are STATUS
>> registers, not MASK registers.  An interrupt reaches the CPU only when
>> a STATUS bit is set, the corresponding MASK bit is set, and
>> ACP_EXTERNAL_INTR_CNTL is open — all three conditions must hold.
>>
>> The ACP6.3 wake-reopen block at lines 960-961 explicitly clears
>> ACP_SW_STATE_CHANGE_STATUS_8TO11 and _0TO7 to zero immediately before
>> reopening the gate.  Additionally, amd_sdw_clock_stop() at line 949
>> stops the SoundWire clock before the reopen block executes, so no new
>> state-change or PREQ events can set STATUS bits after the clear.
>>
>> With STATUS = 0 at gate-open time and no new events possible, condition
>> 1 is never met and no interrupt fires, regardless of the MASK register
>> values.  Maintaining the false-positive assessment; no code change
>> required.
> Thanks for the explanation. Agreed, there is no functional issue if no
> STATUS bit other than the wake bit can be set once the manager is
> disabled.
>
> If I understand it correctly, in the ACP6.3 POWER_OFF_MODE path the
> gate is reopened, and what actually keeps it safe is that STATUS is
> cleared and the manager is disabled before that. However, the comment
> this patch adds to amd_disable_sdw_interrupts() says the rewritten
> masks are harmless because "the gate remains closed". Would it be
> better to update the comment to describe the actual reason?
You are correct. On the ACP6.3 POWER_OFF_MODE path the gate is
reopened, so "the gate remains closed" is inaccurate. The actual
safety comes from STATUS_8TO11 and STATUS_0TO7 being cleared and the
SoundWire clock being stopped before the gate reopens, ensuring
STATUS = 0 at gate-open time. Will update the comment in v10 to
describe this accurately.

