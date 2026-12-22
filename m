Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797902600;
	b=c4LdrMAl/JdGUf6Udt7SoOJtWliB3tHcq0iTV+Pk3RLLtqENBfDuc/g2IIgriPWK/SAV
	 1Ovjbrc/73B3CnrzmDhZnrHscDw1nu+FUC0kUu28YVfoyEtZYtmte01s/6NXKgHff/s7l
	 VHscJjFyIhFbsdgvOun/rIp5gbXyb23ySsRblsTOSl2WspwIEBKPRyhsqizG+fN1NAJ4K
	 UmRr1GQwHoSNUDzv3YX5gf95ibt+jFErSp3zjTqpZj2v4XBH1xLGA8kjDI7dX5npJKVs7
	 MAbLdEnrEhJ/jFSWEDpJr1EDHuv5sormMnTLlT/55GRlotvKQTe5WIrWzopxUjI6I+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902600;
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
	bh=p2KhQehW+fd6t6Ta1mggfknDvo2frsTTMqLmyYYjUBU=;
	b=d1GkXMykXw4wYwdgoLK5M+XoZNa3FxzKXmHwaX7YZlM+UiMN6W9yLkktG8U+Ion8mtpK
	 qXGxi2z462SfeRKBs0gSQ21DFaG5jSsXKVGDwEVtIILTiVaYUe7F99DYv9FiBfDrXeSh9
	 bfZjRYnetJaOgRm+oIDaTj9CQFeRLP/lO22VfrRnmf2NYBNLKtVSfmCGgRH5ND+FHtBiN
	 fbsCedYN2lfT1r16s4Jh8oRYZVenwA79rbQ6gckggBz7s6z4WOqpaePuMhY995xyWGrlG
	 T2/WEPfY5BsXlg58CYn/yXpug2ElMmbEq3eOivqP/4AsCH6i5nnJukuNltVAJXyZO9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A6HvLkxQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A5A606A336;
	Tue, 22 Dec 2026 01:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A5A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A6HvLkxQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797902601; x=1829438601;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=p2KhQehW+fd6t6Ta1mggfknDvo2frsTTMqLmyYYjUBU=;
  b=A6HvLkxQ4crm+fh8twI8lK/Lhki208wzmvMDLNRH1TnfE0n3KOstAOcc
   m8go3FHsk0ITMZttdJ5UUYtS6ARUni4cMHk3wHw0gTrvrnv5I21LB6oMi
   zxqVBuZn+Ob25sd9o8FKJ0UCVZ25wDImiQRGcI1F7Wtd+zS6CZD0KfRPj
   dC4GtJmWHQYVQKDab3n4TvKX+CZorHJNgiYPJWl6zzxfQ+P6kR0kgyci3
   KkkcBj5UFk1TJ6Tz7+5A5T4AIFnoKYqunRAJhrptn8W7U/TrzH3/NKZMY
   9yByYH6LcnRVLXZvfKDP9atDGGAGNZRbOkPjg+QLd4Xbx9YIBANv1oaeG
   w==;
