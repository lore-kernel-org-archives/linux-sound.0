Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797822832;
	b=R07X+OT+H2JiyDGZsdn+UpKyzybrOhxQtAAr0W7/uBS1JFBtLmAX5zlTlFDCgouPGGx2
	 +fPAD/FZSqZ+G0B1191OsAuDUAsvbKsrb4bXJ3fofqhLuHJci7r+9HqJ6gzsA0/iBcC2n
	 t+vn3p/x43Aotxk7tt+IjChYlKAaHfjucWdxN83vF+VLDAUE13FdISTTvL9P+qlFdEsyC
	 eQSgcmJvFVvLe9u0RvcOJl9rvkK2ANRfQNtsTo961SCXKCJKdwEPglrA3xjbl3TMDglk8
	 mYUEEOE2ubc4rJoZcfWrImxv9TH9tw0A4H4W3i24UVdpGpqhdJwvP26eOjm5IDWIREA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822832;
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
	bh=OW3+IFJ0GonRQ0klj9k04avITeziBDHZHa6vMVP6GbE=;
	b=e5Vt44gkqGwpqdMNWdH5CljKbkIM1edptAzAEdpjNAcoK77XihFLrjodKSCxTarENeSD
	 Qm7N1uy0z+1z7+cOia8rxSDm8ovZjl2uLByZKkk+VD7I6T7fZD7a6oRXXhq5pgqyIgGxr
	 Vd62wVHNjPbUw+L4pYxXqNJY1S8qSRSm0ePde3KcVhOkK8xb2ual2EtkfxnZJcTcQpAmx
	 R6ThYv862EpEPS0PbEWm+vx+6fC40itNPgrMfoZQonpe6UBawlHXb5w4YtbF6DLID8O07
	 C0myvbXoLzo/z3wwLc9ho7wNZOZfezlKaAGUXbRdXH5YhirlfqCYxnR2ystrVzFCoPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gWA47GQV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC35606A31A;
	Mon, 21 Dec 2026 03:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gWA47GQV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822831; x=1829358831;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OW3+IFJ0GonRQ0klj9k04avITeziBDHZHa6vMVP6GbE=;
  b=gWA47GQVKXaVe8tXkEU5gFWyVpKP645NN6SVZNe0+h/EivuPrq8vFPRX
   CAP4uayIUFC6RPg3vemSQzElRToo1MVdyFEbFPmhg+9EYPyELU/JbaxgR
   XNVg0bIbFsI9cGE4SSd0T/m5EkHdjHKoOk2dWrXpa5H9+SfdWDT9YxVqB
   JJpZfMrzXgEo+DRVBV9w7q42SdYqIFqHd0jLMHjoyXcGcpY4haAiXLiTW
   CLG2e6M0DELI152mLtzLsJ8aH/0Qm8eswVoRjIgCCeAZNPpJJNWqHSeGx
   0wq0M6hLMn/ulHziZjexUvbMQw4bA8vFYb5/YQCfg2sR4E4++M7yMInbY
   Q==;
