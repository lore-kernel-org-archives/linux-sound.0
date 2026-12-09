Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834214;
	b=VqfiMtFzMKynrUYuv7JuKkMQPpKF9McLzAkMY+4v1xiU0LVZsrptC1uPTq+j6jvZxs9n
	 6KIUjuxHAd36TBORUpZYTrJzRiz5kH88kNnH3+xJVp6A9SUjU+Byf8HqTAReJG7S8wLYn
	 OFu7rJYzDD9/Ws4GhuNtjhnEVxkud2thqRLpOCava2K5h4eeizS6zkZqG1QJ9ph9LlCok
	 09v7Orczah0ehVfqpnSTx5WGkA379K2gc8Iw8/+paq/ZPxXWyRieZS81Ak9mLY9NwinMR
	 2GJ6Ed0rUCMtfqcZhlYBORK1ZX44OuP3Mi59czodD8inYoBJTIYlLWyIjmtXhliLYBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834214;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=4KqUDBBBnl+dfNNfupXmMClx1XZW/pCEPZOEvbezGBo=;
	b=XCTwdaJ6D3vPUEpg5yvjhY2+vZtVpafIhTBo81MkQbOjkCxT9CcWxEu8jYiknf6BuQHI
	 4yNLjiKYL7E7lMO0hJTS7An7PtGxujITygPi36o9MWgmZ768N5eT35x2yMkd/d2653tF+
	 zlUiiKDX+UHtuAL7subNU/QJhOXY8+fPajFmg/fYV7X8pdmNXH/9FFjeGmmmomy8JiBVW
	 BAOO1Kqi6bu3/OJAF0bEHAE2jM/yYMdZriQXkEywFFsJJ75fq3C/5ZXqenqv7z3a29lrq
	 r0dzOkVl6WjoBjb92jQ+mavcfDoQKyQmq7IhtKgH72gpNQpoW5E3rmtPyksvtOH6YuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlNC7LfQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654E3606A31D;
	Wed,  9 Dec 2026 16:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YlNC7LfQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796834214; x=1828370214;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=4KqUDBBBnl+dfNNfupXmMClx1XZW/pCEPZOEvbezGBo=;
  b=YlNC7LfQ1dzyamEetEba9NRaSv6oW4ordCK8qcGeVS73hPHEAA4DBYaU
   2Re5r/CDiNh0BWwUAVhPRwDYYaNcaN4bKvTLJuJWrdiucFm4DD1GDjTCB
   GRkWN7FdydOVEcG/+qsIlhnz2raD63kyBYxqQ7tN+HckzlmAQ80PJpRka
   OvgQezQwbbjQ+STNu49qqZL/DMPUqbQoCuES7aY7xsQnvOxIonTLJdvyg
   5XbaBPfvgxWFDNWkeX/a6Q8IFeqhFgJVLB2Dth7aQ3VvRNSZYxlZGw9BF
   SBPP/5IuM5SzY6TySAGqbbgr2jnSEB8cqAfNhdBBuFyw7GuOduGRF+Xtu
   A==;
X-CSE-ConnectionGUID: wgcao/htRhKH+UDnDbsrCw==
X-CSE-MsgGUID: Yg4+gYCoSLebO+aW6fKcsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5715567"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5715567"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:36:53 -0800
X-CSE-ConnectionGUID: 4zIuhEJDRdm8u3RwkQs1MQ==
X-CSE-MsgGUID: KsNlbQ/KSASjEwnE8YKceg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15532130"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:36:54 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:36:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 08:36:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.58) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:36:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rT0ixDyGvOdRlX4njVj3buHPY87AlAHifuoTHTXc3nEWBGqo+nEAnC2yHodO9m1CZGVMtCu73jTRNcnOMZ8b/E7E7SFinm+EUCxoWDDMT72aPs4tPtpSnwzeXFfavgWBgr1XTEMDnDt15LMmioQsP34tEB42B7LGI0AbhNaVLxnkTXunomVKK6i0IrtReG0g83Zukp9fW2HxuUGEyK0sf3zCN167DlAO4uWatFIZlXOR9kQL57u522YqcANDSNS107lhDdSv4b8UC0eHWqjCLcpjdAC6GVq3/Vp7Mhj8BH99Q1PYumIF+JCU9tQr8gVEHowh/NAC6GBW3yskoBBiTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4KqUDBBBnl+dfNNfupXmMClx1XZW/pCEPZOEvbezGBo=;
 b=Lpb1kkrgSvPKSDTtUYTNIuI6ZSOvzGfkaTHnPaXQxGjqy6GpsTR4NoxwvSVQzEYnZY6LSdpWTTCvB2UB9Jr8eXTeFLXJICrT6SoLZ3MBgGSS6DGtoOMrEtpbtZIP/s/H651C9QT1/GK02EJOQtBICFP9pa2av0lW4pq8l+UflUT4vU1HVcuJWV51EGspEUkPsFskIeXmU9BNGWJyOsTv8H72uT9y8rKZXOstBc+jNwW1HBvD6sbo6aFpPRB0m/OR4cMRBSi4KiqBqCBltq1IlcRM7xTamFr9mzUjniSMi8TlL8MScQYfJjQUYw1Q4scd5HEzRL9luNL2dkTR0gHgmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by DS3PR11MB9819.namprd11.prod.outlook.com (2603:10b6:8:364::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 16:36:49 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 16:36:49 +0000
Message-ID: <436e3f48-233c-4b41-bb59-3b65958f0aa7@intel.com>
Date: Wed, 9 Dec 2026 17:36:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] ASoC: rt5651: Don't disable the IRQ twice when
 disabling jack detection
