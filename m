Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335769;
	b=mtQRgccYsFcCtyOsT9Lcihjxx3NxylpPEN+W3ygWAxrBRHprrI+7Klfm+AHCf1V/9JwU
	 ZoSrwTahVjGEDrYgCSfkefLM9CuJVoTbOna4xdWCF9bHJdjZLEsMxjxs2rOa2ziP09U9v
	 GSBwvXg+XknsccdeW+Ii/ktxTJMJ59aT861/+u3FjBHomXVZZw3yT5QzRKkgo/FvzCIOY
	 hbKd1g/SYlva1/Qv1pmDZeliWn+RfeasygqMHmieqhxy5Ob3HsM/MzUnjsLKnXTAUe2gq
	 OcZUoVjdvOWrXgwQIjeJpqvU0mdm2CU1KJzks7Gv5wJRcho3oPvZ/TiwNsOOE58FIrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=AnB+TehB2xT6JYla6+mnxP4VptKf3em+mNyArNSI7ZI=;
	b=hJmBUWqnyHLhJGQBtu2zOp0rdyrCjccGznqb67wBoiiXMKQJIsOoYqSRYGlBPkPliXkO
	 UpoyLlwcHiHH7QVB+CFbNL6oNgTuJO27IX2oP9Sk5wxoofbKHe9k6dFo3b8ncLAP5SAVU
	 6AJi0siCOgYIM4v9nkkZFK7FLS2xkdifzIMwzjD5X0/QsD/Cwl/G3vLTXcG2LgcLmWjBE
	 1SSaqYvbWqIrJoXnICUyI056uEIpAYmhYRwjpmjiTyzduwJUKKY1aD2Q5ZUw00fIjrb4g
	 nW/fbrLtHowzaH3ba6bVSB0e5+iPi+G/8/FLjtihsbbMA5YfHDnVc0riXO4kbBxckyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TI724hwD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ECE606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ECE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TI724hwD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797335769; x=1828871769;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=AnB+TehB2xT6JYla6+mnxP4VptKf3em+mNyArNSI7ZI=;
  b=TI724hwDFjzqY+GAfJowouF7VH94pzeeX+xozXThQJtzcjNi3pXAO5OR
   VNcV1uMGS421tJVr37TGegMWjUSOUVPlD/drFgcAonuVHAJV721F7Mu9P
   tRY2ktVUe9qAtsMVn0U9CpOis3bKtudDPTZf9WRWTEbAMBshK9S+T66l0
   rQmWPCTSle7KE1bvC7M0paQAV02axjkJpNjtlqmDGwTef6chrfOrgMLHd
   jqAUDXu9tfv46vx0L2VAbhvIaf+670YbcRxSOEpwTifpcGlmK9jdT7lH0
   RqV4eUVSqEtB6ToKhpHInJRozElYU5pDAIB0HDhDiVaVzVpkbDwr/WGZx
   A==;
