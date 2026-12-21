Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846346;
	b=PWTKntmGAXfZQwCEWH0d75Y7CXN6kSQGLBSbd7RGNbT2/+30Sokl03NdU1SkgCqa/O63
	 BFSlSUx1H5PhLi/bY1prRPG+en6WNn7yTsHG9BvMWWSqWHET0g6J37Sj0JjN8EGtqcNIA
	 YwdtK0OmXC21DWkrv3bzN51qOBgYELQwMF+Hx0eXI/OeOIkYppcs5mZEdAM2m3LMacWJu
	 VxP88YeMGQMZZ8+GQ/T50Br88YYnm9QJyPNn6CxAPMmaL54FiEkzhS+hTKZJ8sHnjb9VV
	 9H/bGVZ8Lf0BCB+ryBl5xJMTFQu+8ev/XonFcBE61NpJPGGXON6MZERAt/rvXeDz2ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846346;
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
	bh=q8W2KhyIh0gI6pgVcLsTEq917DftJ9lJTsgBqCWsu0M=;
	b=0cyFU/ue0YzNeftIy2BkxMQG0okTF5yUKVyC/OThPjiGPAggKDdVVhfyCXa8onzR+72X
	 IGFZkVxxy8nVn1NUKxggU+JINxPCJvvmtWiCWycTjoz2oi/1NQWBT4hFQuHhBHHsgewOj
	 mSM63K/ImfveX5JUleE5OECPvUKK9ZuG4gK5E+kiESiO1OKR+02t+yLoBkqrZ0tQw+FzY
	 TVRD1P9qosAGEFQwfbvpjrnDDyPMAo4LR9LChr4qY5NUUYVJRZlacuaAx95B4bZkMccMa
	 Qsi1GQffiFO8tmvZo2cd7Ge4n+/WpisFnPywNE4mtpyIi5/VqX99BzTgwE3DDJXrzbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KCWJemU3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0C7606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 09:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KCWJemU3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hfK/BkFiWFKkLvVFyzeJ5z7t+OGRr42PEmRO1QkBn3lacgUVdUPhJyMuk26HPDr0es5QWEnizwj+cz4wq8KH+OQ5BtnMX2aQCCkAcagLtVMdNO1RIKowka5XsbnOkbOjL0HlX+58Lrk9ycU60Bs7oJqqIEjKi2pYJLS5vImCzQP7qhWGHbRRGTXLKPdK6BjTXpMU2EE+U4Qll8rvwHMlhNBY92EzYEhaMQQg0ooP51XBa6Y5/LnCfcrjfmoUhBjubpGrkL17VAeBN7sMGhJc4X/uKj15SEkvS8RjXZXwKf7pBw/Wim2vagZqonl6GjRP2gt/pkSPliIAt195J8+ETQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q8W2KhyIh0gI6pgVcLsTEq917DftJ9lJTsgBqCWsu0M=;
 b=i+B6QlEad9p2Z+WIlFXqxZgnc6uow+A7Lnt7kMKKOB0Dlv2skVb/5+HaSlj2tYrwY9KmimK/ObNL0oWAqu//ttHCsCA4JjLi/w/k1BI2g2M0s1JW5GpHeguv6WbvrxPIpb8ixyLuC65KeSatu6+Si7j/qwIkD+zNa/49ND8ta7KzS9Ay6Kwsmb1UKPAa6ig9OGL06trrZvrfyLbUuDvN/cYbKbesicYFBQD12IYQdYH2OOSnl/YNu0bF0C3Sn7Gw0ezBtCyunplFHfvhYY4efyJukNb0Zv9xyzpdcxwKy36uzEtz7sqo8XPfPD6v07N7rXn7LcPhK9SChLexqzHJ9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q8W2KhyIh0gI6pgVcLsTEq917DftJ9lJTsgBqCWsu0M=;
 b=KCWJemU3STscRxvG8TyzEWcZqzK1tjQfgiweTNLOoK9lnmOiJqaLV8/yE55Ln4LPFAXnWFlz35WwQ0GzpTikofCfvBAjfFsty8Lx+PHvog4M1+pqhTw04yaP9XkVqrLqSNqzY+TJOBb0iRSmxPD+2dAtY6smxVLhEax9JP5Cnt0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by BL3PR12MB9050.namprd12.prod.outlook.com (2603:10b6:208:3b9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:45:43 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:45:43 +0000
Message-ID: <722d712a-e58f-4b3f-9d4a-976b1419fb46@amd.com>
Date: Mon, 21 Dec 2026 15:14:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>, "N, Poojitha"
 <Poojitha.N@amd.com>, "Harsora, Deep" <Deep.Harsora@Dell.com>,
 Vinod Koul <vkoul@kernel.org>
References: <20261217104236.3493427-1-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275094@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275094@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0067.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:23::12) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|BL3PR12MB9050:EE_
X-MS-Office365-Filtering-Correlation-Id: b9c95b52-3cdf-4f7e-1f27-08df5f472e07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022075727099003|261009223027099003|261022113327099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hkK8Q6dtWGs47FAAfrXM3mqWcqs+lEigAE3Hcn1qq9SQGjDRzrW/t9j6rnlGv4IOm/cc4IUkoX+QRV56Sb4yt0U/QmsSetWv6IS2p+UShTzF6DSdoHa0PYMc4qwKTv0ljprgJq9XFKy1bm6J0Tgss0iXmUJmCZHQuv1FCmiNIwyirE/oFH7R+FoPizU+9B6lLAI4nFVHp/nOf+5+3i12oYBLy/t92m1i0TnnLbiENXzYjcWVfFc8Vljf3MM0FWZTiVIuNpGYw6q+Rv4PDcBwYvR1HaTTsF4l+oAZrrpHNP5mY4vAN5hB68hiOS5qUiU7U/b/xQFlQEQ4imFO77S3xuLzzjwJXT7e7sg+26PfTIZeuZhu8biJ/tWtQMlqsUeYphHO0nbf20K8B3gtLtarWNJvxnZP3RJcl7bpQx4iMlJRH8OJnGbQp7lzfyMkO3bAqXjVe3CFWl+1JOsmadw6Xndzpu+IUIMqL2nnk/+8w44S9PIM/cOnv4tytHg1Sn0ehNbSYlDwfE6Ll17OKcgChGDBaNyDJFO9hP3nVMJhoYlgOx6rPzhRK2dVeXGEEMifNBG7HMO4Ma1e5Lhrvmc9kZz9qMB4kTTPOf4403HP06cGtZAhU6MVDoKHQg4adXGh
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022113327099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0xHZFJvWGs0NFNlaThsSmdjSktTUTloaHBaOXZPUHIwZ1lzbFBOZGR3QzRo?=
 =?utf-8?B?eW9QV0phSEdaUnFOUGxLNWZHN3oyc3ZWK0FYZVFlYStVYkNLbElHOVJRbDk5?=
 =?utf-8?B?TVBYSm5penRrUUd1MFI1eFBVQVJWUW5IdlNhUEhuaVBoNmNSbm0zUHFYRHlz?=
 =?utf-8?B?WnNJSjZsODh5RHB4bkVKL2pJUUlPN2JIQllCL0crNi8zVG9KaWY2bjltdUR1?=
 =?utf-8?B?MEVkYXBaeVlzMm1jckN5eFlTejlPcHVJTkNZSjBldzF0b2d3TlNmVkwwZFJO?=
 =?utf-8?B?RXJjekFCS2FGRWhMY0tnNTRGcCtIRjhVUjJ2L0ZqUjlkVGsrTWUrQ2N0UmhP?=
 =?utf-8?B?Q1VJYW4xeC8xaDdHN08vTjM1V0VEdEZRMTVUMDl3QWlhL2Uzd0ZvQUZnTUxD?=
 =?utf-8?B?RTR2djF1dW4zam52L0U4Q0lrNTRGRmRXWFhYaUkrRDZwR3BYMWU3eFBjSlgr?=
 =?utf-8?B?S0E5eFo5TndkdHVWaHlzSEZjNGtOYmVFdnlhRGNQWVd6Wnp2Sm5RdDIyNDA4?=
 =?utf-8?B?bTZrMHdnSVZJNjJVVDJuWWdha2xoOHpUOU4raWVzTjlZUXBVTTBiUUhsOFVu?=
 =?utf-8?B?YkV6QVFOa1FlSVlLbnBZY3RrYklJVlNQNXpmakxWT3J6K1czMmloZW8yNDZp?=
 =?utf-8?B?VXcwTzNFUHcvWWpvbm4zeHFsM1JDZXB2K1Frak1PZ3ViTDlLSG42ZGdvTVdU?=
 =?utf-8?B?Njg5S1JxbHRVM0J5VjJxWTl4amNwTERDRG1UcEJBMlc3NGRlVkQ1ZVBUQlk5?=
 =?utf-8?B?dFRndXRoOUlpNTZzL0NPRFpCOVdOSVAwdzE2ZS9lcHAzS3NJY0RsNjV0RXpo?=
 =?utf-8?B?aFBzTzZseDZmeXorQjd2b2MzcVVkeXNnNFgwY0pyUUFaZ3VIZGdBdEJNTUd0?=
 =?utf-8?B?aG4xbktoZGE0VzI0ODEyQlNlbWJGQ2ZISU9BK2ZPUjl1OUhVb0ZKaG9EM0JY?=
 =?utf-8?B?VGd4YXpXYlQzTlNKMkVTRE16REZNZTdBZ3hIc1Y5S2JKdFJTclRMTTY2cVp3?=
 =?utf-8?B?Y0QraXhoUWRiNUU1WldkV21TbkVpK0Ryd1UzaEtRaENoVnRuZ3RxWjAvWjFU?=
 =?utf-8?B?cTcwWXgwdjNoYXhmQXd1SlF6Uk56Ull1b2RFOG9KWFZoY3FQRWVyUFVaMHNL?=
 =?utf-8?B?Vk1OOTZoM3Qrbjg5Z1JhWko3NDBsMVp1N2NDYVpTRDVuNkhIT1hXSlpMekJr?=
 =?utf-8?B?TnBWeUlGUzMrNEJRZTlsdm81L05uUlN6cUUySzRZa1dCeElWWWlNVU1qVE5H?=
 =?utf-8?B?U3hRVWtBRzZ6WUdxckdYdS9wYjJIbmRNUHNVNFJZdWZ3SGFmSGZDMXhheGZ1?=
 =?utf-8?B?SnFHMUtHU01wUmlocVQvVFd4MDMwU0ZHVlpIVU94WHIrQlkvWGl3aU5pNjBp?=
 =?utf-8?B?UGRZZ2pMQWZiWmZETkdKUW50QWNXelRSKzdWbHhoMkUrc3lvSExyeUdzNFVu?=
 =?utf-8?B?eC81Y2E0bzRHNElVclQxbzB0ZUw0TEZqL0F2Z3JQekhkblZXZUJnV2Nuazg4?=
 =?utf-8?B?RURrMFpucUJMMit5WUJUdVBIdG4rZEgxbU5SUmlXcUd1bCt1TDVKTWtGL3gy?=
 =?utf-8?B?bG5ZM0RIVC9zNDlXM1VxcTBHeUZseTZQNmZ3aWl4WGRyWkhLZGRnMXFnVWxr?=
 =?utf-8?B?VDRPZ2NTcnBKZzZqMlcySUdvQUFHemRCZ2crNlJtL1JUSERUVnoreVl0aEM5?=
 =?utf-8?B?bEdHajk4NWZVcGJHdDkzM2tvaFZVZWRzK3UxZFZTR0l3S2JQZXhmTkRWVE5k?=
 =?utf-8?B?Y3cxdVF2eUxMYjkvSzFrZVNQYnF2ZnEwNCtEb2crb3FyaGprb0pJdFc2NmJh?=
 =?utf-8?B?S3M4QXgrbGg2RjRmcXc0Y2NYS2pBTXl3N0h2U203VkIzcXg0cTBldDN1ckQ0?=
 =?utf-8?B?S01tUFBLSGxSZWhMWHM2RG8xVzlaRVJXd2wzdzY1aHRjYXgvbDhBa0pFSFRs?=
 =?utf-8?B?bzZ2bzN0UkFlZEM1dTJtdlVYVXB4UFNPZmJ6b2lCNFZ0U0xJWVhZQmlRR2Rw?=
 =?utf-8?B?SVNIWDVaVm45RW5CTEEvOHp0aDBUbzc1S2QreXFUWnpsWnFUcFdaTEQ2NVBW?=
 =?utf-8?B?K2FmUHMzV3pvd1J6NXVoQUYwV1NmclIrcEQ4MjRNSFE2ejRQTjNmendkVkZm?=
 =?utf-8?B?d3QrMXNoWDNpQ1dIZVJhemhYVjZFbTBndzJWd1FFb0k0cXI5ckRrek9vcFhO?=
 =?utf-8?B?TW81ZzZxSmVtWWgzUkhFWGQ4Y2NXSlAzNGQ5YzEzOXd5SnBIejRTOWdLdW8y?=
 =?utf-8?B?MUhyQ00xamxla1kzT2xHMS9iSlgwUnZyQmd5bmtlZGZtUmcrR1JYeWFBeWhy?=
 =?utf-8?B?SmVjWjJqUEN6a3BBcjZoSjQ1NHBmVENGck5JaHhmcDlxdmNheEZNdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9c95b52-3cdf-4f7e-1f27-08df5f472e07
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:45:43.0757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fV9UNZi5vFVEyVvhcC8a8fHKaNtb8dAMsKWI7o7P6lmf3Z6/lNq1JDAI4TDWLZjZicGDvVB9fSDaV6zy9qDwRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB9050



