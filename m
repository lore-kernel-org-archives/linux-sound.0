Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524265;
	b=fAH2IK7em3v6fgL4w/D/T9JisZCVc6EUL3owSztt0SLeNqs4cxd3PGMDHEtwhW0E/tsE
	 uYJAyi66IaZT0RAwNmGSD69bsqheyH5c1p06urfihl3FYgLv+Sb7wdYr3Pk4iIIRj851h
	 7+27mM3vXtEF/ShaE8/4CUV5kw2GL+X6xq1UDKrrSrt/hJlWCv0FawSiRoJmN3AmzqTXp
	 CoqvWVfS1acEp/xqOhsMdFuHBevv6vvWnZRwe4tRTYvFECviBNOiHyt71T8/mMayMjRDW
	 Xp9vCQCWYUPgC+/x4rz2shVI5bIdWoXcDKx1Od6/s82RoKmKi7fSPfbK2V6G3od2E7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524265;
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
	bh=SxLcQlGtx9Y4VcgHfGbWB1S96yu4Wk8w6SDzUvDvSE8=;
	b=RNlDFIcHYhMBvtOl3TkYD+EDgAZaBcyyppe6rgQONmjDZAbwpJbQ/0hMwW6sPcKgIpUF
	 UKJro6YETQUS+Jrw1elch0vb6d8cTs4MyZxPwCL1j2PyYxOUvQ35rgdLGCIfv6CKFiS9T
	 qn9brTFNjS+RIokOF8aH4InXybsTY5JLg5KTT4Wucn9AeX+ckFQHp4rG6GveQH+hY0Z0V
	 EAezkIgRuT9NhhMSnxgOFAxYzIRfIKyrTec8IxHPJLuDvOOveLH1vnCFEyFxA5ajCplOk
	 FItqfeVxafT86CoAkAsXe3L7zHUoswhIUV0ibjytZLawHgNAB4kFGR4Z1/0Jg/r2jdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BNiOQLEO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.9
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012009.outbound.protection.outlook.com [52.101.53.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4560F606A323;
	Thu, 17 Dec 2026 16:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4560F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BNiOQLEO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wxXdQN1OdrNF07PZZqAMRrHijWzSn/2LC1NiG8DLiihEuiwvYP8ocbFXAO6gEQoLjhlQSV5BxsJ5TJo4z+jBioNVZUI/A2aqQ1YPUnLgQ7dfMRiNdW6s/zZKHOm2TlW+JSjKHP/JtiE5hqAaUdoBhJMPpy69W3yUKuDvzlF6MeXsM985+6PIMpz5N1AO/6Py0cImKBKT7/zr7Vv0xVdqphigPVXFR8ciamu1+nnJAk2mwY0ssgOPzdLz+B5C5sFAESoYe7XT0sg674t11ozBH9LNn0GlOxLvBLfTGJshi7Np2C9Spt00TJ3da9Q3tz87JvXScQTUVpPBCCLmS/mJmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SxLcQlGtx9Y4VcgHfGbWB1S96yu4Wk8w6SDzUvDvSE8=;
 b=XQgJu5xUOr2YlpGA+CjKURMO7FqAnPTpuX8cXTdden44K9Az7lWf460gb7JcgPjzMDni9PvrJwiEYuSWPbdH1Q5MjmqUpNG5u7scvNq2fT8shI5TJfwPR/ZDmZZhgo13gRKv3n3eDzMNJIhxU2FWOfkmvjlHSQdbrJ7NIGK8bTkYP5liGnskQxXiVz8RvHszzxXkCrTyZGXF/PqIa1naKg45OkwI4tX71BvOD1j4t1yqsGyR1xx+wflWWUuRrOF3fs/UFy7PUDfMCGg1we6AYsLfOeqz++XdnOxAxMrc21ki7vH35Ac0mg+6arMbit0+4SMQAiaf75R2j0Wy8bsznA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SxLcQlGtx9Y4VcgHfGbWB1S96yu4Wk8w6SDzUvDvSE8=;
 b=BNiOQLEO64WBu1JjJzNyANDSKCvQPowXktXksvC4kyC7UJPaXySLKiET0ngaqFdylB9TP3p7JeMv9Kp38mIpnjMQeY1JtxUmg4+bgkLIJ4tj05j5lz0t21DRBYJ4N9oPcVizVkiBo8Qh62iTi2c05pVTTradyNGnGeHrHIqrSUo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 16:17:42 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 16:17:42 +0000
Message-ID: <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
Date: Thu, 17 Dec 2026 21:46:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0120.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::11) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: 168589ac-dfe4-4259-c0e1-08df5c5946db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022113327099003|261026140227099003|261022075727099003|6133799003|261026121527099003|5023799004|11063799006|261021121427099003|4143699003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	OB5W4bRLA/m/hyOO3XkTM/gkyjPXRxaWVETaNOO4beDwcUOnTmYt6oxhdUEtcvTUa8xGlTkQug/c2s7pwcs4vLc7HihL6RmTLoSmOxVYxnTNy79+kWBJzi7XpxHmjLx8PO9eJIzBTD0Y3g38dtJXe30oW3jogEDqj3CDQOT8KRVI8aSAzIPZ/xN9Jo1oi33x8hJB2ALchFqbbtUEEGhv75aWmcx8j4fpe82KnnK/bG5FiRbH09qOJTQXIHMSsNqWZLDncaxM3pIoRscMrPpKnrGziLOW5evSgVbWjUF+Pvt6z3qaRW7HnEeWz04ac5fLr5piWjR4LsxzCA5Kcj9iZe7kVvdhg7Ua0rgFeTuZ2gmDmbT9oFoPPpIvtssZT8l1DWiz3JYW2hqVoNC/hm1qaou5zkH7Icu7tro1iCXz9tvO871mOCPNiScFth98HIpV4QFGz6YksSd2j23B15akyNEKXPwhMqzraLTCDw/acjPcjLxZaKIES/ieow+hhwe3Qr/DJMKn4SWBckt3x7fo7oh2mIe2ftLXXmug4jgl3Z+KY4ceAsrXuV6cMf6q7f8qlGWFd/gwzeg0FjTPvrrz5ItnN0JuYoMCceexRnKbZglal7ac4/yb1KsSAJ362Pj2lGM2VyA6giX1kZ6dT4wYF4wUSSnNImrX5jEaMTiwVqw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261026140227099003)(261022075727099003)(6133799003)(261026121527099003)(5023799004)(11063799006)(261021121427099003)(4143699003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ek5ma0JuMkNYVkJPaSt2Y3ZQVUc2VWI5M01lYW1SVEZlRzlqMDV2cGI2YnZq?=
 =?utf-8?B?VnN5ODZSeFBwQkkwMkRCdm9RRzdxQ1ZJaG1WUkhxKzZiMC8yUHlodzM2UmVK?=
 =?utf-8?B?OHdoTExsbEFSdkdIcFhhbWpYSnQrTEpReXV0dC8vUzhNbzd3RnliOEo1THpy?=
 =?utf-8?B?dDlHRGJSWE5RSzFWZTRMbVdNaUxTSi9YbW95WDBlVVhGUVY3T2VKdSs4ek82?=
 =?utf-8?B?MHpUUU5wbTkvVlNTbUp6SXdPNUc1V2YzMVNNYVlmMkk1ODc3Zi9CTDhPTnAv?=
 =?utf-8?B?QTgwblV1YjlCRUU0eFVBQktqd250a0dySG42eDNPeHpEcHdXM3cyVzJQdk95?=
 =?utf-8?B?VTVZQTkvMnFzeDU2SzFodG1tdE9nZXo1VUpXMG81aWxBNlVHNmhGVW04bDIv?=
 =?utf-8?B?aloyTFZWSWRWY2pCenVzKytILzc2UW1xeVdwM2dSOVVnNU1Kd2ZwZU9pOXBv?=
 =?utf-8?B?RCtLbjdNQnJDLytKMi9UakVQN1pTYzczL1lKUGZtNDRlUE5ObHV0ejZEVGpv?=
 =?utf-8?B?WTNwemtJZFZqSzZUc1dLb1lheDdheWxmU09sT1dGZUlTTTJ5blZ5cTdtL3M3?=
 =?utf-8?B?eWduSVhVMWNoZGc5TitFRGk4Qm94YWZacmZ3clFOL3R5SXJGeTVFSEhFQTJE?=
 =?utf-8?B?ajFBUEtPSW5yaFR4Rk1aUGg3K1BlMUI2SjgyRVY0bUplRDNCeWpKVm4yN21w?=
 =?utf-8?B?Sk5zMHJUSSt6T0txL2tvWkhPZEcxSVhmNkpRZllxQzVuL045SmJYYXFQK1JZ?=
 =?utf-8?B?MHRua1p2QlRheHRSb2VnR3dPNnhMWjNTUUhDM2lkTnExQ3RKVk11Mzltc0xB?=
 =?utf-8?B?ckhHRjQ0VXkva1dWTTB6djVUYjBZWC90d3BVN0tmMVo2RVlxanhONEprVzlT?=
 =?utf-8?B?VlprQllLbVdTQS9ERjFsNmszRnM5NkFWa1BuUkVEdlhwTm1hS1lIelhDUUt5?=
 =?utf-8?B?dnhwRHNTbkdXQ3phUy9XUkh1SGo3ZVhWbDUyM2hWKzl4bzdLQlpmWThtMDJV?=
 =?utf-8?B?YTZLdEJDVmgrV1I3eks3QUFiVWF6TkxmckwyY3JlS1ZqUUdiUldtZFZMRWkz?=
 =?utf-8?B?WkVmUWMwVUtSTnkvWVNlM1E0aXp3T1l2Z0Q5dFV3R0pVZDg4VWo4eE9ORzF3?=
 =?utf-8?B?STh5ek9jMmJTaUwvS2xtdDFMaHh4UHR2ZGovcHpJZWFEL0dPVC91ME1ubTNB?=
 =?utf-8?B?MVE2a1BTZkczUWdmZjNwdE5HWGJsNmtWRW1Ualdsekc1K0FBNmRla0RuaWNU?=
 =?utf-8?B?M3pCNDExbmwyM29wN1hjTXFjenltUHFjREg3bTBFUE50L2RteHUyQnUrNmJo?=
 =?utf-8?B?QW1YRGZQU3c1djNEMkJjbDlWQVNqdWdVbTJHZmtrN1NjeDdJTW00U2c1QWZT?=
 =?utf-8?B?Nm00N2RDMmRISTRBUHlHbnVYdG5RcVVISjNDL0Y0UTE3NGZCdXVScUlDbVJL?=
 =?utf-8?B?djhlZHV2c3ptSUx4Tm9iWVg5cml2MWhhR210dzJxNGY3MTZwUGs5a3NOem1t?=
 =?utf-8?B?a1YyZFkwWjZ6NW9kZHZlSXdKdlVYa2k5dDMxdm5KZ3lyY2VYSGQ3SFRKajdM?=
 =?utf-8?B?MU1Zdlk4cTZPYklNODhCUkN6dlc5YUNKREFscSszNEpYTExJRHdLamUvTHA2?=
 =?utf-8?B?TzZOc000T3gwdmNqUlJTWU9uRFJLRFY4Z3NQaGVyVDdEUjRVMytUNUVNZFNp?=
 =?utf-8?B?czJRQk9aekluL3J6alh0R2owVmMyU2xzNlh2Z1NBVEg1TDNic0FRV3hHR3gx?=
 =?utf-8?B?Zi9JUFJTajEzSTlSVDdKb3JIQmc4eUJPSEg2OWN0M0J6T1o0TFFPWWI1dHEv?=
 =?utf-8?B?WmJOKytlOTM5T05Nc1lpNGl5RkViVEVmTkZIY2swNGp1TFBXelVXYVFlN1J3?=
 =?utf-8?B?bmJDN2U5eHlJNDBJeW5MVi9va29zOFZqSzVWNU8yM0F0d01QTm9aWmN0MFFV?=
 =?utf-8?B?dmJaSXhGcDZiTjJVOUw1cDh4U05rMkpxK2loa3gyT1JCeDZXZU9IODVCenE3?=
 =?utf-8?B?ODNIenpjdVkrekVYRnVrb3V4TjRDL3JFeWt0TnZScU1XZU5CcUYvb1hCMlVO?=
 =?utf-8?B?VFlKeVBYQU5BaXZNU0VZQ1A4L3k1QkhLVTkyc3BzREZadzhtaW0rYjFpVVRE?=
 =?utf-8?B?VE9vSmJRVFpqVU5ESklIZ1hOWVZjc2JjbE9iQ0FDbU04ckNCcml3L0hEdGYw?=
 =?utf-8?B?aUZoakxUd1A1dnE5dTh1Qlh1NTJvaXp0R1JWcFJpaVcrQlZwemV0RUpHeW9D?=
 =?utf-8?B?cUtQZ0NLY3gzZnRxRnhMQlR5Qkw4cnV5M1hZRXQzV0g0V1VWcWk0eVdhaXVl?=
 =?utf-8?B?UUVBRDRSZDdCTEUzeHNxdzl4d0pHNDhkajdyeWtlSUV6NUNQd1RRQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 168589ac-dfe4-4259-c0e1-08df5c5946db
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:17:42.4273
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jw1fvs7EeKflhqBCZ67+QwOhYhU2DfF6N8Pw8lhfaamFGx7BqNI6oJZGM90ZfGVL7V4Ewr88wfiNUcKgAh1BWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967



On 12/17/26 20:01, Pierre-Louis Bossart wrote:
> On 12/17/26 12:15, Vijendar Mukunda wrote:
>> The hwidth computation in sdw_compute_group_params() used bare
>> payload_bw when calculating the horizontal columns required for a
>> stream group. The generic transport programming starts payload block
>> offsets from block_offset 1, so offset 0 is skipped. Without
>> accounting for that skipped offset, some frame configurations can
>> program an hstart/hstop payload window that is too narrow.
>>
>> Introduce sdw_compute_hwidth() which adds 1 to payload_bw before
>> the ceiling division to account for the skipped slot. Also skip
>> groups with zero payload_bw before calling sdw_compute_hwidth(),
>> and skip groups with a resulting hwidth of 0 to avoid emitting
>> an invalid hstart/hstop range.
>>
>> Fixes: 9026118f20e2 ("soundwire: Add generic bandwidth allocation algorithm")
>> Signed-off-by: Poojitha N <Poojitha.N@amd.com>
>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Why is a fix to a non-AMD generic algorithm hidden as patch 8 in this
> series? This should be pushed first as a separate fix, no?
> At the very least Intel folks should test this...
The fix was kept in this series to avoid a merge ordering risk.
If posted separately it could be delayed pending Intel review
while the AMD ACP7B/7E/7F patches land first; since the AMD
bandwidth allocation path depends on this fix for correct
hstart/hstop programming, that would leave AMD in a broken state.
Bard Liao is already Cc'd for Intel visibility and testing.

The concern about placement is noted — we can move it to patch 1
of the series to make it more prominent for non-AMD reviewers.
If the maintainer prefers to take it as a standalone fix and can
ensure it lands before the AMD patches, we are happy to split it
out instead.
>
>> ---
>>   .../soundwire/generic_bandwidth_allocation.c    | 17 +++++++++++++++--
>>   1 file changed, 15 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/drivers/soundwire/generic_bandwidth_allocation.c
>> index 214a1be6c33e..b400f4c6cd5c 100644
>> --- a/drivers/soundwire/generic_bandwidth_allocation.c
>> +++ b/drivers/soundwire/generic_bandwidth_allocation.c
>> @@ -15,6 +15,12 @@
>>   
>>   #define SDW_STRM_RATE_GROUPING		1
>>   
>> +static int sdw_compute_hwidth(int col, int payload_bw, int full_bw)
>> +{
>> +	/* Account for the initial skipped payload bit at block offset 0. */
>> +	return (col * (payload_bw + 1) + full_bw - 1) / full_bw;
>> +}
>> +
>>   struct sdw_group_params {
>>   	unsigned int rate;
>>   	unsigned int lane;
>> @@ -204,6 +210,9 @@ static void _sdw_compute_port_params(struct sdw_bus *bus,
>>   		for (i = 0; i < count; i++) {
>>   			if (params[i].lane != l)
>>   				continue;
>> +			/* Skip inactive groups to avoid an invalid hstart/hstop range. */
>> +			if (!params[i].hwidth)
>> +				continue;
>>   			port_bo = 1;
>>   
>>   			list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
>> @@ -278,9 +287,13 @@ static int sdw_compute_group_params(struct sdw_bus *bus,
>>   		for (i = 0; i < group->count; i++) {
>>   			if (params[i].lane != l)
>>   				continue;
>> +			/* Inactive groups must not enter the hwidth calculation. */
>> +			if (!params[i].payload_bw)
>> +				continue;
>>   
>> -			params[i].hwidth = (sel_col * params[i].payload_bw +
>> -					    params[i].full_bw - 1) / params[i].full_bw;
>> +			params[i].hwidth =
>> +				sdw_compute_hwidth(sel_col, params[i].payload_bw,
>> +						   params[i].full_bw);
>>   
>>   			column_needed += params[i].hwidth;
>>   			/* There is no control column for lane 1 and above */

