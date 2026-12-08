Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753650;
	b=0butZEx2K4NaWTkflIks/U3fDM9WPaQU6vOVBlRds977+4RuLW4mG3wCTZSOx08n8k9W
	 EbDHqVnlMjqcnNTjhg+Kfs3A6Xfj1K2crG+/GcasHzh4m4D+7spZUwSzGZcx7bduxOFkB
	 79+Y0FYKR6UO71LDQMzNVTktdOFLzLL1jyZA8RDJuMBuulr8yFWbOOMjkO6D5F6GrnyDc
	 1GZccVtKStf9qcdN6irIaurGssveLl1g4SlRbvASJWnQz6QfBOT7lp8ag++M8yqaS55Gt
	 0NeNgJfZ/4Hdaey7JCTTgEdAxvpvbH0w9t/GN3HZjT+zRU4+tEWxgbomQEsH6d9LQvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753650;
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
	bh=n9o5hrCzkrTUQ6wvUNjhUz831mpVyn+f27ww3lGANW8=;
	b=beKMBiPH6W8dARfKG9/2zSJuijhCvQhornJqfa0K3uZOmtKVDOqvqojZ7Xk/9pJi7yU9
	 +HJeIXaSlLWVLHNoqiDovvFs7KQXSx0ungo7fN6Otk/RhmTDPFfclZ2Rj4kJ1VaJIaxOV
	 LyY8XNlje9STd67oT4aqDIKil9XMCHZNZvslUVHx/gOjECLKWl7fPNKKpT1aPSH0SaGFR
	 Aj6eZ/f47UaEe7mTcSyASsB0lsjCWpasP9atXiyxl5QEdKQ5Bh4tbNIexVxd1+2Y7dMfC
	 ddaUwrAAheV5ap/ZdDFy8EaQ+2SoYEjZfkQav84rZEl+FXWJD65rv7cWAcHnoTl1+ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c81ipc0G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D1B606A335;
	Tue,  8 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D1B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c81ipc0G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796753650; x=1828289650;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=n9o5hrCzkrTUQ6wvUNjhUz831mpVyn+f27ww3lGANW8=;
  b=c81ipc0GCPIFOBtTjd66WeL7P1qnwh0pv/clBldTySF/yKdeoqPlB5wz
   L3+M1F/iOHLuJVUdwKVNBT0wOQOmKufc1F6Sj8+fy+19sj11BZgaYTlXh
   ibJGBQAsjYwaP4BPXeriZnFfh5tq07ussJ2toC/H0kmpREvRBBfoZ7uT4
   788sA5KPK+sBXKI0QSGLhRxaKXXt3e6WEPpB+OKxLgntgJQDcYH+H7uwI
   AogZ9IJ7NAcOK6ClsSFPaNoY7PGoHgUFgnPrNJ0KCgv/A1/6MN1NjCwIl
   P8/gHzyOnfIkv45TZL555Olo6LBbpJmGpgn396DIrsH96EAmfyTAbnM5O
   w==;
X-CSE-ConnectionGUID: WWE1chxvSIWtEw4PhfJ7Og==
X-CSE-MsgGUID: qTXinTm5Tbm1I7izrCRG7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5575595"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5575595"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:14:09 -0800
X-CSE-ConnectionGUID: Kux1bFl3Th+MqZQJaGHimA==
X-CSE-MsgGUID: KRYzhKPTR6ehBYhcPnLQ8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15650566"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 10:14:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:14:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 10:14:08 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:14:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=awVYW6VTWUEgCCwWxNJRX/k15I9SFtjvHFS2BvAg0ZqW1w282cHFqWsdDp0Op/Hhzp4v3tjYe0Qz40KMOjQa9AjGM381Hcc5I2jjm0Lp4tneUuCqEiP7PWx9o9im6InOe1oazJlYw+ShvpLHtZNGYQy7/tuw0KlEzd81rde/bN4KeSPvgPmGOQsDArcCKVdEcvbVwSmFoGrjxTRXLr0oKNYn/AHXsnFLwD3CfacDylWD5QQBsWywnV/5hEUnVWC79YXWtClBxsdE8VRSkGSJ6ExuCuHWgNtTcIx8wGamDi+vsUJXk77YzIWoW4z6CEFwmYmg3rJNztqaK6HgzePY4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n9o5hrCzkrTUQ6wvUNjhUz831mpVyn+f27ww3lGANW8=;
 b=bAlugqVEF+Ykrju11qnG+JSZyjwFbI/u9oCO4p/F5WccZ+vt/5Lq7l0QJc3l9bck4qEKaECSHxldsXuIb5eSIz9Ky5ZFWuXMFLwLQvnQlx39pxJ9nKilhTFk678FozI6h6Mvt0NQe4pknJHGFJKHIu9XytYt9yQ2XZe37vCXs12cEvyg/ynf+s58/ykYmZ28dWufFzU+PB84/rYdm2toI7NLULginTWpR4x1HIIuOlw0l0bzMyW4fitAXyuGlehZuk9mmiPKK0VychlcNHvBLVZ0G5IauS9A5H42v8CHclS2mxJWxiCjRfUV/ZiNMwbatVcdN9sKbXP6xXoY5a5uwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by SN7PR11MB6799.namprd11.prod.outlook.com (2603:10b6:806:261::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 18:14:05 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:14:05 +0000
Message-ID: <6b8e4dec-3306-4f30-a317-79996f32fa1e@intel.com>
Date: Tue, 8 Dec 2026 19:13:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] ASoC: Intel: Disable jack detection on exit in
 BYT/CHT boards
