Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797383199;
	b=E6p7aFG8ed3FdR/RaZ3omz2UyV6fhYet1cWZ3sXQsMlpEXCipk9d8WcmV5zyvPaqfjee
	 DN+vmelbIS1e+i4dQi0FaFYXAvHQvfJrSK0H2k2O4Sjd1VNQqAgD6YH6Q4l+zc9mt/AgV
	 t3SCBypyP/mnQv9JszCTGgq9t4PWyKaRLPNCq4Mt530Iy3ne2HYFvs8bin7HO9pR9WJ6Y
	 /MROouc8m0q4PIh10bWGsK1YBYzy68guY3dMCweroRGZ1g0rC3FVcEYED+GB4XfNtRYnp
	 FAFyPe/baJgX0qY+JjCEOA9zp6LTCwg9doxGy+pI0RdW/HTsR9mFJcuJNU+brCefR+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383199;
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
	bh=+maYz4MYQPE8xR2MAJv59//KqNZu8vZXb9Stedqd4SE=;
	b=ZcZNvt4LvDqI/NE983RFst4vQSU9QIotEu0E3UwZ2gYy5RXVVlo+/YP6Fvs/x0zDwjHM
	 9IeVKr9Kp7xjxE1BiS45RwAt7nCtdfvYTLZfJvVSgKH6umlQ/rR/victs9yR/oBvcrlfL
	 xhdQOA9300EQGpVQCS7mikN44YPLZV8BtP9Al8/SzxaNIxnJ1Kt16jGUqoYWlYKV27N7j
	 RE8EkUe/Y+KfWb9R3g5QVxBUp2c8MQS1gu6jReVw4Y3NJiy4dyUslcWpo8+Kbvz6yl2ll
	 hZKXHHQMS5Qa6xw1HEBCYLB+amlRngtvjT6UNZXTSv6w0ocWdTQBqcJ9W/3GeCoXdiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEjr66FC;
	arc=fail smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1016606A31F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 01:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1016606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEjr66FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383200; x=1828919200;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+maYz4MYQPE8xR2MAJv59//KqNZu8vZXb9Stedqd4SE=;
  b=IEjr66FCLyb7OIboiBr7xbc8HDD23XRTOtqD+p1c+75zVbhT5EnUvA6m
   3YSQ78ZjujH2UXQizbnDgS3xyTdl6J33CfD+vvixbkZNcAt4xkFT+KzU6
   Moxbx97Jx4fBBkW8zpigiNLw7Rv9ZbOCer0I7g1dtsPWQ2ZVZ/giSwIHg
   MG++CZCsOAojMlIS6LS+kYg6xOQqfVk+HzNIzugg+FVlhgXEH7oiNoLzE
   Tj5b/N6whJ4CJclZTFiSeLoIrThpJGPukf1LhIFgRPtORJJ6XoRRJp597
   4gj8tRzhF09+aT3QqRtB/IYKHeIMx8qIedUviF9NddC8P/tPsRw80+XOL
   A==;