On 12/17/26 16:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] soundwire: bus: alert deferral in sdw_handle_slave_alerts()
>    drops alerts
> - [High] soundwire: qcom: alert deferral livelocks IRQ and deadlocks
>    runtime suspend
> - [Medium] soundwire: intel: alert deferral during RPM_RESUMING adds 100
>    ms wake lag
> - [Medium] soundwire: bus: TOCTOU race on -EINVAL in
>    sdw_handle_slave_alerts()
> - [Low] soundwire: bus: sdw_handle_slave_status() notifies ALERT on
>    failed resume
> --
>
> commit 7d10f2eb28e8dc43f71108d4a0c8c85772eafa6c
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()
>
> This commit checks the manager device's runtime PM state with
> pm_runtime_get_if_active() before resuming a peripheral in
> sdw_handle_slave_alerts(), deferring with -EAGAIN if the manager is not
> RPM_ACTIVE and moving sdw_modify_slave_status() after the slave resume.
>
>> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
>> index 15c66effbf4f4..2f7be5e286c22 100644
>> --- a/drivers/soundwire/bus.c
>> +++ b/drivers/soundwire/bus.c
>> @@ -1667,15 +1667,46 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>>   	u8 buf, buf2[2];
>>   	bool parity_check;
>>   	bool parity_quirk;
>> +	bool have_pm_ref = false;
>> +	bool have_mgr_ref = false;
>> +	struct device *mgr_dev = slave->bus->dev->parent;
>>   
>> -	sdw_modify_slave_status(slave, SDW_SLAVE_ALERT);
>> +	ret = pm_runtime_get_if_active(mgr_dev);
>> +	if (ret == 0) {
>> +		/*
>> +		 * Manager is not RPM_ACTIVE. If it is RPM_SUSPENDING, its
>> +		 * runtime_suspend() may be blocked in cancel_work_sync() waiting
>> +		 * for this work, while this work would block in
>> +		 * pm_runtime_resume_and_get() waiting for the suspend to finish.
>> +		 * The state can also change after the check, so defer for every
>> +		 * non-active state and request an async resume so the alert is
>> +		 * re-serviced once the manager is active.
>> +		 */
>> +		pm_request_resume(mgr_dev);
>> +		dev_warn_ratelimited(&slave->dev,
>> +				     "Alert deferred: manager not RPM_ACTIVE\n");
>> +		return -EAGAIN;
>> +	}
> [Severity: High]
> As reported by Pierre-Louis Bossart on v2 [1], can returning -EAGAIN here
> without clearing SDW_SCP_INT1 permanently drop peripheral alerts?
>
> pm_runtime_get_if_active(mgr_dev) returns 0 in RPM_RESUMING as well as
> RPM_SUSPENDING, where pm_request_resume() is a no-op returning -EINPROGRESS.
> Because sdw_handle_slave_status() swallows -EAGAIN, manager drivers never
> learn the alert was deferred and cannot reschedule it.
Marked as False Positive.

