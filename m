Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564036;
	b=rRUbtQYjh7n7lLKCNJVt3Jg6Kb7z9F93f9QOyUDJRG75qE2lauqZi0CbRIETkpFFtWBK
	 RFvQTfJ689hZj64KkzUgil88brvFSRcA+pNp2QcCbEpDMjrcKaHCw34mQVBwGsNLyIgUC
	 FJ3L1oXuqvqFcD7kHykmAKkKcOaAsJgwkpVN5prKAv4lnEywPXzIAwxIVpOFPxQuC186w
	 Yyn+8M8WtkTaPUbjEXm/awQLt2OfFD7L4W/755BnplnnkYNdfSNAmGL0LLIQZFu4/SXod
	 V4WbgjYUcBX95BZ0GgHYNiKPMv82FOfWKH7rJpFrZuK/hBmpVwfC62e91YQbfcl7DAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564036;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=Mi1DpZPY7T5AyLEaLYyilPG7h474xgTkHMxPKFAD5EE=;
	b=EXgGxgbdz+ZQtDAB59s5rHe6GxBpmAelEkFKct67ASSa0wMnoEx2/8dVEpIHgDycvnCl
	 TwLTt01+6lFSnfIaQJQ4kB6aU6gdCm/tZ16Zae0ZeatEpTeA1DtegrwJmw7K70agVLaZC
	 b+Dx6tAdNYz/BN8M2VD51+gjodznHrloeiAI2KDQ13yw5yvqxn5jqB9KLEh8S8qG8I8Wv
	 SkvOSDNyY9hoIPXx/Wv9pX3cufyVRY7JnBCixCrA/jd9KDMJ1uG9YuWTO8q3I0Ag4Qr9k
	 JxQ8d/CGgY2sM0mw/gpvDJh8lHXU0rKlC7X9SzlgyELd6ZbHJfIHY/39vjKG2hD0FOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWJNDcIx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E50606A31D;
	Fri, 18 Dec 2026 03:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWJNDcIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797564037; x=1829100037;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Mi1DpZPY7T5AyLEaLYyilPG7h474xgTkHMxPKFAD5EE=;
  b=hWJNDcIxwzX0WNw2+9q18zxYSXpUIBibDWlxKO/HO+2YSK1zlr7CoT7n
   CgWRIpCYdMT/gbNmvEfudPTKuNN3BpiNv2FPGhpo1Evz9fRph7vbm065k
   dPQCZH2FoAktUsc1HIlopgacePVTGF+b4dXEA5xiVkDAqQtX0y2ENqesm
   6PKuxKHjHf626hU2niqKRDrC5H2DH+tl+BYq9h0VZFdwyLUCCBmpcLiIT
   BhxlqW/TjGOx+ZvJkhKreG/SDvQnIafqbMgoA4p52/pQ4A5gbXUlmf6px
   C51cJtWUVBcNDZ4v6GBbmKRGRQm0JIJhptTGCkGoLUBNRxRI4qEo8gcL0
   Q==;