X-CSE-ConnectionGUID: 4Bf9BMaPRGGXiI21hUyklA==
X-CSE-MsgGUID: V8HmehlKR/y+ibktaOxZJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6306907"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6306907"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 03:56:08 -0800
X-CSE-ConnectionGUID: SUaZZEjnQOuCn2J0ywmLGQ==
X-CSE-MsgGUID: U6TI3XIzS2m5fT4zNNtqEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17050350"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 03:56:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:56:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 03:56:07 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:56:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=klJn+P+72L5A5NQTowdCYSZuo12wDu1d4VK9JselmuUB/cpI1N8B2BD/o8XjqDqqkGBaY7xRz1C5W6netF7F9TPK7AB92Xax7hBSMUAXDW4Ms0N15lbvmhM3uqtJLthDLzhVN1CN3cJvTiaoVW12+QX3I7r5fYCLu85UJTKvzfQj4+bzxHkL05myOr6nr4/UZEuxqvzCA5VpxhfEcjVWCeA4EhGZWfkEbFa1UEfBZHiIGJqjjablaCjXTvaoA/lWd4Bt0jv+a1woe1o2+/H+ni5jNQc9hk7w+DCsZ0kv7lDLGXWyTA7neHgG+rkNR4PI1UhUMeQya1zmKc555kS3pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AnB+TehB2xT6JYla6+mnxP4VptKf3em+mNyArNSI7ZI=;
 b=QyZ5KIKLj8IyaIKXNipzAI9ShnmlSTS2VHkViTLF8UICDSawtTJZFFtcqu9lfOi96YkzEL5iWNY4y/NAdzRJ5DlfiPCbANtI7OEp8a6dqh2/I9B1YcIsMi2PlYFdkW5vsPoMB39WTEO8lXoqgGPP9b+eKnM7IDAP4NkeJ6xIwvmCU9VZitiKlM2zBRPHkDUuMc9yPGvGLpnsQQufFm8+ckeQ+dX+tsNrKnsL+O+UF6DtNoKFT2DVLp2vpLR05urJ7FK3e9RdhHdQ7ul+G4idrTrglB3pN4jGwpBBylBnMDrJmF5JjfefgnZWKlmZyoqW/Gl5j6lCPgx3qUljlRo/WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by CY5PR11MB6464.namprd11.prod.outlook.com (2603:10b6:930:30::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 11:56:04 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 11:56:04 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>, Vijendar
 Mukunda <Vijendar.Mukunda@amd.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Vinod Koul <vkoul@kernel.org>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: RE: [PATCH v2] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
Thread-Topic: [PATCH v2] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
Thread-Index: AQHdgxx0g/BbbNHJvkuRtZan/RJTrbdLOJyAgAAOXYCAEskrQA==
Date: Tue, 15 Dec 2026 11:56:03 +0000
Message-ID: <SJ2PR11MB8424DFC04E7977194CF4F151FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261203114833.3096517-1-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-247702@kernel.org>
 <3cdb895d-bb14-4925-92b8-0f267eb124cf@linux.dev>
In-Reply-To: <3cdb895d-bb14-4925-92b8-0f267eb124cf@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|CY5PR11MB6464:EE_
x-ms-office365-filtering-correlation-id: 1fff2078-d56b-4bb8-a476-08df5aa2654c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|11063799006|4143699003|5023799004|6133799003|261009223027099003|38070700021|22082099003|18002099003|56012099006|261028144727099003|261021123027099003|261021133027099003|261022113327099003|261102123227099003|261021121427099003|261022115727099003|261021135927099003|261026130827099003|261026140227099003|261021130227099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: WA9RtmyreEtHgH36YRC+hZ9oaZ/NcfuQUrdeSZj7k2S3FI9ozer1mvf6F6S5yEnk7+dKVTYefTVCdEd4J65+A90Y2WagiVQT8qTa0Hd3npE2ug/f0GQ5wM+DQWQA6Nf9zmbd/gTVuh043dE3wQ8T+nJp6/V4kqJyAsVjTZX3157kJ2bGls3AhxLd6n3nHpGLJb4M9TkufiX65Y1AfkudFw6KYNMoxKUZFeCLwyDFhYJT/86AonWbs0e5U+PlMg0wtUNrWmpoEtcQhdXj9Qiy2L5whJS+FEwYEUDtneklr7bZWUJo8E6dC+0JMkxNMMsr+dM9GtnyF1zpGuNf9RmW6m9Byq/C3ptJ0ZJKfv56VDjGQK9nDFD5c2GUXKdYW7F9BgS/SBc3VxUJOE1DiO1wTJh1sQnjK5szwPJceSZEStW6MAKR1r0Y5sXMRVZiEMo/RF0r7nrX0RFT3BxkGqAV4pe81DHT3+OCQNEu50LXBd8dRst1NY+0DCUJXxkzlTYj8guFI5NK9SlNZ8IWfBgEdJKsJ7ke4y5T73G+an3Gl4I74NcshAfDe8B/uQ8DLGK+zTtfLsZuXhBAR4L4g+CX0AtxHTaNFGzB76QKeU/aH6qbt8R0aExLGJND8Oa5/KxutThBIRV0yscVq39nuGP+2cOvtNBLQoAfhjaK91+6oL1QqJe5EkN1dW33UROV7vR+fCCPPdrWAPOaygWSpViiR3AS079703YGYj7aIolkrf8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021123027099003)(261021133027099003)(261022113327099003)(261102123227099003)(261021121427099003)(261022115727099003)(261021135927099003)(261026130827099003)(261026140227099003)(261021130227099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L056TlFkQ2poNWFIcjRWbkF0bXlTbmhqRjloWUFYNGxoRGhJdGcyalJ0R2FP?=
 =?utf-8?B?bUtrZDJZSWdUUTlITnM5clpRZWdCN1pMKzk5bEl3ZzJkVVp0eWFRdFNzSUN3?=
 =?utf-8?B?UC9YQUQwaEZIT3BIK2VUVVB1VTZjb0oyR1BiekRLWnNJV0RXOGJSb1U0enNm?=
 =?utf-8?B?aHFtWlQ5SUg3eTR5WDI3SWhlSFcyUnlaU1ZtMGdsd2ovMUtjcVlkYTAwckJh?=
 =?utf-8?B?bzRvS1MxcGtDZTlxWWZPeVhtSWdtRk9DVHN1RG1UY216YitsenZkY1pLeFVm?=
 =?utf-8?B?Wi93TkM4M1lKbEJuYUFkbWpOczRpSHZCOTBudXZkR3NSOUgzODhKdTFRVUVk?=
 =?utf-8?B?RGYwSTlhNHQ5bmhVU2UrNlQxL25YK0l1WjE4WWxlRjZlQ1lUdXd4aGludXF2?=
 =?utf-8?B?NEQ1YlJ5Zi9keHBtQW1iOHJXQ0NDbEpRY1hQbUF2N1ZQa09Ld0o2ZjFncUg0?=
 =?utf-8?B?MzdFVEdsMGV1VnRHZFBTM3BGT2NjdlRJOGVhOU02a3o3QVdHR3Z5T1l4S2R1?=
 =?utf-8?B?ZjVBRTR1UDBFeGNWWWxCMThZRVpid01MZWMxOFBTSEhhcWowVUlhSzBKTENQ?=
 =?utf-8?B?cm53WW9tUjZZekdDcVZJMmhXZi9Oc0NEOEg2S2tlR0hlM0NkWHVJcTF3MU8r?=
 =?utf-8?B?VXN1bnJ2Vjk2blROYWYyY1l4MGl1WXR1c0pLMFk0Wml6eVlEbUlFTXhXQkcx?=
 =?utf-8?B?eUxCZ2pCZCtCcHVmbW1iVGlVZUlNRnFjYnljWVRVZG1sQXMwc2kvVVFLVXZX?=
 =?utf-8?B?aWpMTGxOQitMcUh1c2x3alJ6ZUN3c3cyTWx3MW15SDgxQjZFNnMzSm1US0d1?=
 =?utf-8?B?U3krTXFaYVhkT0gxSVR5bWRYVE9WR1E1TzVtYXRKTU5pMXpDZXBHcStYclVp?=
 =?utf-8?B?Z2hzZXMveU9kUlRoazl0VjE5WUcxeXJ4aFR4NkdWYzFWVDZPQTNpdlh2UE8z?=
 =?utf-8?B?dzI4MnN0eUM3T1NWTVBqMmFDb2NaL0R4ajAzamR5UHQ4UDFYQ1hRaWVodlNv?=
 =?utf-8?B?eHo2RmZxVTArM2d2N3A2WXZNMTZwRzZJTTFwUUhYT0x1MkZiUkpBY0IwZVhF?=
 =?utf-8?B?dnI5ajZZUzVEU011SzdSNk94OGNXbkJGMUMxVnJhMzVzTWsrS3pEVGRLeFhH?=
 =?utf-8?B?ck5keFRMbE5RMWZSbkhkOTBVZ0ZRWUVqYnJMTnM4QTczdGsybGgzTmRlK3Ji?=
 =?utf-8?B?Z2d6QWgrSTRsMDNOV3BUSlJSMytsUTZLR0pDaDRkcDJHT0ZBM3dzb2xpWWVS?=
 =?utf-8?B?blkwM3NKdEpKWWw1cE9GQ3Ezc0xKU2U2cXd6dkJlK28yS08wWXdzN0ZYZmQv?=
 =?utf-8?B?K1RiclJlaEVNS3ltTThJMi8rYXZuaDVUVmMxSE9yWjdwRHpuS1ZyLzFWQjcy?=
 =?utf-8?B?U2VSMXN0TVVOSlRzc3Y3Q3R3QU5FUTZteWxoUjRvY2hHMjM5YUJPR3QzV1hE?=
 =?utf-8?B?a09BYW5MbmxTNWs1Vi9jRWxya1F5VEJrU2J2eWFOTkg3MERCYVdKSG9UT1R2?=
 =?utf-8?B?RTVHWldEc1k2NWhFTVVNT1NDOGcxQlpSTWorOWFBRkNua1BTVklSbWFGeC92?=
 =?utf-8?B?T2Q0ZjdabE42QlZ5Z3p3cHBNRkY5ZW5xczBZcldIZEpZL2F3V2ZPQ0w5eUJh?=
 =?utf-8?B?L0xjMHR1T2gyUzl5ZHlIbGZXZUNDVG1rWS9KQzE1YXRNUXVTejMrTFEzUjll?=
 =?utf-8?B?aHhGUEd5VlNEYUU0Zkx2ZnJTamp1M24zNWZ1K2ZkZVdtclluNjZWakNDa0ZN?=
 =?utf-8?B?WE00V09VN2ZESklYZHpBSU5mVS81UnZpeWpVKzQ0d0oxdDRxKzVmZVRTMmFt?=
 =?utf-8?B?bk0zazJsb3dnSldFWXNCTEp1RUl2U1prUGwvWjdMVmxnTEpGSUtieXZSTFcr?=
 =?utf-8?B?bFREYUdHK2hSUGF1c0s2TFNFN1VjZ0w5dVRyN3RwalhrbWJtbmIrZkRZU3RI?=
 =?utf-8?B?NU5RM0FYZDM4NTFBMTBZdDd5Z1lCYms0NjVxQnFGUmVOR0srVEZzcGMzUnVl?=
 =?utf-8?B?VlJzZmNkblY2VkVYdFZvOTRSK3J3MDFka3ZhQ3dFQVR4OFVLUHAyVWlWSzlz?=
 =?utf-8?B?SVMrUVBHVFF1SlhxV084WVVabVVEVXQ0Y3NlVVBPSzlmbWE4TUx2Z01NaWZo?=
 =?utf-8?B?UitpWklhbHNDRkxOV0xJeERyUTl3Tmo3T3Q4a0tEQ3E3dDNveFNjZVQzdG1r?=
 =?utf-8?B?R1A3T3dtd3dBMlJ3ZG5XZy9KcVpLTlFLZjZqenNiVExtV3N5bHY1bDFpK2FC?=
 =?utf-8?B?TncrK2t6NXl6a2JBZWQydmxrV25uellsc3N6L2RNNW4zSE9TNkxvb01ERDg2?=
 =?utf-8?Q?C0YI4MgRT27SLWO+Vm?=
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
X-Exchange-RoutingPolicyChecked: Rgd+eyQEQD0gf5n3wW6XiQTsNFIkxyc2UpOIFd6RlzibCaavI4N1KEbz1Nigjm8XQmTsp6NEfpYUaJ/Fbge/iOMaKqYURykTjqoIzZio3TQkX6xoZFAgDB4O2PrVSHBHI4Pkjg8CK0agVsWScq8tBZLzLhs715WVTEIZD4DXmV/jridvL8+crGOdiftIZE2IIXDfDQjrnihmkq9UYwkCMz5Jm1z8SuJ28cHwIdkuAAfWGyKqEqzKgV+v9K144tiCtX4vWZr97FbM8XMB5+NNG7Oj3PMqq1jjt7/dkmQxHYexNBZxf7IkVkkqBdbRYGGuRAv7mR/Q7NMasM4+VYNBMA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fff2078-d56b-4bb8-a476-08df5aa2654c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:56:04.0431
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NlJ7AxNkJSdF2dxrlaEjlk+wq322jruTIkD2Evmfy1GVR4w6tXt17xMXX6B79NuT9Tn9lxeQNHNY8abLV3OegA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6464
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogUGllcnJlLUxvdWlzIEJv
c3NhcnQgPHBpZXJyZS1sb3Vpcy5ib3NzYXJ0QGxpbnV4LmRldj4NCj4gU2VudDogVGh1cnNkYXks
IERlY2VtYmVyIDMsIDIwMjYgOTowMyBQTQ0KPiBUbzogc2FzaGlrby1yZXZpZXdzQGxpc3RzLmxp
bnV4LmRldjsgVmlqZW5kYXIgTXVrdW5kYQ0KPiA8VmlqZW5kYXIuTXVrdW5kYUBhbWQuY29tPjsg
QmFyZCBMaWFvIDx5dW5nLWNodWFuLmxpYW9AbGludXguaW50ZWwuY29tPjsNCj4gTGlhbywgQmFy
ZCA8YmFyZC5saWFvQGludGVsLmNvbT47IFZpbm9kIEtvdWwgPHZrb3VsQGtlcm5lbC5vcmc+DQo+
IENjOiBsaW51eC1zb3VuZEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2
Ml0gc291bmR3aXJlOiBidXM6IHVzZSBwbV9ydW50aW1lX2dldF9pZl9hY3RpdmUoKSBpbg0KPiBz
ZHdfaGFuZGxlX3NsYXZlX2FsZXJ0cygpDQo+IA0KPiBPbiAxMi8zLzI2IDEzOjExLCBzYXNoaWtv
LWJvdEBrZXJuZWwub3JnIHdyb3RlOg0KPiA+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRp
b24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDIgcG90ZW50aWFsDQo+ID4gaXNzdWVzIHRvIGNv
bnNpZGVyOg0KPiA+IC0gW0hpZ2hdIHNvdW5kd2lyZTogYnVzOiBlYXJseSByZXR1cm4gaW4gc2R3
X2hhbmRsZV9zbGF2ZV9hbGVydHMoKSBkcm9wcw0KPiA+ICAgYWxlcnRzDQo+ID4gLSBbSGlnaF0g
c291bmR3aXJlOiBidXM6IGVhcmx5IHJldHVybiBpbiBzZHdfaGFuZGxlX3NsYXZlX2FsZXJ0cygp
IGhhbmdzDQo+ID4gICBxY29tIElSUQ0KPiA+IC0tDQo+ID4NCj4gPiBjb21taXQgMWZjMGYxZDNl
YWNmZGJhYTY5YjAzODgzMTExY2QyNjYyZTEyMzIzYQ0KPiA+IEF1dGhvcjogVmlqZW5kYXIgTXVr
dW5kYSA8VmlqZW5kYXIuTXVrdW5kYUBhbWQuY29tPg0KPiA+DQo+ID4gc291bmR3aXJlOiBidXM6
IHVzZSBwbV9ydW50aW1lX2dldF9pZl9hY3RpdmUoKSBpbiBzZHdfaGFuZGxlX3NsYXZlX2FsZXJ0
cygpDQo+ID4NCj4gPiBUaGlzIGNvbW1pdCBjaGVja3MgdGhlIG1hbmFnZXIgZGV2aWNlIHdpdGgg
cG1fcnVudGltZV9nZXRfaWZfYWN0aXZlKCkNCj4gPiBiZWZvcmUgY2FsbGluZyBwbV9ydW50aW1l
X3Jlc3VtZV9hbmRfZ2V0KCkgb24gdGhlIHNsYXZlIGluDQo+ID4gc2R3X2hhbmRsZV9zbGF2ZV9h
bGVydHMoKSwgcmVxdWVzdGluZyBhbiBhc3luYyByZXN1bWUgYW5kIHJldHVybmluZyAwDQo+ID4g
ZWFybHkgd2hlbiB0aGUgbWFuYWdlciBpcyBub3QgUlBNX0FDVElWRS4NCj4gPg0KPiA+PiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9zb3VuZHdpcmUvYnVzLmMgYi9kcml2ZXJzL3NvdW5kd2lyZS9idXMu
Yw0KPiA+PiBpbmRleCAxNWM2NmVmZmJmNGY0Li44MmQ0OTAyYmUwYzllIDEwMDY0NA0KPiA+PiAt
LS0gYS9kcml2ZXJzL3NvdW5kd2lyZS9idXMuYw0KPiA+PiArKysgYi9kcml2ZXJzL3NvdW5kd2ly
ZS9idXMuYw0KPiA+PiBAQCAtMTY2NywxNSArMTY2Nyw1NSBAQCBzdGF0aWMgaW50IHNkd19oYW5k
bGVfc2xhdmVfYWxlcnRzKHN0cnVjdA0KPiBzZHdfc2xhdmUgKnNsYXZlKQ0KPiA+PiAgCXU4IGJ1
ZiwgYnVmMlsyXTsNCj4gPj4gIAlib29sIHBhcml0eV9jaGVjazsNCj4gPj4gIAlib29sIHBhcml0
eV9xdWlyazsNCj4gPj4gKwlib29sIGhhdmVfcG1fcmVmID0gZmFsc2U7DQo+ID4+ICsJYm9vbCBo
YXZlX21ncl9yZWYgPSBmYWxzZTsNCj4gPj4gKwlzdHJ1Y3QgZGV2aWNlICptZ3JfZGV2ID0gc2xh
dmUtPmJ1cy0+ZGV2LT5wYXJlbnQ7DQo+ID4+DQo+ID4+ICAJc2R3X21vZGlmeV9zbGF2ZV9zdGF0
dXMoc2xhdmUsIFNEV19TTEFWRV9BTEVSVCk7DQo+ID4+DQo+ID4+IC0JcmV0ID0gcG1fcnVudGlt
ZV9nZXRfc3luYygmc2xhdmUtPmRldik7DQo+ID4+ICsJcmV0ID0gcG1fcnVudGltZV9nZXRfaWZf
YWN0aXZlKG1ncl9kZXYpOw0KPiA+PiArCWlmIChyZXQgPT0gMCkgew0KPiA+PiArCQkvKg0KPiA+
PiArCQkgKiBQYXJhbm9pYSBjaGVjayBiYXNlZCBvbiBjb2RlIGFuYWx5c2lzOiB0aGlzIHBhdGgg
aXMgb25seQ0KPiA+PiArCQkgKiBmdW5jdGlvbmFsbHkgc2lnbmlmaWNhbnQgd2hlbiB0aGUgbWFu
YWdlciBpcyBpbg0KPiBSUE1fU1VTUEVORElORy4NCj4gPj4gKwkJICogSW4gdGhhdCBzdGF0ZSwg
cnVudGltZV9zdXNwZW5kKCkgbWF5IGJlIGJsb2NrZWQgaW4NCj4gPj4gKwkJICogY2FuY2VsX3dv
cmtfc3luYygpIHdhaXRpbmcgZm9yIHRoaXMgd29yayB0byBmaW5pc2gsIHdoaWxlIHRoaXMNCj4g
Pj4gKwkJICogd29yayB3b3VsZCBibG9jayBpbiBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0KCkg
d2FpdGluZw0KPiBmb3IgdGhlDQo+ID4+ICsJCSAqIG1hbmFnZXIgdG8gY29tcGxldGUgaXRzIHN1
c3BlbmQgLSBhIGNpcmN1bGFyIGRlcGVuZGVuY3kgdGhhdA0KPiA+PiArCQkgKiBuZWl0aGVyIHNp
ZGUgY2FuIGJyZWFrLiBSZXR1cm5pbmcgZWFybHkgYnJlYWtzIHRoZSBkZWFkbG9jay4NCj4gPj4g
KwkJICoNCj4gPj4gKwkJICogSW4gUlBNX1JFU1VNSU5HIG9yIFJQTV9TVVNQRU5ERUQgdGhlIGVh
cmx5IHJldHVybiBpcw0KPiBoYXJtbGVzcy4NCj4gPj4gKwkJICogVGhpcyBpc3N1ZSBoYXMgbm90
IGJlZW4gb2JzZXJ2ZWQgaW4gcHJhY3RpY2U7IGl0IGlzIGlkZW50aWZpZWQNCj4gPj4gKwkJICog
dGhyb3VnaCBjb2RlIGFuYWx5c2lzLg0KPiA+PiArCQkgKg0KPiA+PiArCQkgKiBSZXF1ZXN0IGFu
IGFzeW5jIHJlc3VtZSBhcyBhIGJlc3QtZWZmb3J0IHJlY292ZXJ5OiBmb3INCj4gPj4gKwkJICog
d2FrZS1jYXBhYmxlIENMS19TVE9QX01PREUgcGVyaXBoZXJhbHMgdGhlIGNsb2NrLXN0b3ANCj4g
d2FrZQ0KPiA+PiArCQkgKiBtZWNoYW5pc20gcmUtYXNzZXJ0cyB0aGUgYWxlcnQgYWZ0ZXIgbWFu
YWdlciByZXN1bWVzOyBmb3INCj4gb3RoZXINCj4gPj4gKwkJICogcGVyaXBoZXJhbHMgcG1fcmVx
dWVzdF9yZXN1bWUoKSBlbnN1cmVzIHRoZSBtYW5hZ2VyIGRvZXMNCj4gbm90DQo+ID4+ICsJCSAq
IHJlbWFpbiBzdXNwZW5kZWQgYWZ0ZXIgY29tcGxldGluZyB0aGUgb25nb2luZyBzdXNwZW5kLg0K
PiA+PiArCQkgKi8NCj4gPj4gKwkJcG1fcmVxdWVzdF9yZXN1bWUobWdyX2Rldik7DQo+ID4+ICsJ
CWRldl93YXJuKCZzbGF2ZS0+ZGV2LCAiQWxlcnQgZGVmZXJyZWQ6IG1hbmFnZXIgbm90DQo+IFJQ
TV9BQ1RJVkVcbiIpOw0KPiA+PiArCQlyZXR1cm4gMDsNCj4gPj4gKwl9DQo+ID4NCj4gPiBbU2V2
ZXJpdHk6IEhpZ2hdDQo+ID4gQ2FuIHJldHVybmluZyAwIGhlcmUgZHJvcCBwZXJpcGhlcmFsIGFs
ZXJ0cyBkdXJpbmcgcnVudGltZSByZXN1bWUgYW5kDQo+ID4gY2xvY2stc3RvcCBzdXNwZW5kPw0K
PiA+DQo+ID4gcG1fcnVudGltZV9nZXRfaWZfYWN0aXZlKG1ncl9kZXYpIHJldHVybnMgMCB3aGVu
ZXZlciBtZ3JfZGV2IGlzIG5vdA0KPiA+IFJQTV9BQ1RJVkUsIHdoaWNoIGluY2x1ZGVzIFJQTV9S
RVNVTUlORy4gIEluIHJwbV9yZXN1bWUoKSwgbWdyX2Rldg0KPiBzdGF5cw0KPiA+IGluIFJQTV9S
RVNVTUlORyB1bnRpbCB0aGUgbWFuYWdlcidzIHJ1bnRpbWVfcmVzdW1lIGNhbGxiYWNrIHJldHVy
bnMsIGFuZA0KPiA+IGNhbGxpbmcgcG1fcmVxdWVzdF9yZXN1bWUobWdyX2RldikgaW4gdGhhdCBz
dGF0ZSBpcyBhIG5vLW9wIHJldHVybmluZw0KPiA+IC1FSU5QUk9HUkVTUy4NCj4gPg0KPiA+IEFs
bCB0aHJlZSBpbi10cmVlIG1hbmFnZXJzIChBTUQsIEludGVsL0NhZGVuY2UsIGFuZCBRdWFsY29t
bSkgcmVzdGFydCB0aGUNCj4gPiBTb3VuZFdpcmUgY2xvY2sgYW5kIGhhdmUgaW50ZXJydXB0cyBl
bmFibGVkIHdoaWxlIG1ncl9kZXYgaXMgc3RpbGwgaW4NCj4gPiBSUE1fUkVTVU1JTkcuICBPbiBB
TUQsIGFtZF9yZXN1bWVfcnVudGltZSgpIGV4aXRzIGNsb2NrIHN0b3AgdmlhDQo+ID4gYW1kX3Nk
d19jbG9ja19zdG9wX2V4aXQoKSB3aGlsZSBSUE1fUkVTVU1JTkc7IGlmIGEgd2FraW5nIHBlcmlw
aGVyYWwNCj4gPiByZXBvcnRzIEFMRVJULCBhbWRfc2R3X2lycV90aHJlYWQoKSBzY2hlZHVsZXMg
YW1kX3Nkd193b3JrIGFuZCBjbGVhcnMNCj4gPiBBQ1BfU1dfU1RBVEVfQ0hBTkdFX1NUQVRVU18w
VE83IGFuZA0KPiBBQ1BfU1dfU1RBVEVfQ0hBTkdFX1NUQVRVU184VE8xMS4NCj4gPg0KPiA+IFJl
dHVybmluZyAwIHdpdGhvdXQgY2xlYXJpbmcgU0RXX1NDUF9JTlQxIGRyb3BzIHRoZSBhbGVydCwg
YW5kIGJlY2F1c2UNCj4gPiBBTUQgcGVyZm9ybXMgbm8gcG9zdC1yZXN1bWUgc3RhdHVzIHJlLXBv
bGwsIHRoZSBwZXJpcGhlcmFsIHJlbWFpbnMgbGF0Y2hlZA0KPiA+IGluIFNEV19TTEFWRV9BTEVS
VCB3aXRoIGZ1dHVyZSBzdGF0ZS1jaGFuZ2UgYWxlcnRzIHN1cHByZXNzZWQuICBUaGUgc2FtZQ0K
PiA+IGxvc3Mgb2NjdXJzIG9uIGNsb2NrLXN0b3AtbW9kZS0wIG1hbmFnZXJzIHdoZW4gbWdyX2Rl
diBpcw0KPiBSUE1fU1VTUEVORElORw0KPiA+IG9yIFJQTV9TVVNQRU5ERUQsIGFzIHBtX3JlcXVl
c3RfcmVzdW1lKCkgdHJpZ2dlcnMgYSBkZWZlcnJlZCByZXN1bWUNCj4gPiB3aXRob3V0IGEgd2Fr
ZSBwdWxzZSBvciBwb3N0LXJlc3VtZSBhbGVydCByZS1kaXNwYXRjaC4NCj4gDQo+IEkgZGlkbid0
IHJlYWxpemUgdGhhdCB0aGlzIHNlZW1pbmdseSBoYXJtbGVzcyByZXR1cm4gMCBjb3VsZCBnZXQg
aW4gdGhlDQo+IHdheSBvZiBpbnRlcnJ1cHQgaGFuZGxpbmcuLi4gVWdoLg0KPiANCj4gSXQncyBw
b3NzaWJsZSB0aGUgc2FtZSBwcm9ibGVtIHJlcG9ydGVkIGFib3ZlIG9jY3VycyBvbiBJbnRlbCBo
YXJkd2FyZS4NCj4gSSB2YWd1ZWx5IHJlbWVtYmVyIHRoYXQgdGhlIENhZGVuY2UgSVAgd2lsbCBv
bmx5IHRocm93IGFuIGludGVycnVwdCB3aGVuDQo+IHRoZSBwZXJpcGhlcmFsIHN0YXR1cyBjaGFu
Z2VzIGZyb20gQVRUQUNIRUQgdG8gQUxFUlQuIElmIHdlIHJldHVybg0KPiB3aXRob3V0IGRlYWxp
bmcgd2l0aCB0aGUgaW50ZXJydXB0IHJlZ2lzdGVycywgaXQncyBwb3NzaWJsZSB0aGF0IHRoZQ0K
PiBhbGVydCBpcyBub3QgaGFuZGxlZCBhIHNlY29uZCB0aW1lLg0KPiANCj4gQmFyZCwgZG8geW91
IGhhcHBlbiB0byByZW1lbWJlciB0aGUgZGV0YWlscyBvZiB0aGUgaW50ZXJydXB0IGhhbmRsaW5n
PyBJDQo+IG5vIGxvbmdlciBoYXZlIGFjY2VzcyB0byB0aGUgZG9jdW1lbnRhdGlvbi4NCg0KU29y
cnkgZm9yIHRoZSBsYXRlIHJlcGx5LiBZb3VyIG1lbW9yeSBpcyBjb3JyZWN0LiBUaGUgcGVyLXBl
cmlwaGVyYWwNCmJpdHMgaW4gQ0ROU19NQ1BfU0xBVkVfSU5UU1RBVDAvMSBhcmUgc2V0IG9uIHN0
YXRlIHRyYW5zaXRpb25zICh0bw0KTm90QXR0YWNoZWQvQXR0YWNoZWQvQWxlcnQvUmVzZXJ2ZWQp
LCBhbmQgdGhlIENETlNfTUNQX0lOVF9TTEFWRV9BTEVSVA0KYml0IGluIENETlNfTUNQX0lOVFNU
QVQgaXMgcmFpc2VkIHdoZW4gYSBwZXJpcGhlcmFsIHRyYW5zaXRpb25zIHRvIHRoZQ0KQWxlcnQg
c3RhdGUuIEEgcGVyaXBoZXJhbCB0aGF0IHN0YXlzIGluIEFMRVJUIGRvZXMgbm90IHJhaXNlIGEg
bmV3DQppbnRlcnJ1cHQuIENETlNfTUNQX1NMQVZFX1NUQVQgcmVwb3J0cyB0aGUgc3RhdHVzIGZy
b20gdGhlIGxhc3QgUElORw0KZnJhbWUsIGJ1dCBpdCBpcyBvbmx5IGEgc3RhdHVzIHJlZ2lzdGVy
Lg0KDQpjZG5zX3VwZGF0ZV9zbGF2ZV9zdGF0dXNfd29yaygpIGNsZWFycyBDRE5TX01DUF9JTlRT
VEFUIGFuZA0KQ0ROU19NQ1BfU0xBVkVfSU5UU1RBVDAvMSBiZWZvcmUgY2FsbGluZyBzZHdfaGFu
ZGxlX3NsYXZlX3N0YXR1cygpLiBJZg0Kc2R3X2hhbmRsZV9zbGF2ZV9hbGVydHMoKSB0aGVuIHJl
dHVybnMgd2l0aG91dCByZWFkaW5nIGFuZCBjbGVhcmluZw0KU0RXX1NDUF9JTlQxLCB0aGUgQ2Fk
ZW5jZSBJUCB3aWxsIG5vdCBzaWduYWwgdGhhdCBBTEVSVCBhZ2Fpbi4NCg0KVGhlIG9ubHkgdGhp
bmcgdGhhdCB3b3VsZCBwaWNrIGl0IHVwIGxhdGVyIG9uIEludGVsIHBsYXRmb3JtcyBpcw0KYXR0
YWNoX2R3b3JrLiBpbnRlbF9zdGFydF9idXMoKSwgaW50ZWxfc3RhcnRfYnVzX2FmdGVyX3Jlc2V0
KCkgYW5kDQppbnRlbF9zdGFydF9idXNfYWZ0ZXJfY2xvY2tfc3RvcCgpIHNjaGVkdWxlIGl0LCBh
bmQgMTAwbXMgbGF0ZXIgaXQNCnJlLXJlYWRzIENETlNfTUNQX1NMQVZFX1NUQVQgYW5kIGNhbGxz
IHNkd19oYW5kbGVfc2xhdmVfc3RhdHVzKCkgd2l0aA0KdGhlIGN1cnJlbnQgc3RhdHVzLiBUaGF0
IG9ubHkgaGFwcGVucyBhZnRlciBhIG1hbmFnZXIgcmVzdW1lLCB0aG91Z2gsDQphbmQgaXQgaXMg
YSBzaWRlIGVmZmVjdCBvZiB0aGUgSW50ZWwgZHJpdmVyLiBJdCBpcyBub3Qgc29tZXRoaW5nIHRo
ZQ0KQ2FkZW5jZSBJUCBkb2VzIGJ5IGl0c2VsZi4NCg0KVGhhbmtzLA0KQmFyZA0KDQo+IEFkZGlu
ZyBWaW5vZCBhcyB3ZWxsIHNpbmNlIHRoZSBib3Qgc2VlbXMgdG8gZHJvcCBwZW9wbGUgaW4gVG86
IGFuZCBDQzoNCj4gDQo+ID4gW1NldmVyaXR5OiBIaWdoXQ0KPiA+IERvZXMgdGhpcyBlYXJseSBy
ZXR1cm4gZGVhZGxvY2sgc3dybV9ydW50aW1lX3N1c3BlbmQoKSBhbmQgaGFuZw0KPiA+IHFjb21f
c3dybV9pcnFfaGFuZGxlcigpIG9uIFF1YWxjb21tIG1hbmFnZXJzPw0KPiA+DQo+ID4ga3dvcmtl
ciAvIFBNICAgICAgICAgICAgICAgICAgICAgICAgICAgIHFjb21fc3dybV9pcnFfaGFuZGxlcigp
DQo+ID4gc3dybV9ydW50aW1lX3N1c3BlbmQoKQ0KPiBbU1dSTV9JTlRFUlJVUFRfU1RBVFVTX1NM
QVZFX1BFTkRfSVJRXQ0KPiA+ICAgLyogY3RybC0+ZGV2IGlzIFJQTV9TVVNQRU5ESU5HICovICAg
ICBkbyB7DQo+ID4gICAvKiBjbG9ja19zdG9wX25vdF9zdXBwb3J0ZWQ6ICovICAgICAgICAgc2R3
X2hhbmRsZV9zbGF2ZV9zdGF0dXMoKQ0KPiA+ICAgLyogICBza2lwcyBzZHdfYnVzX2Nsa19zdG9w
KCkgKi8gICAgICAgICAgc2R3X2hhbmRsZV9zbGF2ZV9hbGVydHMoKQ0KPiA+ICAgZGlzYWJsZV9p
cnEoY3RybC0+aXJxKSAgICAgICAgICAgICAgICAgICAgICBwbV9ydW50aW1lX2dldF9pZl9hY3Rp
dmUoKSA9PSAwDQo+ID4gICAgIDwtLSBibG9ja3MgZm9yZXZlciAgICAgICAgICAgICAgICAgICAg
ICAgIGRldl93YXJuKC4uLik7IHJldHVybiAwOw0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC8qIFNEV19TQ1BfSU5UMSBuZXZlciBjbGVhcmVkICovDQo+ID4g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY2xlYXIgJiByZS1yZWFk
IElOVEVSUlVQVF9TVEFUVVMNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgfSB3aGlsZSAoaW50cl9zdHNfbWFza2VkKTsNCj4gPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICA8LS0gc3BpbnMgZm9yZXZlcg0KPiA+DQo+ID4gc3dybV9y
dW50aW1lX3N1c3BlbmQoKSBuZXZlciBtYXNrcw0KPiBTV1JNX0lOVEVSUlVQVF9TVEFUVVNfU0xB
VkVfUEVORF9JUlENCj4gPiBhbmQgc2tpcHMgc2R3X2J1c19jbGtfc3RvcCgpIHdoZW4gY3RybC0+
Y2xvY2tfc3RvcF9ub3Rfc3VwcG9ydGVkIGlzIHNldA0KPiA+IChmb3IgYW55IHBlcmlwaGVyYWwg
d2l0aCBjbGtfc3RvcF9tb2RlMSkuICBXaXRoIFBJTkcgZnJhbWVzIHN0aWxsIHJ1bm5pbmcNCj4g
PiBhbmQgU0RXX1NDUF9JTlQxIGxlZnQgdW5jbGVhcmVkLA0KPiBTV1JNX0lOVEVSUlVQVF9TVEFU
VVNfU0xBVkVfUEVORF9JUlENCj4gPiBzdGF5cyBhc3NlcnRlZCBvbiBldmVyeSBsb29wIGl0ZXJh
dGlvbiwgZmxvb2RpbmcgdW5yYXRlbGltaXRlZCBkZXZfd2FybigpDQo+ID4gbWVzc2FnZXMgd2hp
bGUgZGlzYWJsZV9pcnEoKSBibG9ja3MgZm9yZXZlciB3YWl0aW5nIGZvciB0aGUgSVJRIHRocmVh
ZC4NCj4gPg0KDQo=