To: Wong Steve <shyckless@gmail.com>
CC: <hansg@kernel.org>, <liam.r.girdwood@linux.intel.com>,
	<peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
	<kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<perex@perex.cz>, <tiwai@suse.com>, <linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <broonie@kernel.org>, <lgirdwood@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
Content-Language: en-US
From: Cezary Rojewski <cezary.rojewski@intel.com>
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0038.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34d::17) To PH0PR11MB4952.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|SN7PR11MB6799:EE_
X-MS-Office365-Filtering-Correlation-Id: 446f0ca6-6ddf-40b0-66fd-08df55570b6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: dIxc04Vx+98ZMpTodjLHsK9CMEQUjDTskzHSL9iiPCyilY3ADnqY++oK52FMwuxMISzeFS58mfENcHIhXAF+BRzY+X46zAhtv34D2+eIU4pUlK1xBl+GD7wZGakoSOE+A+mWoCTIZeZmrdW9wH2kxpbqniFGZ+GVtKmsp8M8BK0QscfbrMJ3jId7jYzZoo4W/otWuVslrNyEf1lmUhsJsxTg8PgsusOfHZwWRT3h79ctto3p1VCpXSRPvoxIqlAbt2qkLc/OwI8VWliD/YXDL0aZAxqHPKDxluaUnwHIcbAmcwpaisQgNtcSx0zf2LZF4IR3y9x8pkgTxutkofOEF6Vxt1PNICZHfk2V+mF6qQPrLkfmmiAubnaVXfChgOVr83dzfQ1a6HEbAVkMv2Mq7aEN+42//G6TuKTSkPZSyXjlivErvGTV7wAgTCc0rtxV6ifL4EMlNWPlehgL23O8MnCmaMqs8IrPeQp+SJIPD/2UR5p0e/sG2qGERX9cq5VoKAyP1W8bo+w78Az5BIQxOK9A0kzY/zP/5p84B26baQ0Y0d0sHohOd+t489hnOQjavFlPS+EvqHqaMg3+2v1pDH3Ig5FtchAdXwLOG5uWAVsMMd4VcI36sfLTQ9HB8Fu3
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bmpnaFZTdE5ucUNSUVZxTlhTSVg4ZUdhSlg4STNHczVqT2ZEelRRcUNDVVRh?=
 =?utf-8?B?YlhONi9UV09MaU1Xb05hZldXOEJxTFFxb0YrUzJjTmJTUDFmWXBweWJKTkg3?=
 =?utf-8?B?MUd0bE1ST1grSFovaVdNYWhFenQ2U0hEczBmVTBrTkhwSEhBZWxSMzBET0d1?=
 =?utf-8?B?bnhETVFaR3pmY0cvc01CTS9EVW9vZ0lna29IWHozWmFaeDk2ckREbXo0QjR2?=
 =?utf-8?B?NnlMSzZyUXdtM1M3VllKY2R3cy9YV00vMngvdFhkTFFNVGlxNllvU0FWK3B2?=
 =?utf-8?B?K3A4VnNRaWNLWWRJZ2tBTTZCa3ZHS01rM0lQeDRwbllGeE5Yb3RaMTE5TFlJ?=
 =?utf-8?B?Y3RvZXAwUEN4UnF2YVVHYmxhTHExaGZlVkptdmxlS25uRXhDdS9xKzFQWkVG?=
 =?utf-8?B?UWppTklqRDRyeDYvVmhlWFhKajhIRVRaWGVlRzVWekVid250N2xJblhmenpn?=
 =?utf-8?B?TUExQUNBZU5vVVJoL2xEWlZubEEyVWczUmpIcUhuVW8yZTlWNmxRTEJ6T3Er?=
 =?utf-8?B?N1d6aFB5WnlubFcrdklLRDRESmgyakEzTDRQR1FCamIwSlU3RkxyU0x6U2cx?=
 =?utf-8?B?MlNLdlAyUnJGZC9DbEVQMFQ2eUFaTis5Y2N5bFhmdGZGSlFiaytlMmJidEZl?=
 =?utf-8?B?T1NwVzFFZ2N4SVlDckNCLzZTNi93eWdNOG1adGo3TnlNYmNUVjNsQ0M1R1gw?=
 =?utf-8?B?cnFZWWxjN3Zhb3ZDY1gybzcrTzVOZVNBMjJaUkZ3NmVOaXIxUlFIc2NMWnVl?=
 =?utf-8?B?M0lBd01zQTkvb2dFWVhpSkxVWEVsRVV1a2RnQTdvclNKU3ZnVUh5Z1BUMTh3?=
 =?utf-8?B?cVlITHRmNENzR1hCZDdtT2hPOTBRakU2cHZEMTFRd0dqeXZBMFEzQm1RNVRr?=
 =?utf-8?B?bG9yY1diSWJidnBsYVVvSGVYRWlhWDFGYWpXc3RVU1JPT2tzc2dkWWQ2VTFD?=
 =?utf-8?B?Uys3SHUrZmNBUy9rRkhuQzdmYndwSEZtb3ZDdU85UUNTWjBmZWFVRjJPbWoy?=
 =?utf-8?B?b1BXMkgzVjVXQUhkaVM5R3NTVHBUSkpvQzNhYjBDUGZOOEs4cXpOdGMwekZj?=
 =?utf-8?B?OE82c1g1V2RPR2hScFZJNHBEcGFpYzN3Z1MxeTdCZ2FFa0gyVm5Nb3ZtVzJK?=
 =?utf-8?B?VVZYRGRXNUtZWVo2VmEzNyt6OTh2dlBvM1lIcjA4MDlDNHNBdHEzMGFpc1Z1?=
 =?utf-8?B?K0k5eVRxcGZvNnpkOWFuRC9wL2NQTTJLR0pWZzRlcUEwWUhzbk8rODlQVFRP?=
 =?utf-8?B?ck00cEpJeGdvdkpGWjcxbGpYa1BpTmRqZlJzMGQ0QnlkdkRONEpBeHJweUpJ?=
 =?utf-8?B?eTA2ZkdCV1VjOUZYVmFPMS9nSDNtMnNmV3o1OGtTYlBpMWdhUlVsNU9PdkVh?=
 =?utf-8?B?ZS84QWpTaWl6dUpiZHE5MFRjMGVqekdKY3R3NFVtUEhSdy92UHk2b25ISFhv?=
 =?utf-8?B?cEVkTytxQWhhNWxBWlNHaERONnR2K3QzMVp1VWhpemM5bkRtWHhCbmpUWXNp?=
 =?utf-8?B?MVIyM04wRTBLcll1SE5Jdk4veHlJbkExLzZCS2RiSXNSNlZtMm5xcHEyaEIr?=
 =?utf-8?B?bUU3SFdUVjViSjhtcExxTCtkRkV4OURBQ1V0Q3hBY0I3UVNTclhaTkNrNVd0?=
 =?utf-8?B?NWVaRUsxenVuTWs3K0NEZkNZOEZjMjRPalpjaldJck03SXptU3pRQ09rOTBl?=
 =?utf-8?B?ME40YWNKZTJhdThMekJmWkdMOHhHeEltakYxRFg0RHVJQW9PbDYyMGxYbmdM?=
 =?utf-8?B?UlI0bWVkSWtia2JkMi8rZ1VpaTY2OFV0YVNBazllbEZtczR6dG5aZ1UvV0F5?=
 =?utf-8?B?cTdpaXlkNFE4K2tvZHFIQXVyOFI2WGRuSkpuai9mRUFnRmg0bUg2eFRMWW9T?=
 =?utf-8?B?Qy92RG5BUTBEbzBLN3E0cERBODhmYm1iMEIwUmhXaEh3SlBCWFlWTTBybFVu?=
 =?utf-8?B?QVFUYW1xSFZaVHhxeU4vVWhobTVaWkN3VXI0U3FzdU0zSnJJRWUvRUtXb0Ir?=
 =?utf-8?B?L3JuVVJzMm14NmR0aHllKzdtYXRxNWw1SlExNmdHemQzaHp1eVFMR2V5M2s3?=
 =?utf-8?B?LzVzWllrSmx0VGNXeDBCNWVaTDJzUEQxRGkxM0hvSjhnWUNIQXVkWklXZ3Q3?=
 =?utf-8?B?NG9zeTE4enlMVHEybW1JTnpSa3FTa3RodXRDa0NvaGR3UU0xWHRScDF2bVlr?=
 =?utf-8?B?cVM2a2svakVFTWxnSG1aQk5XTENtODVmVXBFZTZ5K3hSVTYrWEx0bFMraUk2?=
 =?utf-8?B?SXFJckFPVE1hWmt0U1Q1N1FSdzNKTzBVVVo1U3VuWkdBT3FCOWhYSXl6OFlr?=
 =?utf-8?B?ZGw4bkM5UFlMYUhGc2tXT0htVUs5SEVNM2NGU2lkRGhIbW1va0haZz09?=