X-CSE-ConnectionGUID: q/t1SAwzRT+WOcxd7qo2+Q==
X-CSE-MsgGUID: AR8Q76jISZ+ZDwkTVYUVWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7029044"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7029044"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:23:20 -0800
X-CSE-ConnectionGUID: n6yNvYVcTTeRfJPOVALX3Q==
X-CSE-MsgGUID: /JQeywTXSvOBHP/atHq1mA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19212160"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:23:19 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 17:23:18 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 17:23:18 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.34) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 17:23:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhKXIkh6IqpjC2NTHC4+3K/cR3MOJ+o+K2cCktyLV0G2OKmCuwanpeQZPQQoMdbIwAUvc6vLfAG7L8QxMr/2EbHUfj/nTqJvktKffzPQ4jl2LZCZxl8Cy7CKEX9hP+0T+zEOmDpD9qoNupLeRnTs+sTUYWdjlqJWfGli8Mum6jBkGR+WE4FtTUYNLwHgILMrChM11sEbeNUgrfY7qSP+jHEjgHMZkGFob0wrc7DuWhMKd2KZf8A492Royk1a17a9xy5ntWwu9uXFX/l6sDhVZ4xi/m2CFfGchy+nog10YXweHOH0A1rZlmiq5mNe/o4CUsu85aGIF1ZRjJdY7W+qPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p2KhQehW+fd6t6Ta1mggfknDvo2frsTTMqLmyYYjUBU=;
 b=tW+/SOsIWoqctFyiNAPSyPUdihb+OQknQTE9i6E0XIa036AaF7WUwWS98EnmEw7jB0Ivv506NrjGSgl60FPQHqsWmhNr5MGFJD0gkEt0hD0A2OJ/kWvzuMmbOhQgwvAPajzUjYHz8KskPE4ZBux47n/p1ZkaH0H3qg4gMy+l6fdXCAvzSBLvs/c7dpOq8RLBw5RRODK9vUIz7c/tPwL2j5+mgQIR62oZ3gSTBUp/BBI72Eb4qEY+EJuhnIV+PTLkUagyDw7MQcfcDN6ULecrKCHzaqDgyNiO7StzecrIfIju11pzCr9FwMqkDejrNrFrTFgrNCIHRRzy618f79OZ0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by CH3PR11MB7841.namprd11.prod.outlook.com (2603:10b6:610:121::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 01:23:07 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 01:23:07 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Luyao Bai <bailuyao1997@gmail.com>, "Rojewski, Cezary"
	<cezary.rojewski@intel.com>, Liam Girdwood <liam.r.girdwood@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Kai Vehmanen
	<kai.vehmanen@linux.intel.com>, Mark Brown <broonie@kernel.org>, "Jaroslav
 Kysela" <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maciej Strozek
	<mstrozek@opensource.cirrus.com>, Kuninori Morimoto
	<kuninori.morimoto.gx@renesas.com>, Ranjani Sridharan
	<ranjani.sridharan@linux.intel.com>, HyeongJun An <sammiee5311@gmail.com>,
	Deep Harsora <Deep_Harsora@dell.com>, Charles Keepax
	<ckeepax@opensource.cirrus.com>
CC: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, "Arava, Jairaj"
	<jairaj.arava@intel.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] ASoC: Intel: sof_sdw: Fix sof_ends leak on aux allocation
 failure
Thread-Topic: [PATCH] ASoC: Intel: sof_sdw: Fix sof_ends leak on aux
 allocation failure
