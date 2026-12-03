Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796303108;
	b=wXvdaGn3INYFg40Aad9tII5ld0s0HtTLyxq+FHVkXXxYfG/AEZw1zaI9vchpjsVOvu/k
	 59EIUxz535bNZ+5Ciu+CBG45COeLMNEW8Vi1faMH4Ybt1LB/44oTWrA06wa+FCtJJQvEd
	 8irP8HazsQJSciKjIr9i01Ovp6dRa08cHnEoQIdkITLLEbY1IzMa0ESkAhgMc2afF8lqe
	 bLqNG7jF5qXYV13U7xQPs159ongaMGHYzWlJDrrBbrYtZjqzfrS6DaLT1R88aJbOnO/fA
	 JyP0Sny8kwvJiYmpC6cUEw/teNUY4Dmaov0fwn8TkmLX9RZHUXhORo1xI7pKi/L1JLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303108;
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
	bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
	b=KlB0JoC23OvSv+PUTuQi4czkEZb5fAEhxhil8CI9pqZO1d6TZS8gbtvZrJofOO6c8ir6
	 Xjn58tXroq+q8SfUjxtzkz3YJ5C2oSHZREYNwwmMFRzkaA/rn7qS6UuFdgEGg/HdlYW4G
	 FuiMJC01N479h87wkMnyVNQlQq+6CNR9vCeS+5Ea0Hxg3SW4k0IwwLOpawCkJNohPNP02
	 SAkUsQlJOc7x54bBxGDVXbz12ynaXUmnwiDu2LyXWdWVyrzH+Hxb1TMoBOMcH0rZ3Z61F
	 /3k08Fjjrp2JM/cEiiYBoD7d3C/ieyt6oEJ5BrAF8269JtyNuGzHw2Urm0Nq1HbYBCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lDrHDSFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AE2606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 13:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56AE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lDrHDSFB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303107; x=1827839107;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
  b=lDrHDSFBCz49HGUNHvoLVj0Hs6mZ8ICwMJF26QeyFP6Q3J9KCl02tOa3
   QDp/Kt9Ya7sXBJ6FrApjBxfWPooUDO8YodbC6OKinhwkqXDGtymxJAsbe
   0sfdCOXAw18X2mzv8XQW567zwHRxbZhyBBM5Y/kLuj4KOmGK5IUyf7ark
   jWoRwY62kNsUF46Yyrh5FzPx6KpOkxviTXztBbDWgCMsk9zudjNlYzwnU
   69JXkDa62doLWSccxYhqNc9Acq6rp6K0dX//GetivuAazGqXpr2eqD3aX
   NBugZe53zNdNOVMunqXLDUiPiwHaSYHpDZULf99kjGGmBVRGhOZaSQvHt
   g==;