X-Exchange-RoutingPolicyChecked: VkiDLTfaMXH7ZnbMIVnondhDec0IUicgfliGo/zW+bPy0Eh8t4dIrHL6R72SXk8SLNovvpUaq4qfXc/BfZM2a4PnJAuT1sq9z34KMva91LFWn1ZO014oWjDfbgikmUIzVK7PZfTps4lG/xDTF/YFKzdNTDk1iYxKeDbnlRl0w+NLG3DF2oilyO1O756jxLIUY/MUX9Vj03h8//kAkjBcUVw7KYUtf8ZGH9goYiF4lL2ZV9+PQONXYMrCU4NcIfaKh8hYRFLo6iJMXwTc//V4SnKrupVuv2TxcQXPXSQ7JW1dv/rmRT/brLBiwaZjsIoty/qmHZ6vvolhPx5EBTuK7g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 446f0ca6-6ddf-40b0-66fd-08df55570b6e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:14:05.4565
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IWJHhEOTmhKDLH+29oWpu6y0Op6FQup9gCgUFk+jJA7V+BVfBItK40jhRiohFeKoayWyFw/u1Fwwc5UbnlqOZLbI182lznAqLqmH3jmvmd8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6799
X-OriginatorOrg: intel.com

On 12/8/2026 12:17 PM, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> These machine drivers enable jack detection with
> snd_soc_component_set_jack() in their dai_link init callback, but never
> clear the jack on teardown. bytcht_es8316, bytcr_rt5640 and
> bytcr_rt5651 only clear it on suspend. The ASoC core did this for them
> until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
> snd_soc_component_set_jack call"). Since then the codec can keep
> reporting jack events to a jack that was freed with the card.
> 
> Add the missing set_jack(NULL) calls to the exit callbacks, as the avs
> board drivers already do. Hans found the first three while reviewing the
> same fix for bytcr_wm5102:
> https://lore.kernel.org/all/04a48b59-07e3-41e5-8070-71b5e3f12acb@kernel.org/
> bytcr_rt5651 has the same problem, so 4/4 fixes it too.
> 
> Based on next-20261207. Compile tested on x86_64 (W=1, no new
> warnings). I don't have hardware with these codecs.
> 
> Suyuan Wang (4):
>   ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
>   ASoC: Intel: bytcht_es8316: Disable jack detection on exit
>   ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
>   ASoC: Intel: bytcr_rt5651: Disable jack detection on exit
> 
>  sound/soc/intel/boards/bytcht_cx2072x.c |  8 ++++++++
>  sound/soc/intel/boards/bytcht_es8316.c  |  2 ++
>  sound/soc/intel/boards/bytcr_rt5640.c   |  4 ++++
>  sound/soc/intel/boards/bytcr_rt5651.c   | 10 ++++++++++
>  4 files changed, 24 insertions(+)
> 

Looks good, and a number of existing Intel boards are already applying
similar pattern, see sound/soc/intel/avs/boards.

Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>


On the side note, forcing every board to do set_jack(NULL, NULL) on
link->exit() doesn't scale. Some follow up to commit 7db53c21b1c3
("ASoC: core: Remove invalid snd_soc_component_set_jack call") is
certainly in order.


Kind regards,
Czarek
