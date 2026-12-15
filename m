Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348718;
	b=T5JGhL3p5Wqg5ZM8ES7JAXaPYLb7xUEGo5LugCCZIPliYygf+y3BEE8u+GaskCddR/aJ
	 ttbPru1EJI5O8qgjmqunmc9jZv3Wh5d6hyb6JuYB1C367BANFq4Fh5iwZXjNvAjQ5qFpw
	 d0IOhLneYkqhZeuBsqVIZxefRXuoXcn7WV4hbrW7UqvhhKsGzSKgkbOLb0jH+2xbMexGP
	 JK0aivLV17KV+al/JKlcczlsmT58Z6E0y20MtXjTtiSnQrqchriijmAPomuea4jW8n1pC
	 Se42M/Jnua/OoxpNzd2SmYMyG/2B5rUUWRt0miSFHALb8BqRaaJIkAFHQ26onwBAxVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348718;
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
	bh=sUHCY3LTb6VNQfPEp+ASY4tHqznRpmvjlRNYEtgD8AA=;
	b=bvFrA+lUXZRp/UdbFiyB5m59qyFC2lVk4PYNRYH0cZFO3HZBA0NQIKUs66RBbfc5brcR
	 mAUqQW1np4n7tdHrrfbMo12Vojr2QgM7COfmBfV0mLNUQVyIpqVAuT6nxbZrrvotd77Gk
	 X3ScfEGYzHyUcBbUejoXhi/tIMJrSgZ4iM1RK4zOseds3iErZKUQjVYriqvEXSfjKP9nG
	 cbV2fMtpVviPFn7oZ81KmTHXcise+mQyjqyykJTwSGf7Vmtk9Q7O5RD9Ib+iBNML4uOpP
	 Vi+QP9skQGDJWuuKLqZrfFVsuhsRw/+KQ1lSi13ZNkWdMo+QZm9fuzCUh9hGJokI+Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g8VO57Hh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.55
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012055.outbound.protection.outlook.com [40.107.209.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D423606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D423606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g8VO57Hh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l4TxtAz0ht8blpSrwDA4iA38hGOGxfwl5rE6Iqi1udsdRutwubzTnygpBqVuK6RXVxmFxVw9lAk6/6Midz4sCz74YNy7ZnvwyL8brF9f3awFDgW5h/kTBiSrm7o4Cf8w8TmzaSSvHJwxIuXeM62esVydHLP6DYIyzwsWT/Pa2oF2kXw7FsZ9dt2FzRKcovTcR3N2oKzPJdzLdjVQXowPrht19rUlpHkU1bcqzNLJqYwJZ5jCKUDwmf9TS64h65Q194Nz5mWF/FYjamzyn+Uh9oDIyXJMzJ12uYuXdJc/0BRqRkdCBoSsAob3OlpzSJJqN7d8eSgFstrG50Gw1/S6kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sUHCY3LTb6VNQfPEp+ASY4tHqznRpmvjlRNYEtgD8AA=;
 b=t9IlzZcmjQu6Q8BDdDhUMfztOY18tiL7oVANHRsDEMyujphnS2/ONX60zfT10sEwAIhMP/xOYe5avrISU1cKULWi0UirBLTFgu7mBS3Hkw5IJFBIJ4xy4iBAKpyHezO05vcrvw1PNotGn02+fVhJCGboH8imeKqWX7g0MMdCuYprgE9ReAx3XK+M8imrKy6A8nFmTc6n4daO9srmnR4Su2kbk3gUNI0YM21jZOEte9w7wUfs1zTor8Yvv8r4itk4dOOFGWVNBDFS/6XNhx81rn/CkpAl1nuEv0dHI7FuPb4MFHrBU63iZm2bBkUaf2+Clv6okOubphwoWOEZ3+uVpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sUHCY3LTb6VNQfPEp+ASY4tHqznRpmvjlRNYEtgD8AA=;
 b=g8VO57HhDSsnTzL2YfcxPwVhULOLMqvcmu0NWiVZJDeGavfFiahTvUNM1uPEE4YQe/dgZV57fUvyTIGwx2Txhv8RjsnIg4mmtBu/ep8JEMQjRkzBc8rPffBXy3t1Mzv8t1p6rcOpCD2/FKM7FziV7Eu6e24tVEC1lWriLehQg50=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by LV1PR12MB999327.namprd12.prod.outlook.com (2603:10b6:408:3f8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 15:31:55 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 15:31:55 +0000
Message-ID: <e839c85b-e8c4-4cd9-b247-8f99fbccac99@amd.com>
Date: Tue, 15 Dec 2026 21:00:23 +0530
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
 "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-16-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-230818@kernel.org>
 <76a41227-d450-49a0-919f-156da89c43d1@amd.com>
 <SJ2PR11MB8424CB448DA14B8864EA4275FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB8424CB448DA14B8864EA4275FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN3PR01CA0195.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:be::23) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|LV1PR12MB999327:EE_
X-MS-Office365-Filtering-Correlation-Id: babf8108-ffc6-4965-b54f-08df5ac08c68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|6133799003|11063799006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info:
	blIPBASuDCuQZwrNOZvqMYuo2yO7yLAZZgNShxtrYIVgdcBFvkwxRBzjd72uBiGZrQf80MU5sofyQ57mvI2K8RHJO2HU6ZIt96HA8N0HNdkzp+Ophvw0yxKZ15jN3+xN8163jexAWsgvjwVslbcgXFFnJ8kMM6zouTvEyVI9AWLeXomN4w56keb+r/kudAkgax/axJWfoaTtUw9GJzZMR3dbRRAIH6vCFHw0SGHsmtKdfKDROE8tKiO+QoJmn5fmCaTDDxAiYNhNJI7qfALp7nBeazL9yG2dKT4IKzH0sK8N+785IeT9Hw7MZ/ZivFhCaLKhxnNo93u+K22TZWyyETZHZ2P0oxy9cO4HHRXh3j9zD7zOnWol66sYlJQVnIn2kBs6e1ZCBMKeVkMZR7xUImTYeSbXDsjhJVwjhfG9xKKGGkkn7qDh+dNCSFefbPQK3ShGJbU1wGoghn98csDacjNrQBrd6rn+yu5/sDAeoTOT+PIQaTyM28S3N4BXKd9QrKMrWu66OV10DCK5AKqJNP30Y2GdUI0MTQ8wybgwu2cu4fbw1QLj/6cqDnVPkzIdq3KP3uVU7Qaga3fg2IAmj2wDJR6pC1b9M8EKtLvXSd83/8FSJspehF+yWTbkaEBeRTfWaZTDq3XI4CUC5NienQ0mSpnUaonOctSRtaY+37w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUZmZnJvc1BIQ0VzazRGZUZHY0UzV2J1cDMrSTRjald3RFZkYkIyY3dRanNQ?=
 =?utf-8?B?TU1neFA4NE1Bc3Ixb0VWQUlWL0xvZWIwdEhxSWFrTlc3dFpRaTcycDdGU3FP?=
 =?utf-8?B?OERsLzQ1bVpCWi9MVnZKQm1qQlRyb1JIRFQya1ZucUxrcjNqdVlUOEEzV2Zt?=
 =?utf-8?B?bUQxcVJXN3RTUEFCV3dhUTBGcmViTHlISEpSNHVkVkZmNTJnWXltQndraUs2?=
 =?utf-8?B?bXM2S29aNkRFdXlHa0F2SFFlMkg4am9KSk8wM3k5cXhaVkswb0dsWUFaWDFH?=
 =?utf-8?B?UXhHZEtjaisxZTdWQWEvYUp6TVFqWXBPS1lveFhsNjcvcVNreWxUY0dPU3Vj?=
 =?utf-8?B?R3g5YVdiSkQyYXJmMHMxNVo0K3QrTGxjK0l0b2R4TlBSTTZTRkJZdmp4TjZP?=
 =?utf-8?B?UVpCVW9UbHc5U09WZUJhTWhZNytMcXdKRHBBRVFUaW92VENFd01NR1NXWEpM?=
 =?utf-8?B?MDR6MTRmaEYxRWpyaW9NYStwZXhXVTZpUWFXOFpkVkJSMmFTSFI3cWVuVk5P?=
 =?utf-8?B?L1hIM3ovejZCVUNEeWZLZ0xNVHdBMDNzK2d0SkhyajQyL2FsaTdtWk9BMHVQ?=
 =?utf-8?B?TG5SUk0zaXZoRERxclIrei85cXFHQlQwTzQzRDdoam85TFZCQ21kWHVtNHJO?=
 =?utf-8?B?RUNTS0Y2R2lQSkh1R1J4M1FGZ0k1Z0hnMHdwczVhYis3cVBpNjQzU096SVdU?=
 =?utf-8?B?TG9EcUJyL1E2Tm9GdkxBcW93V0FKdW1PZDlkd1N2TEVGRUdtaGFucnJvYm14?=
 =?utf-8?B?Rms5c21lZUpBREpGNUh0YjdaUytIV3djWFZoUWorVGpGZTRNNGl0U2FjSW44?=
 =?utf-8?B?UmtpbHJJdG93VloxMXY2MWpZOFFYSkMrcUtmRWFDZjZ5NUE2SDdtTjJOQVRp?=
 =?utf-8?B?UXBVNWVHaVI3dW13N0VXSDR5VDdXYittRUNaSmIrcWcyZWNEMWpiUTJmZThw?=
 =?utf-8?B?cmwwMldlakZUVEQrMjV3MkNxODIvTHBna3d0YXZDY3ZrbUJLNlliby9kRkFV?=
 =?utf-8?B?Y01GS2p5bURnbFZ1N3BvZ2FiaFcybkxTQzdKTG5keGhKM0gxRTY2dUV6WnQ0?=
 =?utf-8?B?UVIzUlI1TkpqOEZYbW94M21YSHIxakVKbk44aHJIZ3NKdnYzbVdqWjI5cWZK?=
 =?utf-8?B?emNmb2ZDcThmOEoxNkxxRUJ1THQ1MVZma2t0RnN0dUI4ZFdXNDlWYU9zWE84?=
 =?utf-8?B?NG93YWlWbFhXTTJmaTRwOCt0cm1hZU9UZTMxRDFWUWlSbllvS0IycUViZE1O?=
 =?utf-8?B?U3JHZFFFNFhYOE5OcVZvakN4ZEQ5cGIzNFIzSnI5ZmtEVkhQWGtMbjl1SE9D?=
 =?utf-8?B?azNlM2ozV2lWSUZ5Q2R3VEtRb3hkNThKMm5EQ084ZjhkUEFKcHR6L1RCMnBv?=
 =?utf-8?B?TkpZOFV0RkttTmFMTXQ1eDFEMkw3TkRjZzdFVDRJeXJZZjNoUGVYSDlDZ2g2?=
 =?utf-8?B?WmExVlpkN3B2Tk5HcTV3aStnbTMzUWdtcjBKRlVwbXY5RG5IV3AvaS9Bampo?=
 =?utf-8?B?OGgrREVuQVR3V3BEQUU5a05ZSGwzdGdRS3pkbFFZWVlNV2VlUUk1akkzMWph?=
 =?utf-8?B?RlBiVjZQN0ZjZzFaMWJKcVM5c3VTc1c0Rlp6cEdzTU1GaTJFTURjbWlsV1Mx?=
 =?utf-8?B?Wk5BRHkwclJKREwzTCtOQlRTa2FjY3ZyMkVSd3c0NkVCUmNiTWpZeGdTUDZI?=
 =?utf-8?B?OU1rVUV5aEpYRy9TVFhTQ2lnejZZVG9JbUtFYUljU0JxRVBXQ3ZDWGViTUlE?=
 =?utf-8?B?NHAxOHp6R0xUY1pKZFB4RVpWTTA2MlFHbGNTSWltcC9EMFIyWUtxM25GNmg1?=
 =?utf-8?B?RzBTWitVdThhVjdoVDF2eXFjR3pPaWlRL0k2OUZ5dCtGaEhCampvT3ZGenkz?=
 =?utf-8?B?bndjVmtuSkdLWkYrU2ZNc2hiRjdTVUJOZlkwRHcwQmdVd2V1bEFKdmx0a0xV?=
 =?utf-8?B?dHpOYjRmSk9tWWVWTXhSTFl4OG5RWmVNWmZhTFg4Y053ekR5eVFVcUR2Y20x?=
 =?utf-8?B?SytpbDhBS29rQXUxd3lBTElrYVpiUTNJay8zRHFLNFBGUVVOWDd4Ry91YnNS?=
 =?utf-8?B?VnZqNWxVaXhUcXdXWHRZLzUxWDRzT0RSUlAydElGdUQwSlZzbFpsekNXYnor?=
 =?utf-8?B?MU1Yck1STmdJVGV0Vy9kTkxDb1VhQWN4WVNmQnRrRDdxY05TRjd3T1NtSEY0?=
 =?utf-8?B?NzdMRjBRVHNpQkpUbHQ1d3c2U092M1hrTjVYQ25VOUhBa0lNN2V3WWFySHAw?=
 =?utf-8?B?S2dlSDJ1YkFaajk2UVBpOUY0QmpaY2FCVmhhYVVLT3NaMEk4Z04yM1lacW9O?=
 =?utf-8?B?eFAralNyQmZpcjU4eDNtYlpmaExtS3hUWUhXU3FsTHUrMEZNVDN2QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: babf8108-ffc6-4965-b54f-08df5ac08c68
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:31:55.0726
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cec4l4Lan6j7+Ajfs4TCysQDAZDyQIbNRAc9VebCuHjetInKyQKTuhKvcQ/JlSkKsqzMh8YyaXauhBnBE9GK9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999327



On 12/15/26 18:21, Liao, Bard wrote:
> [Some people who received this message don't often get email from bard.liao@intel.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
>> -----Original Message-----
>> From: Mukunda,Vijendar <vijendar.mukunda@amd.com>
>> Sent: Tuesday, November 24, 2026 7:28 PM
>> To: sashiko-reviews@lists.linux.dev
>> Cc: linux-sound@vger.kernel.org; vkoul@kernel.org; Pierre-Louis Bossart <pierre-
>> louis.bossart@linux.dev>; Mario Limonciello <mario.limonciello@amd.com>;
>> Dommati, Sunil-kumar <Sunil-kumar.Dommati@amd.com>; Venkata prasad
>> Potturu <venkataprasad.potturu@amd.com>; Syed Saba Kareem
>> <Syed.SabaKareem@amd.com>; Poojitha.N@amd.com; Bard Liao <yung-
>> chuan.liao@linux.intel.com>
>> Subject: Re: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
>> interrupt_enabled and clear STATUS
>>
>> On 24/11/26 14:48, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Medium] soundwire: amd: race re-enabling IRQ masks in
>>>    amd_disable_sdw_interrupts()
>>> --
>>>
>>> commit 4a620e80f932c593cc068162973ef08fa381e1c4
>>> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>
>>> soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
>>>
>>> This commit adds an interrupt_enabled flag to struct amd_sdw_manager to
>>> prevent queued IRQ work from executing while interrupts are being disabled,
>>> and clears stale status registers before enabling interrupts or re-arming
>>> ACP6.3 wake delivery.
>>>
>>>> diff --git a/drivers/soundwire/amd_manager.c
>> b/drivers/soundwire/amd_manager.c
>>>> index f3e9614b9ac82..9f6b3366abbed 100644
>>>> --- a/drivers/soundwire/amd_manager.c
>>>> +++ b/drivers/soundwire/amd_manager.c
>>> [ ... ]
>>>> @@ -135,6 +138,26 @@ static void amd_disable_sdw_interrupts(struct
>> amd_sdw_manager *amd_manager)
>>>>   {
>>>>     u32 irq_mask;
>>>>
>>>> +  /*
>>>> +   * Clear the flag before updating hardware masks. Work items already
>>>> +   * queued but not yet started will see the flag false at entry and
>>>> +   * return early; work items already running will complete their current
>>>> +   * invocation. Callers that need to ensure no instance of
>>>> +   * amd_sdw_irq_thread() is executing on return must follow this call
>>>> +   * with cancel_work_sync(&amd_manager->amd_sdw_irq_thread).
>> Once the
>>>> +   * mask registers are written, the ACP hardware will not assert any new
>>>> +   * SDW interrupt.
>>>> +   *
>>>> +   * ACP_EXTERNAL_INTR_CNTL is the top-level gate: clearing it here
>>>> +   * stops interrupt delivery to the CPU. An in-flight
>>>> +   * amd_sdw_update_slave_status_work() on the SDW_SLAVE_ATTACHED
>> path
>>>> +   * may re-write ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and
>> _MASK_8TO11
>>>> +   * after this function returns, but that work never touches
>>>> +   * ACP_EXTERNAL_INTR_CNTL, so the gate remains closed and no
>> interrupt
>>>> +   * can reach the CPU.
>>>> +   */
>>>> +  WRITE_ONCE(amd_manager->interrupt_enabled, false);
>>>> +
>>>>     mutex_lock(amd_manager->acp_sdw_lock);
>>>>     irq_mask = sdw_manager_reg_mask_array[amd_manager->instance];
>>>>     amd_updatel(amd_manager->acp_mmio,
>> ACP_EXTERNAL_INTR_CNTL(amd_manager->instance),
>>> [ ... ]
>>>> @@ -1481,6 +1516,9 @@ static int __maybe_unused
>> amd_suspend_runtime(struct device *dev)
>>>>                             return ret;
>>>>             } else if ((amd_manager->acp_rev == ACP63_PCI_REV_ID) &&
>>>>                        amd_manager->wake_en_mask) {
>>>> +                  writel(0x00, amd_manager->mmio +
>> ACP_SW_STATE_CHANGE_STATUS_8TO11);
>>>> +                  writel(0x00, amd_manager->mmio +
>> ACP_SW_STATE_CHANGE_STATUS_0TO7);
>>>> +                  WRITE_ONCE(amd_manager->interrupt_enabled, true);
>>>>                     mutex_lock(amd_manager->acp_sdw_lock);
>>>>                     val = sdw_manager_reg_mask_array[amd_manager-
>>> instance];
>>>>                     amd_updatel(amd_manager->acp_mmio,
>>> [Severity: Medium]
>>> Can an in-flight amd_sdw_update_slave_status_work() re-enable
>>> ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and _MASK_8TO11 right before
>>> amd_suspend_runtime() re-opens ACP_EXTERNAL_INTR_CNTL for ACP6.3
>> wake?
>>
>> No code change required; marking as false positive.
>>
>> The amd_deinit_sdw_manager() call shown in the reviewer's trace is
>> removed by patch 18 of this series ("soundwire: amd: drop
>> amd_deinit_sdw_manager() in POWER_OFF suspend"). With the full series
>> applied, the AMD_SDW_POWER_OFF_MODE path in
>> amd_acp63_sdw_suspend_runtime() is:
>>
>> acp_disable_sdw_interrupts(amd_manager);               // close gate, MASK = 0
>> cancel_work_sync(&amd_manager->amd_sdw_irq_thread);   // drain irq_thread
>> cancel_work_sync(&amd_manager->amd_sdw_work);          // drain sdw_work
>> amd_sdw_clock_stop(amd_manager);                       // stop clock
>> acp_disable_sdw_manager(amd_manager);
>> acp_sdw_wake_enable(amd_manager, true);                // set wake bit only
>>   ...
> Do you mean amd_disable_sdw_interrupts() / amd_disable_sdw_manager() /
> amd_sdw_wake_enable()?
Yes. The acp_*() names in the trace are hw_ops wrapper functions
introduced by the refactoring patches later in this series.  They
dispatch to the per-revision implementations; for ACP6.3 they resolve
to:

   acp_disable_sdw_interrupts()  →  amd_disable_sdw_interrupts()
   acp_disable_sdw_manager()     →  amd_disable_sdw_manager()
   acp_sdw_wake_enable()         →  amd_sdw_wake_enable()

The underlying register accesses and sequencing are identical to the
function names you identified.  Apologies for the confusion caused by
using the post-refactor names when describing a pre-refactor patch.
>
>>   /* ACP6.3 wake reopen: */
>>   writel(0x00, STATUS_8TO11);
>>   writel(0x00, STATUS_0TO7);
>>   WRITE_ONCE(interrupt_enabled, true);
>>   ACP_EXTERNAL_INTR_CNTL |= mask;
>>
>> cancel_work_sync(&amd_sdw_work) at line 1466 waits for any running
>> amd_sdw_update_slave_status_work() to complete and cancels any pending
>> instance. After it returns, no kworker can overwrite the MASK registers.
> That is true, but the problem is what the work does *before*
> cancel_work_sync() returns. If amd_sdw_update_slave_status_work() is
> already running on the status[0] == SDW_SLAVE_ATTACHED path when
> amd_disable_sdw_interrupts() writes 0 to the MASK registers, it can
> still write AMD_SDW_IRQ_MASK_0TO7/_8TO11 back afterwards (in the retry
> loop at the end of the work), and cancel_work_sync() only waits for
> that to finish. The comment this patch adds to
> amd_disable_sdw_interrupts() describes exactly this case.
>
> After that, nothing in the POWER_OFF_MODE path rewrites the MASK
> registers. amd_sdw_wake_enable(true) is a read-modify-write that only
> sets BIT(16), so the state-change masks written by the work are kept.
> On ACP6.3 with wake_en_mask set, the gate in ACP_EXTERNAL_INTR_CNTL is
> then reopened and interrupt_enabled is set back to true, so non-wake
> state-change and PREQ interrupts are unmasked while the manager is
> disabled.
>
> So it doesn't look like a false positive. Either checking
> interrupt_enabled in amd_sdw_update_slave_status_work() before
> unmasking, or explicitly writing MASK_0TO7 = 0 and MASK_8TO11 =
> AMD_SDW_WAKE_INTR_MASK before reopening the gate in the ACP6.3 block,
> would close it.
Thank you for the detailed analysis.  You are correct that
cancel_work_sync() cannot prevent an already-running
amd_sdw_update_slave_status_work() from writing AMD_SDW_IRQ_MASK_0TO7
and AMD_SDW_IRQ_MASK_8TO11 after amd_disable_sdw_interrupts() clears
them, and that acp_sdw_wake_enable() preserves those bits via RMW.

However, ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 are STATUS
registers, not MASK registers.  An interrupt reaches the CPU only when
a STATUS bit is set, the corresponding MASK bit is set, and
ACP_EXTERNAL_INTR_CNTL is open — all three conditions must hold.

The ACP6.3 wake-reopen block at lines 960-961 explicitly clears
ACP_SW_STATE_CHANGE_STATUS_8TO11 and _0TO7 to zero immediately before
reopening the gate.  Additionally, amd_sdw_clock_stop() at line 949
stops the SoundWire clock before the reopen block executes, so no new
state-change or PREQ events can set STATUS bits after the clear.

With STATUS = 0 at gate-open time and no new events possible, condition
1 is never met and no interrupt fires, regardless of the MASK register
values.  Maintaining the false-positive assessment; no code change
required.
>
>> The two-step drain (irq_thread first, then sdw_work) also covers the
>> chain case where a running irq_thread schedules amd_sdw_work just before
>> completing.
>>
>> When the gate reopens, MASK_0TO7 = 0 and MASK_8TO11 =
>> AMD_SDW_WAKE_INTR_MASK
>> only (set by acp_sdw_wake_enable()). The clock is stopped before gate-open
>> so no STATUS bits can be set by hardware, and STATUS registers are
>> explicitly cleared to zero immediately before gate-open.
>>
>> As additional defenses: the SoundWire clock is stopped before the
>> gate reopens, so no PING frames are sent and STATUS bits cannot be
>> set by hardware after gate-open; and STATUS_0TO7 and STATUS_8TO11
>> are explicitly cleared to zero immediately before the gate reopens,
>> removing any stale bits from before the suspend.
>>
>>> The comment in amd_disable_sdw_interrupts() notes that an in-flight
>>> amd_sdw_update_slave_status_work() on the SDW_SLAVE_ATTACHED path
>> may
>>> overwrite ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and _MASK_8TO11
>> after
>>> amd_disable_sdw_interrupts() clears them, and relies on
>>> ACP_EXTERNAL_INTR_CNTL staying closed.  However, in
>> AMD_SDW_POWER_OFF_MODE
>>> on ACP6.3 with wake_en_mask set, amd_suspend_runtime() then preserves
>>> those mask bits and re-opens the top-level gate:
>>>
>>> CPU0                                  kworker
>>> amd_suspend_runtime()
>>>    ...
>>>    amd_deinit_sdw_manager()
>>>      amd_disable_sdw_interrupts()
>>>        interrupt_enabled = false
>>>        ACP_EXTERNAL_INTR_CNTL &= ~mask
>>>        MASK_0TO7 = 0
>>>        MASK_8TO11 = 0
>>>                                        amd_sdw_update_slave_status_work()
>>>                                          MASK_0TO7 = AMD_SDW_IRQ_MASK_0TO7
>>>                                          MASK_8TO11 = AMD_SDW_IRQ_MASK_8TO11
>>>    amd_sdw_wake_enable(..., true)
>>>      MASK_8TO11 |= AMD_SDW_WAKE_INTR_MASK
>>>    interrupt_enabled = true
>>>    ACP_EXTERNAL_INTR_CNTL |= mask  <-- non-wake IRQs unmasked while
>> suspended
>>> Because amd_sdw_wake_enable() performs a read-modify-write on
>>> ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, the non-wake state-change
>> and PREQ
>>> interrupt masks written by the worker remain enabled once
>>> amd_suspend_runtime() sets interrupt_enabled back to true and re-enables
>>> ACP_EXTERNAL_INTR_CNTL, allowing amd_sdw_irq_thread() to process non-
>> wake
>>> interrupts while the manager is disabled and clock-stopped.
>>>
>>> Checking READ_ONCE(amd_manager->interrupt_enabled) in
>>> amd_sdw_update_slave_status_work() before unmasking, or draining
>>> amd_sdw_work before clearing the mask registers in
>>> amd_disable_sdw_interrupts(), would avoid this race.
>>>