The -EAGAIN path returns before reading SDW_SCP_INT1 so the
peripheral's interrupt registers are never cleared. The deferred
alert is re-serviced on resume by the manager driver.
> On Qualcomm, swrm_runtime_resume() calls sdw_handle_slave_status() in
> RPM_RESUMING, deterministically dropping alerts.
This is Qualcomm-specific.
QCOM maintainers are better placed to address this.
>   On AMD,
> amd_sdw_irq_thread() clears state-change latches before amd_sdw_work runs
> and amd_resume_runtime() never re-polls, leaving future alerts suppressed.
Marked as False Positive.

The -EAGAIN path returns before reading SDW_SCP_INT1 so the
peripheral's interrupt registers are never cleared. The deferred
alert is re-serviced on resume by the manager driver.

For AMD in CLK_STOP_MODE, amd_sdw_clock_stop_exit() restores
the bus clock. Once the clock is active, the hardware interrupt
path re-triggers amd_sdw_irq_thread() for any peripheral with
a pending alert. For POWER_OFF_MODE, full re-enumeration on
resume covers all peripheral status. No explicit re-poll in
amd_resume_runtime() is required for either mode.
>
> On Intel/Cadence, if intel_suspend_runtime() fails after a deferral during
> RPM_SUSPENDING, rpm_suspend() clears deferred_resume and skips
> intel_resume_runtime(), stranding the cleared transition-triggered status.
This is an Intel/Cadence-specific concern covering the failed
suspend edge case. Intel maintainers are better placed to address
the deferred_resume behaviour on a failed intel_suspend_runtime().
>
> [Severity: High]
> Will deferring without clearing SDW_SCP_INT1 livelock
> qcom_swrm_irq_handler() and deadlock swrm_runtime_suspend() on Qualcomm?
This is a Qualcomm-specific concern arising from
qcom_swrm_irq_handler() looping on intr_sts_masked in a SCHED_FIFO
threaded IRQ context. The described livelock and deadlock scenarios
do not apply to AMD. QCOM maintainers are better placed to
address this.
>
> When ctrl->clock_stop_not_supported is true, swrm_runtime_suspend() skips
> clock stop so PING frames keep running, then blocks in disable_irq().
> Meanwhile qcom_swrm_irq_handler() (a SCHED_FIFO threaded IRQ) loops while
> intr_sts_masked is non-zero:
>
> CPU0 (pm_wq)                      CPU1 (irq thread)
> swrm_runtime_suspend()
>    // ctrl->dev is RPM_SUSPENDING
>                                    qcom_swrm_irq_handler()
>                                      sdw_handle_slave_status()
>                                        sdw_handle_slave_alerts()
>                                          pm_runtime_get_if_active() == 0
>                                          return -EAGAIN  // INT1 not cleared
>    disable_irq(ctrl->irq)            write SWRM_REG_INTERRUPT_CLEAR
>      // waits for irq thread         read SWRM_REG_INTERRUPT_STATUS
>                                        // SLAVE_PEND_IRQ still set
>                                      loop forever  <-- livelock / deadlock
>
> Similarly, swrm_runtime_resume() calls enable_irq(ctrl->irq) while
> ctrl->dev is still RPM_RESUMING; because sdw_handle_slave_alerts() no
> longer sleeps on mgr_dev->power.wait_queue, the SCHED_FIFO IRQ thread can
> busy-spin and starve swrm_runtime_resume() from reaching RPM_ACTIVE.
>
> [Severity: Medium]
> Does deferring during RPM_RESUMING add a 100 ms wake-to-alert latency
> regression on Intel platforms?
This is an Intel/Cadence-specific concern tied to attach_dwork
and sdw_cdns_check_self_clearing_bits(). Intel maintainers are
better placed to address the latency impact on Intel platforms.
>
> intel_resume_runtime() -> intel_start_bus_after_clock_stop() enables
> Cadence interrupts and sleeps 1-1.5 ms in sdw_cdns_check_self_clearing_bits()
> while mgr_dev is still RPM_RESUMING.  Wake alerts in that window now defer
> and stall until attach_dwork polls 100 ms later, logging a spurious warning.
>
>> +	if (ret > 0)
>> +		have_mgr_ref = true;
>> +	/*
>> +	 * ret < 0 (-EINVAL): PM is disabled (CONFIG_PM=n or disable_depth > 0).
>> +	 * Proceed without a manager reference.
>> +	 */
> [Severity: Medium]
> Does falling through without a manager reference on -EINVAL leave a TOCTOU
> window that still allows the circular deadlock?
Acknowledged for the comment inaccuracy. When CONFIG_PM=n the
stub returns 1, not -EINVAL. Only pm_runtime_disable()
(disable_depth > 0) causes -EINVAL. Will update the comment to:
   /*
    * ret < 0 (-EINVAL): PM is disabled (disable_depth > 0).
    * Proceed without a manager reference.
    */

