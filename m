Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797356759;
	b=oFpYmgcSSTFGPGadOKo5qF8CH2qjfxseDmXlZQfqr3xmg+VysRSCWxMb4y7fh22UViKt
	 ddyEnHtK/VR0R+VuUL5KC78O5jb5ClWQG2J+RBt6t+/0uLksehxb6DpX83mOAm9vigp2U
	 KrLMJ1G/nqVCT90SSagoCRxm4ySQtIEJM7KzlwC859OzkY6+3uR+j72NU0PmXB2J1zeG9
	 2O5qycR0GtaqR7fROkx76I/tYFj5eJRtZFDzoA473RMMA/r7GVfFClaDFovkIVHILnCQM
	 SOKVj3pFUcHWWAIlJZnKMaCoG42rMKRahHWP36LKlkRJYlaQsB3Ryx16Vz3vPPJu32Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356759;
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
	bh=ougR7NQ3vCClG4/pzeQS33qd8LbXN7f4H+FH+nLv0tI=;
	b=V4E0pvOEL70aXZvwaVuL4wLD69igpaozs/BTqtYKP8eWIjijA0JfJ2GCTyyWjh+v7M3H
	 2BkOPvUR+u23q9wn68WmxXZUHc8DXsRlG9fml6Y8A/EWoO5YXw+9iFwFwSi5QwGJdrMQA
	 6SsoFCCk1ShFnWuSclVZdRaXE9MYbEAWfMdux3B/RVUARw+585erYkThCDFr5DQZyABcf
	 T9CmrIpDg3X9aYqj6TrapgjGStxEsOtW+nggs+3dsBOak8cxVakqD5aXxUZQVjXbNZLsI
	 2su/j8fCw460bu3Vw/fk643SDJDJcQLGPmN+4hpF6IEL/Qqz6PNW4SBa9HXyKghxv/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HEOkO2Ns;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.38
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010038.outbound.protection.outlook.com [52.101.56.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1B0606A31D;
	Tue, 15 Dec 2026 17:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HEOkO2Ns
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YovHYB75B5uMZ3gpm+5dV5o4Fl68FtOR7wAVvizSpZrbeAEmwzKH5dsjK0XQHCZWcPZAXJLYw6pBgkYW5KqDDi6GWPTYqZAtMiReE84ZhuxXYsOuOg+jjEx4q38F+GEfWJvyL8dFcau5w0aExcSzMxpPy/p6RPlUF+KfkmbgCQgED0iiSInYRiOyoKJ8Cyh2e9NV6g9fo3XW8m1xsSOSaML8pelbxlJAod++YiesbY9znJ8Mfes/3+b2N6ksFcnPdObe4T1wD1ufSL1tEY8phlPFTMYL/0zJc7gOtLpsYY5mpJCEMhARC5o0cUgfV1ubHY7b8iin8H3/jejyYdsBHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ougR7NQ3vCClG4/pzeQS33qd8LbXN7f4H+FH+nLv0tI=;
 b=HBfhCQoPXMmD19W2jnwCFL7nv2JlRBrN/prU6XbvSe9ve7t3F2k+NytYi7UzEybyCO8cEAYjxHg+PeIrqw1/XKGHR8Fgb8qtZtqHpkuDhPbS549dA0hSHxMhELxzjUxmKEF6oKod6kzDLitNi7VweWJR0wPt9UP/OMbSO35+uJIDhW/YSNePTMj/4C5bM5Qu5JR6KgFm9lbtA/NVMkLcQfUPqGVCqunGZCy/t3lhKvf4NRFNcPo/0rtGs47GeAQTu97PWeL8pGApDzjqjiRiooBAZwj0igNe7ou3GtXBimQeqzP+MM7S8TZgZDVtloSO64jHh+mMSE6YttHsKa/jHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ougR7NQ3vCClG4/pzeQS33qd8LbXN7f4H+FH+nLv0tI=;
 b=HEOkO2NsKJ5U9dJVZdVZT9Pk1qT9aeCkT+vGjreteop+lTk3+0tXfMomCkCm0YRvK51wfzLkc193oGYmrD7EsjOFOqJL9UBqfGOujpZUbZaN5mDKd/VRavvmMiQSpzuyXAW6gtn+v1PVKKX9nXelFi2yTwd+SORM2OykEtiHynw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS2PR12MB9663.namprd12.prod.outlook.com (2603:10b6:8:27a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 17:45:53 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 17:45:52 +0000
Message-ID: <fcf43034-8bc1-4528-acaf-e1b281716bb1@amd.com>
Date: Tue, 15 Dec 2026 23:14:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "Liao, Bard" <bard.liao@intel.com>, "vkoul@kernel.org" <vkoul@kernel.org>
Cc: "broonie@kernel.org" <broonie@kernel.org>,
 "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
 "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
 "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
 <SJ2PR11MB842433AAEF2A083301E73735FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <03cdeb59-0351-4900-b99e-8c069f314887@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <03cdeb59-0351-4900-b99e-8c069f314887@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0021.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::9) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS2PR12MB9663:EE_
X-MS-Office365-Filtering-Correlation-Id: 3228d7d3-d0f0-4956-c2fa-08df5ad34330
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261026130827099003|261021130227099003|261021121427099003|261022113327099003|261021133027099003|261026135527099003|261026140227099003|261022105027099003|261009223027099003|261022115727099003|11063799006|5023799004|4143699003|261021135927099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ZW4H4qBpCzkP3l66zWAzic151K2/aV9opM20+BMvle7OUNuz1hQPWXVYJzK5sepmWpGOX5T8FP8myrgLdAB5FElzXJt2Xb2ff7HOV9Q1ZWZAV98sx4bkhQqAwkiAdbH3QBu6CnANcCZE8ofyun018XhHnWCLmIDfzZcE5QV7F9ZwMJdyoBrKiaAlXbuhKc3sYYp66QIXFWFtFCzdm7pWoPAKEJsS0x/3N75xFz6BlvV0MAckT0nusQUtH5nNYKyvgNebsKbRfMP7MEKlDuV/pomb5Hw+/TvWH1KMo2lU4RZ1+YuU2kbDLPUPAxkH//0yKeCyzNd0wyF0lzFWhROMDmrFpA0Ed5OR94hUjRtXXxe+D7laDYKxXJ531zlPEb5FXLx07EXUiNysbeb5xzU3U8tszqR4uawPoq5IQOlQMxrlr0dwbcA2uBxH5A521kS9M0HHeKwUyAIWmCg+Y1OeuqyaC3o8dcOPyov2PcLthSeAXrBedVIkeANgYbbNbH7z00i97ilnxM9p8+NiNnMkDdqDIA3PUEb3IX3zH08i0cHsnpiux4mLHmFZwooovo1eWweqpdwpKtnzhhZnS+KNbmp59yrtCG0uAR2tMjMJ6OksGx3y9dG8F1EkQGi3KI+ulu5QpDRHi5c+ZV0LeH9XwreFuJi33Vci9gZFIi2sBzQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261026130827099003)(261021130227099003)(261021121427099003)(261022113327099003)(261021133027099003)(261026135527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022115727099003)(11063799006)(5023799004)(4143699003)(261021135927099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SE1vS0JpUklqNEowQmhtaDVzMWlMM29rSjY0aUdMZFRDK2piZnBmeWlsbEps?=
 =?utf-8?B?L0FOTGN0NWFRbnB0a0s3Qlp1MGZBRU01Zmk5VGlBMkJDVGR5ZzJrSHRpUFp1?=
 =?utf-8?B?OFNKVnpEWlc3RHVXc0ZNUVpwNWR2Qysrdms0M1RPRnBXOXhxZnY5eFVsc0tu?=
 =?utf-8?B?MytHUUsxMFZwOTc4UDJ2RGY1VEdoZXlsY3EzWE1NRkozK2V5ZTAzY1g3cWJM?=
 =?utf-8?B?VUgzUGJmNHU5K0o3OW9LTEQvTXF4NFpGUUZMR1JGRy9TK2JUSU5kNXkwbHBu?=
 =?utf-8?B?UUJqZTM2QzcvY2syRE0xbVdSY0FsaDZCbjJXYUR6LzhMWDA2VDNKK3A5NzVa?=
 =?utf-8?B?Qm5YMXVtaW5BbkFTYUh1SzZIckxVMDI5RjJOSGdWVHdDWXExNVdoaFNBREcw?=
 =?utf-8?B?SUJOZXdQOGwvZDBhMFoyZ1hGeGdKS2N4TlExTUlYQmY4ZG05cmVNN0NrNktz?=
 =?utf-8?B?KzhBM2pQMUkwWnpYa2lWb05QbDhlUy9rVXV0bWYxVDc5d24rWnlkekVWdjRO?=
 =?utf-8?B?dTFsK0NRSTV2Nk9NL1ZselA3WHZOVVE5enVxQWRaMWpHd3dPdEVrOG10Qk5v?=
 =?utf-8?B?b0JqTHRCOXBaVFFIenZhTERSQUQwczZCSjc4ZVFPTzJZMjJReHE0VFZMdzZ2?=
 =?utf-8?B?NmxYYkpEa1NxcmZ2Q0g0eWFPVEo1Ukx1RlFFbDRaWndDcFNaSEp1dlhvRkdQ?=
 =?utf-8?B?dktyNngyeDFaWHJ0R1J5RlRlSXI1Um5IQkZKeG5DYVBJK2NvbEpCVmpha052?=
 =?utf-8?B?bmN1WTVFak1kNlduOEtSVUs5MEkzTW90a2k2U0UvazZIYUMvMEFBK2NLTTlM?=
 =?utf-8?B?aGlWQUFwdS9Tbk9MMnYxbFQ3VGtPMlp5bklYT21McEptWmZNcE85ZnppRDdn?=
 =?utf-8?B?bi9iUnFsaUpyY01RWm9pVUtyWWI5NTZYMnJIVUovUW50SFBoWm81bEdXMUtu?=
 =?utf-8?B?eTE1ZkphODhuMHdlNXh5YmFlVis4NnNQR29qQW1KejB5cFFlT3p2Q0tYbFM4?=
 =?utf-8?B?L00zNEUxYlpZN095UmVxaGlkaThBMUxKblV6M01QU0FQeWp3cTJ3RWN3ZWY0?=
 =?utf-8?B?TDJaVURzbTFIckR2a0JCbHRXRFdxMXdvZUFWTmRNTVBwMlB6U1NlaVlHc3Fv?=
 =?utf-8?B?WU93K2oyMVlwa2loU2xEUVJiRHJuZlR0aXg0U2hidGZsMW5kRVlMcWJwUStT?=
 =?utf-8?B?NXdPa3dCK1dvU2hsL0hwZWdvL1V2WXF1djRoa3ZZT3JKUDArVmVLS1Yzclp4?=
 =?utf-8?B?dUdBMldZKzJWTFZDdVU5Tzl2cFhJNXBaOEtSdFdMMFNGZjNzTEc1REFGc1Fq?=
 =?utf-8?B?cFFpRVp2MUxGYmVKZ1UyTWxtRzBOZW41NWUwL0tKTjVGaVYxLytVeEl2NEdk?=
 =?utf-8?B?RFdTMnM1c3hwNnF2aHFCNXljcGJ0MzhkVjNEa0hFTklzYXd3cXpSektXUVFs?=
 =?utf-8?B?MTQ3dnFKeUo4ZnNmblEzcTV3NXJ3ajYvUTUzRGFLYUQrbmZiWGl5TVd6NnBx?=
 =?utf-8?B?YUxDMDBhRDgyM0FNZHB1UkZmRDN0amZJTWFlMWt1QTAzd3MxbjRJT1VMTno5?=
 =?utf-8?B?SVQ0eDBla3NVRENSTzhFWGRxYlozVDNwT2RZS01CNFYrVmQyNEs5bkxzVk1j?=
 =?utf-8?B?U0UzQ3RxNjZ0bHNGMk1sWCt1VStnUElwb3Q5dnNRWGIrT3dERzhkQkFWODhi?=
 =?utf-8?B?cUdvek1zbmdEeS93c09PRTA4MGtSREtuek9XR1F2ZytUaCs5YjIwK05vRTJH?=
 =?utf-8?B?Y0dGalh6S1M1L0JUYVY1WWZRVTNqaFdYbVNxSXZnRmpyUHVKVFRJWTluTUp2?=
 =?utf-8?B?RE9LblNQK1hHMmRLMThwZkFyaExkVDN4QjREaG1XSG8xZWo4SmRmYngyU2Q4?=
 =?utf-8?B?ZlllREhNOFgraGFzbVkySjBwMkhJaU93MU93d01rd3dZZXdPbkUxYjl1R2Va?=
 =?utf-8?B?OUNGd0NaU3Q5ZzlvbzhaNTROSzVhU1hqWlZNVnVreDFudmdYdWRUY0FJM05E?=
 =?utf-8?B?aFh4ZlVDK0tDamRuVStMT1pmS25WZ0xvNmYwYm5YUG9qNUNObkMxQUVpZDdr?=
 =?utf-8?B?RDJUOTRQMDJZN252b29HMmFLOGRRYlU1S1ptT1QzbWM0emQwOUJIM0IveXFz?=
 =?utf-8?B?RnoxaWdaa3ZCWjI4U1N1Z2w2YkV0VHdqQWMzZWhYc0ZhQzVOR0VnMjRRdXBH?=
 =?utf-8?B?SFpNamFEbXhQc1ZUa3JEZVRVTm1CcVZMbHZJK2xXMGJHb2JqSHJjZzYrdjNU?=
 =?utf-8?B?TkhrZXh1c3VBU0xCaXRPbFVMOG92TzI2M2M3SGhkdUVCajNhYzh1SmRyb005?=
 =?utf-8?B?R1l3UzY3T2pwMXNMbXFzWjV4MjUyeTdlbGZPL2ZEVG4remh5NjFQUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3228d7d3-d0f0-4956-c2fa-08df5ad34330
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:45:52.6057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8K4zqi9Bs3nwwudfYzPqMj3ioEfIwWpXT67Bx4rgL7gZ/sdyuczGReCm1La2o6WX4gmzqA/RXEvAKjwqnSAjCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9663



On 12/15/26 19:53, Pierre-Louis Bossart wrote:
>>> - If the manager reference cannot be taken (ret == 0, manager is not
>>>    RPM_ACTIVE): request an async resume via pm_request_resume(mgr_dev)
>>>    and return -EAGAIN without doing any I/O. slave->status is left
>>>    unchanged and sdw_handle_slave_status() skips the update_status()
>>>    notification for that Slave, since no alert was processed. -EAGAIN
>>>    is consumed in sdw_handle_slave_status() and not propagated to its
>>>    callers. This covers RPM_SUSPENDING (the primary deadlock case) and
>>>    also RPM_RESUMING and RPM_SUSPENDED. Even if the manager is in
>>>    RPM_RESUMING or RPM_SUSPENDED at the point of the check, there is no
>>>    atomic guarantee it stays there: it can transition to RPM_SUSPENDING
>>>    before pm_runtime_resume_and_get() is called, reintroducing the same
>>>    circular dependency through a narrow race. Deferring for all ret == 0
>>>    cases closes this window. A peripheral keeps its alert status pending
>>>    until the interrupt registers are read and cleared, so it is reported
>>>    again by the first PING once the manager is active.
>> The last sentence is not accurate for Cadence-based managers. The Cadence
>> IP only raises the peripheral interrupt on a status transition, so a
>> peripheral that stays in ALERT is not reported again by the hardware.
>>
>> On Intel platforms the deferred alert is still recovered, but by the
>> driver rather than by the hardware:
>>
>> - RPM_RESUMING: intel_start_bus(), intel_start_bus_after_reset() and
>>    intel_start_bus_after_clock_stop() all schedule attach_dwork at the
>>    end of the resume callback. It re-reads CDNS_MCP_SLAVE_STAT 100ms
>>    later, when the link is RPM_ACTIVE, and calls
>>    sdw_handle_slave_status() with the current status, so the ALERT is
>>    handled at that point.
>>
>> - RPM_SUSPENDING: pm_request_resume() makes the link resume right after
>>    the suspend completes, which also covers Peripherals that are not
>>    wake capable.
>>
>> Could you reword that sentence to say that the deferred alert has to
>> be picked up again by the manager driver (e.g. attach_dwork on Intel),
>> rather than relying on the Peripheral to report it again?
> Ah, thank you Bard for this.
>
> I don't fully recall why we added this functionality in "soundwire:
> cadence: re-check Peripheral status with delayed_work" 2+ years ago.
> It's described as a defensive programming scheme but now this looks
> really needed.
>
>>> - If the manager reference is taken (ret > 0, manager is RPM_ACTIVE):
>>>    proceed with pm_runtime_resume_and_get(&slave->dev) to resume the
>>>    slave. Holding the manager reference prevents the manager from
>>>    entering RPM_SUSPENDING while the slave resumes, closing the deadlock
>>>    window for all slave PM states.
>>>
>>> - If ret < 0 (-EINVAL, PM disabled on manager): fall through without a
>>>    manager reference. PM being disabled means no suspend/resume callbacks
>>>    run, so no deadlock risk. This is consistent with the original -EACCES
>>>    exemption for the slave.
>>>
>>> pm_runtime_resume_and_get() is used for the slave (instead of
>>> pm_runtime_get_sync()) because it does not increment the usage counter
>>> on error, simplifying the error-path accounting. Introduce have_pm_ref
>>> and have_mgr_ref booleans to guard the pm_runtime_put calls at io_err:
>>> so they are only reached when a reference was actually taken. The
>>> manager reference is released at the new mgr_put: label after io_err:.
>>>
>>> The Slave status is set to SDW_SLAVE_ALERT only after the Slave has been
>>> resumed, so a failed resume leaves slave->status unchanged.
>>>
>>> Fixes: aa79293517b3 ("soundwire: bus: fix io error when processing alert event")
>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> With the commit message updated:
>>
>> Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
> feel free to add my tag as well with the commit message updated.
>
> Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
>
> For AMD and QCOM, additional work might be needed but I have zero
> knowledge of the hardware.
For AMD no additional changes are required for either power mode.
For QCOM, the QCOM maintainers are better placed to comment.