X-CSE-ConnectionGUID: V/9HY/LYTuOS6YnHsiIJrQ==
X-CSE-MsgGUID: P0VohcNQQ2eMbX1v25MehQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234661"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5234661"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:05:06 -0800
X-CSE-ConnectionGUID: JPxQ9T/VQmWYZqstuK1cmQ==
X-CSE-MsgGUID: BKGFDG+kRvuoUbMP/Dewvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14047601"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:05:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:05:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 05:05:06 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.33)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 05:05:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uWspbC+RnocG8VliAot4TVMXrTSehcJK7NcU9Eu0xADfQeV6O0kittLKk5UZ6mgqga0078LL+2zv31f9hE+h8DJ83E+pC/u/qVfniKyIgH7iF6WYc+d3gPgFD8SUWsv+hi65HFU2u4DC9qxBQm3V852D9O9FrhRdIgANUjm+sAnZNA708x2+Lpy2s6adtd0c7rrVzGS/JuXKu8afSpaS+DlZdxTLcKRPguligYa8RNQPApHu5sFnSC3yj0WAtEOSuSp8sQ0Qp8YCFWct01TU+9Z08fo/w7bbj5QLBrem7I3ZbuRfa4KkzwFHjJxAoYk7NElpt82QTHa15tS35/KbXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eHSonzAHQn201k+iPcMOHJCtOF8fUtvln3ChxbSPMW0=;
 b=DzYXIAqxyXQ0W3ljNNMHbYfgxuNNLnNdn4X5gaD6b1Kh5F8ImOj1Z5gX1pfMwe3hfmn0mMQkCTvmi+Y9VXT1Kn+yZkpuO1+WQW7gXWZgDH6VJrYHOrlbBnGgNFmDo1y0pevR0z36ByL70Y1PJNWP+iURu/ymvA6hrrarsuz9WGKV8Jb9z8B4Sf0e1ItcRsc9hxEGtMx+yoouKVZ5Sda6Z1jX581v35e1tE38rVl1NJVYm/9CoK4NCUpyzQVedWxslHGO0dCgtXlerbhVppi2cDfpTSuj9AbH97QqB7d22nF4NEQmQNnwbycjmnnEtqH15Yig1zSX/RI6yZhh1tOd9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SA3PR11MB992341.namprd11.prod.outlook.com (2603:10b6:806:58b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 13:05:03 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 13:05:03 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Vishranth Arunkumar <vishranth.ak@gmail.com>,
	"alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"broonie@kernel.org" <broonie@kernel.org>, "pierre-louis.bossart@linux.dev"
	<pierre-louis.bossart@linux.dev>, "yung-chuan.liao@linux.intel.com"
	<yung-chuan.liao@linux.intel.com>, "shumingf@realtek.com"
	<shumingf@realtek.com>
Subject: =?utf-8?B?UkU6IFtCVUddIHNvZl9zZHc6IE1TSSBTdGVhbHRoIDE2IEFJKyBCM1dIIA==?=
 =?utf-8?B?4oCUIG1pc3NpbmcgU0RDQSBib2FyZCBtYXRjaCBjYXVzZXMgMWFtcCB0b3Bv?=
 =?utf-8?Q?logy_selection_and_silent_internal_speakers?=
Thread-Topic: =?utf-8?B?W0JVR10gc29mX3NkdzogTVNJIFN0ZWFsdGggMTYgQUkrIEIzV0gg4oCUIG1p?=
 =?utf-8?B?c3NpbmcgU0RDQSBib2FyZCBtYXRjaCBjYXVzZXMgMWFtcCB0b3BvbG9neSBz?=
 =?utf-8?Q?election_and_silent_internal_speakers?=
Thread-Index: AQHdTxBVIT8vb4ne90utA41x6el7DbdLX1GAgABPRkA=
Date: Thu, 3 Dec 2026 13:05:03 +0000
Message-ID: <SJ2PR11MB84242AAB8C3C96D834B54A31FF4B2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <CAL-UiWg5=ouP=GLGsoZov1WtuEmTMhHNpccUE9A2mu=QNVwJFA@mail.gmail.com>
 <CAL-UiWjCjvtiWojCot=46K_jThmS5qPWzT-L-bJwWLBWcNin3g@mail.gmail.com>
In-Reply-To: <CAL-UiWjCjvtiWojCot=46K_jThmS5qPWzT-L-bJwWLBWcNin3g@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SA3PR11MB992341:EE_
x-ms-office365-filtering-correlation-id: 652caa13-2ef4-4a7d-85c8-08df513e0b89
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: QrBJ6TOH2j4olk8sFsDLi+J+ua4U/ximaiCx7LMBU6w2uS1/gNGOCamRh8UoyoTJ0wuwI7BBPPdhLP/ZEPrNMN+A1OxB1vhq0WM3wZopCJ58+Oo6tJLcidRW3vudErhxF/iMswuzM6x3DO1KB0FFgU1nNp7XdTD+99ilopKVzpIg8YY4nAeBypDYWz/4P0uIBWxeyXTHqCD3E0zzujlW8eyDgUmuhGKJfgnp9avIvpYjyLlc0Jt8jJal16aVq3dCILELhJkfcPhPoIlSE+EoUhx7ojxvFHvns9kfoAe82RiKPB44nansUdPd4gQEnsVtqIaiaLBNNgWB5Mo3bmtchUC3ikH3wmEZQKv2c9GpsxeQpYG3dq2JEwuTfCNbrNrSfwXZ5cTSd0l6EhSBm+UK/BCWnUMN/TIXXnsDMJco+n8b8atrpA58nP3ExV4hF71OeIN2fpa+hMiKE793qXeKiTxmNvMn3gCOJYz4Plfa0rp2TPdodnpQuqfUSAgCZ1wj8CC2/RhjJZmgdxBT+MnMPvt+HFXN5mZPKWKONmQ1JMqRysEQ95KITZWVpENvpqLAZQVtPJAF9a5mxwxYvBHLMNCPAG1GbPf/Jq0r5IGgaZdQwt0VxeITnsFd33XC60kMY+ubSSMDFEkVDCE/aa0ECrbOsdpTAopVaNEewzC2QXHY/BILy9IMyy3L4siFgovEgIKK30+q2/KbIW7lE5ORGlzfV0UTqHU/pO3GtjNSkg0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SDZvZjFwMG1XaGJKSjJscXZlbkVvWUtvY1luY0t3Vmk1aUE0Q1lZeVNRellu?=
 =?utf-8?B?T3NzQ0ZRS2J1Y1JkR1kzcHJrRGxMMlQyNkV5OWxtZy9KVTlDTElnLzgwU09Q?=
 =?utf-8?B?R3JXcFRwMEp4SmNtcEY3ZUVLVisyYTVYQmQvaHF1MmZmTnhSSnVEQ0xKVHBI?=
 =?utf-8?B?OStrdU5yZngzaW5OSEltL1RNWUpLUXR2c1h3Ukg4N1JrcVZVVGVkODdYWFkv?=
 =?utf-8?B?eFVaa2hwRmFLdUVHbHlkcUJIQlpwL3dsZ09vSHZHU2dlTmNGWkFMUXo0Z25u?=
 =?utf-8?B?R3p5OTFad3Awb2ZEdU4wYXFKd1Q1MVNoRHFnZ2RyVWRReWRMTlJ3bzdmbXBj?=
 =?utf-8?B?Undqa3Z3UnI5a0VtYWR3Z2VZWVVtb1JjbEJlUEVabVVXUEl1ZHlnQ0J5U2JJ?=
 =?utf-8?B?RlRGaEY5bC9JZFRhOERqNWtVWGM2N1ZCZjV0bjF6cWFWM0t0UVNJaGdleGsr?=
 =?utf-8?B?U01pcjIvU2owR2ZBNUsxYzJBTlRnV1krWkNkelkzWktCV1ZBb3h2VVd4YSto?=
 =?utf-8?B?WFdNL1ZtNzFDaXRUUmFlZEZ2czNINUY4cVNnOEZYMGtXT0R2SHFWSFNNUVFX?=
 =?utf-8?B?WWE3SjZzMXVOM1ZSR3ZRUEZhY082Tm9HV3JMNHE3bDc2R2RoMmp6ZmNHMEdX?=
 =?utf-8?B?dXpIOUt2OFBXUjkyREFJeXB4SzhTbXdESmtoYmpTK3BuT3BmbTFvWi8zc3Jl?=
 =?utf-8?B?VzlaMC8xRG9VbkJOSDkrVmR1YS9XRGRtM1dmWGgwQjExTjdzc2R4R2JaRlRo?=
 =?utf-8?B?K1MzS0dIOW1sTWJud2plNys1YmJWY2V2RXhsMXg4SGxITkdpeHVBRjZvQ1VT?=
 =?utf-8?B?SUVtS1FzZzBaWUdObzM2STQ3UnVPU211THNQMHdCcnVUV1dhZHY2WWVaa3pI?=
 =?utf-8?B?ZFNnOXN0dlFPRkgwMzcrYmJRTTN6OGd5ZXFMeWZ2NFg0WXBBZnlvRWFld25x?=
 =?utf-8?B?QjdQemlkS0JHTU94T2djUm9VbkdpbXl1TmR0V2YzekgvbTNUOWdyd3VPRWor?=
 =?utf-8?B?enJuVUtJMFpFNXRpOVBDV1RtOUNZTURBWkdDbWtkSFJhQUh4MTV5T1pJTElv?=
 =?utf-8?B?RmU5YnhzejExQVlteTN3NGdJSHRMYXNzQUIyTC9yaEtEY1NMcUpRR210a0Nu?=
 =?utf-8?B?UWQvM0tSSURrWW1Ia2k4OFRoVzBpM0FJVlhFV3RzWEUySTMxVVhocC80bXZG?=
 =?utf-8?B?ek9Cd3gwVXJqK2lDZUVKSXo2M0oyYTVyVE14SGJCRk9iR3Izb2VTdzFVUTM3?=
 =?utf-8?B?dGJaVmNOSnFHemVMRVQ4VEtFVWpPbFEvc09nU2p6a0ZjZzZpbWFpZ3BFNktH?=
 =?utf-8?B?UkgzRVZKaEg5eVdQY0ZTUUY0cDZjY0xRR1UvanlSWjZQcUkxYzlPbUlyTnhS?=
 =?utf-8?B?Q3pFNlpaSVdrL3lVWVlBUWR0R2ErL3NhZjVXS0twQko1MmYxWE5ra0kzVjR1?=
 =?utf-8?B?VVNOY3JpVHg1QUdWc2VCMXQvbzRhT0p2NUpNejkyRWFDT2MxcTROVHZLMWRp?=
 =?utf-8?B?TVB3cVBOMExtelN4a0lHblAxYUxpdndES3htbWdTRkZtY1dYZ1RMSTU2bExs?=
 =?utf-8?B?M0RkcjNBMFdHV3c5TGNxV2dZZ3lkcXJ6ZUhpM2Nxbk1rYW1kUkN3dGxNajBk?=
 =?utf-8?B?aHJDd0t1eTNGSmpjdmJKQ0VGRnpWQ1dmUWF2Y1l2bUZOUXdRK1VhY2loVXgz?=
 =?utf-8?B?L1loR0ErTmI1c0dCMy8xWUV5bldvMFRhb1pMZDBCb3FIUjFpYXhweVJwV0Jt?=
 =?utf-8?B?dkxEVHBYcGN2bzBobkVscGlvVWJSN0t3cm00VTVXRUVLY1I3em1Ma084NGxX?=
 =?utf-8?B?STdQRkNHaDNsN1JZK2YzWUtqeVlaaHdJN1BkeUhoMkhyWkY1QVVUL0NjUDh0?=
 =?utf-8?B?bmJLeWt2ZnJVTmQ0aXkwT091SlNCRHF0cnVlWUp3N3RGdWNaWWpSdjBlb2Vl?=
 =?utf-8?B?bm9PLzUrWlU2R0owTm4veHRhUGJxWGNLTW82b09UZ1Fwdlc4ZzRkQ1h2MVps?=
 =?utf-8?B?THFmL2NvUEN2ZXp2SFBiMDFsQk0ybUlrNEhJWEsrQnlZOVdrNGdQdSsyNmor?=
 =?utf-8?B?QklpZ3JtN2xWR0hJb0xhQ1BDekI1RUExT2FWa1pCd2dQWlArY0g4MEhhd0c2?=
 =?utf-8?B?YkExUk9aTnhTSnpOcUZRMFc5QWFHQlh0SHF1ZkRob1hTNGI0UldnZmMvbXB3?=
 =?utf-8?B?Nkh2SFdNa05lenZ4dVNKMkZhZlVTeG5OWE45aGdzT0IyQkMxQWs4L0NkKyt2?=
 =?utf-8?B?ZTJwOE9IRWNGNnlVVGRKSWppTmZiK2NqYytTckNwVDdDKzlYbmhWSTRRakRZ?=
 =?utf-8?Q?aVDFvc6+Teu1iUio0b?=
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
X-Exchange-RoutingPolicyChecked: dMv84CE16zGU2fwTYOLzFOZ2RPIuCGSl89UTXcUtwz3U8LhAAIkQG3snfl025Um3TGsxNXUIlChi89azNONii6GfhvLvyn3YjkmcpchAtFIgBR1ZoB7Fuje8tjWXhmnXo1OJ62bs5xe8FkSTM3BvHc9WjHncTrlDPjoL0URJGoRel9/jc3kqVexykvkGPtmJOL+R3JEUVzHbegkXPqdvl+wlYSMMMo3tYMAAs1xMyHdB6z/NWJm8hSpJ7bIwb9vqF1GDjc3fCSGoHbdbTeXA3yWAkdbPyn45SgT5+BYWolHn7iR8ayAEF6RC4OkopPYQ3/Na+uL8NkSJ15MM8mMeqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 652caa13-2ef4-4a7d-85c8-08df513e0b89
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 13:05:03.2246
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7q3Xbwo3PF8FlzNmx/HtJ1N0xMZgO21yhwuZ/bsf1WDZl0HNc3wZ1mHCP38Q6nLPugaj8wNjX9EcqYbzDyWprA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB992341
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogVmlzaHJhbnRoIEFydW5r
dW1hciA8dmlzaHJhbnRoLmFrQGdtYWlsLmNvbT4NCj4gU2VudDogVGh1cnNkYXksIERlY2VtYmVy
IDMsIDIwMjYgNDoxNyBQTQ0KPiBUbzogYWxzYS1kZXZlbEBhbHNhLXByb2plY3Qub3JnDQo+IENj
OiBsaW51eC1zb3VuZEB2Z2VyLmtlcm5lbC5vcmc7IGJyb29uaWVAa2VybmVsLm9yZzsgcGllcnJl
LQ0KPiBsb3Vpcy5ib3NzYXJ0QGxpbnV4LmRldjsgeXVuZy1jaHVhbi5saWFvQGxpbnV4LmludGVs
LmNvbTsNCj4gc2h1bWluZ2ZAcmVhbHRlay5jb20NCj4gU3ViamVjdDogUmU6IFtCVUddIHNvZl9z
ZHc6IE1TSSBTdGVhbHRoIDE2IEFJKyBCM1dIIOKAlCBtaXNzaW5nIFNEQ0EgYm9hcmQNCj4gbWF0
Y2ggY2F1c2VzIDFhbXAgdG9wb2xvZ3kgc2VsZWN0aW9uIGFuZCBzaWxlbnQgaW50ZXJuYWwgc3Bl
YWtlcnMNCg0KWy4uLl0NCg0KPiAxLiBDb3VsZCBSZWFsdGVrIG9yIE1TSSBwcm92aWRlIHRoZSBE
U1AgZmlybXdhcmUsIGFuZCB0aGUgUkFFIHR1bmluZw0KPiAgICBmaWxlIGlmIG5lZWRlZCwgZm9y
IHRoaXMgYm9hcmQgaW4gbGludXgtZmlybXdhcmU/IEkgY2FuIHRlc3QNCj4gICAgY2FuZGlkYXRl
IGZpbGVzLg0KPiAyLiBJcyBhIG1hY2hpbmUtdGFibGUgZW50cnkgZm9yIHRoaXMgbGF5b3V0IChS
VDcxMyBvbiBsaW5rIDMsIHR3byBSVDEzMjANCj4gICAgb24gbGluayAyKSBhbHNvIG5lZWRlZCwg
b3Igd291bGQgdGhlIGdlbmVyaWMgU0RDQSBwYXRoIGJlIGNvcnJlY3Qgb25jZSB0aGUNCj4gICAg
ZmlybXdhcmUgaXMgcHJlc2VudD8NCg0KTm8sIG1hY2hpbmUtdGFibGUgZW50cnkgaXMgbm90IG5l
ZWRlZC4gVXNpbmcgU291bmRXaXJlIGRlZmF1bHQgbWFjaGluZQ0KZHJpdmVyIHdpdGggZnVuY3Rp
b24gdG9wb2xvZ2llcyBpcyBjb3JyZWN0IGZvciBQVEwuDQpBbmQgYWNjb3JkaW5nIHRvIHRoZSBh
bHNhLWluZ28sIHRoZSBmdW5jdGlvbiB0b3BvbG9naWVzIGFyZSBsb2FkZWQNCnBlcmZlY3RseS4N
Cg0KPiANCj4gVXBkYXRlZCBhbHNhLWluZm8uc2ggb3V0cHV0IChpbmNsdWRpbmcgdGhlIGtlcm5l
bCBsb2cpIGF0dGFjaGVkLg0KPiANCj4gVGhhbmtzLA0KPiBWaXNocmFudGgNCg==