The TOCTOU scenario (bus started before pm_runtime_enable()) is
specific to Intel and QCOM driver patterns. Intel and QCOM
maintainers are better placed to address this for their
respective platforms.
>
> When disable_depth > 0 is transient (for example, intel_resume() starts the
> bus and enables interrupts before pm_runtime_enable(), and qcom_swrm_probe()
> does the same), mgr_dev can be re-enabled and enter RPM_SUSPENDING before
> sdw_handle_slave_alerts() reaches pm_runtime_resume_and_get(&slave->dev):
>
> CPU0                              CPU1 (alert work)
> intel_resume()
>    sdw_intel_start_bus()
>                                    sdw_handle_slave_alerts()
>                                      pm_runtime_get_if_active() == -EINVAL
>                                      // have_mgr_ref = false
>    pm_runtime_enable(dev)
> ...
> intel_suspend_runtime()
>    // mgr_dev is RPM_SUSPENDING
>    cancel_work_sync(&cdns->work)
>                                      pm_runtime_resume_and_get(&slave->dev)
>                                        rpm_resume(mgr_dev)  <-- deadlock
>
> Also, the comment above is inaccurate for CONFIG_PM=n: the stub
> pm_runtime_get_if_active() in include/linux/pm_runtime.h returns 1, not
> -EINVAL.
>
> [ ... ]
>
>> @@ -1979,6 +2015,10 @@ int sdw_handle_slave_status(struct sdw_bus *bus,
>>   				continue;
>>   
>>   			ret = sdw_handle_slave_alerts(slave);
>> +			if (ret == -EAGAIN) {
>> +				ret = 0;
>> +				continue;
>> +			}
>>   			if (ret < 0)
>>   				dev_err(&slave->dev,
>>   					"Slave %d alert handling failed: %d\n",
> [Severity: Low]
> Should this also skip sdw_update_slave_status() when
> sdw_handle_slave_alerts() fails with an error other than -EAGAIN?
Marked as False Positive.

Based on our analysis: in the original code
sdw_modify_slave_status(SDW_SLAVE_ALERT) was called
unconditionally before pm_runtime_get_sync(). A failed
pm_runtime_get_sync() left slave->status already set to
SDW_SLAVE_ALERT, and sdw_update_slave_status() was still called
with SDW_SLAVE_ALERT. In the new code, when slave resume fails
the goto mgr_put path skips sdw_modify_slave_status(), leaving
slave->status unchanged. sdw_update_slave_status() is then called
with the bus PING status (SDW_SLAVE_ALERT) and updates
slave->status at that point. The driver receives the same
SDW_SLAVE_ALERT notification in both cases. No regression is
introduced.
>
> Now that sdw_modify_slave_status(slave, SDW_SLAVE_ALERT) runs after
> pm_runtime_resume_and_get(&slave->dev), a failed slave resume leaves
> slave->status unchanged, yet sdw_handle_slave_status() still breaks out of
> the switch and notifies the driver with SDW_SLAVE_ALERT.
>
> [1] https://lore.kernel.org/r/3cdb895d-bb14-4925-92b8-0f267eb124cf@linux.dev
>

