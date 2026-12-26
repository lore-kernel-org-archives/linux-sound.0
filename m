Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798303601;
	b=bmEMkOYt56y2gm09QmYL7Z+XvLP2tQ9ypcjp1qzpR1M9N+NKuJe1qPOMrbWT0N/EVxiq
	 6lXeJSFfQY0RbgP1XIw0Cqw6TlkrFGAu0gbV88F5VFo7F+CmSaSZS/jZorNkhrC+rYJrl
	 +WGziV24+bLnV8yZAgK2hLkhQJTBPCukYGqSXRacd7nb0Xrfq+wmPqtZyYTsAmn368SPr
	 R+y9R3gAblW3ek6h+xgbXHwPFJBOPThTFL5zCSZyK8jv9uWgvtBb+tMdwYDZqezdCJxz+
	 m53S3kZyO5ElyL3v5WpSDofMCLNkAn4wv/FdmpjRknp+E9wIa/8YO4HLwZopQQVgIYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303601;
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
	bh=4nXSMKfsBqIR+z4tCpBO+nksO9c+7WUZzDn55mR2OOg=;
	b=bxRSV5psfAqR49kXjNHX/fsJjRSxQta7UWEvfMsfR21jsTll40ACujnKbcq8MXMXkHwQ
	 7K3VPUxkZvcf3731Q2M6eUAyz1ei9GSOek6hux1UjGs2l0mgp3+tXmbM67xqt2nfkWe8W
	 hkFb77h2Dph7aXzLoeFTVeEfEh8duY8kDsey7d6NArNSYaaz1thXl9ia9ENPqMSIafovH
	 IvJjUG/kMOPxKibgvpuN+eBbvFzU0T5Kh3OrODXLQO2cg5pFeBwVTNC42O6z4B0CFcgk7
	 TUi2voBUeeLAOMn3aiLaEV+qZHx4GjbfktaejwS358Uv+zOzW9Ya2KMP9NFmNch+PFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JMzV0RYJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.1
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010001.outbound.protection.outlook.com [52.101.61.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0C0606A31A;
	Sat, 26 Dec 2026 16:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JMzV0RYJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BKzhYMj1IEZKDI9iuEnOO161NE3vBdmlDqdwzzSO4q1SG1W9/Q6AqvnY8ZWUyUpr+SgPVIosWFlpnzn7LhcSlIX3Kk6Jy+WD2aArk0jQH5BcgM/1nZZDQpYV+LhxbVe+JdRkV4xNMThz5/KYcnr6tmPkNfJWpsfee4jzO1xc0Z9EL+hzODBaUDAd5hVm6UC8IGMbfZ955S6Eitxb1qeld/vlK+CqFTQ4IRxnCNqJxEgTltdk/YMpKECq9RBvJClL5I8l/YEWw75jpB6MQS1A5+Sm03GvsAZCd5EsFUsS0mElUkuqY72q+xF+kFDQnLuq57O0qFItIt/N4w86AjjqPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4nXSMKfsBqIR+z4tCpBO+nksO9c+7WUZzDn55mR2OOg=;
 b=po5wAKmhfKoYYIDmsGyuE2gq6QvA3YUpCaFySLDcKpYN1JnPfGmhF4eMqPnhle7q7TNlN+C75QjUbBEDgjl7ZQLstbwy1ylLdssEdnHLHKTW50oV7EJUE5JccWi6g1fdXTUFMcWXOML5YKFZRZ5/47h2LQ7Gzwuxkqeat9RvQUgONlvKS/lfbZEZ45uDzI4ZXwu9f33BwfaA88BC7+xystov7itvYshb15XTpqm27lhGuvIRZi5QksOx1Ix/Sw/phAmoO/Gpagw7JIzL3PQPPvlK7PFq8Pz6Z6WjAWpQJGaPJxgbelTy5aMYJrql0gOw5bBNL3aansoUGYzIq1JGVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4nXSMKfsBqIR+z4tCpBO+nksO9c+7WUZzDn55mR2OOg=;
 b=JMzV0RYJ+qhhZBDW9AKjoQLC2OUrycmwAuVy44evJ3jizmRv5E9qW+VIw5S2F9R46oaSjhQ8sSezGJ7C7i7Z9e+ipswb+cRbwxeuZ5sQWMrR4SsJLZw675QWowiyBrU3534hO1qEXg0jJfXcLtd2AOxndQN3m2kBUW4SSXxuA40=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS7PR12MB6312.namprd12.prod.outlook.com (2603:10b6:8:93::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sat, 26 Dec 2026 16:46:37 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 16:46:37 +0000
Message-ID: <10437e7d-48bd-4cb9-89f1-2cc4c0bedcb6@amd.com>
Date: Sat, 26 Dec 2026 22:15:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/23] soundwire: amd: SoundWire manager driver bug
 fixes
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com,
 Syed.SabaKareem@amd.com, Mario.Limonciello@amd.com, Poojitha.N@amd.com,
 deep.harsora@dell.com, lee@kernel.org, Richard.Gong@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0253.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::17) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS7PR12MB6312:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f2a4fe0-535a-41ac-a647-08df636fcee0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261021123027099003|261022113327099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VOamKh2WMFDZsavnEE0X1idsNdmj92a5A5N/1HPN9vv2g8+g4G1TsNJdD7aHmU09MYmqlCIz0N6ZJBai5ojIm7w8yWxBp7ORMGPWnXJxHZ8FqlPjouL7rV83CyKEuQgZTEp3EOLE5yjCXeYJ5n2/BlrSzUaswESK2DQ7bj3kQleHtKeuGXKCtBx0BZUIO7EEy29jqJdd7fku55JrA/mnS1Iz5JID4daU+xt8Ne5qeC6QYcs8DTg7um74e7fHMfFH8hWoO32fGVWilx0jS5tln3dYOhZbzZNzMZq8gO1Hae/Zue0C7aLqIxz1S/RJxVXqxejMl5FPsUX9/nnYHxRvKRVGyYxCPY+S64UYZP6AGEFJ7zSAtXxN2j5hsyHJnPk9bsmeYTvVtyVmNeofCdfWmUNXxdLpn1HpXGhT7n12UKmQzA1JTEFeiemH68fFTHiHQSdILOVUgb1bFfy55zSaC/jIA0ifEoXCEYz0Wqhar2AL8Z/yVhl7CVcR461hw34K3lOGevrS01fuaTlvKTwHM48ylgun2dmQhtzo6YPIPGF9XHhvk9Rwk0pzBTH/37Bi6SoHeVhx5DAJoCWZlsCrb4xpVRbbgp7iWZYBO1MYmAvTu/IghPC8NgGROA2rffzR
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QktEbzJ3SEk0eTVnVXBTY3hsZk9IenBaYURXdTdPMnpXaklzVEFSeDJWRzVB?=
 =?utf-8?B?Qk1pMmVSUHJsNTFQcHBFZHRpdXBoM1VtdlA0SDhrQ3RwK0Fndi9obDFUOUEy?=
 =?utf-8?B?Nmh1ajVvSFVwQ3NrcmpDRzZWM2cvYkZMU3BHQXNrNi9hUXFkME95VW01MjNH?=
 =?utf-8?B?S2xkZFp4cFVUVjNXdnI1ZHhJeVRHZ3lpQlh0Rk5GN0ZHazhOVkRzYzlENjlO?=
 =?utf-8?B?MU1VcCtxV2w0VHNQanlEWFUzZVdEYk9SQ1BydG5yWXIwZTVoeDdmZm5LNGFh?=
 =?utf-8?B?bWlqalJ2UE5SSFlrZzRWWmQzOElOUjNxdHdWOWJwdG9EWExwZlN3ZTVEdDFu?=
 =?utf-8?B?SEdTU1RCNzlLSUMrbFIvRDhiRVlEQlREUEZ3bHh3NndkcVNuYmsrd2tlWFFF?=
 =?utf-8?B?WDNyMWhaZ3VJd0tSWWh3QlhnZTJYd2FyUE9lTDcwY0tCNG9ZTm5vL0FzTEt4?=
 =?utf-8?B?YUlQVkQ3Z1QzcmttQkRTdE1NUmRmNU1ETDlEMXFkNlZkRlJrZWNKdkFReHh1?=
 =?utf-8?B?MXh0WlFOWmFLcHYxeDBkMzhxaXMxRWQrR3JDNW5DUmUyWSs5SE5HM0ZqYlZX?=
 =?utf-8?B?VVJ3OUdlVjRwK1ZxOENQREU4dE1Bd3ZncTc4alZlbjd1WU5WOWVVbmVKTFZo?=
 =?utf-8?B?dnVPTHJ0NjlFcUxFV25lcVAvdzRNSDFPZEpFdm0zbHZ3V0tnbEVlS1I5SGJG?=
 =?utf-8?B?V1MraWNGWUhGTGEwYnQ4dURab1p1aE9RY1Eya1FyWnVXaHdveU40ZTNaU25s?=
 =?utf-8?B?R0s5SFNZR3pCZmM0TkZyd0t5OWJ6RmlCYkd5MFFZVFdDc3lWTHFFNUNsUk9F?=
 =?utf-8?B?aEh2OTYxczlWVk9xQWRxMmVSckVHMjdzN2hzUVIrbXcyL1R6Q2Q4OXlZTGRy?=
 =?utf-8?B?Y3kzdzBtMHlFS3dtY0VmR0NuMndtUkl0aCttN2Q5QkJzb1AzNEhmbEJwRlRC?=
 =?utf-8?B?eUV2V3hDWGxXdWN2VXdVd3l3dWkrTHZBeEMxTjZaOHZRcUNSM3B6RUtVSDJ6?=
 =?utf-8?B?RDV4RFB6dGtsNjFrYmIwblpMNEgrdDdNZS9ObWMyOTZYQ1MvMVlqckV4NGJG?=
 =?utf-8?B?ci9vbkh2Y1E4ZTdYb3pqUzN6KzVzNVAwN2gxNFo3Y0hPcUdYYmRpYXQzUm8y?=
 =?utf-8?B?eGEvQ0xZYlNnN1ovUHdvR3FxbGxmYngweVczRk15a05lMitoWnR0cEhNNHF5?=
 =?utf-8?B?M0h1a1BIL25QUWlNaHg5N0p4V25VWTJ1YjY5aExmNUJhM21acFRvTXN5WnZ4?=
 =?utf-8?B?VzU3Z09uMlRiY05POXd0KzdleWdiazBLcHhCY2JydXR0R0JsWW9TenpGSTBE?=
 =?utf-8?B?aFlZM3RTZnBXMFpjUWROeW5RU1VoOEg3OGlYOWxST2xoR3Jab0FFSkphMHZD?=
 =?utf-8?B?TGhZTjhrczdGN0t6c2gzdkVsekc0aVR6MFIrSStVT0EzbGdpUUUxTFhZU0Q2?=
 =?utf-8?B?RkNKbXFlVkQ0WGIwUFY5Q0lRNHJxL2lvVkdNc2xGckdhbFpYTjhhWElCeGQz?=
 =?utf-8?B?YVZYejNXYVNLRWx1T25IcDI1bFFtaTEvMkZiOERESVh3VzhzS2hGbC93STFO?=
 =?utf-8?B?cUxVTTgxUm9TaEJ6eWY1UUV6d0R5bmdyeStRUHhheU84WFR1RVZyb2d2RVRm?=
 =?utf-8?B?V3dkVGVybnRyWHcrQWNEZzhoa3FaVzNweS9oQnF5YS9WUExybFROT0Fic1hC?=
 =?utf-8?B?TkpSZWREUEhzSzYvZTFxaWNvcHJhY2lWckx3UzlZSjYzTURZQjg5ckUwemFp?=
 =?utf-8?B?SW9pUFNLRytmUVR4b0VFeVFEaUVLcmFwRFVxZUkwMDJXcDhic2JQTnJVcFFO?=
 =?utf-8?B?SGxDK0o5cjVZRVd3bGhSWWx4UEhLNUhKeVJqWWhwVTFiamxncWIzZFdISGUy?=
 =?utf-8?B?UDhTVnhFSkxZU3BsVEZrdWdBSVhZVmQ2ZW03QXFGcC9xUVNiOUpLRWwxUVNo?=
 =?utf-8?B?b0d5b3BXY1JhZW5xTFA0c1lxVkx6YTBSUGpVZEE3bnM0QUM0c2hjNXhuTjRl?=
 =?utf-8?B?OVd1WDIwMExkb2MwVE4yUnRIRWpWdE9qeStaVHd6Q0J2cG1Ick9Uekt2UnI1?=
 =?utf-8?B?M2U3R2kzQ2RJbVJ6djhkYmttUy83NjUyZGNidURwN2hoRXNaZThvVzBEUXV6?=
 =?utf-8?B?UWEraENjZFUzTkIwZm1heEhMbmhzamNPVEczSWJBbUZnL3JZeXlwS1I4TDBt?=
 =?utf-8?B?M3lGT0xLZ29MZVB3VjZ3eHV4RTEzNTZHalFGUjBhbEwva0wvd3A3c0p4RDJK?=
 =?utf-8?B?cWg4bkE5NkF6R2lvUmJzYlFZaUdneGpodVRrVllLY1h1TnRJQ3EzU1NTdTF1?=
 =?utf-8?B?QlkrUEVxcXNsRnJoL0Z3MDVVa2JMUEFrN0h0NzlBZDAxemswaFlPUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f2a4fe0-535a-41ac-a647-08df636fcee0
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 16:46:37.4881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q9ZCokPb59NON7XgQf6ijIj5QAei2CBdhSGYuWOVJsBlOJ5D3xlcBzSYFc0Qar6pQ74UuI9ELpDq6xi/PjfEKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6312



