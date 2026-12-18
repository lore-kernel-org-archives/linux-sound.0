Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591633;
	b=EXhHt5t2lMHQhxA3mVQ/bSi09f1Lghbdy5UhA36TVcAbDzHLEjX7V3g8MtamBcDgrWUD
	 0rltPbaHjLt3muRo8yIDeVZ2L4v5v5UQ6uNPzKzhjt1qErgA0DHr1V6cS6wIiv8yaWQId
	 TV9vYvH+FLPma5xtGTEZH40CZfTSHagSP4thW+pgdCHBkbzL6h37lHFa7Defo6ixEpdpw
	 QbR3jYB0yfVOOF8TCBwtMtmYLhQ1PZrBDyX2SByIgeFG5xZhNbHCgC+hW/PQsyVkbaN92
	 rgKxVaqNmAb6IIi1ttgRE9U5OMxmXzz1Z6qb/a5Dxh+3+kHh/DmFhvATcrGSJOL2O1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591633;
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
	bh=Ejkl0lpOsXG/K5aFWPG90cb6J50FJC7l8wJQIvE20nk=;
	b=uWT5H9W6g5lNazW2yXvIvFaBHt0n5vR0iN9ryZn4ZGQXivSO8+5vFC7WElrA967F0EIf
	 ZUY13Fu2F21NYloM0bFsWFskZDq+JO1EmO0ynnsmln3Vy4ZSsdUkvmB/1yu3adHVdsS3w
	 YimNUbmPMZfpHmV0PBqLRyYvo81yspnNFxDIeT6jRr/RSQ6iS2539T0LVgnG0iJexIqEi
	 ejV/cIQJUZqUjxIZze9eLjVW0e5jpGLeQ/idIRV37efIQ/PLQ7IV+UcYscmB03PSFzaZz
	 9ytc6uzzuW4VHrKkIgh0tPZrB2RI2bt1hz4Onh/xpE2XA3Mbr+MTS1qOa9SpwCNkhPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVaBscGV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0CA606A32E;
	Fri, 18 Dec 2026 11:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0CA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVaBscGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797591632; x=1829127632;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Ejkl0lpOsXG/K5aFWPG90cb6J50FJC7l8wJQIvE20nk=;
  b=fVaBscGVOWAwoyMYw/FU2o6g0H1bQr7daOVY3ROsHGvRDlIR5QLkdXV9
   3bhqBCJnSL0fwvGLP5V6R1CGhxBFodcYKkXfH9C2H26bTHNuUMl5wQ6RI
   4ig3ohzqgt/o+nknI4VTAtSYBFVFQs/bWE3/+DS/mEaM46AGEY0hM4snP
   bgBohSa7Sd1xSczIy5cLiLe4hs/Bl4CfyNV/PIttaKptrIt08CcHm2HXr
   zg0w9SFNSaqFGKeg+v9u6bpFVUcmpRJs6lhKB0aGuZ2YwpkG7ywP9A1nz
   5D09qTPxakUu5mIHZyf+cv62Axfc+KmEFK+26sNLp4henPHtTVrs0UFor
   w==;
