Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876213;
	b=EDvgnvpVZIiBBiqSBFPTAyGjCIQZ95TuPyVhJiI9ABhr4+FbtKyb6YB8MhEFYRsosQXB
	 eDBptOhwaTSHTV85vEfirjS7sSGWCJSV6gpmpeOxKxORfBwn3sgwgaIl85kuV5gYYJjm9
	 p6jx+z4HYZRl6XHN3dPgMkHaF1NN61UAI8Ums+sUqABfQbHtH8D57uVOp8rusNu60004p
	 weff+KBwklutYTkqo6C1r5kp1kF1Rz2QwIwOxzGqWzrHgnxm3//eHnsk70jWclzmDUeKH
	 DbTzE/9qCnWn7xGCUDSUTr+bixFFo0qPiIS7IQcv9MJUJ6Nx7RBK+AuDSAEKvN0K73Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876213;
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
	bh=iW/t3lK+8YbDvtEx0Ri1ikazyatcDDAH+duiojkc4uo=;
	b=pWtKLMhMtyZ9mOkUh2CTZ/Ua1t3FdUC6eonpOiVyhC1Lpto9DqhSutYvYd3nFpA/tO6E
	 q7amJ0epSmXvGDIlDlPwcMemFwRJWV4xEmzChM8II5aEuBjRfeoOTv7sBiQ0GdIwlYAnM
	 H9LtZbhw2m7wPZIQSLgT/obrVFEXOkHBJDIQCjLAcZNCo6Ts3hHZ9gH2PesWZ3FG0l/x/
	 8eymV4a1xAW9b/Yg9jbdH7j1wj6gVM8aMU4jMRtuNQkA+E7SzzRp62rcV8LnUZLzvnKIY
	 7O5JDPOeUhF14ia/10ERXXwJ/R2mjnP9kbFL+UUzBsK9qhPajFecjuFZXsUCuI78gLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JF6tIDHD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.0
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010000.outbound.protection.outlook.com [52.101.56.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F9D606A643;
	Mon, 21 Dec 2026 18:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F9D606A643
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JF6tIDHD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XLdPBn0t8FtXzxEUymHN589GjEJVRc52VYNoDRbw2MxiE7miGt66og2k5qNaMeAVDqGIUR1rQZWNSzNJUfygUGuK9EymT50v3DGuH/F0IISXhO28rnp1jCD8OtiR0k7V7+6uTFaHqKp3ObgcgdkZ02uZfZoSoCEjFUDAv3xuGab5N9MaXPq6AmrA2SsTjFP1wKfzTk1MRBHcA4MYTHJ6bzFjt9iI1iYLw/qpKGYVKYm3DBr817v/Tk3gRjeqkWMkrm3vU3TnZyqQF97FlcePisr8raTCHB0x0q6syyUA218Rf76zv4KKSacclkxGYfNQUrZJU0CdOV9lm+vpqPaoOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iW/t3lK+8YbDvtEx0Ri1ikazyatcDDAH+duiojkc4uo=;
 b=L6LPvVbD6rjHKcoDoUyu3uqPkkWo3gDR850M2RZ5LDf3q+A+q4GtZuwj0dpDdnfCO+47Mo0c5QvTsia6cpxVEqCm7hUuJ7GH2HWNH28CuN21p/v8HhJv3TA5PWAA4aXJzV7OrEc+MtKRO3mRlqLluLv1xGrhdDYwij7zn8tpehNo8qBF8p85K7k5orc5AXHmGztii0lKADhVUWDCR7x8lfynRcw7Ox4TawxdIzcpG6LPbgnv/WO863dlY1oQe7d5aY/5S0tAAlucJFANEvzInYSjTg6YgS4y0uyZ4NQB9FpaTn7FykhwSAXPJH1mIU75zt1l95brXHkuhSqzBBjGFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iW/t3lK+8YbDvtEx0Ri1ikazyatcDDAH+duiojkc4uo=;
 b=JF6tIDHDgJMNUKRzVjhRgJy2m7baI4pCVZM1CcAaoglA9n1UiV2+2NjdGorKwWeX3sqVs9LZWur8bhPGRsEVu0f8q5EORunEmz7hm9HdvrP6Nx4ArIZIXTNmQR6BX+EvpWuVRTt1OlhkXieefXCuax3JpWyPYvgzFhd7FqYS1QY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS7PR12MB8231.namprd12.prod.outlook.com (2603:10b6:8:db::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 18:03:24 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 18:03:24 +0000
Message-ID: <df974bcb-f762-4e46-b708-4f1af0a7e6f9@amd.com>
Date: Mon, 21 Dec 2026 23:32:05 +0530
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
 <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
 <SJ2PR11MB8424548C7D2FCBC20B152386FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <4c4c6611-29b8-442f-8f45-54e7612ca830@amd.com>
 <68cee6bf-00c1-4d10-8f9f-020b16683be2@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <68cee6bf-00c1-4d10-8f9f-020b16683be2@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0324.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::19) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS7PR12MB8231:EE_
X-MS-Office365-Filtering-Correlation-Id: 8750632f-cc1b-40fc-6b24-08df5f8cb457
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kwpgs2/120XYa0kUcrfAQt0kSNqXDhSGP914YdtfhUTYKQqynzf2/8WOIKTWZCWdbbL5lZEhUKOwRoc8ZZbaV9ScApuDlI2MyWNjq7Ojl2P3owQpEB7jrF8Tou/Nxql8qGmtRZdK3EFQ1dhmcYLjBQzNqRAbgW1hXzM8DXQNTppxJQexdR9XU/+vLrDips7F4TEp1G456iAdnYVA56t/VOc++6l3imO1AvLgD3+iGQcsdK6bnFHsjRutQGf37dsrFKT7QuHKLyPldq0xhJ6lhzvbYouEOKWJCjLoLy7WLB5txQRvM8zm45sFe6XzymZxrvJg6tmkyKgSoP7orwbKs6jssjCRDoZSMuiR8FZG+1UTa65M3L7uMKZQGdfFFO2yivOmEvCeu7ifgSdOs/lZeeuoq1oMkeLVntUxks98fFl3Z5YRpGCxY3uzYZdqgRLJZqfFwCkopllH3c/SS2C50xEDuEE0mlB0qB7Uy73rJKgKRB62ctX9Wc845VrP8F7rRD714Xd5+qGUfdH751QKZcAJB3UxhLE4OMnYoLK8BKj8z93Nh2O7+1WfQCIgwAc0rgGI8qJhKlYc/M3jTzKjhWSvI2mo8hMmP8tZa0a14P1hCjEmyqWB4/qBsLxHycDgf2rosGcKdehJ2voqJJYRvgY6jPZKzuhgUxtdbXQsrFY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mk9vNEVtVkhEcUQwTVZkSEdRMk5leldISEhiUUtxaUJYS0YxQzNTWXVXR3Bj?=
 =?utf-8?B?L2ZMTlhqbXpIaEJDb3N4NG9JYXRyUk56MWxJSFNQK0MvbGxuZnh1QzRSNVJr?=
 =?utf-8?B?anNwcndRQUt1SkhYN2JscE1jMmZNMUxGeWo4UFBsV0ZHNmRwL0o2ZmZQQTJO?=
 =?utf-8?B?dmRtL1B6Z21tOTVaNVV2SUdOVFAwdnNPWXZwUWdVa2ZZckIrVU9OVjdCOUJS?=
 =?utf-8?B?cGVrbDJHMTN3U1hUUWxlTWVFSTBiVFpCL2VmZkhOVmwxOGQ3VkplZGdtVm00?=
 =?utf-8?B?UGJQbDdoUTc3bmpkRFdGTmN2cVVFV1RVZmptSVdrYksyZGxydGFmakJQVngx?=
 =?utf-8?B?aFZnK2NURks3UDIvNlBIS2VzRUlyc3Z0aDRSSnU0TDRRc2ZaN0VLUzJRc1cz?=
 =?utf-8?B?enJsVUt5QUt5NTFabWJYSUVmWW4wZ1k3K3ZnUzRMSjhiQlRIZ285R2VGekQv?=
 =?utf-8?B?REI4VUlBNDhUMUVhSDlhQjZTczluK0Z2dmhKalA0ZzZkRTBCeFVYS1NDeHll?=
 =?utf-8?B?alA2Q2NFK256MFY5UnJpRTRHYWxONVNYK0M1NWRNZERhVWd3V0NrZll0M2Ra?=
 =?utf-8?B?ZTZCMlg3L1M0a0lTSW80dDlHT241dWhYc1M5RkI5bU9oR3c1eld6Y1ZjNjBS?=
 =?utf-8?B?em9rMjh5c29JZzhoeXBkVEFvb09EVDR0WDBkSVdXclNVWk9WMWVXaWRPU3ov?=
 =?utf-8?B?WlFuSEZLUjNQUFBnbTdTY3pPekllYmU1Y1RnQ2cycVdFQTlRMlNMNU0vNG1H?=
 =?utf-8?B?aG1mR0U4QU9TeS9FNG1BR3J2eGRDK2h0ZUVJNGJMeUNjZllYTE5CWXAzVjBO?=
 =?utf-8?B?aDRkbXVDT3E1THBDR2xibXUyNXFka3dzaklMR2pMQ0Jld0dQL3pvOGRHSUNt?=
 =?utf-8?B?OUd0T0JTSFpwR2JCM3hnak1PcHhUMjJXNlErUnFKb3RmbU1rcnB4RGpjaW5O?=
 =?utf-8?B?c1ZTTkNMNXBib2JhN1czU3NRVW1Xb0JMbG9SRU5hRlhFWWhyc0xUbklPd2RL?=
 =?utf-8?B?YWtBcW5HL2lla3BaYm9tekx4cjczWEtnRUdGQkhVNGswY1pJQ1V3S2x2Q1JG?=
 =?utf-8?B?cVAvOWt1Z0hLbVdHZ1dKUHJoYkg4bi9WVGpiY2NOMDF4YlJyMStuSEdFQk9M?=
 =?utf-8?B?OTc3TGhoRzFzZElFdjc0M0pFMFhwdzQ4WU5XUWNZenhFUVlOOUhkb0hjVmZ1?=
 =?utf-8?B?ZmVzM28yK1RYMDNBT3NDbUFqZ2ZqaDNVVnF4cUZBYStXeXhMWnVwKzF0OTc5?=
 =?utf-8?B?MnZ5M0RTL0FVOU9YZmN3MDJGT2FpMFFQNnpIT2lNVTc0VzI3U2d2WDQvL042?=
 =?utf-8?B?OHBlak9xN0ZIdFFURFRqck1HWmhESmt0MTg0aXdPYUkxY3JUYXA5UmkvM1h5?=
 =?utf-8?B?Ym5CdlZrR1ZtQzVMK0RvNHdOanBuT1VqWit2V0F5THJuQ3FBbnpXVzIvcmd3?=
 =?utf-8?B?ZXNrZDBEMVhvQ2JJVlB3RTJPeVZySWpGMU5ETVYvTCs5MDZJTXJ1T29TWjVT?=
 =?utf-8?B?M0RKV0dOREJUekl0TmVESEpYMGZFMjNZbjlubmtqcmpzL25tV2tacU81R05K?=
 =?utf-8?B?QWd2Y3BSN245Zmk2Q2lvOTRPZUdXNjdBYUR4M1R0cHlydysrOG5WV1k3OUY4?=
 =?utf-8?B?Yy91b2IxMTh4WkkxUUhiTWZIcXRRQ05GZ1JpSkROMm0yemd3WkFLZ0JtRUFQ?=
 =?utf-8?B?SHcrbjFleDFyT1VCWDNTeXJickkrSjFsUFkzTW9kQVQyT2Y5Z3JuSFhrWmg1?=
 =?utf-8?B?THpHcWx2MEthQnpkcWVLYzB1VFpUVVJRb2duRmIvc3VlY2JjTlZ6TmdEdHE4?=
 =?utf-8?B?TzArS0RHdk5yTHNKQmovTEVReFNTN1JtRTFCanJubS8rQ3p4TWNXRkJNVE5L?=
 =?utf-8?B?eHdJeGI3T2VoQy9nSEpKWlRwejZ1WFFVK0sraW1keWRlcW1IYnp2dGJlcGNL?=
 =?utf-8?B?d1F3ckozeTNmRlNOUktEUnoyUytwQkZ6UWdTWFdJbzc4NDIyNHRZbDR1U3BR?=
 =?utf-8?B?MHpoaHhKNmtvb3hnTS8rVFQ5R1Z3TlpsVC9jRDFPYlpnQ3NLWFZ1RlZNamdM?=
 =?utf-8?B?MnZwY2ZmV1pXNnlFT3J3ek5iSnUyMTdzNGxSandjSVJhS29KMUVselNZT3Fz?=
 =?utf-8?B?bGd0cU1QL0k2b0FKcys4UUFDRkdCZUdWaDVCZ0I3aHBicGxZL3hSTGNRbk1U?=
 =?utf-8?B?S0cwRTZCcWs1UEg2ZUx3eXRpSG1aemFZajdnRDVzQlN4ZXMzS2QrSWZEZDV2?=
 =?utf-8?B?S1VEclluY3JuWEgzT25xS2VxVzZXK1RUUFdMY2JRZDUwQTlYMC8rUzc4ejNt?=
 =?utf-8?B?c2FJZHlaYmJYMFhyZ05YVUlETlR3bnlOVXRBb3FReHpDTUVvazN2dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8750632f-cc1b-40fc-6b24-08df5f8cb457
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:03:24.0467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R1FA4Ihlyk0mBNa3x7STTWAFbt8nTIJ4vAU0zjMHzHEXO6huJMER9FYN7MVUYkqESgru2idha22RxZ40KZxw4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8231



On 12/21/26 19:07, Pierre-Louis Bossart wrote:
>>>>>> In all three cases bits_per_col = payload_bw = 32 exactly, so the
>>>>>> old formula lands on an exact integer boundary: 1 column provides
>>>>>> slots 0..31, but the payload at BO=1..32 requires slot 32, which
>>>>>> falls outside the window.
>>>>> Humm, I don't quite get why the offset would be set to 1 by default. In
>>>>> all my simulations I only used a non-zero offset to deal with specific
>>>>> channel mappings or corner cases with streams having different
>>>>> bandwidths. An offset of one was only used for PDM, never for PCM.
>>>>>
>>>>> For 50 rows 24 bit data the assumption was that we'd use one column and
>>>>> have two unused row48 and row49. If we use an offset of 1, then we'd
>>>>> have an empty row0 and an empty row49, that doesn't sound right. Bard,
>>>>> can you check what the hstart/hstop/offset are for typical uses?
>>>>>
>>>>> Wondering if it's an off-by-one error we never detected?
>>>> On AMD ACP7B/7E/7F there is a hardware constraint: transitioning
>>>> block_offset from a non-zero value to zero on an active stream is not
>>>> supported. When this transition occurs — for example when multiple
>>>> streams are running and one stream is closed, causing block_offset to
>>>> be recomputed to zero for a remaining active stream — data loss is
>>>> observed on that stream until the next SSP frame is issued.
> Erm, really? That doesn't sound right, sorry.
>
> 1. Bank switches with multiple streams are supposed to happen on an SSP
> boundary, which is the point where it's safe to do those register
> changes. This is very important when the streams don't share the same
> frequency, number of channels and word length.
Agreed. AMD platforms follow the same approach, with all bank switches
performed at SSP frame boundaries through the standard SoundWire
framework bank switch mechanism.
> 2. the block offset is in a banked register, and in theory it can take
> any value between 0 and 255. I don't quite get why the change to a
> non-zero value would cause any issue - unless you modify this register
> without the bank switch procedure, in which case the spec says 'you are
> on your own'.
Agreed. The SoundWire specification permits a block offset of zero.
However, ACP7B/7E/7F have a  limitation that prevents using
zero as the block offset. We therefore use a non-zero offset, which
meets our current audio requirements.

>
>>>> Using port_bo = 1 as the floor prevents this non-zero-to-zero
>>>> transition from ever happening during stream management. This is an
>>>> intentional constraint, not an off-by-one error.
> with all due respect, I can't think the hardware folks actually looked
> at this algorithm which set port_bo = 1 - when all simulations shared in
> the WG and examples in the spec *never* use such an offset.
>
>>>> Given that BO=0 is excluded, the payload for a stream occupies
>>>> BO=1..payload_bw across the allocated columns. The original hwidth
>>>> formula ceil(sel_col * payload_bw / full_bw) provides exactly
>>>> payload_bw bit-slot positions (0..payload_bw-1) when sel_col *
>>>> payload_bw is divisible by full_bw, leaving position payload_bw
>>>> unreachable. The fix ceil(sel_col * (payload_bw + 1) / full_bw)
>>>> is correct for AMD hardware.
>>> Thanks for explaining the hardware constraint.
>>>
>>> However, port_bo = 1 has been in the generic allocation since it was
>>> added in commit 9026118f20e2, and it was written for Intel. If I
>>> understand it correctly, your existing platforms don't use the generic
>>> code but amd_sdw_compute_params() with your own port_offset_map. So
>>> the initial offset of 1 was not chosen for the ACP7B/7E/7F constraint.
>> This needs a correction. ACP63, ACP70, ACP71 and ACP72 all use
>> amd_acp63_sdw_compute_params() with a dedicated port_offset_map and
>> do not call sdw_compute_port_params(). ACP7B/7E/7F is a new platform
>> family introduced in this series. amd_acp7x_sdw_compute_params() calls
>> sdw_compute_port_params() directly, making the generic hwidth formula
>> and port_bo the active code path for ACP7B/7E/7F. It is the first AMD
>> platform to use the generic bandwidth allocation algorithm.
>>
>> The +1 in sdw_compute_hwidth() is required for ACP7B/7E/7F. When
>> sel_col * payload_bw is exactly divisible by full_bw, the old formula
>> produces an hwidth that covers slots 0..payload_bw-1. Since ACP7B/7E/7F
>> starts payload at BO=1, the payload occupies slots 1..payload_bw and
>> slot payload_bw falls outside the hstart/hstop window, causing audio
>> corruption.
>>
>> Your suggestion to make the initial block offset explicit is a good
>> improvement. We will add initial_block_offset to struct sdw_master_prop
>> (default 0). ACP7B/7E/7F will set it to 1 in amd_prop_read() to
>> enforce the hardware constraint that block_offset must never transition
>> from non-zero to zero on an active stream.
>>
>> sdw_compute_hwidth() will use initial_block_offset instead of the
>> hardcoded 1:
>>
>>      ceil(col * (payload_bw + initial_block_offset) / full_bw)
>>
>> _sdw_compute_port_params() will replace port_bo = 1 with:
>>
>>      port_bo = bus->prop.initial_block_offset;
>>
>> For ACP7B/7E/7F (initial_block_offset = 1) the fix is preserved.
>> For Intel and other managers (initial_block_offset = 0) the original
>> formula is restored.
>>
>> Bard, are you okay to go ahead with this approach? If so we will
>> post v4 with this restructuring.
>>> Since the constraint is specific to ACP7B/7E/7F, would it be possible
>>> to handle it on the AMD side? For example, the manager could provide
>>> the initial block offset (0 by default, 1 for ACP7B/7E/7F), and the
>>> hwidth calculation could take that offset into account instead of
>>> always adding 1. That way the generic code can start at offset 0 for
>>> the other managers, and AMD still avoids the non-zero to zero
>>> transition.
> I would respectfully ask that AMD confirm that all bank switches are
> done on an SSP frame boundary and double-check what happens if they use
> an offset of zero with a bank switch done on an SSP frame boundary.
All bank switches on AMD platforms are performed at SSP frame
boundaries. However, using a zero block offset is a known limitation
on ACP7B/7E/7F platforms.

As discussed, we will add initial_block_offset to struct
sdw_master_prop, defaulting to zero. ACP7B/7E/7F will set it to 1
in amd_prop_read(). Both sdw_compute_hwidth() and
_sdw_compute_port_params() will use this property instead of a
hardcoded value of 1, preserving the existing behavior for other
SoundWire managers.