X-CSE-ConnectionGUID: 7hSH0F6MSImYBDfYgKSB+w==
X-CSE-MsgGUID: l9ylTsUqSy+p37xB/KqyQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6916653"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6916653"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:13:51 -0800
X-CSE-ConnectionGUID: kAF8AJD6RPGaA9ETkKIM8A==
X-CSE-MsgGUID: f3wasyUrQZai7iyF0one2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18630580"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:13:50 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:13:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 19:13:50 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.30) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:13:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pv4J15O6V2002pu37pJXv/goawbu9oJnTDli2+okeN7pAvROs4NwNNxSRu461qfgDuxiOsjs4YNvaopYgvKibGqmFfF3jzOQoqitRO6cDRm922sKpMMmdeDdMOhPEM/QQatLg+JXZlRen97m9Sn5MOo+4Z02nB/rqUySfQikCp0J+yS97QOH5mTHwDNe+BrfeopTIjLuSKh7H98wwOFwDRXXQIUqE8ZjP1bcX3f3IRvtowqeof9Aso2O9+Kt9nHMPMR5Wehs7RiedHSkt5VaxCPmAi13n7F82/9uFuzJnPjo5BeufSZ+KnMYt/gFU/FtEnMiua5kzH5qhExRq/Xcmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OW3+IFJ0GonRQ0klj9k04avITeziBDHZHa6vMVP6GbE=;
 b=y4c4z7xaMAN+9BN9vT/WhWbePY9Bs5moGooQJW7dXOGz1bMB6Ei7t4eJBvJo/DHOOSAQP35uaG1kLOBkHwfEpGB8bs+pagxusU3GT39eZ6DBessGksb2WcqQGXpr0oJ3UL1PyO2OcD/iH+Ka9ziBtW0kUY/xZUanZZFY14N3Omvi9wcQrWQRuTe6sqODd0x+e6l48COyVYIRX25YqSMoOJU+X/l6dlTBWgK6fM17QOl8DIjjxq46dkgtDxcJWjvpyb1OdBzTEWmJha/905Xe3InDpFD4UJqSvLYLYbG5lHfP2retglT8N61xMGjvqIDnd9Bt5B7wTSgA1aaDF9Xeow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by CO1PR11MB4977.namprd11.prod.outlook.com (2603:10b6:303:6d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:13:43 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:13:43 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, "vkoul@kernel.org" <vkoul@kernel.org>,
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
Thread-Index: AQHdjhhhVfKprIA93U6q1VEQLTLF8bdhSnwAgAAdKwCAAG70gIAASmbwgABhMYCAAATqgIAABggAgARIWAA=
Date: Mon, 21 Dec 2026 03:13:42 +0000
Message-ID: <SJ2PR11MB8424548C7D2FCBC20B152386FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
 <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
 <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
In-Reply-To: <ae148527-7147-4849-92fe-0feecd1b019e@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|CO1PR11MB4977:EE_
x-ms-office365-filtering-correlation-id: de8b3ecf-d17b-4594-a999-08df5f106b0b
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|7416014|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|261022113327099003|261022075727099003|261026121527099003|6133799003|56012099006|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: vMoYhWFu0ujlAiWselJTKWZ5PshT5hwjCfNr8WksNyg3xEH0iJKYTY9es5Cxlb2bp9M/xzriXt7Xz2gn+oMUC1lH/cRovBB4CP3fUQTIWLPo4vhxNw2Vv8s84X+uAOkG9m4G2bzdVnE2hrw0vy+o4FV0o2dHEwBA4IIt+6otb3UngOP9MTjzMNSvgJkByojEwGaoFhB0efGMF/9LPQWr3UmqZp+6QLWmlu8RZ9eH7EGa1kkSn/S8WY2mgEbt/sBW3oLDl1hnER0q9FBCMI9H7RUJ+rwkP/Ql2SYUb2r6XkxqpK4c4+umlusfVn10iA8YY7VBidCf90bOPqxEbgKMrOfYe+EjrhTam+tLBdcm+2sV8iLDY+tbMHRu8XgBTbrLiDSoMBDGF4AQc/PfunfsT5SZWhInhcopB0fzGYWWCv/o5/KI4HXSs25i1JMnBUJhVhtqmMPWWIydoaDbrNFzVxNzI4Wn4LXqJSPdL7dpYkfmbutcK6FPgzZHD1PS0m/+Aw64e/bStxnHL192gK/636nbP3jojoBvtls71MRU4niCs3tSwOV1gag6Mmr7N0jGSxQcUfMJLFgBhH5hV4FNQJnzYqNSqDvGl63AJPffsQC2TW+usEjyTT0h00XAFynInpXAX/02wjqEA+Sl4sWG9T2LmHtNFtyq31uWhjpL8ab6FGMAyns8va4vwI+1E6WWe5JFNUEgUUkj3YtXYV1yfvcJkMfxbrKt96Dt3uy+cjY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022113327099003)(261022075727099003)(261026121527099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dW0wL3VwU2QrZUVtcUt1K09KYWVqeGZQbHdpTkR4cWRvd0VvUXRuYXdPbmpi?=
 =?utf-8?B?T3IwU1BtSUdUamhMUW5ReUU4NjNTRzQ2eWhnRVpCeUFvdStnZXFVOXVnZW9R?=
 =?utf-8?B?eXdPdEs1aGVkMnoyNHplKzErb2ZXL2wxUzFZSU5DL1ZTenYvRlFxTXNQOUhL?=
 =?utf-8?B?a3A1Q1RNZjkxYjEyVTUya3g2dHRnQmgvRkxDZ2V6MWd3UmYzTDRCbE0yZWdR?=
 =?utf-8?B?b3NsQnVQVWFRUjZ0eExQbFhPWlNtVWpDaHhvWkkyR214RHpnUS93czRaeGFC?=
 =?utf-8?B?Z2o2dGdHSGpqUjVSUHJveXB1V2EyRzlGcmx3RGFxZFczSGV6OFlxRUR6L09Q?=
 =?utf-8?B?UlFqWW55WGlGOFczT1BuZSttejgzTFBjQlU1K0FtWmZ5R25MYm9IUTlLQnIz?=
 =?utf-8?B?QUkyTm4vcGxuMnJ6M2Rjdy83YlF5OGZwekJHczNQa21udTNSRHY5WUZOaXY5?=
 =?utf-8?B?UVluN0c1OVUyNElzakF0ekJOc3NZWEVkcDMxUm5SeGR1NElKcVdTa010d2Nn?=
 =?utf-8?B?dDBVVUprdm9IcTlKWDI4NU5tTCt0RENibUJOK2FQZUVORW5ub3EyVFZLaFMw?=
 =?utf-8?B?ZDhOOXhmSnVlRGNYd3dxZlF0eHJ1V1pqYmtqYWVWT3hwTWlqenNYY24vVFVU?=
 =?utf-8?B?cjl4eEJGNDhtRjBjZ2ZHUnhMeHM5MG1hZUc4Nm1rcmlKUzBuUXlEdzRNYmRH?=
 =?utf-8?B?T0FuOHZOWTJYZ1ZzUDFsVms3TmRYV05xcG1Rb0U3Ums1QnNEOS90Yi9lR0Jt?=
 =?utf-8?B?VENiQ2o2aUNyM3hyVkV1K3VaZ1kzTkgzRTgxOWFUZ2pDVE5Rb1M1WC9OTS9T?=
 =?utf-8?B?SElFT2lmY1ZrMGlyVDl0Tmc4cm9Lei9JaEM3bExrSUxzcnFKZ3VnZ2RvTEh1?=
 =?utf-8?B?Nmw4WXZwY0ZXalVoVzR1TEl4OVBKK2Z6WHZMVGRSODVTckZld0pLU0tQU2Nr?=
 =?utf-8?B?SFJUSklxNEgveWJETWdJNXo5UVplK1NubWE3QkFWb1VoZ3ppeitVcDlQcjdp?=
 =?utf-8?B?UlFyWVR1eUFoM2liekMyN1ZJa0Fncy9hRzg2ckFKWUVmamZZRXRxbHQxQzRG?=
 =?utf-8?B?ak5RSk1IODNWeTltN0tXa3R3RmVMekZmenZtYk1GSy9rNG1wMS9VaHZiN2M2?=
 =?utf-8?B?aG1Vc2tVMVlHdUJtaTFXcUQ4TWpyYUxMbUVqL1NIRHNxbHRpMTdsYTFYcGxB?=
 =?utf-8?B?S2drc3VMYVA4S0FETFFsMlltMHhQQmdtbEJLWm9jenpRckUraDF0dGVCUzVs?=
 =?utf-8?B?djl1OWpET1NhSjhyTzhtbEFLK1JGYkw0bnAveTBVd2hiTk14ZWpmRm0zWUpW?=
 =?utf-8?B?SHpDSXppZVhBZUtITXJVU2w4Q0drTDNVV3J5OW15ckhydC9CWWdpT3AxQU9i?=
 =?utf-8?B?UElJWnR2NC9hc0RkSzJadXNWNEgvaHNGV21ldXRHQlRlbEJEODdDbCtkRGJR?=
 =?utf-8?B?Q1ZiVm9OWUZnT1ZKVGd1UldaYUhFdkw4OFUwbXZRQnFtdXIrTWp6UEVaUGJC?=
 =?utf-8?B?L25pWGJWQ1FLQW9lWGNiNjN5N2dIa1VjTi9FTTF2bmJ1ZS9XN1NDRUtTSmJJ?=
 =?utf-8?B?UFAwQ0VDYlZnS3p0MHh1Z0RuTExCU3B6NUVzWjg0SFBYaGdrTmFObDQvV2VY?=
 =?utf-8?B?NUd1NVoybm04cUR1YzVsOEFTMitJMkk5bDVrWFpyTXYxOUpLOFl4NVQ4c3lU?=
 =?utf-8?B?MmdlazBKblhsRURFcElvRitQVUFxOStzVWw5a1d3YnZua1ZJWlBHWW50UmVm?=
 =?utf-8?B?dGl4S2E4QUlYZ1o5emtrVHZhTXkyZXNwelBCelJUZnRYMExaaHZoODJyYldP?=
 =?utf-8?B?ZXlhN0JDOVE4WUp6ZmhGN1VrNkUvRllIaWsvZXlDY3dGaVVTa0FIU1Rndy9j?=
 =?utf-8?B?VldzTnJrcFR0Mk9jOFc1M205T1k2NGlMTzV6Y0gzSVZmd2sxOTFUY3N0TFNB?=
 =?utf-8?B?M3l5UGExOUhiVUNYem1IVTdUVzBSdGg5U0JSTUtaekZSMXorZEpUODN5WVNR?=
 =?utf-8?B?eWJFTnZhZ2VUcHhac1pyZEdaV3dHbmN5dGRSQTA4L08xRkl1a1ExSVVmekpy?=
 =?utf-8?B?eTd2RGozWC9BejhKWWRpc2hMczNjNlg5dXduU2NKMXNQbGd0OGRhZXM2OUdO?=
 =?utf-8?B?ZXJBSEZUa3ltZGdDRDJSZy9QMm9JaHBPdUJNNnBIdVliOFJpekg5LzRYa2lR?=
 =?utf-8?B?eXJuK0dOenJISElLUlhRaHhlSlBOTTN4dFhzQ01WVi9vWVIwMlcxblRheTN0?=
 =?utf-8?B?T0hmOEVHMUkyOWRhNmMvRm0wVW5jLzV1eGFaSUNxVnhJZ2Zma3BLZ0plb1Q0?=
 =?utf-8?Q?jrzX2ulsq1cN5edcou?=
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
X-Exchange-RoutingPolicyChecked: NV388kZ9Atnf6VShhimsqCBbKMgYwwRl9YpCcyE7E6AC8iFcDJe4LkiUKCiU8jJ6pfqA6tn1YuOjPECz+mBVEc45PSIn8YC2GbxR5H/9m2Fh5XP18+aa8tSn3xfteQG9HAd/SOGQYAg3HjgfdvlWk32k9lSHCMJbx7fJ43SzKZ62vHN4oaTusulFv7S10dC6s96hA4+lM8LobC9n+9uVcT7zcFYju+IgLPZimhzrL+Akml3I9kvIed+VaNkN0R7ZmNAo90K7om9YtvkCm505DYnhbD4WUpD93IYbo0E75DrTpKIU99jdtKArukZWYHYMSRlt0N2CjK7RTNdN5OwK2A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de8b3ecf-d17b-4594-a999-08df5f106b0b
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 03:13:42.9811
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DcNTUS/3LkPgcft0q0teI1M09ufV6EziX31sSSG15ihaItzwMmhGAchE7xzX8hii/TI5kDDTWOfuyypTGdfk6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4977
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTXVrdW5kYSxWaWplbmRh
ciA8dmlqZW5kYXIubXVrdW5kYUBhbWQuY29tPg0KPiBTZW50OiBGcmlkYXksIERlY2VtYmVyIDE4
LCAyMDI2IDU6NDcgUE0NCj4gVG86IFBpZXJyZS1Mb3VpcyBCb3NzYXJ0IDxwaWVycmUtbG91aXMu
Ym9zc2FydEBsaW51eC5kZXY+OyBMaWFvLCBCYXJkDQo+IDxiYXJkLmxpYW9AaW50ZWwuY29tPjsg
dmtvdWxAa2VybmVsLm9yZzsgeXVuZy1jaHVhbi5saWFvQGxpbnV4LmludGVsLmNvbQ0KPiBDYzog
U3VuaWwta3VtYXIuRG9tbWF0aUBhbWQuY29tOyB2ZW5rYXRhcHJhc2FkLnBvdHR1cnVAYW1kLmNv
bTsNCj4gU3llZC5TYWJhS2FyZWVtQGFtZC5jb207IE1hcmlvLkxpbW9uY2llbGxvQGFtZC5jb207
DQo+IFBvb2ppdGhhLk5AYW1kLmNvbTsgSGFyc29yYSwgRGVlcCA8ZGVlcC5oYXJzb3JhQGRlbGwu
Y29tPjsNCj4gUmljaGFyZC5Hb25nQGFtZC5jb207IGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9y
ZzsgbGludXgtDQo+IGtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRD
SCB2MyAwOC8xMV0gc291bmR3aXJlOiBnZW5lcmljX2JhbmR3aWR0aF9hbGxvY2F0aW9uOiBmaXgN
Cj4gaHdpZHRoIGZvciBza2lwcGVkIGJsb2NrIG9mZnNldA0KPiANCj4gDQo+IA0KPiBPbiAxMi8x
OC8yNiAxNDo1NCwgUGllcnJlLUxvdWlzIEJvc3NhcnQgd3JvdGU6DQo+ID4gT24gMTIvMTgvMjYg
MTA6MDcsIE11a3VuZGEsVmlqZW5kYXIgd3JvdGU6DQo+ID4+DQo+ID4+IE9uIDEyLzE4LzI2IDA4
OjUwLCBMaWFvLCBCYXJkIHdyb3RlOg0KPiA+Pj4+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0t
DQo+ID4+Pj4gRnJvbTogUGllcnJlLUxvdWlzIEJvc3NhcnQgPHBpZXJyZS1sb3Vpcy5ib3NzYXJ0
QGxpbnV4LmRldj4NCj4gPj4+PiBTZW50OiBGcmlkYXksIERlY2VtYmVyIDE4LCAyMDI2IDY6NTMg
QU0NCj4gPj4+PiBUbzogTXVrdW5kYSxWaWplbmRhciA8dmlqZW5kYXIubXVrdW5kYUBhbWQuY29t
PjsNCj4gdmtvdWxAa2VybmVsLm9yZzsNCj4gPj4+PiB5dW5nLWNodWFuLmxpYW9AbGludXguaW50
ZWwuY29tDQo+ID4+Pj4gQ2M6IFN1bmlsLWt1bWFyLkRvbW1hdGlAYW1kLmNvbTsNCj4gdmVua2F0
YXByYXNhZC5wb3R0dXJ1QGFtZC5jb207DQo+ID4+Pj4gU3llZC5TYWJhS2FyZWVtQGFtZC5jb207
IE1hcmlvLkxpbW9uY2llbGxvQGFtZC5jb207DQo+ID4+Pj4gUG9vaml0aGEuTkBhbWQuY29tOyBI
YXJzb3JhLCBEZWVwIDxkZWVwLmhhcnNvcmFAZGVsbC5jb20+Ow0KPiA+Pj4+IFJpY2hhcmQuR29u
Z0BhbWQuY29tOyBsaW51eC1zb3VuZEB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LQ0KPiA+Pj4+IGtl
cm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gPj4+PiBTdWJqZWN0OiBSZTogW1BBVENIIHYzIDA4LzEx
XSBzb3VuZHdpcmU6DQo+ID4+Pj4gZ2VuZXJpY19iYW5kd2lkdGhfYWxsb2NhdGlvbjogZml4DQo+
ID4+Pj4gaHdpZHRoIGZvciBza2lwcGVkIGJsb2NrIG9mZnNldA0KPiA+Pj4+DQo+ID4+Pj4NCj4g
Pj4+Pj4+PiBUaGUgaHdpZHRoIGNvbXB1dGF0aW9uIGluIHNkd19jb21wdXRlX2dyb3VwX3BhcmFt
cygpIHVzZWQNCj4gYmFyZQ0KPiA+Pj4+Pj4+IHBheWxvYWRfYncgd2hlbiBjYWxjdWxhdGluZyB0
aGUgaG9yaXpvbnRhbCBjb2x1bW5zIHJlcXVpcmVkIGZvciBhDQo+ID4+Pj4+Pj4gc3RyZWFtIGdy
b3VwLiBUaGUgZ2VuZXJpYyB0cmFuc3BvcnQgcHJvZ3JhbW1pbmcgc3RhcnRzIHBheWxvYWQNCj4g
YmxvY2sNCj4gPj4+Pj4+PiBvZmZzZXRzIGZyb20gYmxvY2tfb2Zmc2V0IDEsIHNvIG9mZnNldCAw
IGlzIHNraXBwZWQuIFdpdGhvdXQNCj4gPj4+Pj4+PiBhY2NvdW50aW5nIGZvciB0aGF0IHNraXBw
ZWQgb2Zmc2V0LCBzb21lIGZyYW1lIGNvbmZpZ3VyYXRpb25zIGNhbg0KPiA+Pj4+Pj4+IHByb2dy
YW0gYW4gaHN0YXJ0L2hzdG9wIHBheWxvYWQgd2luZG93IHRoYXQgaXMgdG9vIG5hcnJvdy4NCj4g
Pj4+Pj4+Pg0KPiA+Pj4+Pj4+IEludHJvZHVjZSBzZHdfY29tcHV0ZV9od2lkdGgoKSB3aGljaCBh
ZGRzIDEgdG8gcGF5bG9hZF9idw0KPiBiZWZvcmUNCj4gPj4+Pj4+PiB0aGUgY2VpbGluZyBkaXZp
c2lvbiB0byBhY2NvdW50IGZvciB0aGUgc2tpcHBlZCBzbG90LiBBbHNvIHNraXANCj4gPj4+Pj4+
PiBncm91cHMgd2l0aCB6ZXJvIHBheWxvYWRfYncgYmVmb3JlIGNhbGxpbmcgc2R3X2NvbXB1dGVf
aHdpZHRoKCksDQo+ID4+Pj4+Pj4gYW5kIHNraXAgZ3JvdXBzIHdpdGggYSByZXN1bHRpbmcgaHdp
ZHRoIG9mIDAgdG8gYXZvaWQgZW1pdHRpbmcNCj4gPj4+Pj4+PiBhbiBpbnZhbGlkIGhzdGFydC9o
c3RvcCByYW5nZS4NCj4gPj4+Pj4+Pg0KPiA+Pj4+Pj4+IEZpeGVzOiA5MDI2MTE4ZjIwZTIgKCJz
b3VuZHdpcmU6IEFkZCBnZW5lcmljIGJhbmR3aWR0aCBhbGxvY2F0aW9uDQo+ID4+Pj4+Pj4gYWxn
b3JpdGhtIikNCj4gPj4+Pj4+PiBTaWduZWQtb2ZmLWJ5OiBQb29qaXRoYSBOIDxQb29qaXRoYS5O
QGFtZC5jb20+DQo+ID4+Pj4+Pj4gVGVzdGVkLWJ5OiBEZWVwIEhhcnNvcmEgPGRlZXAuaGFyc29y
YUBkZWxsLmNvbT4NCj4gPj4+Pj4+PiBTaWduZWQtb2ZmLWJ5OiBWaWplbmRhciBNdWt1bmRhIDxW
aWplbmRhci5NdWt1bmRhQGFtZC5jb20+DQo+ID4+Pj4+PiBXaHkgaXMgYSBmaXggdG8gYSBub24t
QU1EIGdlbmVyaWMgYWxnb3JpdGhtIGhpZGRlbiBhcyBwYXRjaCA4IGluIHRoaXMNCj4gPj4+Pj4+
IHNlcmllcz8gVGhpcyBzaG91bGQgYmUgcHVzaGVkIGZpcnN0IGFzIGEgc2VwYXJhdGUgZml4LCBu
bz8NCj4gPj4+Pj4+IEF0IHRoZSB2ZXJ5IGxlYXN0IEludGVsIGZvbGtzIHNob3VsZCB0ZXN0IHRo
aXMuLi4NCj4gPj4+Pj4gVGhlIGZpeCB3YXMga2VwdCBpbiB0aGlzIHNlcmllcyB0byBhdm9pZCBh
IG1lcmdlIG9yZGVyaW5nIHJpc2suDQo+ID4+Pj4+IElmIHBvc3RlZCBzZXBhcmF0ZWx5IGl0IGNv
dWxkIGJlIGRlbGF5ZWQgcGVuZGluZyBJbnRlbCByZXZpZXcNCj4gPj4+Pj4gd2hpbGUgdGhlIEFN
RCBBQ1A3Qi83RS83RiBwYXRjaGVzIGxhbmQgZmlyc3Q7IHNpbmNlIHRoZSBBTUQNCj4gPj4+Pj4g
YmFuZHdpZHRoIGFsbG9jYXRpb24gcGF0aCBkZXBlbmRzIG9uIHRoaXMgZml4IGZvciBjb3JyZWN0
DQo+ID4+Pj4+IGhzdGFydC9oc3RvcCBwcm9ncmFtbWluZywgdGhhdCB3b3VsZCBsZWF2ZSBBTUQg
aW4gYSBicm9rZW4gc3RhdGUuDQo+ID4+Pj4+IEJhcmQgTGlhbyBpcyBhbHJlYWR5IENjJ2QgZm9y
IEludGVsIHZpc2liaWxpdHkgYW5kIHRlc3RpbmcuDQo+ID4+Pj4+DQo+ID4+Pj4+IFRoZSBjb25j
ZXJuIGFib3V0IHBsYWNlbWVudCBpcyBub3RlZCDigJQgd2UgY2FuIG1vdmUgaXQgdG8gcGF0Y2gg
MQ0KPiA+Pj4+PiBvZiB0aGUgc2VyaWVzIHRvIG1ha2UgaXQgbW9yZSBwcm9taW5lbnQgZm9yIG5v
bi1BTUQgcmV2aWV3ZXJzLg0KPiA+Pj4+PiBJZiB0aGUgbWFpbnRhaW5lciBwcmVmZXJzIHRvIHRh
a2UgaXQgYXMgYSBzdGFuZGFsb25lIGZpeCBhbmQgY2FuDQo+ID4+Pj4+IGVuc3VyZSBpdCBsYW5k
cyBiZWZvcmUgdGhlIEFNRCBwYXRjaGVzLCB3ZSBhcmUgaGFwcHkgdG8gc3BsaXQgaXQNCj4gPj4+
Pj4gb3V0IGluc3RlYWQuDQo+ID4+Pj4gQmFyZCwgY2FuIHlvdSBwbGVhc2UgdGFrZSBhIGxvb2s/
DQo+ID4+Pj4NCj4gPj4+PiBJdCdkIGFsc28gaGVscCBpZiB0aGVyZSB3YXMgYSBtb3JlIGRldGFp
bGVkIGRlc2NyaXB0aW9uIG9mIGJyb2tlbg0KPiA+Pj4+IGNvbmZpZ3VyYXRpb25zLiBXb25kZXJp
bmcgaWYgdGhpcyBjb21lcyBmcm9tIHRoZSB1c2Ugb2YgMTIgTUh6IHdoaWNoDQo+ID4+Pj4gcmVz
dWx0cyBpbiBvZGQgZnJhbWUgc2hhcGVzPw0KPiA+PiBUaGUgcm9vdCBjYXVzZSBpcyB0aGUgNjQt
cm93IGZyYW1lIGdlb21ldHJ5IHVzZWQgYnkgdGhlIDQ5LjE1MiBNSHoNCj4gPj4gY2xvY2sgZmFt
aWx5LiBUaGUgYm91bmRhcnkgY29uZGl0aW9uIChzZWxfY29sIHggcGF5bG9hZF9idyBleGFjdGx5
DQo+ID4+IGRpdmlzaWJsZSBieSBmdWxsX2J3KSBpcyBtZXQgYXQgc3RhbmRhcmQgc2FtcGxlIHJh
dGVzIGFuZCBjb21tb24NCj4gPj4gY2hhbm5lbC9iaXQtZGVwdGggY29tYmluYXRpb25zLCBtYWtp
bmcgdGhlIGZpeCBuZWNlc3NhcnkgZm9yIGNvcnJlY3QNCj4gPj4gb3BlcmF0aW9uIG9uIEFNRCBB
Q1A3Qi83RS83RiBoYXJkd2FyZS4NCj4gPj4+IE15IGd1ZXNzIGlzIHRoYXQgdGhlIDY0LXJvdyBm
cmFtZSBzaGFwZXMgYWRkZWQgaW4gcGF0Y2ggMTAgY291bGQgYWxzbw0KPiA+Pj4gaGl0IHRoaXMu
IEZvciBleGFtcGxlLCB3aXRoIDI0LjU3NiBNSHogYW5kIGEgNjR4OCBmcmFtZSwgYSA0OCBrSHoN
Cj4gPj4+IHNhbXBsZSBpbnRlcnZhbCBpcyA1MTIgYml0cywgc28gb25lIGNvbHVtbiBnaXZlcyBl
eGFjdGx5IDY0IGJpdHMgcGVyDQo+ID4+PiBzYW1wbGUgaW50ZXJ2YWwuIEEgMmNoIDMyLWJpdCBz
dHJlYW0gaGFzIHBheWxvYWRfYncgPSA2NCwgc28gdGhlDQo+ID4+PiBjdXJyZW50IGNvZGUgY29t
cHV0ZXMgaHdpZHRoID0gMSwgYnV0IHNpbmNlIHRoZSBwYXlsb2FkIHN0YXJ0cyBhdA0KPiA+Pj4g
YmxvY2sgb2Zmc2V0IDEsIGl0IG5lZWRzIG9mZnNldHMgMS4uNjQsIG9uZSBiaXQgbW9yZSB0aGFu
IHRoZSB3aW5kb3cuDQo+ID4+IEV4YWN0bHkuIFRoZSBmYWlsdXJlIGlzIG9ic2VydmVkIG9uIEFN
RCBBQ1A3Qi83RS83RiB3aXRoIGZpeGVkDQo+ID4+IDY0LXJvdyBmcmFtZSBzaGFwZXMgYWNyb3Nz
IHRoZSA0OS4xNTIgTUh6IGNsb2NrIGZhbWlseS4gRm9yIGVhY2gNCj4gPj4gc3VwcG9ydGVkIGJ1
cyBjbG9jayBmcmVxdWVuY3kgdGhlIGRyX2ZyZXEgYW5kIGZyYW1lIHNoYXBlIGFyZToNCj4gPj4N
Cj4gPj4gIMKgIDEyLjI4OCBNSHogYnVzIC0+IGRyX2ZyZXEgMjQuNTc2IE1IeiwgZnJhbWUgNjR4
OA0KPiA+PiAgwqAgwqA2LjE0NCBNSHogYnVzIC0+IGRyX2ZyZXEgMTIuMjg4IE1IeiwgZnJhbWUg
NjR4NA0KPiA+PiAgwqAgwqAzLjA3MiBNSHogYnVzIC0+IGRyX2ZyZXHCoCA2LjE0NCBNSHosIGZy
YW1lIDY0eDINCj4gPj4NCj4gPj4gRm9yIGEgMmNoIDE2LWJpdCBzdHJlYW0gYXQgOTYga0h6IChw
YXlsb2FkX2J3ID0gMzIgYml0cy9zYW1wbGUpLA0KPiA+PiBhbGwgdGhyZWUgY29uZmlndXJhdGlv
bnMgaGl0IHRoZSBzYW1lIGJvdW5kYXJ5Og0KPiA+Pg0KPiA+PiAgwqAgMTIuMjg4IE1IeiBidXMg
KGRyPTI0LjU3NiBNSHopLCA2NHg4Og0KPiA+PiAgwqAgwqAgZnVsbF9idyA9IDI0LDU3NiwwMDAg
LyA5NiwwMDAgPSAyNTY7IGJpdHMvY29sID0gMjU2LzggPSAzMg0KPiA+PiAgwqAgwqAgb2xkOiBo
d2lkdGggPSBjZWlsKDh4MzIvMjU2KSA9IGNlaWwoMS4wKSA9IDENCj4gPj4gIMKgIMKgIMKgIMKg
IMKgMSBjb2wgc3BhbnMgc2xvdHMgMC4uMzE7IHBheWxvYWQgYXQgQk89MS4uMzIgb3ZlcnNob290
cw0KPiA+PiAgwqAgwqAgwqAgwqAgwqBieSBvbmUgc2xvdCAtPiBhdWRpbyBjb3JydXB0aW9uDQo+
ID4+ICDCoCDCoCBmaXg6IGh3aWR0aCA9IGNlaWwoOHgzMy8yNTYpID0gY2VpbCgxLjAzKSA9IDLC
oCBPSw0KPiA+Pg0KPiA+PiAgwqAgNi4xNDQgTUh6IGJ1cyAoZHI9MTIuMjg4IE1IeiksIDY0eDQ6
DQo+ID4+ICDCoCDCoCBmdWxsX2J3ID0gMTIsMjg4LDAwMCAvIDk2LDAwMCA9IDEyODsgYml0cy9j
b2wgPSAxMjgvNCA9IDMyDQo+ID4+ICDCoCDCoCBvbGQ6IGh3aWR0aCA9IGNlaWwoNHgzMi8xMjgp
ID0gY2VpbCgxLjApID0gMcKgIC0+IHNhbWUgZmFpbHVyZQ0KPiA+PiAgwqAgwqAgZml4OiBod2lk
dGggPSBjZWlsKDR4MzMvMTI4KSA9IGNlaWwoMS4wMykgPSAywqAgT0sNCj4gPj4NCj4gPj4gIMKg
IDMuMDcyIE1IeiBidXMgKGRyPTYuMTQ0IE1IeiksIDY0eDI6DQo+ID4+ICDCoCDCoCBmdWxsX2J3
ID0gNiwxNDQsMDAwIC8gOTYsMDAwID0gNjQ7IGJpdHMvY29sID0gNjQvMiA9IDMyDQo+ID4+ICDC
oCDCoCBvbGQ6IGh3aWR0aCA9IGNlaWwoMngzMi82NCkgPSBjZWlsKDEuMCkgPSAxwqAgLT4gc2Ft
ZSBmYWlsdXJlDQo+ID4+ICDCoCDCoCBmaXg6IGh3aWR0aCA9IGNlaWwoMngzMy82NCkgPSBjZWls
KDEuMDMpID0gMsKgIE9LDQo+ID4+DQo+ID4+IEluIGFsbCB0aHJlZSBjYXNlcyBiaXRzX3Blcl9j
b2wgPSBwYXlsb2FkX2J3ID0gMzIgZXhhY3RseSwgc28gdGhlDQo+ID4+IG9sZCBmb3JtdWxhIGxh
bmRzIG9uIGFuIGV4YWN0IGludGVnZXIgYm91bmRhcnk6IDEgY29sdW1uIHByb3ZpZGVzDQo+ID4+
IHNsb3RzIDAuLjMxLCBidXQgdGhlIHBheWxvYWQgYXQgQk89MS4uMzIgcmVxdWlyZXMgc2xvdCAz
Miwgd2hpY2gNCj4gPj4gZmFsbHMgb3V0c2lkZSB0aGUgd2luZG93Lg0KPiA+IEh1bW0sIEkgZG9u
J3QgcXVpdGUgZ2V0IHdoeSB0aGUgb2Zmc2V0IHdvdWxkIGJlIHNldCB0byAxIGJ5IGRlZmF1bHQu
IEluDQo+ID4gYWxsIG15IHNpbXVsYXRpb25zIEkgb25seSB1c2VkIGEgbm9uLXplcm8gb2Zmc2V0
IHRvIGRlYWwgd2l0aCBzcGVjaWZpYw0KPiA+IGNoYW5uZWwgbWFwcGluZ3Mgb3IgY29ybmVyIGNh
c2VzIHdpdGggc3RyZWFtcyBoYXZpbmcgZGlmZmVyZW50DQo+ID4gYmFuZHdpZHRocy4gQW4gb2Zm
c2V0IG9mIG9uZSB3YXMgb25seSB1c2VkIGZvciBQRE0sIG5ldmVyIGZvciBQQ00uDQo+ID4NCj4g
PiBGb3IgNTAgcm93cyAyNCBiaXQgZGF0YSB0aGUgYXNzdW1wdGlvbiB3YXMgdGhhdCB3ZSdkIHVz
ZSBvbmUgY29sdW1uIGFuZA0KPiA+IGhhdmUgdHdvIHVudXNlZCByb3c0OCBhbmQgcm93NDkuIElm
IHdlIHVzZSBhbiBvZmZzZXQgb2YgMSwgdGhlbiB3ZSdkDQo+ID4gaGF2ZSBhbiBlbXB0eSByb3cw
IGFuZCBhbiBlbXB0eSByb3c0OSwgdGhhdCBkb2Vzbid0IHNvdW5kIHJpZ2h0LiBCYXJkLA0KPiA+
IGNhbiB5b3UgY2hlY2sgd2hhdCB0aGUgaHN0YXJ0L2hzdG9wL29mZnNldCBhcmUgZm9yIHR5cGlj
YWwgdXNlcz8NCj4gPg0KPiA+IFdvbmRlcmluZyBpZiBpdCdzIGFuIG9mZi1ieS1vbmUgZXJyb3Ig
d2UgbmV2ZXIgZGV0ZWN0ZWQ/DQo+IE9uIEFNRCBBQ1A3Qi83RS83RiB0aGVyZSBpcyBhIGhhcmR3
YXJlIGNvbnN0cmFpbnQ6IHRyYW5zaXRpb25pbmcNCj4gYmxvY2tfb2Zmc2V0IGZyb20gYSBub24t
emVybyB2YWx1ZSB0byB6ZXJvIG9uIGFuIGFjdGl2ZSBzdHJlYW0gaXMgbm90DQo+IHN1cHBvcnRl
ZC4gV2hlbiB0aGlzIHRyYW5zaXRpb24gb2NjdXJzIOKAlCBmb3IgZXhhbXBsZSB3aGVuIG11bHRp
cGxlDQo+IHN0cmVhbXMgYXJlIHJ1bm5pbmcgYW5kIG9uZSBzdHJlYW0gaXMgY2xvc2VkLCBjYXVz
aW5nIGJsb2NrX29mZnNldCB0bw0KPiBiZSByZWNvbXB1dGVkIHRvIHplcm8gZm9yIGEgcmVtYWlu
aW5nIGFjdGl2ZSBzdHJlYW0g4oCUIGRhdGEgbG9zcyBpcw0KPiBvYnNlcnZlZCBvbiB0aGF0IHN0
cmVhbSB1bnRpbCB0aGUgbmV4dCBTU1AgZnJhbWUgaXMgaXNzdWVkLg0KPiANCj4gVXNpbmcgcG9y
dF9ibyA9IDEgYXMgdGhlIGZsb29yIHByZXZlbnRzIHRoaXMgbm9uLXplcm8tdG8temVybw0KPiB0
cmFuc2l0aW9uIGZyb20gZXZlciBoYXBwZW5pbmcgZHVyaW5nIHN0cmVhbSBtYW5hZ2VtZW50LiBU
aGlzIGlzIGFuDQo+IGludGVudGlvbmFsIGNvbnN0cmFpbnQsIG5vdCBhbiBvZmYtYnktb25lIGVy
cm9yLg0KPiANCj4gR2l2ZW4gdGhhdCBCTz0wIGlzIGV4Y2x1ZGVkLCB0aGUgcGF5bG9hZCBmb3Ig
YSBzdHJlYW0gb2NjdXBpZXMNCj4gQk89MS4ucGF5bG9hZF9idyBhY3Jvc3MgdGhlIGFsbG9jYXRl
ZCBjb2x1bW5zLiBUaGUgb3JpZ2luYWwgaHdpZHRoDQo+IGZvcm11bGEgY2VpbChzZWxfY29sICog
cGF5bG9hZF9idyAvIGZ1bGxfYncpIHByb3ZpZGVzIGV4YWN0bHkNCj4gcGF5bG9hZF9idyBiaXQt
c2xvdCBwb3NpdGlvbnMgKDAuLnBheWxvYWRfYnctMSkgd2hlbiBzZWxfY29sICoNCj4gcGF5bG9h
ZF9idyBpcyBkaXZpc2libGUgYnkgZnVsbF9idywgbGVhdmluZyBwb3NpdGlvbiBwYXlsb2FkX2J3
DQo+IHVucmVhY2hhYmxlLiBUaGUgZml4IGNlaWwoc2VsX2NvbCAqIChwYXlsb2FkX2J3ICsgMSkg
LyBmdWxsX2J3KQ0KPiBpcyBjb3JyZWN0IGZvciBBTUQgaGFyZHdhcmUuDQoNClRoYW5rcyBmb3Ig
ZXhwbGFpbmluZyB0aGUgaGFyZHdhcmUgY29uc3RyYWludC4NCg0KSG93ZXZlciwgcG9ydF9ibyA9
IDEgaGFzIGJlZW4gaW4gdGhlIGdlbmVyaWMgYWxsb2NhdGlvbiBzaW5jZSBpdCB3YXMNCmFkZGVk
IGluIGNvbW1pdCA5MDI2MTE4ZjIwZTIsIGFuZCBpdCB3YXMgd3JpdHRlbiBmb3IgSW50ZWwuIElm
IEkNCnVuZGVyc3RhbmQgaXQgY29ycmVjdGx5LCB5b3VyIGV4aXN0aW5nIHBsYXRmb3JtcyBkb24n
dCB1c2UgdGhlIGdlbmVyaWMNCmNvZGUgYnV0IGFtZF9zZHdfY29tcHV0ZV9wYXJhbXMoKSB3aXRo
IHlvdXIgb3duIHBvcnRfb2Zmc2V0X21hcC4gU28NCnRoZSBpbml0aWFsIG9mZnNldCBvZiAxIHdh
cyBub3QgY2hvc2VuIGZvciB0aGUgQUNQN0IvN0UvN0YgY29uc3RyYWludC4NCg0KU2luY2UgdGhl
IGNvbnN0cmFpbnQgaXMgc3BlY2lmaWMgdG8gQUNQN0IvN0UvN0YsIHdvdWxkIGl0IGJlIHBvc3Np
YmxlDQp0byBoYW5kbGUgaXQgb24gdGhlIEFNRCBzaWRlPyBGb3IgZXhhbXBsZSwgdGhlIG1hbmFn
ZXIgY291bGQgcHJvdmlkZQ0KdGhlIGluaXRpYWwgYmxvY2sgb2Zmc2V0ICgwIGJ5IGRlZmF1bHQs
IDEgZm9yIEFDUDdCLzdFLzdGKSwgYW5kIHRoZQ0KaHdpZHRoIGNhbGN1bGF0aW9uIGNvdWxkIHRh
a2UgdGhhdCBvZmZzZXQgaW50byBhY2NvdW50IGluc3RlYWQgb2YNCmFsd2F5cyBhZGRpbmcgMS4g
VGhhdCB3YXkgdGhlIGdlbmVyaWMgY29kZSBjYW4gc3RhcnQgYXQgb2Zmc2V0IDAgZm9yDQp0aGUg
b3RoZXIgbWFuYWdlcnMsIGFuZCBBTUQgc3RpbGwgYXZvaWRzIHRoZSBub24temVybyB0byB6ZXJv
DQp0cmFuc2l0aW9uLg0KDQo=