X-CSE-ConnectionGUID: NWOdnRLBTO6ohlEl2riNGA==
X-CSE-MsgGUID: s/NKzPfLTdm5JWH7rTS7FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6788590"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6788590"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:00:32 -0800
X-CSE-ConnectionGUID: 5wIsWRKDTSGUwNlJi9QeEw==
X-CSE-MsgGUID: jq/p3GPvTkO+Mt6vKXCsvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18733660"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:00:30 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:00:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 03:00:29 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.67) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:00:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i0sTRhWeqh3bWXSAdZe9NdhHgi0qicV0DJc04eDu8Zw3suyHuG+VO0Lr/YhmBl1mNje+gyhT4I4QaWBmPOmA4EG9WKxE6/2SSy1cFa7Q/m/QBARQ5WIWpB/2KpMSQ9NtqY0tkEYbIAUuJl/PLlzCgDM/cSxC/itXtf4VoY7YUylTHdYE8Fl22XnieWzkgcIy2hCUPazf9ZX05KFsrsizGzUh1nebYG1jxq5ilNzZ5S0A9TIWpP4vFwmMkbsMiyWGdO2JPWtDTYJLCeB6T00g7c0tjbfuZu2Lpqgy6rwTFklX7pkJUpwRj3iMCVNWdahFP5aeCPES2RFoh6Si9hK+bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ejkl0lpOsXG/K5aFWPG90cb6J50FJC7l8wJQIvE20nk=;
 b=H1DYu3jEcVEwEi55SqTVGeJ7xUW8sIDLVXm5Jjxms1EktyI0a+3oE/ceU7pnuNnvJAaSZD7gg2Dy4Ra7uugTEredR7DmzcDdPKOd6f1AbvTUCxEpYUNIF9AjETv7pfBJnWN0pzuS0WuvFO4VFwE0+6LSb38HwH7CXQQXaVnE2t7lNdsvrDXDL2erv+I2anUTPxO6AHQAtsHGKUv5GiQX/xSUH1J8opplKOBQX1UgtD0WZWAEpEWEmHfa7r63NFstm+ZzpIdu4BPvXWVC2SCdE0DqjYbA3mOHC0e8NtYTmye+A2IhRvw9gTX84gCYcYcIDnhCHUj+oVhgWZzsglYVlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SA7PR11MB9595.namprd11.prod.outlook.com (2603:10b6:806:4d0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 11:00:22 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:00:22 +0000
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
Thread-Index: AQHdjhhhVfKprIA93U6q1VEQLTLF8bdhSnwAgAAdKwCAAG70gIAASmbwgABhMYCAAATqgIAAGa4w
Date: Fri, 18 Dec 2026 11:00:22 +0000
Message-ID: <SJ2PR11MB842455D98D50E59DC7693E64FF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
 <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
In-Reply-To: <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SA7PR11MB9595:EE_
x-ms-office365-filtering-correlation-id: c7716824-51a0-4614-4643-08df5cf61cbd
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|7416014|23010399003|366016|376014|10067099003|6133799003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261022105027099003|4143699003|38070700021|11063799006|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: +nL1yHo0L2tyWgM9zSMzhabCH0jt4cL6GqPQ1P/4Dsc5t3xdXkVgO2UFl8LFzR7Hi8CURQg8Dz+atdroiGBybHYUrG7u84nBBYh6jOm4rkLwXIO7RvvdsbjpUsXSbYyB2G34/l0WaUSIbT/skdcUyPd7eFxjz5cXjIbjhA/oQC7nmBY+V5QB/rHgCrLg5I1Nh9iXS5887adXtHrNXrq/XjZydtRHitjFA6CGWWazGHA2hK2uPqBhrkR0GFv9pxDEThQdAHcd5+hWOq/RgJRs+0YQd5VPVZFnVw54BSlCvxzzYIefk9sO8GKoWWFZcZLWEFdosDV82QtCE4xFqO68bIumEYHATOpmgW0lhjRcDmUackDyJfDnsEe4pDGzvQbKNd6bekk9xKgfBq1D9k2iykfUZEgG+c/QB+0tOJxHrnMq2GpVSconDuqxsA1g29LTPsZC/7GR/kQZffY4E2Ma6MSafaONYI8C74zj4BPt1v8b5/8gBENsEMBcYJuYa+0pOL+8GEHPIPfim6OLEzu6E2A8bQ+GzbvoeSul2prBI9KwGyqCsTzgEBN/XJubPbWtcv+WNgQrW3D0VVixb9l0qF6zwqpJQ9lVGMfq6HrxVbJnAHcHxV4QIpKHpUWGvI05YiUb0qxP3XWJ4kLSeO6/7kWvXcXWK5pRqOq/znXFkdDdDrxTYJ9retFAfpcJpuAu0CTq53YO2BbxpHohc61XgQTWrtUHE0mArusjsv1m8Vs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(366016)(376014)(10067099003)(6133799003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022105027099003)(4143699003)(38070700021)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OXp5aUdVTnFzdzJSYlVvNjZTdkVuN2p0dUFWckllbllPOEVvVDJjSXNIOHla?=
 =?utf-8?B?ZSthSFFvNVhiek5tYzZTemczT2hZbnhIaDVRazNhdFpjOExVNnJoeENMQ1dj?=
 =?utf-8?B?SmZrbzZwZy9SRTltUDNIRG5qT0xZWjVtWkxraW1jekxZKzZwYk8yMXRJNkc0?=
 =?utf-8?B?cDVsakM3bzM2SWJ5aDByamdMNGJCQldURmlyYmMvWFMyR0NuV2ROV01GaDlQ?=
 =?utf-8?B?MWh0ZFh4NWI4OFZtdnVaY1hGSGtHeVo5TzQ0N2lKcWZxcW1CU0NVQThtN0lF?=
 =?utf-8?B?NUt3dWZoelkvV3RkNHNIM3gwOWtya2MvY2hjQlFPRXJReDZPV2hWaHhFTGxU?=
 =?utf-8?B?Tjg2TkJoWSsvcFp6aDZIRDVXVFpwMXV1Mit0VmtxYXhDRDd4V1dGbGpMSXJo?=
 =?utf-8?B?d0lTdUtvMXphbkYxM2ZHeXI1RnlqSzdnYzk2czEvTXRObXJpKzIyTGppcUVm?=
 =?utf-8?B?VWpWY0xYUnJJMXJ4M2krSXJ2WmF2cklEQmxOc3Z3NXVjNTltOWZGRFhpV1VT?=
 =?utf-8?B?d2FOelRmTDlndVdMbWFKSTBCZnh0b3Q4UGc4cU5UaDZtKzBHNFNrZnNodGQy?=
 =?utf-8?B?SU13Q2lMZXBCbDFZell0NS8rOWQ1QW5xbXBIT2xIZ1BXaXNQL0o3MVpXbDVR?=
 =?utf-8?B?SzFhTC9YMDRNV1lDK0FSUFVJM3h3LzFsU1BwdkR1cjZVQ2FZeUhKN3UyeEpz?=
 =?utf-8?B?cm1NS2phUEZJMTBLQzAyQW5LdTdRVmJYVmdaOWZWL21mdGw2cTRobmVFVE9O?=
 =?utf-8?B?SFRoVEdTcFRJcWpXR0VIM1ZWRHZrdFp6K29OZlE3b0dvZDF0SDYrK3hQQU83?=
 =?utf-8?B?THR5MnBoaUpZTWNWQ09wZC9TYW1ubWNSQTBEQml2TUg0QlB6cm84N3p2WGly?=
 =?utf-8?B?RzlOUU5RQkNYRUZwRFB4WTJsaGNQbHU1RFZpOGZWT1RmU1RUaTQ4VTdYeW5D?=
 =?utf-8?B?U2J4YVVva1R5bDRQUXVNZ0txM0x5Wk9FSlh3UWQvYkkwNURwc2ppRlpYYjFW?=
 =?utf-8?B?cWl1V3FhSjBQdlV6RHJaSy9sa1hwRW5CcEd3ZXNBWCt1cHRKVDJyUkN6NXB4?=
 =?utf-8?B?V3BQR1pmdStnQi9LQnhVdzBrY1RTQXp2TndmRzJLSGNlR2Y3eTVoVWt4d3B3?=
 =?utf-8?B?dVo0a2dtTmdDWEhqLyszUjl5NHEweDVEcFkyWDhVajN4eUYveDByaWxDNGpW?=
 =?utf-8?B?WlBoRTFHdXVrUTdIQVRVbThNa1pHNlZsQXQrOFJuUXZSaFV0OHNjeTBuNDhI?=
 =?utf-8?B?YXJXcHdTRHF2UTc2NWtGODBnbUJLQ3NQOFBYQzZpcGhaSm9aSG15UjR5UCtk?=
 =?utf-8?B?NHNqQjgwRnRrNXJmeTNaMXZUZjBnUVdMUkFTbHZvMkdKb0tKSU5xdVRMNXFO?=
 =?utf-8?B?VWlZV1BqTnFFY280bHdrV05DY3RvYzlianlOZk45ODFLUjlBWGNpdjJ0VUxu?=
 =?utf-8?B?ZnJVM2J2L1ZxdWQzWDVJeVNSM1JyMGZzSVVRT0JxOXR1eDZ5WnU5b21WSkhp?=
 =?utf-8?B?K0c5RE1XVUJmYlNWUTNzUUFDVzlkdktlSm1NU2NXcUFNSkRMZk1lK0d1UXJq?=
 =?utf-8?B?ZklkaHBZbkVkdld1bkNnWUN6clVmWEJqQVZoT056RFB0M29HVHNBY0NvYkJk?=
 =?utf-8?B?czN3Y3V4YWRWd1QyWTBRVnJyaFh3SzZPME5xVFNoRzNQOTBib1JTMWFBRm1w?=
 =?utf-8?B?cncvcEV1dmhzRk1QaXV3ZUUza0s1cXFtY1VLOWN4TU1henBMUkxpZjRTb1oz?=
 =?utf-8?B?blJWYXVFbDZZUEVJQVFjZ1RNT1phbjdOZFlpdmEyeWhnZ1U5emdybXRKN3kz?=
 =?utf-8?B?Nm1tcmcyVEJscDBkcnNwbS9uQU44cVFIWTRUazFYSXJqV1BXKzJVSVRxYVdE?=
 =?utf-8?B?dU5QVlNSVzdFWmhXZ1d6RDI1TmhCT0pEOTRXaTdqRzNzOTZBUmhoS3dXdXdj?=
 =?utf-8?B?Nmc1OXVYaHorYVZRRiszR1FjSnp6SVpqZDQwcitMTk9wc0dHbVB5aG5YYjR6?=
 =?utf-8?B?QVRWNlBDVUhETVFSckYrc0pnZmM1Qkt2MFdWU1lRU3BiejFha0QrTnlXdnpu?=
 =?utf-8?B?Vy9uRzE1aFh1NHBzSTlZTTJhV0ZmYVpHdmVWb04vbWcxWDI1ZU5icHRjWEZZ?=
 =?utf-8?B?M1pEOG9abmZraG0yTjZ0RkRqekFBWW05K3ZveU5LYkFRNXdoeUllSU1weUxK?=
 =?utf-8?B?eHgzTWZoRWVPRWdyUVBtWlZManRma0dBTm1YblFoQTJJclZHRjV4MDZuNnRL?=
 =?utf-8?B?aXJIU3BxNkZaVWxhUi9YSXdXd1FFY0JQaVVYOEE4cE42UU1UYy9PbkcrRklI?=
 =?utf-8?Q?gUJXL5viV59GwMZSkR?=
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
X-Exchange-RoutingPolicyChecked: QcU+qTvUE0uA9e2rrLLf2he1Sf6q0NCsciSqc2NqFPKvom/TW/q8ioVEZB/LITF7gPAJkyXl/U/Btrgrxy7KuKszggc8NH3h5llK5e5y3McAXONub09kJSnEOfuaxSh5adGRG08Ki1Xzifp8IKt0EIvXQYbQDvqFDF4ggWHdgezmQgZIZyDh6rJla9PmIbRaOdmv5eHpB1zI7gVuMkui765c+o+u8hP2wCqJewFUEna58Y64wG0LpFJwxegJkURsMTz1U2Bw/CWgCLhmw8k6z2S1ESY27B8wVC7ZreG0GPsRL3Sy8LMsn13Kt52cExd0SYNfyzrNJsxqFFTuYteNNg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7716824-51a0-4614-4643-08df5cf61cbd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:00:22.3592
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GnXy9v174C4Uy33DFaZdRy3zdIo/1T6SmDsbHq9NQztaoQSAHdC4hrdZRiAAih5Ampn255ZwcQd4R60+WZDjPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9595
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogUGllcnJlLUxvdWlzIEJv
c3NhcnQgPHBpZXJyZS1sb3Vpcy5ib3NzYXJ0QGxpbnV4LmRldj4NCj4gU2VudDogRnJpZGF5LCBE
ZWNlbWJlciAxOCwgMjAyNiA1OjI1IFBNDQo+IFRvOiBNdWt1bmRhLFZpamVuZGFyIDx2aWplbmRh
ci5tdWt1bmRhQGFtZC5jb20+OyBMaWFvLCBCYXJkDQo+IDxiYXJkLmxpYW9AaW50ZWwuY29tPjsg
dmtvdWxAa2VybmVsLm9yZzsgeXVuZy1jaHVhbi5saWFvQGxpbnV4LmludGVsLmNvbQ0KPiBDYzog
U3VuaWwta3VtYXIuRG9tbWF0aUBhbWQuY29tOyB2ZW5rYXRhcHJhc2FkLnBvdHR1cnVAYW1kLmNv
bTsNCj4gU3llZC5TYWJhS2FyZWVtQGFtZC5jb207IE1hcmlvLkxpbW9uY2llbGxvQGFtZC5jb207
DQo+IFBvb2ppdGhhLk5AYW1kLmNvbTsgSGFyc29yYSwgRGVlcCA8ZGVlcC5oYXJzb3JhQGRlbGwu
Y29tPjsNCj4gUmljaGFyZC5Hb25nQGFtZC5jb207IGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9y
ZzsgbGludXgtDQo+IGtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRD
SCB2MyAwOC8xMV0gc291bmR3aXJlOiBnZW5lcmljX2JhbmR3aWR0aF9hbGxvY2F0aW9uOiBmaXgN
Cj4gaHdpZHRoIGZvciBza2lwcGVkIGJsb2NrIG9mZnNldA0KPiANCj4gPiBFeGFjdGx5LiBUaGUg
ZmFpbHVyZSBpcyBvYnNlcnZlZCBvbiBBTUQgQUNQN0IvN0UvN0Ygd2l0aCBmaXhlZA0KPiA+IDY0
LXJvdyBmcmFtZSBzaGFwZXMgYWNyb3NzIHRoZSA0OS4xNTIgTUh6IGNsb2NrIGZhbWlseS4gRm9y
IGVhY2gNCj4gPiBzdXBwb3J0ZWQgYnVzIGNsb2NrIGZyZXF1ZW5jeSB0aGUgZHJfZnJlcSBhbmQg
ZnJhbWUgc2hhcGUgYXJlOg0KPiA+DQo+ID4gwqAgMTIuMjg4IE1IeiBidXMgLT4gZHJfZnJlcSAy
NC41NzYgTUh6LCBmcmFtZSA2NHg4DQo+ID4gwqAgwqA2LjE0NCBNSHogYnVzIC0+IGRyX2ZyZXEg
MTIuMjg4IE1IeiwgZnJhbWUgNjR4NA0KPiA+IMKgIMKgMy4wNzIgTUh6IGJ1cyAtPiBkcl9mcmVx
wqAgNi4xNDQgTUh6LCBmcmFtZSA2NHgyDQo+ID4NCj4gPiBGb3IgYSAyY2ggMTYtYml0IHN0cmVh
bSBhdCA5NiBrSHogKHBheWxvYWRfYncgPSAzMiBiaXRzL3NhbXBsZSksDQo+ID4gYWxsIHRocmVl
IGNvbmZpZ3VyYXRpb25zIGhpdCB0aGUgc2FtZSBib3VuZGFyeToNCj4gPg0KPiA+IMKgIDEyLjI4
OCBNSHogYnVzIChkcj0yNC41NzYgTUh6KSwgNjR4ODoNCj4gPiDCoCDCoCBmdWxsX2J3ID0gMjQs
NTc2LDAwMCAvIDk2LDAwMCA9IDI1NjsgYml0cy9jb2wgPSAyNTYvOCA9IDMyDQo+ID4gwqAgwqAg
b2xkOiBod2lkdGggPSBjZWlsKDh4MzIvMjU2KSA9IGNlaWwoMS4wKSA9IDENCj4gPiDCoCDCoCDC
oCDCoCDCoDEgY29sIHNwYW5zIHNsb3RzIDAuLjMxOyBwYXlsb2FkIGF0IEJPPTEuLjMyIG92ZXJz
aG9vdHMNCj4gPiDCoCDCoCDCoCDCoCDCoGJ5IG9uZSBzbG90IC0+IGF1ZGlvIGNvcnJ1cHRpb24N
Cj4gPiDCoCDCoCBmaXg6IGh3aWR0aCA9IGNlaWwoOHgzMy8yNTYpID0gY2VpbCgxLjAzKSA9IDLC
oCBPSw0KPiA+DQo+ID4gwqAgNi4xNDQgTUh6IGJ1cyAoZHI9MTIuMjg4IE1IeiksIDY0eDQ6DQo+
ID4gwqAgwqAgZnVsbF9idyA9IDEyLDI4OCwwMDAgLyA5NiwwMDAgPSAxMjg7IGJpdHMvY29sID0g
MTI4LzQgPSAzMg0KPiA+IMKgIMKgIG9sZDogaHdpZHRoID0gY2VpbCg0eDMyLzEyOCkgPSBjZWls
KDEuMCkgPSAxwqAgLT4gc2FtZSBmYWlsdXJlDQo+ID4gwqAgwqAgZml4OiBod2lkdGggPSBjZWls
KDR4MzMvMTI4KSA9IGNlaWwoMS4wMykgPSAywqAgT0sNCj4gPg0KPiA+IMKgIDMuMDcyIE1IeiBi
dXMgKGRyPTYuMTQ0IE1IeiksIDY0eDI6DQo+ID4gwqAgwqAgZnVsbF9idyA9IDYsMTQ0LDAwMCAv
IDk2LDAwMCA9IDY0OyBiaXRzL2NvbCA9IDY0LzIgPSAzMg0KPiA+IMKgIMKgIG9sZDogaHdpZHRo
ID0gY2VpbCgyeDMyLzY0KSA9IGNlaWwoMS4wKSA9IDHCoCAtPiBzYW1lIGZhaWx1cmUNCj4gPiDC
oCDCoCBmaXg6IGh3aWR0aCA9IGNlaWwoMngzMy82NCkgPSBjZWlsKDEuMDMpID0gMsKgIE9LDQo+
ID4NCj4gPiBJbiBhbGwgdGhyZWUgY2FzZXMgYml0c19wZXJfY29sID0gcGF5bG9hZF9idyA9IDMy
IGV4YWN0bHksIHNvIHRoZQ0KPiA+IG9sZCBmb3JtdWxhIGxhbmRzIG9uIGFuIGV4YWN0IGludGVn
ZXIgYm91bmRhcnk6IDEgY29sdW1uIHByb3ZpZGVzDQo+ID4gc2xvdHMgMC4uMzEsIGJ1dCB0aGUg
cGF5bG9hZCBhdCBCTz0xLi4zMiByZXF1aXJlcyBzbG90IDMyLCB3aGljaA0KPiA+IGZhbGxzIG91
dHNpZGUgdGhlIHdpbmRvdy4NCj4gSHVtbSwgSSBkb24ndCBxdWl0ZSBnZXQgd2h5IHRoZSBvZmZz
ZXQgd291bGQgYmUgc2V0IHRvIDEgYnkgZGVmYXVsdC4gSW4NCj4gYWxsIG15IHNpbXVsYXRpb25z
IEkgb25seSB1c2VkIGEgbm9uLXplcm8gb2Zmc2V0IHRvIGRlYWwgd2l0aCBzcGVjaWZpYw0KPiBj
aGFubmVsIG1hcHBpbmdzIG9yIGNvcm5lciBjYXNlcyB3aXRoIHN0cmVhbXMgaGF2aW5nIGRpZmZl
cmVudA0KPiBiYW5kd2lkdGhzLiBBbiBvZmZzZXQgb2Ygb25lIHdhcyBvbmx5IHVzZWQgZm9yIFBE
TSwgbmV2ZXIgZm9yIFBDTS4NCj4gDQo+IEZvciA1MCByb3dzIDI0IGJpdCBkYXRhIHRoZSBhc3N1
bXB0aW9uIHdhcyB0aGF0IHdlJ2QgdXNlIG9uZSBjb2x1bW4gYW5kDQo+IGhhdmUgdHdvIHVudXNl
ZCByb3c0OCBhbmQgcm93NDkuIElmIHdlIHVzZSBhbiBvZmZzZXQgb2YgMSwgdGhlbiB3ZSdkDQo+
IGhhdmUgYW4gZW1wdHkgcm93MCBhbmQgYW4gZW1wdHkgcm93NDksIHRoYXQgZG9lc24ndCBzb3Vu
ZCByaWdodC4gQmFyZCwNCj4gY2FuIHlvdSBjaGVjayB3aGF0IHRoZSBoc3RhcnQvaHN0b3Avb2Zm
c2V0IGFyZSBmb3IgdHlwaWNhbCB1c2VzPw0KDQpJIGNoZWNrZWQgaXQgb24gYW4gSW50ZWwgZGV2
aWNlIHdpdGggc2luZ2xlIHN0cmVhbSBhbmQgIGdvdCBiZWxvdyBkYXRhLg0KNC44IE1IeiwgNTB4
NCBmcmFtZToNCiAgcGF5bG9hZF9idyA0OCwgaHdpZHRoIDEsIGhzdGFydCAzLCBoc3RvcCAzLCBv
ZmZzZXQxIDEsIG9mZnNldDIgMA0KDQo5LjYgTUh6LCA1MHg4IGZyYW1lOg0KICBwYXlsb2FkX2J3
IDQ4LCBod2lkdGggMSwgaHN0YXJ0IDcsIGhzdG9wIDcsIG9mZnNldDEgMSwgb2Zmc2V0MiAwDQoN
ClNvIHllcywgdGhlIGdlbmVyaWMgYWxsb2NhdGlvbiBzdGFydHMgYXQgYmxvY2sgb2Zmc2V0IDEg
YWxzbyBmb3IgUENNLA0KYW5kIHdpdGggMjQtYml0IDJjaCB3ZSBoYXZlIGFuIGVtcHR5IHJvdyAw
IGFuZCBhbiBlbXB0eSByb3cgNDkgYXMgeW91DQpkZXNjcmliZWQuDQoNCj4gDQo+IFdvbmRlcmlu
ZyBpZiBpdCdzIGFuIG9mZi1ieS1vbmUgZXJyb3Igd2UgbmV2ZXIgZGV0ZWN0ZWQ/DQo+IA0KDQo=