To: <shyckless@gmail.com>
CC: <liam.r.girdwood@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
	<hansg@kernel.org>, <linux-kernel@vger.kernel.org>, <tiwai@suse.com>,
	<pierre-louis.bossart@linux.dev>, <kai.vehmanen@linux.intel.com>,
	<linux-sound@vger.kernel.org>, <oder_chiou@realtek.com>, <perex@perex.cz>,
	<peter.ujfalusi@linux.intel.com>, <lgirdwood@gmail.com>, <broonie@kernel.org>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
 <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261209-intel-jack-exit-v2-4-cb56a8ceec71@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0050.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34b::11) To PH0PR11MB4952.namprd11.prod.outlook.com
 (2603:10b6:510:40::15)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|DS3PR11MB9819:EE_
X-MS-Office365-Filtering-Correlation-Id: 429206ac-e864-41d8-ce7e-08df56129f25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|4143699003|11063799006|6133799003|22082099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261102123227099003|10067099003|261009221227099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: rNr6fTfnRf3fgrd9SDWGSZ6KoZdb9VP6JhE69/7zOZSegBFU2gc96ORdW2yHEIqmsUPvIIbVddhiKu+N4Vs7YhxMNoFwoKyghE1qEHbBm2Gs6C4bdKBnB8QR8y+nh9J5fiPPnyI+fpkD3xr50ec82Ou+IKo93LAlPQ8TSMEA/BCfLiKk+vRkhQEBJom9KrBfKDwL53TqEEN9TzTgJ6sHgVrK3ExKFiVs5/sE52xIzQLov8HmDVydo9z2UqDhdTVxTyL+WsMzsuzWDnEa5LDTYydpG1xJTV+QwGpmKyfsEuRcYstAOx3Bw1Vz8xsTQyqBGHtu7oc4QYrRfnpQcYt7eAeT7Sxwz2b6pgdYA9BRpkI942AzyxvDZN0YbSDm+nsCIRRi32g/gRFv9bjRVCeu3VUUC561qqoFtjQwTBPXv+HnIA1wBd9rziKTCXco9lzvkVe/6R2b2tSMRth2oUbSDxPC/ALLo1+ihzMn9dNd5v6mR/0UZkNyptf9ZxFGwvZt7Wf9yi8s1HoxcfsCt7aBs/kxmXXPoROpLgkD+MaMrvvvNDNCbwtZ1AtbnBYcEgrnXl0p1QeJQ1Grj3zh4f8XsipSf9BAKKnpO52bephFWOFwjNo6tTqonI5SI5tlVjCLWknq3FDmYHaXCHwsnzlQQBupGSlYa7jOhATVt8K9bNA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003)(261009221227099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Uk55U1p0STJJY2Y3dUZJaGlpTkdRdWFtRGsrTFNXMWk3QjdCTGM3Vlp1TXNQ?=
 =?utf-8?B?b3A3bzdpVjJ3dHhoN2dURlRKZHIzcWdJTVdzUkh2VFVRTTY0VzU2Uk5EM0JH?=
 =?utf-8?B?djRKb2tWVXBxVFZ5NEpJaGhEUGV2aDg5aHJiTjIzL3l5bmhCSmpmbk94K2g4?=
 =?utf-8?B?ZXRPT1V5Z2h4bTAzeExoeFhwdTVkV0tHRVkvN0VWS3V3dTFwNXNNRks2eG1n?=
 =?utf-8?B?UzhIclZ3Rk1XeG1iVkh1WEZaR1ZPZFpnN0NpV3poQTdXTFliY3BrNldaWWJi?=
 =?utf-8?B?dnFxK0VTaWpBZ3ZNZFl2YTJubFFuVExZcUpsa2xsR0tlY21aallQY0lDMUM0?=
 =?utf-8?B?ajJFZDE2US9vbXhROC9wK2cyb3RWNTAzMCtQSUNMRmhTZ2VYUEJOdTZ1cy94?=
 =?utf-8?B?akNCMHJxd1VMTFp4QUZHNVR5RFNiaVF0YjRhanVZaHd2M3ZsQ3FRNUV1bTNm?=
 =?utf-8?B?TjFjaFFBTnp2bEVZUVg0MGFwc2J4MWJvTnp0UjBKbGYyN1FsR0FtTVFVUE1h?=
 =?utf-8?B?L3VTd1dTSFl5Nk10Y04zTEx6YVFTRmk2V1RtS3RlN3pTNjJuMWU5V3RNeEF6?=
 =?utf-8?B?WXBnWGV2UnRoZ2xZQ2lUVk54TXdKWi9vanVFR2haNTUvOU5qZVhRMmg3bHZO?=
 =?utf-8?B?eTBjWGtabmlJU21DMzJyUldNdkszR01UZmY2ejJGRnJTamZiYVc3czdQNFV1?=
 =?utf-8?B?Q2pORjRpdG1DODJVa001a2k1TzJjWEVsS2hzNEtDdnBBMlFMcG95NW5WRDRF?=
 =?utf-8?B?UzdaeWQyUVM0Q2FOTDUvWWJNTTdtVjZJK0d4cWgxZEZQYXNWejNmMDBSNGpa?=
 =?utf-8?B?dGJUSHFFdXN4RURjS2tNVDNGSXJERnNtdzVYcmRnb1hYRUJSbU9qUzdER0ZO?=
 =?utf-8?B?cUt3ZmdrWWVXTndYeXNnaytVb3Z3U3JYVDc1d2ZRandDN2ZManBhalNpY001?=
 =?utf-8?B?RjBRd3N3cWZ5RTNVTUVJOEF1ZnBCbzBiMnFnMnJlcWc2dzhEN3NnK3p1K1RT?=
 =?utf-8?B?QXRoNG40VmRJN0p5TUtMc3ZSK2NoUVA3VTIwM1JvcFUvVzBwN1hMT1E0TGpY?=
 =?utf-8?B?QUVLdW42V0RpdEV3S1hNSDJNbzc0SW8rc04zVEUzQ3FkY1Voc1RBREt0Rnlz?=
 =?utf-8?B?enVuYysySmN6RTlTNEtwTEtINExqelAxRTJlMXVOay94RFkrWGUrVTUrTk9L?=
 =?utf-8?B?bWd1VHVxVHFDUmVhVEdUT0tHWnFINmN6MWtIVzN1WmNDd3hSK2hiNmpSMDhJ?=
 =?utf-8?B?dlI1Kytua0lqNHhhSjZEcnk5SlkvWDhWd01YN1JvRGwzcmV5WGFNa1NoLzF6?=
 =?utf-8?B?SHZvaXVvSjl6N0RvMUlMWjdDcFFIVzBhQlJpeHZFWnhWL0N6TUd6OHFsUUtW?=
 =?utf-8?B?SlU4ekRNZ2hGdHBwbGkvcytLRVp4ODZXRFR0NFAvSmVhS0x6WHZBcHBsdk1v?=
 =?utf-8?B?TjF6bS96RnJ4Zy9YVDVJcVBNOEM5Vk5yQmJMK2xFdm1NbHluQmJIYTA0cC83?=
 =?utf-8?B?eS9Ddzd6TTZ4a0ZDSEp0NHVpVWVlUGdoclRldUZ2WXhhUytXMXkycEZpbndN?=
 =?utf-8?B?bUFiZlFmczh6WjdoWUgwaG4zR04yQm5MMTIrci9GYks4dkplQ2JJL2FxSmd6?=
 =?utf-8?B?UVdCZG05N082RmZlNEQyUVE1aVNVM21oek1TSUs4aFArM2xGbnpJL2Y4S2Q4?=
 =?utf-8?B?MnNPSk42Y0JndFVsQ0JWRFdKOExBclJVdzh2RDhRZlB0NmRpU2FoT0NyWm9F?=
 =?utf-8?B?VkNZSnJIMzFsRnM4TVR0SHZzMk9paEdIVWxkWk5vL3N3UU96VlppRTVGMFVh?=
 =?utf-8?B?TjZWVDkzMlRjcmU2cWJlMEFHUlo2NHJUd0MxZ2hjanpTNWtISm1qSTNjeWtT?=
 =?utf-8?B?MkMvejNnOWo4WUVZLzVEekVEQWFhSE1iQUY1SFkyRVc3UFJGU2lpZHdtMUFF?=
 =?utf-8?B?TkNZVkkwS0xMVXZqTzBCRjk5a1A3U0RuWlFZTTB3ekFxbGlDeWVROTI2d1Uy?=
 =?utf-8?B?T3hLRFdrMmFrTEdCMmY1U2hvcXZLRlVPQ05YOWpsNGZnZWNpQWJSbi9od0d5?=
 =?utf-8?B?aU1LMjE4ci9BeFhFdG9SdHJOOW5Lakc0RTNvTHFXczJibzRRdzBUTFRMTzJu?=
 =?utf-8?B?M0JjYTBTeU81RXNRRlJ6emJXRVZ0VFZaQlQrQ3ZHR24zdWZFQ0swMVdta0U5?=
 =?utf-8?B?MXc4MTlwTDhiZHJFT2dRUFdEMzVxK2V5TzhpcUxlNTVON1Zvbk5JR0JKWTZu?=
 =?utf-8?B?cXF3OHppUENMT0o3WmpIZlFkZVhPR2ZzT0JKTmltWTh5amFrcEVZUzdVTi9k?=
 =?utf-8?B?anl0Mjd1LzRQeEcyN0l2Y1B5WGUyaTdxVVJxZ0dyaHp3YTczOEE3Zz09?=
X-Exchange-RoutingPolicyChecked: iuodyEPxXK3U8gfF6mB4SwK8QdlqSeTlDFcDIOHIHG5DfrSMnxMyRJZ4L8m089NDAEXW3uhIAIe3+5AvWN5BdERvEJmOywy8uAJzbrSPQoxUEUpDLwp7awNVAzSx8LJF7uY1fDa3rSpu9x7hmkg1spvtahf/AwQzAtJwvx8KAiQmeTPvEIAF+/ko5sTik/N7EYWXTtDssTZn2wBa51VCrTQGIBcmTsF9GuDGQQxqJCSh9IqpIuNafDINaayQkNHjsmmvHR0lpdhYV/aJGHudOJLS72V6A+u4KED8eDKu+kT6bB4O7ndx9Zf65tcJNuocQ83NqBJzByd8guOCDJKGuw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 429206ac-e864-41d8-ce7e-08df56129f25
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:36:49.2363
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Tf9r3iQGwQAvRfO9fx9NBXR2fZ4H1lZ08WwblneJEYkZnq5hDbZ338hFb4sARPhRisTJ3bGne9TnKWdcDAtN8Ew+61/My/85lRg59y6+Fo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9819
X-OriginatorOrg: intel.com

On 12/9/2026 1:39 PM, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> The rt5651 IRQ is requested with IRQF_NO_AUTOEN and is enabled only by
> rt5651_enable_jack_detect(), once a jack-detect source has been set up.
> rt5651_disable_jack_detect() calls disable_irq() unconditionally, so a
> set_jack(NULL) while jack detection is already off leaves the IRQ with
> an extra disable depth. The next enable_irq() then doesn't enable it and
> jack detection stays dead until the driver is reloaded.
> 
> This happens with bytcr_rt5651 when the card is unbound after a system
> suspend, before the deferred resume work has re-enabled jack detection:
> the suspend_pre callback has already called set_jack(NULL), and the
> exit callback added by the next patch calls it again.
> 
> rt5651->hp_jack is only set when the IRQ gets enabled, so return early
> if it is NULL, like rt5640 and es8316 do.
> 
> Sashiko pointed this out while reviewing the bytcr_rt5651 patch.
> 
> Fixes: 34c906ddacd2 ("ASoC: rt5651: Allow disabling jack-detect by calling set_jack(NULL)")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