On 12/17/26 16:25, Vijendar Mukunda wrote:
> This series collects bug fixes for the AMD SoundWire manager driver
> (ACP6.3/7.0/7.1/7.2). The patches address correctness issues across
> six areas. Patches 9, 12, 13, 15, 20, and 21 fix issues reported by
> Lee Jones <lee@kernel.org>.
>
> Wake interrupt handling (patches 1-8): fixes reported on OEM platforms
> running ACP6.3/7.0/7.1/7.2. Consolidate pad register macros into
> amd_init.h, add correct SCHMEN/OE programming for ACP 7.0/7.1/7.2,
> introduce D0/D3 PM pad helpers, track full pad teardown across
> suspend/resume, fix missing wake interrupt and group wake-arming calls
> in runtime suspend, fix the IRQ thread dropping STATUS_0TO7 on
> simultaneous wake and state-change events, remove the spurious
> STATUS_8TO11 clear in amd_sdw_process_wake_event(), and fix a missing
> wake interrupt for ACP6.3 in POWER_OFF suspend.
>
> Command response handling (patches 9-11): fix silent widening of
> -ETIMEDOUT to u64 (reported by Lee Jones), cache the last successful
> PING result to avoid spurious disconnect warnings on transient timeouts,
> and add lockdep_assert_held() to enforce the msg_lock contract.
>
> Work-queue and driver lifecycle (patches 12-16): fix drain ordering in
> the remove path and defer dev_set_drvdata() until after INIT_WORK() to
> close a concurrent-remove window (both reported by Lee Jones), guard
> pm_runtime_disable() against unpaired calls, guard IRQ work execution
> with the interrupt_enabled flag using WRITE_ONCE/READ_ONCE, clear stale
> ACP_SW_STATE_CHANGE_STATUS registers before re-enabling interrupt
> delivery, and add explanatory comments in amd_disable_sdw_interrupts()
> and amd_sdw_irq_thread() (reported by Lee Jones), and fix *sdw_ctx leak
> when sdw_amd_startup() fails. Companion NULL-check patches are already
> merged in Mark Brown's ASoC tree:
>    commit 34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences
>                          with NULL check in IRQ handler")
>    commit 41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences
>                          with NULL check in IRQ handler")
>
> Power management (patches 17-20): propagate amd_init_sdw_manager()
> errors on POWER_OFF resume, drop amd_deinit_sdw_manager() in POWER_OFF
> suspend, replace the open-coded >= ACP70 comparison with an explicit
> switch/case, and fix interrupt-gate and work-drain ordering in PM ops
> (reported by Lee Jones).
>
> Drvdata and register safety (patches 21-23): add a NULL drvdata guard
> in sdw_amd_startup() (reported by Lee Jones), and fix shared-register
> read-modify-write races in amd_sdw_set_device_state() and
> amd_sdw_host_wake_enable() by holding acp_sdw_lock.
Hi Vinod,