Thread-Index: AQHdkabuMGNTy7J5nkenMLw2JYzj1LdoQnig
Date: Tue, 22 Dec 2026 01:23:07 +0000
Message-ID: <SJ2PR11MB84248424381491704F186571FF58A@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261221235621.1020808-1-bailuyao1997@gmail.com>
In-Reply-To: <20261221235621.1020808-1-bailuyao1997@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|CH3PR11MB7841:EE_
x-ms-office365-filtering-correlation-id: f4f87b6b-8693-4bcb-fa88-08df5fca2252
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|22082099003|921020|38070700021|10067099003|261021121427099003|261009223027099003|261026140227099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|6133799003|56012099006|11063799006|5023799004;
x-microsoft-antispam-message-info: ypjqLD85TKbGAoI2f6VT2hIyBQiBFQxtBzMXy7NhqfQ6AnaoHwbKzTfBQcztUKZnFcir1J0MegDr6tQmywtb2LrD9LUPrgqHllKZy/Miwu4mp0NjAZQ8HmVfHmYIiNFBZcc2UYK+xF/f9CBDFWnJVlmJJbgQpo/ENuTB1tbBbYBeEMgyRr7ZoOaSIXTasrLmxxp+RBksSQ34uQwKMpRV0RVIzZIw1TkUFRKfrNMWjtbTSf020Ayedn63YRTSSLwhm+CqbvlbGqx0DCDo23/Kztufhw1P1mdTIsDstj6fas/HUHWtwnKPwHhQelUAvLi3AnmaSAOyoNMAWwvp7Y0kX3Xtm7uqdJADpFsMEPtiYNdDcfpfgkhzWCfFho01vCkcE0s+BlT9EOZ02jIPPlivEWY3YK71MwMBEkmHreJUBrdd2gbGFj+3wHGsGLGQq5fdVu8/jPqApM7kheDPbcv3gEtxX0T8HgNl1/HgO5SSnIr9Dl99OmEx7QdYn06f3ebvvdO249ow/HDRveye3tivlbmuDHuJrUsgydB1rWZPuKBD/SrWlRJu8k7ayIA2Du/zb+OOfDKOmkgCkRzPqqB3Rb7xSvZyL56vr0ClDxyezzUUr4wz1bj1JSVHc/rLFdOIilJSTVKAa1G7gYLJU+hCM6J2Hah1QcizbRBVRNNQHYnlkDH9yqGJkyxj6/eUbMAfl5YeghSwDtRZ1trCCOVbp7+1WwAL5qWiDgG7uN229sWf3kHNmHK2kyx71UQg7HW5
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(921020)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261026140227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ml8Hhm43n0UdGn1X0DZN0G5GOMdr2gHCwQR9Wbxp4IzWnAvPjmnmmnO6/Fvl?=
 =?us-ascii?Q?09apBHj/RJxAwA2W+w7L0GWJrzkLkNbp6p6wva7jhfY3TbK5Xq3y+4c4NVWE?=
 =?us-ascii?Q?LIqombqmUi5CcHhh49uipJbVtq6a/MxxkqQr2yLVnl/XVOsAjYi/02+TZUdg?=
 =?us-ascii?Q?UqN95UGuJYc2bQPjpBrt891MD63/7U0L/fiM72POtHSIO8UBo1dnz8teRY67?=
 =?us-ascii?Q?GzRP9qhEKjGJw+WVtffnEtQgAI3JH3Ft9mu/wZMm4gv1zoeUj/IRhgiLkJDt?=
 =?us-ascii?Q?8qQggTcNHG8d0wPswGQuX7rtp4dt2kdKBXKgXaJLZGXj3ogy+SINwuCQXYha?=
 =?us-ascii?Q?yjh455u1jhsgpjmZQvbVIRwa9ArNpxbi2I+/lJbyzoB8DD7kkWSikSyuqP8F?=
 =?us-ascii?Q?GtENQbwmS7dBNKGSf4zHngc/fCGYa00e3vOs0R4rO/4xSfI32ojYoe7MYfMW?=
 =?us-ascii?Q?zXmuWaLGumkQ26duN6hMGXtvoLRbbysf6fdQhOj+xD71V6l/MYDnSDs5DKU2?=
 =?us-ascii?Q?Rrb42neOORz1Y20wqs74/jpR92G3Ny+QZgtVdLiheEiPqr30r/TO+4U5DUn8?=
 =?us-ascii?Q?IJbDpyAqvsTQFjDE0ZbNhmUwtRNeM/4QTdNEOshHr9rUMwpS1a/hDUcBqvap?=
 =?us-ascii?Q?aX2QE3EqsejoVwv6xDKlRHmP8W35RF1c2C0EYYAaUSE1DvUfxqiBHx7wAuy8?=
 =?us-ascii?Q?2G1jdPPDj/8qmnKfHryHgNivtFflc1Xh/HFcDjp9OCRPzLdYQ3cW+7P4IKmS?=
 =?us-ascii?Q?dnhSb2idkV7pQ++z56vyOIwKQpFjstKObeAeKoqpIrKJ3Us6iL3+xxKdQhNP?=
 =?us-ascii?Q?p5E38t/4296LoxIEq7A9Mi2RZhhpVxrLogYGakBroLcNlAK+2GUuS9RQ7qPi?=
 =?us-ascii?Q?s/MU/UDhoURpFBXpPY0vY8ALYpsakLGHgpY1Pp4AjefI9Kd4P60VcRBeXUmO?=
 =?us-ascii?Q?NzbmXY4BB0zCDyxXPocrbcTx63EhbrmXxzjct2Uju0hifmw6pUya4lCrlHNk?=
 =?us-ascii?Q?1BAdulLoSHKhHzxePaes4a1Zz1bjK98QdeLQm0gFejHnU1E1kbgf+fNXLgWl?=
 =?us-ascii?Q?N9M6+djXu9ak3U3CbhUyrfnNXoPuxx6ZW3xdO/IHHv6IXasqEfBDfj+DjEXG?=
 =?us-ascii?Q?DL+OYjbrZ0qe7iqtKH/LoZ1PvkKTxD5ZWC0SHCjeZr6RUXUxXI3q+kz9bPSr?=
 =?us-ascii?Q?BdhVSkPfwzq/tKDbP4kuizfsPselRRS8h2poAVY8PZ+J5bn4cVxs5+X3DfBb?=
 =?us-ascii?Q?R/k+hfYGFvaiHa7NiRsoJ++Ox1m6ekzQW73L/5DSCC6rhrBt2xzO0iWqcGKO?=
 =?us-ascii?Q?x1hoqpQs+HWp655nHAlJwVweHlZBeoAfS+DQ/45WzAnxiEldP31XQsrGrzVP?=
 =?us-ascii?Q?mXu6tQkdeeX3osNRtxAN3ryPgvh5vyMiu38pgZVx3J1P1pwM95niG8FYvNZe?=
 =?us-ascii?Q?yCEo1UWwU4PP6Rp/D8S98yFd3CkotFQkX7LcylDmuFJm5VYpHLhMAaGcDahS?=
 =?us-ascii?Q?fBxBSDyQFT5PnaqKLGslGLz8RvZLbdMPxvyw9QcsZwfo016CpT2g5Q884TUJ?=
 =?us-ascii?Q?/K4hi6lCvbUBqrePne/RaYpt+rdXhz8BE2ezoYy2ik3scEXVOW9lrT8k/U4X?=
 =?us-ascii?Q?Nn4Y+bCVngRK5+O8h6+KwXDsotGA32hwQfGELmE5vdf3WJ6Wye5+yYkJoNt/?=
 =?us-ascii?Q?TK4l2xctZR9ywB6C8Zd1TnVfvggnN9Agn/2aZ5qX22LKTbyk?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BDvUDI4iwestjKQiRoEzWh957/Eo1W1mmS0CQNyrXNGbMmSQBskFxKsaj3CI0FL7/8aCAvrIOElZZG8MsJ1ieODz94UjJRi7XM8MloV5wASqvFRx916V9TdtyPAxI/uiIA1mWIl+FCKyLUjstWyAsmGt5vuzkZsXaM2tDRyON0XshohOb6gtdrqHqKzcq2cvCStIwgMOd1q3yz848JOW4YugV/rfWVsntcKAwVBN2E1/NVMcjbCePoJUyzLig6iM4JkOHO15A9ltHvpXRGDn/Yrg0u5iG+o9L12p/NmIPOChKrk3u1k/HnuPSfGkiOjiofipKw9beWbDKv/c53mb0w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4f87b6b-8693-4bcb-fa88-08df5fca2252
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 01:23:07.3071
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PitgV1donGixqiGRC8zE93v21q5HFxCy2WxO+ej+SyW6I01MJiCiOjW4MYfPEBC5n+OhG8oA1bHQR6TvDusHnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7841
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Luyao Bai <bailuyao1997@gmail.com>
> Sent: Tuesday, December 22, 2026 7:56 AM
> To: Rojewski, Cezary <cezary.rojewski@intel.com>; Liam Girdwood
> <liam.r.girdwood@linux.intel.com>; Peter Ujfalusi
> <peter.ujfalusi@linux.intel.com>; Bard Liao <yung-chuan.liao@linux.intel.=
com>;
> Kai Vehmanen <kai.vehmanen@linux.intel.com>; Mark Brown
> <broonie@kernel.org>; Jaroslav Kysela <perex@perex.cz>; Takashi Iwai
> <tiwai@suse.com>; Maciej Strozek <mstrozek@opensource.cirrus.com>; Kunino=
ri
> Morimoto <kuninori.morimoto.gx@renesas.com>; Ranjani Sridharan
> <ranjani.sridharan@linux.intel.com>; HyeongJun An
> <sammiee5311@gmail.com>; Deep Harsora <Deep_Harsora@dell.com>; Charles
> Keepax <ckeepax@opensource.cirrus.com>
> Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>; Arava, Jairaj
> <jairaj.arava@intel.com>; linux-sound@vger.kernel.org; linux-
> kernel@vger.kernel.org
> Subject: [PATCH] ASoC: Intel: sof_sdw: Fix sof_ends leak on aux allocatio=
n failure
>=20
> sof_card_dai_links_create() allocates sof_dais and then sof_ends, and
> frees them on the error path through the err_end and err_dai labels.
> When the devm allocation of sof_aux fails, the code jumps to err_dai,
> which only frees sof_dais, so the sof_ends array allocated just before
> is leaked. This needs a card with at least one auxiliary device; with
> num_aux =3D=3D 0 nothing is allocated for sof_aux and the allocation cann=
ot
> fail.
>=20
> Jump to err_end instead, so that sof_ends is freed as well.
>=20
> This was found with an experimental script that looks for error gotos
> that skip the release of something the function has already acquired.
> We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
>=20
> I tested without audio hardware, in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c, with a test module that provides a SoundWire
> bus without hardware, a CS42L45 peripheral on it, and the sof_sdw
> platform device with a machine description for that codec, which has an
> auxiliary device. The unmodified mc_probe() then runs through the
> driver core, and the N-th allocation of the binding task is made to
> fail (fail-nth), in 10 sweeps over N. Allocations and frees of the task
> were followed with the kmalloc and kfree tracepoints. Without this
> patch the sof_aux allocation failed in 12 probes, and each of them left
> the 192-byte sof_ends array allocated. With this patch it failed in 9
> probes and nothing was left allocated. (Without a fault the probe ends
> with -EPROBE_DEFER after sof_card_dai_links_create() has returned,
> because the guest has no driver for the codec; no card is registered
> in this test.) The failures of the sof_dais and
> sof_ends allocations (10 and 11 probes without the patch, 11 and 11
> with it) left nothing allocated in either case. Not tested on real
> hardware.
>=20
> Also build-tested: x86_64 allmodconfig with W=3D1 and sparse (C=3D1), no =
new
> warnings.
>=20
> Fixes: c66297d09e1a ("ASoC: intel: sof_sdw: Add ability to have auxiliary
> devices")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>

> ---
>  sound/soc/intel/boards/sof_sdw.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
>=20
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
>=20
> diff --git a/sound/soc/intel/boards/sof_sdw.c
> b/sound/soc/intel/boards/sof_sdw.c
> index 1e5de71c0f21..6abe757711a2 100644
> --- a/sound/soc/intel/boards/sof_sdw.c
> +++ b/sound/soc/intel/boards/sof_sdw.c
> @@ -1295,7 +1295,7 @@ static int sof_card_dai_links_create(struct
> snd_soc_card *card)
>  	sof_aux =3D devm_kzalloc_objs(dev, *sof_aux, num_aux);
>  	if (!sof_aux) {
>  		ret =3D -ENOMEM;
> -		goto err_dai;
> +		goto err_end;
>  	}
>=20
>  	ret =3D asoc_sdw_parse_sdw_endpoints(dev, ctx, sof_aux, sof_dais,
> sof_ends, &num_confs);
>=20
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> --
> 2.43.0
>=20