X-CSE-ConnectionGUID: lLvB8waHSY6k44NyoWi7yw==
X-CSE-MsgGUID: 9VW6Ko+FQcy+YFI+NkNI3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6404922"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6404922"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:06:39 -0800
X-CSE-ConnectionGUID: dZTse4cHQpGfJApWE69ynA==
X-CSE-MsgGUID: XcvtgTTdRfKGtY7E7fKZyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="8710207"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:06:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 17:06:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 17:06:37 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 17:06:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NdUvUZMGEvvqehonTA8Avjulv3lrHB11BsaUJ88DSMvbVYEuH+Q3i86mECEG4D1JrvKBs2LeAtiXpMLLneStcTuc9t1JLJGdIObmG7lo8nqvJ53f5jknzCDBt4JS6cpeiLFdFDhVe0GOWbELD21JrBEfUHBktARirlci5x7HNk06P/CeURrGM0jM537hlMcTpjdJT8PfOLFgAOdRPPlDzgzaBtO9beWqTfNam1Y300QFAz3enab20ID0Xl/LkQ8ZZokT6UYHDnwUCPgi/ftkaS3JunCv1j4gYm7Q8IVY46dzMLd0TbDcOnIam71qXrPDpBFdgSa41PC3j809BRzQVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+maYz4MYQPE8xR2MAJv59//KqNZu8vZXb9Stedqd4SE=;
 b=M+aYmI2MpLIWIyo6TPTSimMDoI23MT41ZXq+hgWeChpLT+qfiiVAvsAXi3E6zdDVPjT2UY3zmoDo7L74oZhbl8B84YTJMZrv80oQF5CrcHbTb+eNN5HwoHeQMYPPiBzlt/lIdnJeMv9vE0HwhOD+/uGGBwKSTPGL7Inh0aCbwAY95Zl/HQzuVAI1SiSkft8c+Y8E+VrSjLLG/8UJFgDQb6aOkOBFcp2w8MymcqiHMNxUlDKwV0bMOLB4f7OEduX2GlI0htBP1R2F1W979pSDQvcxgalHORIBCK34ULpbCRoF6O/AihQ3mVAfda8Ut6zqJKlDvK+DdWwQEuhkUbENbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SN6PR11MB179726.namprd11.prod.outlook.com (2603:10b6:805:1c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 01:06:33 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 01:06:33 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"vkoul@kernel.org" <vkoul@kernel.org>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Mario Limonciello
	<mario.limonciello@amd.com>, "Dommati, Sunil-kumar"
	<Sunil-kumar.Dommati@amd.com>, Venkata prasad Potturu
	<venkataprasad.potturu@amd.com>, Syed Saba Kareem <Syed.SabaKareem@amd.com>,
	"Poojitha.N@amd.com" <Poojitha.N@amd.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, "Harsora, Deep" <deep.harsora@dell.com>
Subject: RE: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
Thread-Topic: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
Thread-Index: AQHde/E/KvjxTuoLl0Cdmb4GUHOCQ7c88ceAgAAkHICAIRWDcIAALx6AgACfpVA=
Date: Wed, 16 Dec 2026 01:06:33 +0000
Message-ID: <SJ2PR11MB842439891E2AF0F8C7BBC724FF5E2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-16-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-230818@kernel.org>
 <76a41227-d450-49a0-919f-156da89c43d1@amd.com>
 <SJ2PR11MB8424CB448DA14B8864EA4275FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <e839c85b-e8c4-4cd9-b247-8f99fbccac99@amd.com>
In-Reply-To: <e839c85b-e8c4-4cd9-b247-8f99fbccac99@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SN6PR11MB179726:EE_
x-ms-office365-filtering-correlation-id: 6fb5046f-0c05-46a0-9a03-08df5b10d39f
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|261009223027099003|18002099003|38070700021|22082099003|10067099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|6133799003|4143699003|11063799006|56012099006|5023799004;
x-microsoft-antispam-message-info: YeZqoNX+wn9BvhfyVtqrDp2OCVR08In1RuIjUEjNX9lz1TXe519EYIsvjhFLlNK6xVt4dLqqIAl53/E/qk2DXwVd7IiXPa6YAjBATuPDSK72VAv8rQfBF80V6dZrrVj0akGUQn/1qqm0fPZ0SJQEKuvoeIYmcnFJTEDetCFJ9TFGXjQ0Oc9OQhIbrXNbg2qACAkfkmAxE92DnXvxTlKVt52Sm4bp3sHJep875MjpKXJYw47+Y46sdznTQ5Y4acBEmPKDnZUaZp5ZcxJwbGWYitA/D5jbihcV1oLase+XbDFjKZXHvmCTrH7F41Ff41yyCIqgPPzz2CFORDgnuaFUkIzamnl0ItNikvDwYWJaMeboZ2MXyTtYhLM4DwrO7dScjUM2qli0R7JxpE/o0u5eoJTNS2gWKGKPQdRFQTRIDxnO/nD5l3bGwWXlhPuADhdFSL/73oKbl5kl6/jkKdJyNKDnSI7RWoav9QMKJ95xyN2OTjTXM1qU1fiy0eQ0cPwdaKo2eVM1eJly28XxF7uEawhCNEQHhdqE3gEeDJjJwJ1XP4C2qVooMB7fDgS3oA8mN5HO0p1Gh+Sg7A25aOCliX7qvkJTX0lriSCMdn0nU4tl4yPI7IcBZunpOTmgvCAxcfzTtaEzk9N4+DdgxENaw5d8Z8vKTaPEAC7ydeqeluRSBvHYKKUF09aPTW+/AA/kui543iCERTxlGKLXYNlNp6I1maPFFJECvIL70CDOE/E=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(261009223027099003)(18002099003)(38070700021)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eUlzU0VaSnZ3ZXFidjFpSUNEMmtTNDRyODlJcHc3dElpUEJtaUI4anFRR3Ir?=
 =?utf-8?B?Z2lyYUg0TGxUc0trcEp1RUF3NzhhdUlkSERHMXl0Sng2YmMwK1Y1VmlGNWE5?=
 =?utf-8?B?MlY0NTRQcnI0SGVydUgxWlNQUzN2aGt0THJLSVNid3JxWHNEZWNvR2ZJYmR4?=
 =?utf-8?B?Q0tCOWdHejhLdm5ISGxGTzhhdnV5R2tpUDJhM1p6UFFiSm0xeTdqV05tQ3ph?=
 =?utf-8?B?b1Y3dml3QVBUTStZN3M3M0Z2bURVa3M4Skdjc3M0UHBmUDFQMzNqd2lGVktB?=
 =?utf-8?B?dW9kd2lHUzhHcGQycjFOdVNTUDR6YUlpMFE2Nkx1NllkdnpqZFdFQTZCU3VS?=
 =?utf-8?B?Y241NHQ2M3RnUGdiczg0QVJqNXdFK1VPSjBRU3R0TVlMVlZXd0pZS2hvbTJa?=
 =?utf-8?B?WFJ6ajBUeXMzY25iU3hOcXJtQVY4cGlOZk1DYkNWZTdOSEpRSW5kQ3FhajRF?=
 =?utf-8?B?OFBncTlwTWdZQ2JuY25qTFJ5SUJKSjNuakZQc0xWcVY4cFMrVDlZZ29WeVUv?=
 =?utf-8?B?M00vZEdKbG10UEREOHFGOFZiN21Cd2xrbEhPMWxqQmdIS002RE9MSHFnbVBF?=
 =?utf-8?B?WUxoVnI0TWdxRWFXQndoYytCNzJjN0srS3NxNkIwS2VNWHlYVEFpTXZxVWtJ?=
 =?utf-8?B?czNxcmR4SXFLcXJucEZhY3lhbk1VdnlEMTI2YytyYSs4ckJEdE1CMVA5N0ZX?=
 =?utf-8?B?QkFKRFk4V083N2J6ZERHVDVkbVNyM0FyNjJTTWFGNjJQcERBaTBoYzU5SitM?=
 =?utf-8?B?OGZLaWw5WUdHQlMyYVJmSHZULzRiRnc2Uy81b3RKYXNXUTVLdVhsb044NUN6?=
 =?utf-8?B?ZFVhblJ0TUh5Y1VDZkhrT0Z1UUVkNXlQOTl2SEFncTdMQTZuN25vbFdxUGhj?=
 =?utf-8?B?RWVOYzNmd29VdjhLL0lKcEpwMlQ1NTg1NmhhWlYzWXdUaTI3TlM0RWJjdm1X?=
 =?utf-8?B?WkhqYkF3U1EwS2xHOXhkUndWRVU3OVpUTm1HSFFsbVE3REIwUE9Ld2UzUnFI?=
 =?utf-8?B?Z2RZWEtMKzdVSGhrLy9teXVtaG5La2RUbm1vMGRkSUU1RTh6WG5wQ1FnU3J5?=
 =?utf-8?B?V3pMdURJRm1EWlNMWjI1UGFTWC9HUkIrZ2R1QVM3aGk0YmJRc1ZwWm5BQ2dU?=
 =?utf-8?B?UGFmd1NJNWpCT05UbTc1YzRqQ0VidU9KMlE5TlFvcDRPZE1hRDg0dXpwZi81?=
 =?utf-8?B?L2JZdkdQRHZ2SDB4TWl4cWxOdTRhbkxGU3crZlc1RWE0NVF5Z1djYysyNTNa?=
 =?utf-8?B?QlR3UHE0YTUvNEwvb25BOTlvQXZSNG1JdlJuaTd5RTlhSnRvUFdJRFFqVGxO?=
 =?utf-8?B?K0N2eE04USszVVFEVGE4ckRQY1VPaGp1WG50SDNGc0xyc0h5MmpkSWF4clR6?=
 =?utf-8?B?U0VjRGFQdzRTY2FHQVoySzdqcEJqWmFEYTJ5TDdJOG9RSGJhdnpGWDdwQW91?=
 =?utf-8?B?VHBCSnYwY0cxWGs3Mk5Sd0pCQ1laTnVLanpNNjI2bnUzNDBEenUzSnJJZ1A1?=
 =?utf-8?B?NmZtVUUxbVlqV21Tb0piSlptM1ZiWVZUazBuWHEvRHNXN2RHVnZ6cE5FMjc4?=
 =?utf-8?B?QWFVdi9UQ2RqbGNIWTFyY1hOWnNhcXM1OGV5aVJSdllYWGZiY0liRGtOZ08y?=
 =?utf-8?B?Z3A5RlpoL09OWWZ5Z2JsTnBzdVdPc0tBSldtOTVTYi8rc0VrUWtMc2J4dm9K?=
 =?utf-8?B?VHZJR244aXl5Nyt0TVhkUlAwd1ROQW00QUVpOURERTB2Q1N2WTZ4K2VPc1VF?=
 =?utf-8?B?NHVmelVIVTlFNU1qMFZoQTNnWXE5OWJ0dXVqUWsyWHUrdFBGUFFqSUFsTHJh?=
 =?utf-8?B?cXl6K3RJZmRyYWYxRTBnekY4UzRCcVpVSTdPZE1BZEdJRmcxRnZMbEtBUFk3?=
 =?utf-8?B?U085L0pXaVhVZVh0cFBRbFJ0UFhoWjVqbEd4TzZWQ0FhM1FycWZTZkhtLzdu?=
 =?utf-8?B?OTlzbnRWRW9Ta1F1Q2FZYlZiOHg5eEZJNERHMjdpcHgvTlE0dW9JODBCOHR5?=
 =?utf-8?B?VHpkU0JRSHpNTnp3UFBndXZnV1oxM3I2VFhVdjlOMG0zaGhzYVdOa3BnQS8z?=
 =?utf-8?B?RzcxYjJXTi85WHN4TUowN2hTNU1RMDlUMnN4ek5WcVV4aW1BaS9GemVBNVZk?=
 =?utf-8?B?RGlNdEdtZXhMdFRRUXcvbUtBOFRjNmc4MVQ3VmVUeFB3dnZibnluRDFITDU5?=
 =?utf-8?B?b08vanlScmI4TjBPeDRFaVZEY3lCdmVqdEpYZXlXNTJFZGh0ZUtTQ080UGI3?=
 =?utf-8?B?a1hudUsxcTVETzJueUFTYzhHcVhVdVJYemhCOGM2SkhpSlYrWEJwejQ0SHJ5?=
 =?utf-8?Q?vazWd6B50zmO3qQYIN?=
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
X-Exchange-RoutingPolicyChecked: ldL8+GeWdkQ2+K/ebhJMmJPL1lEnnA64B66VkPoJ1GCWGsmGY6HF4WIu/cgvukrQmvaKcBefw/Td+nGMqK2u1Ivc8Ctcg950fRewiXkXYnQ1NuBAtVV6VqZtHSuK+Ty+jKEC+U+tvCa311eA0aSMlKjp20Uas0ypBXWQvlFPM6e/Zlpvskh+7Msao9bc74WLuznUXWk9i5ZI3AeircTmLYJCN/LfV0dZPGy7Xx5/gbOy7oVhsNUdc8YXZ4MK1X4uq7bP2s7pMdodUyep6AIRqoj5k8vLBGvReNExFU4jlLPaK023qw5NtxdnmyTAm5bBQiSvdktmCVL7tQXLcyfdyg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fb5046f-0c05-46a0-9a03-08df5b10d39f
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 01:06:33.7416
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: em8lAC4mmfxJoqTELHTKHzJgD1pXag2zIjk8P0AQmWvOy3HbjT4ygPL0nFY9G4h8qPqOVO9tPnTcxz1eTzZipA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN6PR11MB179726
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTXVrdW5kYSxWaWplbmRh
ciA8dmlqZW5kYXIubXVrdW5kYUBhbWQuY29tPg0KPiBTZW50OiBUdWVzZGF5LCBEZWNlbWJlciAx
NSwgMjAyNiAxMTozMCBQTQ0KPiBUbzogTGlhbywgQmFyZCA8YmFyZC5saWFvQGludGVsLmNvbT47
IHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXYNCj4gQ2M6IGxpbnV4LXNvdW5kQHZnZXIu
a2VybmVsLm9yZzsgdmtvdWxAa2VybmVsLm9yZzsgUGllcnJlLUxvdWlzIEJvc3NhcnQgPHBpZXJy
ZS0NCj4gbG91aXMuYm9zc2FydEBsaW51eC5kZXY+OyBNYXJpbyBMaW1vbmNpZWxsbyA8bWFyaW8u
bGltb25jaWVsbG9AYW1kLmNvbT47DQo+IERvbW1hdGksIFN1bmlsLWt1bWFyIDxTdW5pbC1rdW1h
ci5Eb21tYXRpQGFtZC5jb20+OyBWZW5rYXRhIHByYXNhZA0KPiBQb3R0dXJ1IDx2ZW5rYXRhcHJh
c2FkLnBvdHR1cnVAYW1kLmNvbT47IFN5ZWQgU2FiYSBLYXJlZW0NCj4gPFN5ZWQuU2FiYUthcmVl
bUBhbWQuY29tPjsgUG9vaml0aGEuTkBhbWQuY29tOyBCYXJkIExpYW8gPHl1bmctDQo+IGNodWFu
LmxpYW9AbGludXguaW50ZWwuY29tPjsgSGFyc29yYSwgRGVlcCA8ZGVlcC5oYXJzb3JhQGRlbGwu
Y29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHY5IDE1LzI0XSBzb3VuZHdpcmU6IGFtZDogZ3Vh
cmQgSVJRIHdvcmsgd2l0aA0KPiBpbnRlcnJ1cHRfZW5hYmxlZCBhbmQgY2xlYXIgU1RBVFVTDQo+
IA0KPiANCj4gPg0KPiA+PiAgIC8qIEFDUDYuMyB3YWtlIHJlb3BlbjogKi8NCj4gPj4gICB3cml0
ZWwoMHgwMCwgU1RBVFVTXzhUTzExKTsNCj4gPj4gICB3cml0ZWwoMHgwMCwgU1RBVFVTXzBUTzcp
Ow0KPiA+PiAgIFdSSVRFX09OQ0UoaW50ZXJydXB0X2VuYWJsZWQsIHRydWUpOw0KPiA+PiAgIEFD
UF9FWFRFUk5BTF9JTlRSX0NOVEwgfD0gbWFzazsNCj4gPj4NCj4gPj4gY2FuY2VsX3dvcmtfc3lu
YygmYW1kX3Nkd193b3JrKSBhdCBsaW5lIDE0NjYgd2FpdHMgZm9yIGFueSBydW5uaW5nDQo+ID4+
IGFtZF9zZHdfdXBkYXRlX3NsYXZlX3N0YXR1c193b3JrKCkgdG8gY29tcGxldGUgYW5kIGNhbmNl
bHMgYW55IHBlbmRpbmcNCj4gPj4gaW5zdGFuY2UuIEFmdGVyIGl0IHJldHVybnMsIG5vIGt3b3Jr
ZXIgY2FuIG92ZXJ3cml0ZSB0aGUgTUFTSyByZWdpc3RlcnMuDQo+ID4gVGhhdCBpcyB0cnVlLCBi
dXQgdGhlIHByb2JsZW0gaXMgd2hhdCB0aGUgd29yayBkb2VzICpiZWZvcmUqDQo+ID4gY2FuY2Vs
X3dvcmtfc3luYygpIHJldHVybnMuIElmIGFtZF9zZHdfdXBkYXRlX3NsYXZlX3N0YXR1c193b3Jr
KCkgaXMNCj4gPiBhbHJlYWR5IHJ1bm5pbmcgb24gdGhlIHN0YXR1c1swXSA9PSBTRFdfU0xBVkVf
QVRUQUNIRUQgcGF0aCB3aGVuDQo+ID4gYW1kX2Rpc2FibGVfc2R3X2ludGVycnVwdHMoKSB3cml0
ZXMgMCB0byB0aGUgTUFTSyByZWdpc3RlcnMsIGl0IGNhbg0KPiA+IHN0aWxsIHdyaXRlIEFNRF9T
RFdfSVJRX01BU0tfMFRPNy9fOFRPMTEgYmFjayBhZnRlcndhcmRzIChpbiB0aGUgcmV0cnkNCj4g
PiBsb29wIGF0IHRoZSBlbmQgb2YgdGhlIHdvcmspLCBhbmQgY2FuY2VsX3dvcmtfc3luYygpIG9u
bHkgd2FpdHMgZm9yDQo+ID4gdGhhdCB0byBmaW5pc2guIFRoZSBjb21tZW50IHRoaXMgcGF0Y2gg
YWRkcyB0bw0KPiA+IGFtZF9kaXNhYmxlX3Nkd19pbnRlcnJ1cHRzKCkgZGVzY3JpYmVzIGV4YWN0
bHkgdGhpcyBjYXNlLg0KPiA+DQo+ID4gQWZ0ZXIgdGhhdCwgbm90aGluZyBpbiB0aGUgUE9XRVJf
T0ZGX01PREUgcGF0aCByZXdyaXRlcyB0aGUgTUFTSw0KPiA+IHJlZ2lzdGVycy4gYW1kX3Nkd193
YWtlX2VuYWJsZSh0cnVlKSBpcyBhIHJlYWQtbW9kaWZ5LXdyaXRlIHRoYXQgb25seQ0KPiA+IHNl
dHMgQklUKDE2KSwgc28gdGhlIHN0YXRlLWNoYW5nZSBtYXNrcyB3cml0dGVuIGJ5IHRoZSB3b3Jr
IGFyZSBrZXB0Lg0KPiA+IE9uIEFDUDYuMyB3aXRoIHdha2VfZW5fbWFzayBzZXQsIHRoZSBnYXRl
IGluIEFDUF9FWFRFUk5BTF9JTlRSX0NOVEwgaXMNCj4gPiB0aGVuIHJlb3BlbmVkIGFuZCBpbnRl
cnJ1cHRfZW5hYmxlZCBpcyBzZXQgYmFjayB0byB0cnVlLCBzbyBub24td2FrZQ0KPiA+IHN0YXRl
LWNoYW5nZSBhbmQgUFJFUSBpbnRlcnJ1cHRzIGFyZSB1bm1hc2tlZCB3aGlsZSB0aGUgbWFuYWdl
ciBpcw0KPiA+IGRpc2FibGVkLg0KPiA+DQo+ID4gU28gaXQgZG9lc24ndCBsb29rIGxpa2UgYSBm
YWxzZSBwb3NpdGl2ZS4gRWl0aGVyIGNoZWNraW5nDQo+ID4gaW50ZXJydXB0X2VuYWJsZWQgaW4g
YW1kX3Nkd191cGRhdGVfc2xhdmVfc3RhdHVzX3dvcmsoKSBiZWZvcmUNCj4gPiB1bm1hc2tpbmcs
IG9yIGV4cGxpY2l0bHkgd3JpdGluZyBNQVNLXzBUTzcgPSAwIGFuZCBNQVNLXzhUTzExID0NCj4g
PiBBTURfU0RXX1dBS0VfSU5UUl9NQVNLIGJlZm9yZSByZW9wZW5pbmcgdGhlIGdhdGUgaW4gdGhl
IEFDUDYuMyBibG9jaywNCj4gPiB3b3VsZCBjbG9zZSBpdC4NCj4gVGhhbmsgeW91IGZvciB0aGUg
ZGV0YWlsZWQgYW5hbHlzaXMuwqAgWW91IGFyZSBjb3JyZWN0IHRoYXQNCj4gY2FuY2VsX3dvcmtf
c3luYygpIGNhbm5vdCBwcmV2ZW50IGFuIGFscmVhZHktcnVubmluZw0KPiBhbWRfc2R3X3VwZGF0
ZV9zbGF2ZV9zdGF0dXNfd29yaygpIGZyb20gd3JpdGluZw0KPiBBTURfU0RXX0lSUV9NQVNLXzBU
TzcNCj4gYW5kIEFNRF9TRFdfSVJRX01BU0tfOFRPMTEgYWZ0ZXIgYW1kX2Rpc2FibGVfc2R3X2lu
dGVycnVwdHMoKSBjbGVhcnMNCj4gdGhlbSwgYW5kIHRoYXQgYWNwX3Nkd193YWtlX2VuYWJsZSgp
IHByZXNlcnZlcyB0aG9zZSBiaXRzIHZpYSBSTVcuDQo+IA0KPiBIb3dldmVyLCBBQ1BfU1dfU1RB
VEVfQ0hBTkdFX1NUQVRVU18wVE83IGFuZCBfOFRPMTEgYXJlIFNUQVRVUw0KPiByZWdpc3RlcnMs
IG5vdCBNQVNLIHJlZ2lzdGVycy7CoCBBbiBpbnRlcnJ1cHQgcmVhY2hlcyB0aGUgQ1BVIG9ubHkg
d2hlbg0KPiBhIFNUQVRVUyBiaXQgaXMgc2V0LCB0aGUgY29ycmVzcG9uZGluZyBNQVNLIGJpdCBp
cyBzZXQsIGFuZA0KPiBBQ1BfRVhURVJOQUxfSU5UUl9DTlRMIGlzIG9wZW4g4oCUIGFsbCB0aHJl
ZSBjb25kaXRpb25zIG11c3QgaG9sZC4NCj4gDQo+IFRoZSBBQ1A2LjMgd2FrZS1yZW9wZW4gYmxv
Y2sgYXQgbGluZXMgOTYwLTk2MSBleHBsaWNpdGx5IGNsZWFycw0KPiBBQ1BfU1dfU1RBVEVfQ0hB
TkdFX1NUQVRVU184VE8xMSBhbmQgXzBUTzcgdG8gemVybyBpbW1lZGlhdGVseSBiZWZvcmUNCj4g
cmVvcGVuaW5nIHRoZSBnYXRlLsKgIEFkZGl0aW9uYWxseSwgYW1kX3Nkd19jbG9ja19zdG9wKCkg
YXQgbGluZSA5NDkNCj4gc3RvcHMgdGhlIFNvdW5kV2lyZSBjbG9jayBiZWZvcmUgdGhlIHJlb3Bl
biBibG9jayBleGVjdXRlcywgc28gbm8gbmV3DQo+IHN0YXRlLWNoYW5nZSBvciBQUkVRIGV2ZW50
cyBjYW4gc2V0IFNUQVRVUyBiaXRzIGFmdGVyIHRoZSBjbGVhci4NCj4gDQo+IFdpdGggU1RBVFVT
ID0gMCBhdCBnYXRlLW9wZW4gdGltZSBhbmQgbm8gbmV3IGV2ZW50cyBwb3NzaWJsZSwgY29uZGl0
aW9uDQo+IDEgaXMgbmV2ZXIgbWV0IGFuZCBubyBpbnRlcnJ1cHQgZmlyZXMsIHJlZ2FyZGxlc3Mg
b2YgdGhlIE1BU0sgcmVnaXN0ZXINCj4gdmFsdWVzLsKgIE1haW50YWluaW5nIHRoZSBmYWxzZS1w
b3NpdGl2ZSBhc3Nlc3NtZW50OyBubyBjb2RlIGNoYW5nZQ0KPiByZXF1aXJlZC4NCg0KVGhhbmtz
IGZvciB0aGUgZXhwbGFuYXRpb24uIEFncmVlZCwgdGhlcmUgaXMgbm8gZnVuY3Rpb25hbCBpc3N1
ZSBpZiBubw0KU1RBVFVTIGJpdCBvdGhlciB0aGFuIHRoZSB3YWtlIGJpdCBjYW4gYmUgc2V0IG9u
Y2UgdGhlIG1hbmFnZXIgaXMNCmRpc2FibGVkLg0KDQpJZiBJIHVuZGVyc3RhbmQgaXQgY29ycmVj
dGx5LCBpbiB0aGUgQUNQNi4zIFBPV0VSX09GRl9NT0RFIHBhdGggdGhlDQpnYXRlIGlzIHJlb3Bl
bmVkLCBhbmQgd2hhdCBhY3R1YWxseSBrZWVwcyBpdCBzYWZlIGlzIHRoYXQgU1RBVFVTIGlzDQpj
bGVhcmVkIGFuZCB0aGUgbWFuYWdlciBpcyBkaXNhYmxlZCBiZWZvcmUgdGhhdC4gSG93ZXZlciwg
dGhlIGNvbW1lbnQNCnRoaXMgcGF0Y2ggYWRkcyB0byBhbWRfZGlzYWJsZV9zZHdfaW50ZXJydXB0
cygpIHNheXMgdGhlIHJld3JpdHRlbg0KbWFza3MgYXJlIGhhcm1sZXNzIGJlY2F1c2UgInRoZSBn
YXRlIHJlbWFpbnMgY2xvc2VkIi4gV291bGQgaXQgYmUNCmJldHRlciB0byB1cGRhdGUgdGhlIGNv
bW1lbnQgdG8gZGVzY3JpYmUgdGhlIGFjdHVhbCByZWFzb24/DQoNCg==