X-CSE-ConnectionGUID: kTT5Q32nRXuUTZKitsey0w==
X-CSE-MsgGUID: OrV8OPe6QzSZBPpPpzsfxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6595652"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6595652"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:20:36 -0800
X-CSE-ConnectionGUID: wl0T/sO8Ts66OU9UQhUDKA==
X-CSE-MsgGUID: HAtzAAwvSUK+O8uwq/A3xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18126786"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:20:35 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 19:20:34 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 19:20:34 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 19:20:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o09v6IkVaSPYHcVLpA9m7saH8eeCOI5I3BxGW6LesvObmYzmbJ0wJ2Ck41/xEraYneZhjeeve1l7EElV7w5dd+/bLTwmuh0keISdh6th4dFVxzUyIcxp/zsHWLH/vHkes3b/fFDkyuKV2POn8GSCottEZhPWDdMVJ+OL3/i5mLxZmvlDHgKB/bIHED6xqro41Drj7vtsbkkuGxN7ld7mTqte/6XxV75CfOWFdAAqZgTY2I2LDOw3SiQsd0cikc+a7SSHZZXXDgxrQ/UjQ4h7lbbJDI68Qw+7viwNb/I+3cPUFPdXKKcYGGSnJSTT8CK28SWgW1vdaobe+s/uNFC0ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mi1DpZPY7T5AyLEaLYyilPG7h474xgTkHMxPKFAD5EE=;
 b=MiMUGsdF0MKTEat88OFrP0laEDY94e5BI+pC4z6NS7hbBR+w29yfl/VWZfDGr8q+3s6W+7XgBVb2pg7/HveMkV04LHRIx55ISS92ns1uQ04cVh9pJ7vv/vFiuz49nj0LIksMdkxdcCyhuQUiITY5Yskt+3WgeeuqJFly+Hh3Vy671A4EXEmfM/4o58PiorklA+dDKd6M/EJFeJs1o/0yBXC7eWa6Hxsb/sv+hHqnicB+MnEE1Ze8IkBWhyEfQGe4Cv88fIZcAuNMVDpFPX6PO+ah2umT9YcDclMskWODXC1fKP3irEyjk9yhKUiJUIyhHukTg6zhxKDuOM7drSjhrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by MW4PR11MB8290.namprd11.prod.outlook.com (2603:10b6:303:20f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 03:20:30 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:20:29 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, "Mukunda,Vijendar"
	<vijendar.mukunda@amd.com>, "vkoul@kernel.org" <vkoul@kernel.org>,
	"yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>
CC: "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
	"venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
	"Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
	"Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>, "Poojitha.N@amd.com"
	<Poojitha.N@amd.com>, "Harsora, Deep" <deep.harsora@dell.com>,
	"Richard.Gong@amd.com" <Richard.Gong@amd.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
Thread-Topic: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
Thread-Index: AQHdjhhhVfKprIA93U6q1VEQLTLF8bdhSnwAgAAdKwCAAG70gIAASmbw
Date: Fri, 18 Dec 2026 03:20:29 +0000
Message-ID: <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
In-Reply-To: <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|MW4PR11MB8290:EE_
x-ms-office365-filtering-correlation-id: 0b2a1b47-6efc-4ae1-5c0e-08df5cb5de5d
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261022113327099003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|6133799003|56012099006|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: K2CQG8qsyQBH6hZtxSrUP5ekgER506/eMWIms0Yot+i6AySksxK+G0T1A2SzVJUMgW7rgTy1HwDO61jFS6CjzmbbaRLqyaMXFF9cES7Qu5DHcJUq/LytUp9Cbhk3N3cuQEX9rxyu5gddtYJ06/4XvSWii9gM7bCJBA9ZfAs/779S6pQQG5HSW+HwLQ6WoIX1p4Uxgso6rRfHAS7xprfiu34ay9Iy6jA3k+lLWhE3feWZSFcwCd8vvHkYaqMuV2a5QCDI3GSIwnuMVLpywqi6/mL1Ggja6vmCZ+g0UgVceO/gP6/bHSv2EYUu5OX4veIabPtLpIpPsxGKljILbiye9KnEJi6PHk6KPU6A4JyDk/W2Rji2NHChNHRCb4ivFERcq3ageaFairwiWukGNlzwVMbfuL6ai8C7syHB5e8/CbMdXPAk67pSqLaulTNX/HBAiyj7ZkA2aQVBLd3W4yDCTT9ga1IVxcDOhpFKL6BRgyXL3/dDu/VC6jzzRXLZ/5O8NRbR8tGLhjNiJCBPpvqftFhvzgOXAa8Fpsax1jkRQlKVRYiyi15f+tTqT9OOQ82VS2dZtkfQM9WpVovJKCZFV2oSzDE/NRW7MDEbLJLEKiAKctULGd803HiL2BdiKzhjykdz3oDydMBbL94l4liyqfkS8SGfuty7uqsJaJyWV1uYNdd6xYgWeZdZBsG0FTVepdpupDeppc2bcZLEvZWHVBL/larh4WIYFpGnZ4Dl5zA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TnRrWnRNdWVUTURiUDRJUkVFQ0ZFVHhJcXpEYnlkKzI1MFhFa2NHT3g5Y3lH?=
 =?utf-8?B?czkxSmpxOG1LMS9Ud1J2dFRQelVsUmx6Qkw4L1p0OU1UVmNjVWdZUVhVb2hK?=
 =?utf-8?B?dkNWbVRGbXhWRzJtV3Z5T21mdkpUamRuOW9mYzFLRUk0d0tXSlY5WGdmTXJl?=
 =?utf-8?B?ZEkyS0ZWeGk2UjFhMDI1eU9WbXpNSC9WMFB0UDB0MnFRWFN0QzlyRng3WktE?=
 =?utf-8?B?QTVwVEF4QjZuYWZCcG1reTJpTmRSRjNaNVk5OUY4MjZhV3hENTlSSS9ZQ1VH?=
 =?utf-8?B?bXp5cnZCcWIxWFlURFIwQktZNVlSZjVDZmJLOXI3ODQyZTZ4OWNKNXJhamlw?=
 =?utf-8?B?TzlBcnAvcko2RlViZDZTQUJCcjBqb0hMc2ZYSzY4MHJzOUpKeTRFUVN0ald2?=
 =?utf-8?B?SCsvb3pmUnBnc1NJdldLbWtZL0RaL3FHY05obUpFY1lIbTBJVnl5YjlnYXUr?=
 =?utf-8?B?Q0ozY1l3SUgxTG4zVkQ0cEFEcUNHb3Q1YzdtZmdOWlRCd2NKV2FKMk8vckRC?=
 =?utf-8?B?RzBRYXhmUU0yNGhIV3NNa3pCMkFZMlRuTGJKdmRYYTZRWGw4Q1hScXF1ZmZS?=
 =?utf-8?B?NUNUMW5RNlhpR3ZqSmlkcGpBUExRc2RXMGxGRUkxZkVZdmRCTnpVaTd6NTBT?=
 =?utf-8?B?OWE0M1VDMGxWTDdXaEhTbU9jU21Oa0FpZ1U0OTlPd1BGWGF6aG4xYlBNNXNa?=
 =?utf-8?B?S0RBbGFJSnZzdUdiRWhCZ0tkRWRWWHpjeThRSVdlVC9nbmJuZVRLOTNKM2lv?=
 =?utf-8?B?b0htMjNiazQ3YXc5K3EzNW9MSU9FZnpPdk1VQnFRVmN5TnkzZnhuZzRoQ1Rx?=
 =?utf-8?B?VjJNVytPWXJEQkl3YXJIY09ETHRDVFcwZWtUWkpSaHkzNnNOellMRlFsQnlm?=
 =?utf-8?B?MXppdDlPeUsvZGJpd2dXeHpRUlRsZklpYkp5cGQxb09Ybk1BYXh6Vmd1ZXpz?=
 =?utf-8?B?dUswQlRhdUNUS0FyZ2RtMXBTM3ZMaVBuVW96US9vcTdRVDdDcGJ3alNnN2VK?=
 =?utf-8?B?MDkxeGljRlhUWXc0RTNiTnlUalM3cVRSNkZzamhLcThMRmVKVWovY2RxbHFh?=
 =?utf-8?B?dXRRcXplV1FTeGZtT0ppTVFpYzdaTjVtY1N4T1ZVTWh2eHhLQ081anliRDNl?=
 =?utf-8?B?VW41NU03Y3I5Rmg5cjIyWm93emlPNHNjRmhVa1RweXFNOWgwdmxuL1g5OFVt?=
 =?utf-8?B?SWpRc0xCV2VpRUd1UHk0WmpwWE1SVGI3d1BrdW1tTFBwNGQzYnl4Mk4zcWFi?=
 =?utf-8?B?UUhENzV3YkZHbERMWVpNaTF0UjY0Y2FLUmdwOVc4YUpLNUI5NUJxQU1DcHRs?=
 =?utf-8?B?MEJVSzRkT1RkTGhOVTEvSTVGL3JSWEhtN05BS2lNOVVLTTBVOVNNZm9nZ0lT?=
 =?utf-8?B?QVcxUC9jTXdneU1KMTRYSmVUc3hXRkVWQzkvbnljd1JsbUVSN0tkRllLYklT?=
 =?utf-8?B?V3FwMzAreEZad1hSWmxBRkhQZGlLZG5IUGN5V1dONWM3aWxoUlZZcnRPZlJV?=
 =?utf-8?B?aW4rU043bjJZTGViRkp4blUrdHd6RzRFTEVpcWcyaEZ2eWUxemR2QVdabFVj?=
 =?utf-8?B?NUhDZVNVc2w2SFVqMzJDdVNvYkg4ZmtlSmxYeEtHNUJ3OVZzQW1nck9EOXho?=
 =?utf-8?B?RmVodzREc2drc2RmUkVnQ3dIL3UrR3kxdU14MHdhd3dFUElvN2lob3oyOUZ2?=
 =?utf-8?B?QVpJVGRyQzhFSEc3ZkgzdG5wUGhyczNBSW1lUkZsWkt3RUorNXRJNUFxODRu?=
 =?utf-8?B?MmtWclJpVnRWdHpaREMzK1BCQ3BKYlVPUW51T1JpM2pUdGVlVkhZWCtrMDRI?=
 =?utf-8?B?bHNyMzc4aEx4U0p2NzR4SncwcHNhMHF3MllwTHFYS2Jydi9pb3k0djQwMFFl?=
 =?utf-8?B?dU5GWlBuNmpCYUNscEtsVlB4bjhHWGdXS3UzQ2JaQ1FTNXlQZGRXOGNJZ3J4?=
 =?utf-8?B?dDBhM2g4UTRJcDRNeEN0NTlrYlo2U2l6citkclNqdnBBd2xYUVhMc0c1VDBG?=
 =?utf-8?B?VGVEOTY3Rk0wUXgzY00rcHFCcXMvZ2RxMWxwckthNkhiL1BlZ24vYUY2L2ZZ?=
 =?utf-8?B?Tzk5L1o1OXM3SzRvQ3I2cVJtOTFuRHl1cVlycEpiK2xyT0R2T3BJQlM1VkdV?=
 =?utf-8?B?OVFSMEFVbmhCc1A5d0hCVTNNRlRQUGkzVVZMWUZBSFgzT2xXcWFnTk02UGt5?=
 =?utf-8?B?czMvMFhhTmI5NmFEMUJ6YWdzNDc1a1h5NS9OaEZZei9CZmxaeXdueVU3Lzha?=
 =?utf-8?B?bHYrVVBNQ2gzMVFDTTdUNmJIT3VUY1VWSEZ5SXUzN1JUOVNRV2YwSERONUdu?=
 =?utf-8?B?TFdxc0VyNmhWcE9DbXlhY0VDRzh1TUg1b2VkUTVVMm03UE9Ya1VNUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n0UmlxFCwUV32o+YCm0JzUewYDvVnMBdEtbM4cufkegPwcq0ska54iXbk9XtnuQL6IIORxPro0v6n2f5l+IdAQbcPyh8vHWTsrrbZt3S/7dMWfQHKOgJzYitVIGiHIDRl+xILJdNzstsFG4kZ//n7qKCi3KceDN49SEr/VB2A1N+alUFdOGx0bkWnAU4VvTby8idFyPBVjSPG40vWYfuHtCIpkbKU+KA/EtJtDS+oAfrJ4ZXGWtAuMp5xXaqASA+jVrodayUzdzQkPj/jWno8h0JiAoupeUH8utYTD7M2DfrsS7xw+4ap/UFqUAiUYK6u/bOQ6tdNiz7TBxD1fCavQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b2a1b47-6efc-4ae1-5c0e-08df5cb5de5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:20:29.8420
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jv7sFRsaNmVzTDVqLQfzNC3vIQGmTUfVH1a3o1zXgygBqa0vlaBwJCRhaS77+E2mdyEOjU24oYyO7j+KeqIfNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB8290
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogUGllcnJlLUxvdWlzIEJv
c3NhcnQgPHBpZXJyZS1sb3Vpcy5ib3NzYXJ0QGxpbnV4LmRldj4NCj4gU2VudDogRnJpZGF5LCBE
ZWNlbWJlciAxOCwgMjAyNiA2OjUzIEFNDQo+IFRvOiBNdWt1bmRhLFZpamVuZGFyIDx2aWplbmRh
ci5tdWt1bmRhQGFtZC5jb20+OyB2a291bEBrZXJuZWwub3JnOw0KPiB5dW5nLWNodWFuLmxpYW9A
bGludXguaW50ZWwuY29tDQo+IENjOiBTdW5pbC1rdW1hci5Eb21tYXRpQGFtZC5jb207IHZlbmth
dGFwcmFzYWQucG90dHVydUBhbWQuY29tOw0KPiBTeWVkLlNhYmFLYXJlZW1AYW1kLmNvbTsgTWFy
aW8uTGltb25jaWVsbG9AYW1kLmNvbTsNCj4gUG9vaml0aGEuTkBhbWQuY29tOyBIYXJzb3JhLCBE
ZWVwIDxkZWVwLmhhcnNvcmFAZGVsbC5jb20+Ow0KPiBSaWNoYXJkLkdvbmdAYW1kLmNvbTsgbGlu
dXgtc291bmRAdmdlci5rZXJuZWwub3JnOyBsaW51eC0NCj4ga2VybmVsQHZnZXIua2VybmVsLm9y
Zw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYzIDA4LzExXSBzb3VuZHdpcmU6IGdlbmVyaWNfYmFu
ZHdpZHRoX2FsbG9jYXRpb246IGZpeA0KPiBod2lkdGggZm9yIHNraXBwZWQgYmxvY2sgb2Zmc2V0
DQo+IA0KPiANCj4gPj4+IFRoZSBod2lkdGggY29tcHV0YXRpb24gaW4gc2R3X2NvbXB1dGVfZ3Jv
dXBfcGFyYW1zKCkgdXNlZCBiYXJlDQo+ID4+PiBwYXlsb2FkX2J3IHdoZW4gY2FsY3VsYXRpbmcg
dGhlIGhvcml6b250YWwgY29sdW1ucyByZXF1aXJlZCBmb3IgYQ0KPiA+Pj4gc3RyZWFtIGdyb3Vw
LiBUaGUgZ2VuZXJpYyB0cmFuc3BvcnQgcHJvZ3JhbW1pbmcgc3RhcnRzIHBheWxvYWQgYmxvY2sN
Cj4gPj4+IG9mZnNldHMgZnJvbSBibG9ja19vZmZzZXQgMSwgc28gb2Zmc2V0IDAgaXMgc2tpcHBl
ZC4gV2l0aG91dA0KPiA+Pj4gYWNjb3VudGluZyBmb3IgdGhhdCBza2lwcGVkIG9mZnNldCwgc29t
ZSBmcmFtZSBjb25maWd1cmF0aW9ucyBjYW4NCj4gPj4+IHByb2dyYW0gYW4gaHN0YXJ0L2hzdG9w
IHBheWxvYWQgd2luZG93IHRoYXQgaXMgdG9vIG5hcnJvdy4NCj4gPj4+DQo+ID4+PiBJbnRyb2R1
Y2Ugc2R3X2NvbXB1dGVfaHdpZHRoKCkgd2hpY2ggYWRkcyAxIHRvIHBheWxvYWRfYncgYmVmb3Jl
DQo+ID4+PiB0aGUgY2VpbGluZyBkaXZpc2lvbiB0byBhY2NvdW50IGZvciB0aGUgc2tpcHBlZCBz
bG90LiBBbHNvIHNraXANCj4gPj4+IGdyb3VwcyB3aXRoIHplcm8gcGF5bG9hZF9idyBiZWZvcmUg
Y2FsbGluZyBzZHdfY29tcHV0ZV9od2lkdGgoKSwNCj4gPj4+IGFuZCBza2lwIGdyb3VwcyB3aXRo
IGEgcmVzdWx0aW5nIGh3aWR0aCBvZiAwIHRvIGF2b2lkIGVtaXR0aW5nDQo+ID4+PiBhbiBpbnZh
bGlkIGhzdGFydC9oc3RvcCByYW5nZS4NCj4gPj4+DQo+ID4+PiBGaXhlczogOTAyNjExOGYyMGUy
ICgic291bmR3aXJlOiBBZGQgZ2VuZXJpYyBiYW5kd2lkdGggYWxsb2NhdGlvbg0KPiA+Pj4gYWxn
b3JpdGhtIikNCj4gPj4+IFNpZ25lZC1vZmYtYnk6IFBvb2ppdGhhIE4gPFBvb2ppdGhhLk5AYW1k
LmNvbT4NCj4gPj4+IFRlc3RlZC1ieTogRGVlcCBIYXJzb3JhIDxkZWVwLmhhcnNvcmFAZGVsbC5j
b20+DQo+ID4+PiBTaWduZWQtb2ZmLWJ5OiBWaWplbmRhciBNdWt1bmRhIDxWaWplbmRhci5NdWt1
bmRhQGFtZC5jb20+DQo+ID4+IFdoeSBpcyBhIGZpeCB0byBhIG5vbi1BTUQgZ2VuZXJpYyBhbGdv
cml0aG0gaGlkZGVuIGFzIHBhdGNoIDggaW4gdGhpcw0KPiA+PiBzZXJpZXM/IFRoaXMgc2hvdWxk
IGJlIHB1c2hlZCBmaXJzdCBhcyBhIHNlcGFyYXRlIGZpeCwgbm8/DQo+ID4+IEF0IHRoZSB2ZXJ5
IGxlYXN0IEludGVsIGZvbGtzIHNob3VsZCB0ZXN0IHRoaXMuLi4NCj4gPiBUaGUgZml4IHdhcyBr
ZXB0IGluIHRoaXMgc2VyaWVzIHRvIGF2b2lkIGEgbWVyZ2Ugb3JkZXJpbmcgcmlzay4NCj4gPiBJ
ZiBwb3N0ZWQgc2VwYXJhdGVseSBpdCBjb3VsZCBiZSBkZWxheWVkIHBlbmRpbmcgSW50ZWwgcmV2
aWV3DQo+ID4gd2hpbGUgdGhlIEFNRCBBQ1A3Qi83RS83RiBwYXRjaGVzIGxhbmQgZmlyc3Q7IHNp
bmNlIHRoZSBBTUQNCj4gPiBiYW5kd2lkdGggYWxsb2NhdGlvbiBwYXRoIGRlcGVuZHMgb24gdGhp
cyBmaXggZm9yIGNvcnJlY3QNCj4gPiBoc3RhcnQvaHN0b3AgcHJvZ3JhbW1pbmcsIHRoYXQgd291
bGQgbGVhdmUgQU1EIGluIGEgYnJva2VuIHN0YXRlLg0KPiA+IEJhcmQgTGlhbyBpcyBhbHJlYWR5
IENjJ2QgZm9yIEludGVsIHZpc2liaWxpdHkgYW5kIHRlc3RpbmcuDQo+ID4NCj4gPiBUaGUgY29u
Y2VybiBhYm91dCBwbGFjZW1lbnQgaXMgbm90ZWQg4oCUIHdlIGNhbiBtb3ZlIGl0IHRvIHBhdGNo
IDENCj4gPiBvZiB0aGUgc2VyaWVzIHRvIG1ha2UgaXQgbW9yZSBwcm9taW5lbnQgZm9yIG5vbi1B
TUQgcmV2aWV3ZXJzLg0KPiA+IElmIHRoZSBtYWludGFpbmVyIHByZWZlcnMgdG8gdGFrZSBpdCBh
cyBhIHN0YW5kYWxvbmUgZml4IGFuZCBjYW4NCj4gPiBlbnN1cmUgaXQgbGFuZHMgYmVmb3JlIHRo
ZSBBTUQgcGF0Y2hlcywgd2UgYXJlIGhhcHB5IHRvIHNwbGl0IGl0DQo+ID4gb3V0IGluc3RlYWQu
DQo+IA0KPiBCYXJkLCBjYW4geW91IHBsZWFzZSB0YWtlIGEgbG9vaz8NCj4gDQo+IEl0J2QgYWxz
byBoZWxwIGlmIHRoZXJlIHdhcyBhIG1vcmUgZGV0YWlsZWQgZGVzY3JpcHRpb24gb2YgYnJva2Vu
DQo+IGNvbmZpZ3VyYXRpb25zLiBXb25kZXJpbmcgaWYgdGhpcyBjb21lcyBmcm9tIHRoZSB1c2Ug
b2YgMTIgTUh6IHdoaWNoDQo+IHJlc3VsdHMgaW4gb2RkIGZyYW1lIHNoYXBlcz8NCg0KTXkgZ3Vl
c3MgaXMgdGhhdCB0aGUgNjQtcm93IGZyYW1lIHNoYXBlcyBhZGRlZCBpbiBwYXRjaCAxMCBjb3Vs
ZCBhbHNvDQpoaXQgdGhpcy4gRm9yIGV4YW1wbGUsIHdpdGggMjQuNTc2IE1IeiBhbmQgYSA2NHg4
IGZyYW1lLCBhIDQ4IGtIeg0Kc2FtcGxlIGludGVydmFsIGlzIDUxMiBiaXRzLCBzbyBvbmUgY29s
dW1uIGdpdmVzIGV4YWN0bHkgNjQgYml0cyBwZXINCnNhbXBsZSBpbnRlcnZhbC4gQSAyY2ggMzIt
Yml0IHN0cmVhbSBoYXMgcGF5bG9hZF9idyA9IDY0LCBzbyB0aGUNCmN1cnJlbnQgY29kZSBjb21w
dXRlcyBod2lkdGggPSAxLCBidXQgc2luY2UgdGhlIHBheWxvYWQgc3RhcnRzIGF0DQpibG9jayBv
ZmZzZXQgMSwgaXQgbmVlZHMgb2Zmc2V0cyAxLi42NCwgb25lIGJpdCBtb3JlIHRoYW4gdGhlIHdp
bmRvdy4NCg0KT24gSW50ZWwgcGxhdGZvcm1zIHdpdGggNTAtcm93IGZyYW1lcyAoOS42LzE5LjIg
TUh6KSwgb25lIGNvbHVtbiBnaXZlcw0KNTAgYml0cyBwZXIgc2FtcGxlIGludGVydmFsIGF0IDQ4
IGtIeiwgYW5kIHBheWxvYWRfYncgaXMgYWx3YXlzIGENCm11bHRpcGxlIG9mIDgsIHNvIHRoZSBy
ZXN1bHQgb25seSBjaGFuZ2VzIHdoZW4gcGF5bG9hZF9idyBpcyBhIG11bHRpcGxlDQpvZiAyMDAg
Yml0cy4gVGhhdCBjYW5ub3QgaGFwcGVuIHdpdGggYSA0LWNvbHVtbiBmcmFtZSwgYW5kIG5lZWRz
DQp1bnVzdWFsIGNoYW5uZWwgY29tYmluYXRpb25zIHdpdGggOCBjb2x1bW5zLiBTbyBJIGRvbid0
IGV4cGVjdCBhDQp2aXNpYmxlIGNoYW5nZSBvbiBJbnRlbCwgYW5kIHdoZW4gaXQgZG9lcyBjaGFu
Z2UsIGl0IGZpeGVzIGFuIG92ZXJydW4uDQoNClZpamVuZGFyLCBpdCB3b3VsZCBoZWxwIHRvIHB1
dCBhIGNvbmNyZXRlIGV4YW1wbGUgbGlrZSB0aGUgYWJvdmUgaW4NCnRoZSBjb21taXQgbWVzc2Fn
ZS4gSSBhbHNvIGFncmVlIHdpdGggUGllcnJlIHRoYXQgdGhpcyBzaG91bGQgZ28gZmlyc3QNCmFz
IGEgc2VwYXJhdGUgZml4LCBzaW5jZSBpdCBmaXhlcyB0aGUgZ2VuZXJpYyBhbGdvcml0aG0gdXNl
ZCBieSBhbGwNCm1hbmFnZXJzLg0KDQo+IA0KPiA+Pj4gLS0tDQo+ID4+PiDCoCAuLi4vc291bmR3
aXJlL2dlbmVyaWNfYmFuZHdpZHRoX2FsbG9jYXRpb24uY8KgwqDCoCB8IDE3DQo+ICsrKysrKysr
KysrKysrKy0tDQo+ID4+PiDCoCAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMiBk
ZWxldGlvbnMoLSkNCj4gPj4+DQo+ID4+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9zb3VuZHdpcmUv
Z2VuZXJpY19iYW5kd2lkdGhfYWxsb2NhdGlvbi5jIGIvDQo+ID4+PiBkcml2ZXJzL3NvdW5kd2ly
ZS9nZW5lcmljX2JhbmR3aWR0aF9hbGxvY2F0aW9uLmMNCj4gPj4+IGluZGV4IDIxNGExYmU2YzMz
ZS4uYjQwMGY0YzZjZDVjIDEwMDY0NA0KPiA+Pj4gLS0tIGEvZHJpdmVycy9zb3VuZHdpcmUvZ2Vu
ZXJpY19iYW5kd2lkdGhfYWxsb2NhdGlvbi5jDQo+ID4+PiArKysgYi9kcml2ZXJzL3NvdW5kd2ly
ZS9nZW5lcmljX2JhbmR3aWR0aF9hbGxvY2F0aW9uLmMNCj4gPj4+IEBAIC0xNSw2ICsxNSwxMiBA
QA0KPiA+Pj4gwqAgwqAgI2RlZmluZSBTRFdfU1RSTV9SQVRFX0dST1VQSU5HwqDCoMKgwqDCoMKg
wqAgMQ0KPiA+Pj4gwqAgK3N0YXRpYyBpbnQgc2R3X2NvbXB1dGVfaHdpZHRoKGludCBjb2wsIGlu
dCBwYXlsb2FkX2J3LCBpbnQgZnVsbF9idykNCj4gPj4+ICt7DQo+ID4+PiArwqDCoMKgIC8qIEFj
Y291bnQgZm9yIHRoZSBpbml0aWFsIHNraXBwZWQgcGF5bG9hZCBiaXQgYXQgYmxvY2sgb2Zmc2V0
DQo+ID4+PiAwLiAqLw0KPiA+Pj4gK8KgwqDCoCByZXR1cm4gKGNvbCAqIChwYXlsb2FkX2J3ICsg
MSkgKyBmdWxsX2J3IC0gMSkgLyBmdWxsX2J3Ow0KPiA+Pj4gK30NCj4gDQo+IHRoYXQgY29tbWVu
dCBkb2Vzbid0IHJlYWxseSBoZWxwIHVuZGVyc3RhbmQgdGhlIGZpeCwgb3Igd2hhdCB3YXMgYnJv
a2VuDQo+IGluIHRoZSBmaXJzdCBwbGFjZS4uLg0KPiANCj4gPj4+ICsNCj4gPj4+IMKgIHN0cnVj
dCBzZHdfZ3JvdXBfcGFyYW1zIHsNCj4gPj4+IMKgwqDCoMKgwqAgdW5zaWduZWQgaW50IHJhdGU7
DQo+ID4+PiDCoMKgwqDCoMKgIHVuc2lnbmVkIGludCBsYW5lOw0KPiA+Pj4gQEAgLTIwNCw2ICsy
MTAsOSBAQCBzdGF0aWMgdm9pZCBfc2R3X2NvbXB1dGVfcG9ydF9wYXJhbXMoc3RydWN0DQo+ID4+
PiBzZHdfYnVzICpidXMsDQo+ID4+PiDCoMKgwqDCoMKgwqDCoMKgwqAgZm9yIChpID0gMDsgaSA8
IGNvdW50OyBpKyspIHsNCj4gPj4+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGlmIChwYXJh
bXNbaV0ubGFuZSAhPSBsKQ0KPiA+Pj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCBjb250aW51ZTsNCj4gPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC8qIFNraXAgaW5hY3Rp
dmUgZ3JvdXBzIHRvIGF2b2lkIGFuIGludmFsaWQgaHN0YXJ0L2hzdG9wDQo+ID4+PiByYW5nZS4g
Ki8NCj4gPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGlmICghcGFyYW1zW2ldLmh3aWR0aCkN
Cj4gPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY29udGludWU7DQo+ID4+PiDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBwb3J0X2JvID0gMTsNCj4gPj4+IMKgIMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIGxpc3RfZm9yX2VhY2hfZW50cnkobV9ydCwgJmJ1cy0+bV9ydF9s
aXN0LCBidXNfbm9kZSkgew0KPiA+Pj4gQEAgLTI3OCw5ICsyODcsMTMgQEAgc3RhdGljIGludCBz
ZHdfY29tcHV0ZV9ncm91cF9wYXJhbXMoc3RydWN0DQo+ID4+PiBzZHdfYnVzICpidXMsDQo+ID4+
PiDCoMKgwqDCoMKgwqDCoMKgwqAgZm9yIChpID0gMDsgaSA8IGdyb3VwLT5jb3VudDsgaSsrKSB7
DQo+ID4+PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBpZiAocGFyYW1zW2ldLmxhbmUgIT0g
bCkNCj4gPj4+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY29udGludWU7DQo+
ID4+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAvKiBJbmFjdGl2ZSBncm91cHMgbXVzdCBub3Qg
ZW50ZXIgdGhlIGh3aWR0aA0KPiA+Pj4gY2FsY3VsYXRpb24uICovDQo+ID4+PiArwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCBpZiAoIXBhcmFtc1tpXS5wYXlsb2FkX2J3KQ0KPiA+Pj4gK8KgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBjb250aW51ZTsNCj4gPj4+IMKgIC3CoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIHBhcmFtc1tpXS5od2lkdGggPSAoc2VsX2NvbCAqIHBhcmFtc1tpXS5wYXlsb2Fk
X2J3ICsNCj4gPj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIHBhcmFtc1tpXS5mdWxsX2J3IC0gMSkgLyBwYXJhbXNbaV0uZnVsbF9idzsNCj4gPj4+ICvC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIHBhcmFtc1tpXS5od2lkdGggPQ0KPiA+Pj4gK8KgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBzZHdfY29tcHV0ZV9od2lkdGgoc2VsX2NvbCwgcGFyYW1z
W2ldLnBheWxvYWRfYncsDQo+ID4+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBwYXJhbXNbaV0uZnVsbF9idyk7DQo+ID4+PiDCoCDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBjb2x1bW5fbmVlZGVkICs9IHBhcmFtc1tpXS5od2lkdGg7DQo+
ID4+PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAvKiBUaGVyZSBpcyBubyBjb250cm9sIGNv
bHVtbiBmb3IgbGFuZSAxIGFuZCBhYm92ZSAqLw0KPiA+DQo+IA0KDQo=