Could you please review the patch series?

-
Vijendar
>
> Changes since v9:
> - Rebase on latest next branch.
> - Drop patch 24 (soundwire: bus: use pm_runtime_get_if_active() in
>    sdw_handle_slave_alerts()): posted as a standalone fix independent
>    of this series at:
> https://lore.kernel.org/linux-sound/20261217104236.3493427-1-Vijendar.Mukunda@amd.com
> - Patch 10: drop Fixes tag (the caching behaviour is an improvement,
>    not a fix for a specific regression); add commit message paragraph
>    explaining the CLK_STOP_MODE scenario where PING timeouts are
>    expected and the cached value accurately represents the topology.
> - Patch 15: expand in-code comment in amd_disable_sdw_interrupts() to
>    explain the ACP6.3 POWER_OFF_MODE gate-open path: STATUS_8TO11 and
>    STATUS_0TO7 are cleared and the SoundWire clock is stopped before
>    the gate is reopened, so STATUS = 0 at gate-open time and no
>    interrupt fires regardless of the MASK register values.
> - Link to v9:
> https://lore.kernel.org/linux-sound/20261124085033.682755-1-Vijendar.Mukunda@amd.com/
>
> Changes since v8:
> - Patch 24: correct Fixes tag to commit aa79293517b3 ("soundwire: bus:
>    fix io error when processing alert event"), which introduced
>    pm_runtime_get_sync() into sdw_handle_slave_alerts(); rework deadlock
>    condition to check manager PM state via
>    pm_runtime_get_if_active(slave->bus->dev->parent) instead of slave
>    state: if manager is not RPM_ACTIVE return early to defer the alert,
>    avoiding dropped alerts when slave is RPM_SUSPENDED but manager is
>    active; replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
>    for correct error-path PM reference accounting; add have_mgr_ref
>    boolean and mgr_put: label to track and release the manager reference.
> - Link to v8:
> https://lore.kernel.org/linux-sound/20261123170520.1380924-1-Vijendar.Mukunda@amd.com
>
> Changes since v7:
> - Patch 15: expand beyond the interrupt_enabled guard to also clear
>    stale ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 registers in
>    amd_enable_sdw_interrupts() before re-enabling interrupt delivery,
>    add STATUS clears in the ACP6.3 POWER_OFF_MODE wake-re-enable block
>    in amd_suspend_runtime(), and add explanatory comments in
>    amd_disable_sdw_interrupts() and amd_sdw_irq_thread(). Rename to
>    "guard IRQ work with interrupt_enabled and clear STATUS".
> - Add patch 24: fix deadlock in sdw_handle_slave_alerts() caused by
>    pm_runtime_get_sync() blocking when the parent manager is in
>    RPM_SUSPENDING; replace with pm_runtime_get_if_active() conditioned
>    on pm_runtime_status_suspended().
> - Link to v7:
> https://lore.kernel.org/linux-sound/20261118104353.331556-1-Vijendar.Mukunda@amd.com
>
> Changes since v6:
> - Patch 7: drop Fixes tag; the STATUS_8TO11 double-clear is an
>    irq-thread logic bug not attributable to a single introducing commit.
> - Patch 16: change approach to publish *sdw_ctx = ctx before
>    sdw_amd_startup() and reset *sdw_ctx = NULL on startup failure before
>    calling sdw_amd_exit(); update commit description to match. With this
>    ordering *sdw_ctx is visible before amd_enable_sdw_interrupts() so the
>    IRQ handler window between interrupt enable and ctx publication is
>    closed.
> - Link to v6:
> https://lore.kernel.org/linux-sound/20261117070906.803139-1-Vijendar.Mukunda@amd.com
>
> Changes since v5:
> - Drop patch 10 (return response on IMM status cleanup timeout) and
>    patch 11 (clarify bad-state guard poll omission in IMM_RES_VALID
>    path): dropped after review feedback.
> - Patch 2: rename disable_oe to needs_schmen_oe for clarity; update
>    Fixes tags to cite ACP 7.x introduction commits instead of the
>    ACP 6.3-only refactor commit:
>    commit 2c0ae8ef1e5e ("soundwire: amd: add support for
>                          ACP7.0 & ACP7.1 platforms")
>    commit 34b1cb4ec286 ("soundwire: amd: Add support for acp7.2 platform")
> - Patch 4: use "POWER_OFF_MODE runtime suspend" instead of
>    "wake-armed runtime suspend" for precision.
> - Patch 5: add commit description explaining why the early return
>    before wake-arming is correct when amd_deinit_sdw_manager() fails;
>    update Fixes tag to commit dcc48a73eae7 ("soundwire: amd: change the
>    soundwire wake enable/disable sequence").
> - Patch 8: update Fixes tag to correct commit SHA.
> - Patch 9: drop dev_err_ratelimited() calls for ping status timeout;
>    the error is already tracked via the cache introduced in patch 10.
> - Patch 14: update Fixes tag to commit ed5e8741b8db ("soundwire: amd:
>    refactor amd soundwire manager device node creation"), which introduced
>    the partial-init startup sequence that makes the unconditional
>    pm_runtime_disable() incorrect.
> - Patch 15: add WRITE_ONCE() for all stores to interrupt_enabled and
>    READ_ONCE() for the load in amd_sdw_irq_thread(); restore
>    interrupt_enabled in the ACP6.3-specific wake-re-enable block in
>    amd_suspend_runtime() POWER_OFF_MODE; guard IRQ work execution
>    instead of scheduling.
> - Patch 16: simplify to single-problem description (ctx leak on
>    startup failure); remove the concurrent IRQ handler race rationale.
>    Two ASoC companion patches addressing the IRQ handler NULL dereference
>    window (adata->sdw dereferenced without NULL check between
>    amd_enable_sdw_interrupts() and *sdw_ctx assignment) have been posted
>    and merged in Mark Brown's ASoC tree:
>      commit 34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences
>                            with NULL check in IRQ handler")
>      commit 41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences
>                            with NULL check in IRQ handler")
> - Patch 19: add WRITE_ONCE(interrupt_enabled, true) in the ACP6.3
>    wake-re-enable block in amd_suspend_runtime() POWER_OFF_MODE.
> - Patch 20: expand description to explain the redundant
>    amd_sdw_wake_enable(false) calls and clarify CLK_STOP_MODE
>    interrupt handling through D3.
> - Link to v5:
> https://lore.kernel.org/linux-sound/20261107154659.3358223-1-Vijendar.Mukunda@amd.com/
>
> Changes since v4:
> - Add patches 1-8 (OEM-reported wake interrupt fixes for
>    ACP6.3/7.0/7.1/7.2): pad register macro consolidation, SCHMEN/OE
>    programming for ACP 7.0/7.1/7.2, D0/D3 PM helpers, pad teardown
>    tracking, missing wake interrupt in runtime suspend, STATUS_0TO7
>    race fix (promoted from patch 12/13 in v4), STATUS_8TO11 fix
>    reworked to a targeted removal of the clear in
>    amd_sdw_process_wake_event(), and ACP6.3 POWER_OFF wake fix.
> - Add patch 11: clarify bad-state guard poll omission in
>    IMM_RES_VALID path.
> - Add patch 15: defer dev_set_drvdata() until after INIT_WORK().
> - Add patches 17-18: guard IRQ work with interrupt_enabled flag;
>    delay *sdw_ctx publication until after startup succeeds
>    (supersedes v4 patch 7 ctx-leak fix with a more robust approach).
> - Add patches 23-25: NULL drvdata guard in sdw_amd_startup(), and
>    shared-register RMW races in amd_sdw_set_device_state() and
>    amd_sdw_host_wake_enable().
> - Drop v4 patch 7 (fix ctx leak when sdw_amd_startup() fails):
>    superseded by patch 18.
> - Link to v4:
>    https://lore.kernel.org/all/20261026044507.2310694-1-Vijendar.Mukunda@amd.com/
>
> Changes since v3:
> - Add patch 12/13 to fix IRQ thread dropping STATUS_0TO7 when a
>    wake event and a device-state change arrive simultaneously.
> - Add patch 13/13 to fix STATUS_8TO11 double-clear race in the
>    wake handler introduced by the simultaneous-wake fix.
> - Add lockdep_assert_held() to amd_sdw_read_ping_status() (patch 4/13)
>    to enforce the msg_lock contract machine-checkably.
> - Add return response on IMM status cleanup timeout (patch 2/13).
> - Update patch 11/13 (fix interrupt gate and work drain ordering in PM
>    ops) to also fix amd_sdw_wake_enable() ordering in both CLK_STOP_MODE
>    paths: move the call to after amd_enable_sdw_interrupts() so the
>    unconditional interrupt mask write does not clobber the wake bit.
>
> Changes since v2:
> - Update comment for ping_slave_stat variable description in patch 3/13.
> - Split the remove path work drain and pm ops guard patch into separate
>    patches (patches 5/13 and 6/13) to improve clarity and maintainability.
>
> Changes since v1:
> - Rework patch 1 to fix the u64 return type properly via out-parameter.
>
> Vijendar Mukunda (23):
>    soundwire: amd: consolidate pad register macros into amd_init.h
>    soundwire: amd: program pad SCHMEN and OE control for ACP 7.0/7.1/7.2
>    soundwire: amd: add pad ctrl helpers for D0/D3 PM transitions
>    soundwire: amd: track full pad teardown across suspend/resume
>    soundwire: amd: fix missing wake interrupt and group wake-arming calls
>      in runtime suspend
>    soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous
>      wake
>    soundwire: amd: remove STATUS_8TO11 clear from
>      amd_sdw_process_wake_event()
>    soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF
>      suspend
>    soundwire: amd: fix SDW command timeout return value handling
>    soundwire: amd: cache ping slave status to avoid spurious disconnect
>      on timeout
>    soundwire: amd: assert msg_lock is held in amd_sdw_read_ping_status()
>    soundwire: amd: fix work drain ordering in remove path
>    soundwire: amd: defer dev_set_drvdata() until after INIT_WORK()
>    soundwire: amd: pm_runtime guard in remove path
>    soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
>    soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails
>    soundwire: amd: propagate amd_init_sdw_manager() error on resume
>    soundwire: amd: drop amd_deinit_sdw_manager() in POWER_OFF suspend
>    soundwire: amd: replace >= ACP70 with explicit switch/case in PM paths
>    soundwire: amd: fix interrupt gate and work drain ordering in PM ops
>    soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()
>    soundwire: amd: fix shared-register RMW race in
>      amd_sdw_set_device_state()
>    soundwire: amd: fix shared-register RMW race in
>      amd_sdw_host_wake_enable()
>
>   drivers/soundwire/amd_init.c      |  76 ++++--
>   drivers/soundwire/amd_init.h      |  18 ++
>   drivers/soundwire/amd_manager.c   | 376 ++++++++++++++++++++++++------
>   drivers/soundwire/amd_manager.h   |  10 -
>   include/linux/soundwire/sdw_amd.h |  15 ++
>   5 files changed, 391 insertions(+), 104 deletions(-)
>

